module AMDuProf

import Libdl

global libAMDProfileController::String = ""

function __init__()
    global libAMDProfileController = Libdl.find_library("libAMDProfileController", ["/opt/amduprof/lib/x64/shared"])
    return nothing
end

available() = !isempty(libAMDProfileController)

export pause, resume

function pause()
    if !available()
        return false
    else
        return @ccall libAMDProfileController.amdProfilePauseImpl()::Bool
    end
end

function resume()
    if !available()
        return false
    else
        return @ccall libAMDProfileController.amdProfileResumeImpl()::Bool
    end
end

macro collect(ex)
    return quote
        resume()
        # Use Expr(:tryfinally, ...) so we don't introduce a new soft scope.
        # TODO: switch to solution once https://github.com/JuliaLang/julia/pull/39217 is resolved
        $(Expr(:tryfinally, esc(ex), :(pause())))
    end
end


end # module AMDuProf
