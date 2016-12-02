Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cCj8q-0002Rp-NM
	for mharc-grub-devel@gnu.org; Fri, 02 Dec 2016 03:24:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50395)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lenohou@gmail.com>) id 1cCj8k-0002Ri-9O
	for grub-devel@gnu.org; Fri, 02 Dec 2016 03:24:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lenohou@gmail.com>) id 1cCj8i-0001QM-UD
	for grub-devel@gnu.org; Fri, 02 Dec 2016 03:24:18 -0500
Received: from mail-io0-x244.google.com ([2607:f8b0:4001:c06::244]:36078)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <lenohou@gmail.com>) id 1cCj8i-0001Pg-Hi
	for grub-devel@gnu.org; Fri, 02 Dec 2016 03:24:16 -0500
Received: by mail-io0-x244.google.com with SMTP id s82so6196889ioi.3
	for <grub-devel@gnu.org>; Fri, 02 Dec 2016 00:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to;
	bh=G8FOiZqj+MmsFZu3Dso0w340hi3H2RvIxgpJ6iWd8AU=;
	b=JN3qX3mR8IGFh1DtDzf2k0EWaidzW/XxmD9emc4uDf/3H67cL0dTGeQbmi4D00eUiK
	7NcP92MvgozITbDm6JGzLvm/fb2lbj3w4p2tRoJZXcYmlJX76/aOujcA6Xpg1IgEnMOZ
	oAVN4Um1l2DeJRraV5Ti2+rGEKSMn0GBw0LwIgWCq65mbXTtKs6U1mnbEdK+2chRQJ3C
	NPYyWexN3bBeWHjgFCLD0B1Z7FTt1kGiIhLXro06UNuejPfzCC/J8QFZ5HXDGp37IoxW
	tAvKeQ8XIFV6Tada175MrB9olNPXt4fBMzw1MyH0ySxIttgnwdImVDrwpT2vetRlIp2z
	+KhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=G8FOiZqj+MmsFZu3Dso0w340hi3H2RvIxgpJ6iWd8AU=;
	b=nB411h0XmNb1ISPc2zKPhBWHbaJIvsPkJxnJDIWvmrwphBnZj5o2gKyHrcg2jltUJO
	YJzGq6w6Wi4rAe2AN3b7ZpZUGgnmZ09zPBegN3fBygIDo2ZQ8l1DioLatUbW80aHut/v
	MbPFjyGo7u5rMcTsRzwok/M5hPB3lqZUmJUcek+cDE5xfCPtGQM5/8IJK0RlX18eOqHB
	Mv++MP5csGXyoGNBJSRuEx+xYiD4mAQe2L6AEh5WdSG/byc+ZrGDjfBDtGPRSGyTeL7l
	xIsoG7v0k7XTWFz3qzom76euZVJ6RAVMPDLqWl1pIWUx9apR+CQDv7pomFrv1VxhoAX/
	1xCQ==
X-Gm-Message-State: AKaTC038pgCyHFnJxv2Qf8ALx2iG/D1cKz59ymVICtiXyXxcHMEuty5gF06n6E/chESOiACBovVSU4oztEHO7A==
X-Received: by 10.107.156.75 with SMTP id f72mr38807364ioe.9.1480667054346;
	Fri, 02 Dec 2016 00:24:14 -0800 (PST)
MIME-Version: 1.0
Received: by 10.79.151.79 with HTTP; Fri, 2 Dec 2016 00:23:54 -0800 (PST)
From: Leno Hou <lenohou@gmail.com>
Date: Fri, 2 Dec 2016 16:23:54 +0800
Message-ID: <CAGQVrL8O=_gny=618Ri73mjOSpzgd7y-6YFB=FSO+DvsRwO8Vg@mail.gmail.com>
Subject: Can cross building grub2 on X86 for target ppc64le platform?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11403f10ce18940542a8a9a7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Dec 2016 08:24:23 -0000

--001a11403f10ce18940542a8a9a7
Content-Type: text/plain; charset=UTF-8

Hi all,

I have an ppc64le cross toolchain working on x86 which is
powerpc64le-linux-gnu-gcc-5.0.
Can I use this to build grub2 for ppc64le as below ? Thanks for your help !

#grub-2.02_beta2_p20151217/configure --prefix=/usr
--build=x86_64-pc-linux-gnu --host=powerpc64le-cros-linux-gnu
--mandir=/usr/share/man --infodir=/usr/share/info --datadir=/usr/share
--sysconfdir=/etc --localstatedir=/var/lib --disable-dependency-tracking
--disable-silent-rules
--docdir=/usr/share/doc/grub-2.02_beta2_p20151217-r10 --disable-werror
--program-prefix= --libdir=/usr/lib
--htmldir=/usr/share/doc/grub-2.02_beta2_p20151217-r10/html
--disable-mm-debug --disable-grub-emu-usb --disable-device-mapper
--disable-grub-mount --disable-nls --disable-grub-mkfont --disable-libzfs
--disable-efiemu



.......
checking whether mbrtowc handles incomplete characters... (cached) guessing
yes
checking whether mbrtowc works as well as mbtowc... (cached) guessing yes
checking whether wcrtomb return value is correct... guessing yes
checking whether iswcntrl works... guessing yes
checking for towlower... yes
checking for wctype_t... yes
checking for wctrans_t... yes
checking whether wctype is declared without a macro... yes
checking whether iswctype is declared without a macro... yes
checking whether wctrans is declared without a macro... yes
checking whether towctrans is declared without a macro... yes
checking whether wcwidth is declared... (cached) yes
checking whether wcwidth works reasonably in UTF-8 locales... (cached) yes
checking for stdint.h... (cached) yes
checking which extra warnings work...  -Wextra -Wattributes -Wendif-labels
-Winit-self -Wint-to-pointer-cast -Winvalid-pch
-Wmissing-field-initializers -Wnonnull -Woverflow -Wvla
-Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros
-Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs
-Wmissing-prototypes -Wmissing-declarations -Wformat=2
checking for powerpc64le-cros-linux-gnu-objcopy...
powerpc64le-cros-linux-gnu-objcopy
checking for powerpc64le-cros-linux-gnu-strip...
powerpc64le-cros-linux-gnu-strip
checking for powerpc64le-cros-linux-gnu-nm... powerpc64le-cros-linux-gnu-nm
checking for powerpc64le-cros-linux-gnu-ranlib...
powerpc64le-cros-linux-gnu-ranlib
checking which extra warnings work...  -Wextra -Wattributes -Wendif-labels
-Winit-self -Wint-to-pointer-cast -Winvalid-pch
-Wmissing-field-initializers -Wnonnull -Woverflow -Wvla
-Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros
-Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs
-Wmissing-prototypes -Wmissing-declarations -Wformat=2
checking if compiling with clang... no
checking for options to get big-endian compilation... no
configure: error: could not force big-endian
....

*Leno Hou*
E-mail :  lenohou@gmail.com

--001a11403f10ce18940542a8a9a7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi all,</div><div><br></div><div>I have an ppc64le cr=
oss toolchain working on x86 which is powerpc64le-linux-gnu-gcc-5.0.</div><=
div>Can I use this to build grub2 for ppc64le as below ? Thanks for your he=
lp !</div><div><br></div><div>#grub-2.02_beta2_p20151217/configure --prefix=
=3D/usr --build=3Dx86_64-pc-linux-gnu --host=3Dpowerpc64le-cros-linux-gnu -=
-mandir=3D/usr/share/man --infodir=3D/usr/share/info --datadir=3D/usr/share=
 --sysconfdir=3D/etc --localstatedir=3D/var/lib --disable-dependency-tracki=
ng --disable-silent-rules --docdir=3D/usr/share/doc/grub-2.02_beta2_p201512=
17-r10 --disable-werror --program-prefix=3D --libdir=3D/usr/lib --htmldir=
=3D/usr/share/doc/grub-2.02_beta2_p20151217-r10/html --disable-mm-debug --d=
isable-grub-emu-usb --disable-device-mapper --disable-grub-mount --disable-=
nls --disable-grub-mkfont --disable-libzfs --disable-efiemu</div><div><br><=
/div><div><br></div><div><br></div><div>.......</div><div><div>checking whe=
ther mbrtowc handles incomplete characters... (cached) guessing yes</div><d=
iv>checking whether mbrtowc works as well as mbtowc... (cached) guessing ye=
s</div><div>checking whether wcrtomb return value is correct... guessing ye=
s</div><div>checking whether iswcntrl works... guessing yes</div><div>check=
ing for towlower... yes</div><div>checking for wctype_t... yes</div><div>ch=
ecking for wctrans_t... yes</div><div>checking whether wctype is declared w=
ithout a macro... yes</div><div>checking whether iswctype is declared witho=
ut a macro... yes</div><div>checking whether wctrans is declared without a =
macro... yes</div><div>checking whether towctrans is declared without a mac=
ro... yes</div><div>checking whether wcwidth is declared... (cached) yes</d=
iv><div>checking whether wcwidth works reasonably in UTF-8 locales... (cach=
ed) yes</div><div>checking for stdint.h... (cached) yes</div><div>checking =
which extra warnings work... =C2=A0-Wextra -Wattributes -Wendif-labels -Win=
it-self -Wint-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -W=
nonnull -Woverflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic=
-macros -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmis=
sing-prototypes -Wmissing-declarations -Wformat=3D2</div><div>checking for =
powerpc64le-cros-linux-gnu-objcopy... powerpc64le-cros-linux-gnu-objcopy</d=
iv><div>checking for powerpc64le-cros-linux-gnu-strip... powerpc64le-cros-l=
inux-gnu-strip</div><div>checking for powerpc64le-cros-linux-gnu-nm... powe=
rpc64le-cros-linux-gnu-nm</div><div>checking for powerpc64le-cros-linux-gnu=
-ranlib... powerpc64le-cros-linux-gnu-ranlib</div><div>checking which extra=
 warnings work... =C2=A0-Wextra -Wattributes -Wendif-labels -Winit-self -Wi=
nt-to-pointer-cast -Winvalid-pch -Wmissing-field-initializers -Wnonnull -Wo=
verflow -Wvla -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wv=
olatile-register-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-protot=
ypes -Wmissing-declarations -Wformat=3D2</div><div>checking if compiling wi=
th clang... no</div><div>checking for options to get big-endian compilation=
... no</div><div>configure: error: could not force big-endian</div></div><d=
iv>....</div><br clear=3D"all"><div><div class=3D"gmail_signature"><div dir=
=3D"ltr"><div><div dir=3D"ltr"><font size=3D"4"><b>Leno Hou</b></font><div>=
<font size=3D"2">E-mail : =C2=A0<a href=3D"mailto:lenohou@gmail.com" target=
=3D"_blank">lenohou@gmail.com</a></font></div><div><br></div></div></div></=
div></div></div>
</div>

--001a11403f10ce18940542a8a9a7--

