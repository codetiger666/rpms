Name:           nodejs20
Version:        codetiger_version
Release:        1%{?dist}
Summary:        nodejs20编译
# 指定版本号覆盖版本
Epoch:          2

License:        GPL
URL:            https://gybyt.cn
Source0:        https://github.com/nodejs/nodejs/releases/download/%{name}-%{version}.tar.gz
# 禁用依赖推断
AutoReqProv:    no

# 禁用 strip 空静态库
%global __brp_strip_static_archive %{nil}

%description
nodejs20编译

# 编译前准备
%prep
%setup -q

# 安装
%install
%{__mkdir} -p %{buildroot}/usr/local/nodejs/20
sed -i '1c\
#!/usr/bin/env /usr/local/nodejs/20/bin/node\
process.env.PATH = "/usr/local/nodejs/20/bin:" + process.env.PATH;
' lib/node_modules/npm/bin/npm-cli.js
sed -i '1c\
#!/usr/bin/env /usr/local/nodejs/20/bin/node\
process.env.PATH = "/usr/local/nodejs/20/bin:" + process.env.PATH;
' lib/node_modules/npm/bin/npx-cli.js
sed -i '1c\
#!/usr/bin/env /usr/local/nodejs/20/bin/node\
process.env.PATH = "/usr/local/nodejs/20/bin:" + process.env.PATH;
' lib/node_modules/corepack/dist/corepack.js
cp -ra bin %{buildroot}/usr/local/nodejs/20
cp -ra lib %{buildroot}/usr/local/nodejs/20
cp -ra include %{buildroot}/usr/local/nodejs/20

# 文件列表
%files
%{_usr}/local/nodejs/20
%doc

%changelog