class phoenixops_web {

  contain phoenixops_web::install
  contain phoenixops_web::config
  contain phoenixops_web::service

  Class['phoenixops_web::install']
  -> Class['phoenixops_web::config']
  -> Class['phoenixops_web::service']

}
