Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WybZk-0000yy-KV
	for mharc-grub-devel@gnu.org; Sun, 22 Jun 2014 02:48:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WybZZ-0000yU-Kw
	for grub-devel@gnu.org; Sun, 22 Jun 2014 02:48:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WybZP-0007ot-MY
	for grub-devel@gnu.org; Sun, 22 Jun 2014 02:48:17 -0400
Received: from smtp1-g21.free.fr ([2a01:e0c:1:1599::10]:57565)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <blusseau@zetam.org>) id 1WybZP-0007oW-F4
	for grub-devel@gnu.org; Sun, 22 Jun 2014 02:48:07 -0400
Received: from mac-de-yves.private.network (unknown [88.175.100.234])
	by smtp1-g21.free.fr (Postfix) with ESMTP id DED6F940117
	for <grub-devel@gnu.org>; Sun, 22 Jun 2014 08:48:04 +0200 (CEST)
From: Yves Blusseau <blusseau@zetam.org>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_73F889BA-8152-4F8D-80B6-5EAEE29B22C9"
Subject: [PATCH] Add specific functions for Apple Platforms
Message-Id: <A5F6A59C-980B-4470-980F-A2FF3EBFFD0B@zetam.org>
Date: Sun, 22 Jun 2014 08:48:06 +0200
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
X-Mailer: Apple Mail (2.1510)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a01:e0c:1:1599::10
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 22 Jun 2014 06:48:26 -0000


--Apple-Mail=_73F889BA-8152-4F8D-80B6-5EAEE29B22C9
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii

This patch add specific functions for Apple platforms

--Apple-Mail=_73F889BA-8152-4F8D-80B6-5EAEE29B22C9
Content-Disposition: attachment;
	filename=specific-apple-platforms-functions.patch
Content-Type: application/octet-stream;
	name="specific-apple-platforms-functions.patch"
Content-Transfer-Encoding: quoted-printable

=46rom=20e78fb6da778f542168bf6381ea15cd85d9b4f6d9=20Mon=20Sep=2017=20=
00:00:00=202001=0AFrom:=20Yves=20Blusseau=20<blusseau@zetam.org>=0ADate:=20=
Fri,=202=20May=202014=2013:25:36=20+0200=0ASubject:=20[PATCH]=20Add=20=
specific=20functions=20for=20Apple=20platforms=0A=0A*=20=
grub-core/osdep/apple/platform.c:=20add=20specific=20functions=0A*=20=
grub-core/osdep/platform.c:=20likewise=0A---=0A=20ChangeLog=20=20=20=20=20=
=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20=20|=20=207=20=
+++++++=0A=20grub-core/osdep/apple/platform.c=20|=2043=20=
++++++++++++++++++++++++++++++++++++++++=0A=20grub-core/osdep/platform.c=20=
=20=20=20=20=20=20|=20=202=20++=0A=203=20files=20changed,=2052=20=
insertions(+)=0A=20create=20mode=20100644=20=
grub-core/osdep/apple/platform.c=0A=0Adiff=20--git=20a/ChangeLog=20=
b/ChangeLog=0Aindex=20ba5e205..67ca665=20100644=0A---=20a/ChangeLog=0A=
+++=20b/ChangeLog=0A@@=20-1,3=20+1,10=20@@=0A+2014-05-02=20=20Yves=20=
Blusseau=20=20<blusseau@zetam.org>=0A+=0A+=09Add=20specific=20functions=20=
for=20Apple=20platforms=0A+=0A+=09*=20grub-core/osdep/apple/platform.c:=20=
add=20specific=20functions=0A+=09*=20grub-core/osdep/platform.c:=20=
likewise=0A+=0A=202014-04-20=20=20Vladimir=20Serbinenko=20=20=
<phcoder@gmail.com>=0A=20=0A=20=09*=20grub-core/kern/misc.c=20(__bzero):=20=
Don't=20compile=20in=20GRUB_UTIL.=0Adiff=20--git=20=
a/grub-core/osdep/apple/platform.c=20b/grub-core/osdep/apple/platform.c=0A=
new=20file=20mode=20100644=0Aindex=200000000..00290b8=0A---=20/dev/null=0A=
+++=20b/grub-core/osdep/apple/platform.c=0A@@=20-0,0=20+1,43=20@@=0A+/*=0A=
+=20*=20=20GRUB=20=20--=20=20GRand=20Unified=20Bootloader=0A+=20*=20=20=
Copyright=20(C)=202014=20Free=20Software=20Foundation,=20Inc.=0A+=20*=0A=
+=20*=20=20GRUB=20is=20free=20software:=20you=20can=20redistribute=20it=20=
and/or=20modify=0A+=20*=20=20it=20under=20the=20terms=20of=20the=20GNU=20=
General=20Public=20License=20as=20published=20by=0A+=20*=20=20the=20Free=20=
Software=20Foundation,=20either=20version=203=20of=20the=20License,=20or=0A=
+=20*=20=20(at=20your=20option)=20any=20later=20version.=0A+=20*=0A+=20*=20=
=20GRUB=20is=20distributed=20in=20the=20hope=20that=20it=20will=20be=20=
useful,=0A+=20*=20=20but=20WITHOUT=20ANY=20WARRANTY;=20without=20even=20=
the=20implied=20warranty=20of=0A+=20*=20=20MERCHANTABILITY=20or=20=
FITNESS=20FOR=20A=20PARTICULAR=20PURPOSE.=20=20See=20the=0A+=20*=20=20=
GNU=20General=20Public=20License=20for=20more=20details.=0A+=20*=0A+=20*=20=
=20You=20should=20have=20received=20a=20copy=20of=20the=20GNU=20General=20=
Public=20License=0A+=20*=20=20along=20with=20GRUB.=20=20If=20not,=20see=20=
<http://www.gnu.org/licenses/>.=0A+=20*/=0A+=0A+#include=20<config.h>=0A=
+#include=20<grub/util/install.h>=0A+#include=20<string.h>=0A+=0A=
+#include=20<sys/utsname.h>=0A+=0A+static=20int=0A+is_64_kernel=20(void)=0A=
+{=0A+=20=20struct=20utsname=20un;=0A+=0A+=20=20if=20(uname=20(&un)=20<=20=
0)=0A+=20=20=20=20return=200;=0A+=0A+=20=20return=20strcmp=20=
(un.machine,=20"x86_64")=20=3D=3D=200;=0A+}=0A+=0A+const=20char=20*=0A=
+grub_install_get_default_x86_platform=20(void)=0A+{=0A+=20=20if=20=
(is_64_kernel=20())=0A+=20=20=20=20return=20"x86_64-efi";=0A+=20=20else=0A=
+=20=20=20=20return=20"i386-efi";=0A+}=0Adiff=20--git=20=
a/grub-core/osdep/platform.c=20b/grub-core/osdep/platform.c=0Aindex=20=
441d152..bc81b8f=20100644=0A---=20a/grub-core/osdep/platform.c=0A+++=20=
b/grub-core/osdep/platform.c=0A@@=20-4,6=20+4,8=20@@=0A=20#include=20=
"windows/platform.c"=0A=20#elif=20defined=20(__MINGW32__)=20||=20defined=20=
(__CYGWIN__)=20||=20defined=20(__AROS__)=0A=20#include=20=
"basic/no_platform.c"=0A+#elif=20defined=20(__APPLE__)=0A+#include=20=
"apple/platform.c"=0A=20#else=0A=20#include=20"basic/platform.c"=0A=20=
#endif=0A--=20=0A1.8.4=0A=0A=

--Apple-Mail=_73F889BA-8152-4F8D-80B6-5EAEE29B22C9
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=us-ascii



Can i commit it ?

Regards,
Yves
--Apple-Mail=_73F889BA-8152-4F8D-80B6-5EAEE29B22C9--

