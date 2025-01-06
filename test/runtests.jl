using AMDuProf, Test

resume()
pause()
AMDuProf.@collect begin end
