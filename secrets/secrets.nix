let
  craig = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICDJNXg+lnufSiFCP3Pb7fjc0LsIpaxuYw7Un23MME3J craig@tonberry";
in
{
  "omdbapi.age".publicKeys = [ craig ];
}
