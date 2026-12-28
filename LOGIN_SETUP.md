# 로그인과 공유 저장 설정

사이트는 공개 열람이 가능하고, Supabase에 등록된 계정만 도면을 저장하도록 구성돼 있습니다. 계정 생성은 가능하지만 승인되지 않은 계정은 읽기 전용입니다.

## Supabase 프로젝트 준비

1. Supabase에서 프로젝트를 만듭니다.
2. **SQL Editor**에서 `supabase-setup.sql` 전체를 실행합니다.
3. **Project Settings → API**에서 Project URL과 Publishable key를 `supabase-config.js`에 넣습니다.
4. 사이트가 배포된 뒤 두 사람이 로그인 창에서 각자 **계정 만들기**를 누릅니다. 메일 확인이 켜져 있으면 확인 메일을 마친 뒤 로그인합니다.
5. 두 계정이 만들어진 뒤 `supabase-setup.sql` 마지막 예시 쿼리의 이메일 두 개를 실제 주소로 바꿔 실행해 편집 권한을 등록합니다.
6. 확인 메일에서 사이트로 바로 돌아오게 하려면 **Authentication → URL Configuration**에서 Site URL을 `https://a49018607-lang.github.io/dbd-map-atlas/`로 설정하고 같은 주소를 Redirect URLs에 추가합니다. 설정하지 않아도 확인을 마친 뒤 사이트를 다시 열면 로그인할 수 있습니다.

`supabase-config.js`는 공개 사이트에 올라가는 파일입니다. Publishable key만 넣고 `service_role` 키는 넣지 마세요. 쓰기 권한은 데이터베이스의 RLS 정책이 편집자 목록을 확인해서 제한합니다.

## 처음 공유 도면 만들기

설정한 뒤 편집자 계정으로 사이트에 로그인합니다. 공유 도면이 아직 없으면 **공유 도면 시작**을 눌러 현재 브라우저의 도면을 첫 공유본으로 저장합니다. 이후 다른 방문자는 최신 공유본을 읽을 수 있고, 편집자는 수정 후 저장할 수 있습니다.

초대할 사람을 바꾸려면 `dbd_map_atlas_editors`에서 해당 계정의 행을 추가하거나 삭제합니다. 계정은 Supabase Authentication에 먼저 있어야 합니다.

