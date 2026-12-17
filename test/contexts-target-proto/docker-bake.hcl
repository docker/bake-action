group "default" {
  targets = ["__proto__", "t2"]
}

target "__proto__" {
  dockerfile = "Dockerfile"
  output = ["type=cacheonly"]
}

target "t2" {
  dockerfile = "Dockerfile"
  output = ["type=cacheonly"]
  contexts = {
    base = "target:__proto__"
  }
}
