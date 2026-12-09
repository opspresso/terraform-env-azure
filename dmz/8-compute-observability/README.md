# Azure Compute 수집 권한

`8-forge-desktop`과 `8-runway-target`을 적용한 후 이 root를 실행합니다. [Terraform 운영](../../docs/OPERATIONS.md#준비와-실행)의 Azure 로그인·state 접근 권한과 두 대상 리소스 그룹의 사용자 지정 역할 생성·할당 권한이 필요합니다.

EKS의 `addon-alloy/azure-compute` ServiceAccount는 1시간짜리 projected token을 Entra에서 교환합니다. Forge 데스크톱 그룹에서는 VM 목록과 직렬 부팅 로그 주소를 읽고, Runway 앱 그룹에서는 VMSS·인스턴스 목록과 인스턴스별 부팅 로그 주소를 읽습니다. 두 그룹에서 지표 정의와 플랫폼 지표를 읽습니다. Azure가 부팅 진단 응답에 포함하는 스크린샷 URL은 수집기가 열지 않습니다.

`terraform plan`에서 새 관리 ID, federation, 역할 2개와 할당 2개를 확인한 뒤 적용합니다. `terraform output -json azure_compute`의 공개 식별자와 두 그룹 이름을 `argocd-env-addons`의 `env/eks-demo.yaml`에 같은 이름의 항목으로 넣습니다. 수집기 활성화·확인은 해당 저장소의 `charts/alloy/README.md`를 따릅니다. ID는 테넌트 안의 관리 ID로 발급되며 별도 비밀을 배포하지 않습니다.
