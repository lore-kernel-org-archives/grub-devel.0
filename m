Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1az2pb-0004JT-AV
	for mharc-grub-devel@gnu.org; Sat, 07 May 2016 10:03:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55357)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1az2pY-0004Fv-EK
	for grub-devel@gnu.org; Sat, 07 May 2016 10:03:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1az2pW-0007VR-Ey
	for grub-devel@gnu.org; Sat, 07 May 2016 10:03:40 -0400
Received: from mail-oi0-x241.google.com ([2607:f8b0:4003:c06::241]:33589)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <amworsley@gmail.com>) id 1az2pW-0007VL-78
	for grub-devel@gnu.org; Sat, 07 May 2016 10:03:38 -0400
Received: by mail-oi0-x241.google.com with SMTP id f63so21541444oig.0
	for <grub-devel@gnu.org>; Sat, 07 May 2016 07:03:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=/XOnptID7CqpVZ15tsBCATCNBNuU44qVmQAGAqNfCU8=;
	b=STYaShocGeUwaQ8RuToKMwCk0Zhw5fpRbp7873IDsE8+xTMhPBUneKgJbHmPHyZArE
	8B7zuLmiDdRW+WC5iNfAZEGk1DX2H0EBdSh6pHBAx6Lv1T5F8MgmtCVHpSoB9+eI5ulr
	ffBoSGx0TDTC+7O3gKObJZjwmZCFJwmPLcNr/AfGQDkBRtvidpDTw5LeOJJFm+NkFi7a
	IrKHGlqPMD9WUM9WdDNVqFdjN6rihLMrr0EMk4MDsY36kAlRsBTCV2VtBp6IVRsXQOXm
	9eyzc/q1ivfsXQUN/gaiPwMDJe8MsiAScgude0kJouJJ6XP8DmwY2ZjOqBfJCKs//2wJ
	DTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=/XOnptID7CqpVZ15tsBCATCNBNuU44qVmQAGAqNfCU8=;
	b=RWccn0JYOiprOPSyTljKKbITNKBkQLiemS3w5KkkX298tCvOYsv42CnNJVIWq/WFde
	rI886GXPNgUpEHgcU6HTV8eds/loAv5UXsyw2BtRtDFcJLspTn4deO6DxbivdjjRFHtO
	5WyuQWeGb27hM3ZYOqkM4WbXgghLLUtwBXemsIwXxeDK/GljORZ8GRDNfBQcg9N9jjbB
	/kSnGPmly1p2raXEjfpF+zViyMLKGcexhJwACs1enKGCKHVPEWGkJ/EpIC0S2dWrFZr+
	s2WNU490sXIHL5bJW8TXdXqRNA0/qXTfR3hKCLdja3v55T1XSl1wQd2HKABhKbe1Akw9
	Lpcg==
X-Gm-Message-State: AOPr4FUbzSgs8lJlboMWLOr7v5cK0fDjkBklN2WHyPn8ltIOq6CEoIrOzqvxRYeB1Ch/2rCq+igFffn6WYF5AA==
MIME-Version: 1.0
X-Received: by 10.157.15.249 with SMTP id m54mr12420478otd.160.1462629817336; 
	Sat, 07 May 2016 07:03:37 -0700 (PDT)
Received: by 10.202.73.81 with HTTP; Sat, 7 May 2016 07:03:37 -0700 (PDT)
Date: Sun, 8 May 2016 00:03:37 +1000
Message-ID: <CA+Y=x3khah0D7_h=GU1C8uhuJ9rTsF0yzRWfWQzCPR6PoNfA6w@mail.gmail.com>
Subject: [PATCH] Add a concise summary of grub-install to it's usage
	information
From: Andrew Worsley <amworsley@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1141dbceb3499b0532410ad8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::241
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
X-List-Received-Date: Sat, 07 May 2016 14:03:42 -0000

--001a1141dbceb3499b0532410ad8
Content-Type: text/plain; charset=UTF-8

Example patch grub-install - This is the sort of
change I am proposing. I am not sure if this will survive gmail mangling
but comments welcome as this is just a proposal for feed back.

Andrew

This usage information will appear in it's generated man file and make it a
lot more
informative
---
 util/grub-install.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/util/grub-install.c b/util/grub-install.c
index 6c89c2b..b7306ee 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -359,10 +359,28 @@ help_filter (int key, const char *text, void *input
__attribute__ ((unused)))
    install to.  */
 struct argp argp = {
   options, argp_parser, N_("[OPTION] [INSTALL_DEVICE]"),
-  N_("Install GRUB on your drive.")"\v"
+  N_("Install GRUB on the INSTALL_DEVICE drive."
+  " Firstly it installs all modules and the generated boot menu script
grub.cfg"
+  " into the specified boot directory on INSTALL_DEVICE. When booting grub"
+  " will read the grub.cfg script and load any modules it requests. These
modules"
+  " provide grub with extra functionalty such as graphics or the ability
to read"
+  " other filesystems on different devices. This allows grub to finally
load the"
+  " selected operating system. Secondly it will generate a core.img binary"
+  " that can read the file system of the INSTALL_DEVICE and load"
+  " files from it. This allows core.img to read and load the modules and
scripts"
+  " from /boot/grub. Then the grub-setup command is invoked to store
core.img"
+  " so that it is run by the system dependant boot process.")
+
+    "\v"
   N_("INSTALL_DEVICE must be system device filename.\n"
-     "%s copies GRUB images into %s.  On some platforms, it"
-     " may also install GRUB into the boot sector."),
+     "%s copies GRUB images into the boot directory %s.  On some
platforms, it"
+     " may also install GRUB into the boot sector. On legacy BIOS systems
this"
+     " is typically \"embedded\" in the 32K of blocks directly after the
MBR"
+     " or another dedicated partition. On EFI systems this may be a
dedicated"
+     " FAT partition or HFS+ partition for MAC based systems."
+     " "
+     " For more details run \"info grub Installation\""
+     ),
   NULL, help_filter, NULL
 };

-- 
2.1.4

--001a1141dbceb3499b0532410ad8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:&#39;cou=
rier new&#39;,monospace;font-size:small">Example patch grub-install - This =
is the sort of</div><div class=3D"gmail_default" style=3D"font-family:&#39;=
courier new&#39;,monospace;font-size:small">change I am proposing. I am not=
 sure if this will survive gmail mangling but comments welcome as this is j=
ust a proposal for feed back.</div><div class=3D"gmail_default" style=3D"fo=
nt-family:&#39;courier new&#39;,monospace;font-size:small"><br></div><div c=
lass=3D"gmail_default" style=3D"font-family:&#39;courier new&#39;,monospace=
;font-size:small">Andrew=C2=A0</div><div class=3D"gmail_default" style=3D"f=
ont-family:&#39;courier new&#39;,monospace;font-size:small"><br></div><div =
class=3D"gmail_default" style=3D""><div class=3D"gmail_default" style=3D"">=
<font face=3D"courier new, monospace">This usage information will appear in=
 it&#39;s generated man file and make it a lot more</font></div><div class=
=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">informa=
tive</font></div><div class=3D"gmail_default" style=3D""><font face=3D"cour=
ier new, monospace">---</font></div><div class=3D"gmail_default" style=3D""=
><font face=3D"courier new, monospace">=C2=A0util/grub-install.c | 24 +++++=
++++++++++++++++---</font></div><div class=3D"gmail_default" style=3D""><fo=
nt face=3D"courier new, monospace">=C2=A01 file changed, 21 insertions(+), =
3 deletions(-)</font></div><div class=3D"gmail_default" style=3D""><font fa=
ce=3D"courier new, monospace"><br></font></div><div class=3D"gmail_default"=
 style=3D""><font face=3D"courier new, monospace">diff --git a/util/grub-in=
stall.c b/util/grub-install.c</font></div><div class=3D"gmail_default" styl=
e=3D""><font face=3D"courier new, monospace">index 6c89c2b..b7306ee 100644<=
/font></div><div class=3D"gmail_default" style=3D""><font face=3D"courier n=
ew, monospace">--- a/util/grub-install.c</font></div><div class=3D"gmail_de=
fault" style=3D""><font face=3D"courier new, monospace">+++ b/util/grub-ins=
tall.c</font></div><div class=3D"gmail_default" style=3D""><font face=3D"co=
urier new, monospace">@@ -359,10 +359,28 @@ help_filter (int key, const cha=
r *text, void *input __attribute__ ((unused)))</font></div><div class=3D"gm=
ail_default" style=3D""><font face=3D"courier new, monospace">=C2=A0 =C2=A0=
 install to. =C2=A0*/</font></div><div class=3D"gmail_default" style=3D""><=
font face=3D"courier new, monospace">=C2=A0struct argp argp =3D {</font></d=
iv><div class=3D"gmail_default" style=3D""><font face=3D"courier new, monos=
pace">=C2=A0 =C2=A0options, argp_parser, N_(&quot;[OPTION] [INSTALL_DEVICE]=
&quot;),</font></div><div class=3D"gmail_default" style=3D""><font face=3D"=
courier new, monospace">- =C2=A0N_(&quot;Install GRUB on your drive.&quot;)=
&quot;\v&quot;</font></div><div class=3D"gmail_default" style=3D""><font fa=
ce=3D"courier new, monospace">+ =C2=A0N_(&quot;Install GRUB on the INSTALL_=
DEVICE drive.&quot;</font></div><div class=3D"gmail_default" style=3D""><fo=
nt face=3D"courier new, monospace">+ =C2=A0&quot; Firstly it installs all m=
odules and the generated boot menu script grub.cfg&quot;</font></div><div c=
lass=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">+ =
=C2=A0&quot; into the specified boot directory on INSTALL_DEVICE. When boot=
ing grub&quot;</font></div><div class=3D"gmail_default" style=3D""><font fa=
ce=3D"courier new, monospace">+ =C2=A0&quot; will read the grub.cfg script =
and load any modules it requests. These modules&quot;</font></div><div clas=
s=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">+ =C2=
=A0&quot; provide grub with extra functionalty such as graphics or the abil=
ity to read&quot;</font></div><div class=3D"gmail_default" style=3D""><font=
 face=3D"courier new, monospace">+ =C2=A0&quot; other filesystems on differ=
ent devices. This allows grub to finally load the&quot;</font></div><div cl=
ass=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">+ =
=C2=A0&quot; selected operating system. Secondly it will generate a core.im=
g binary&quot;</font></div><div class=3D"gmail_default" style=3D""><font fa=
ce=3D"courier new, monospace">+ =C2=A0&quot; that can read the file system =
of the INSTALL_DEVICE and load&quot;</font></div><div class=3D"gmail_defaul=
t" style=3D""><font face=3D"courier new, monospace">+ =C2=A0&quot; files fr=
om it. This allows core.img to read and load the modules and scripts&quot;<=
/font></div><div class=3D"gmail_default" style=3D""><font face=3D"courier n=
ew, monospace">+ =C2=A0&quot; from /boot/grub. Then the grub-setup command =
is invoked to store core.img&quot;</font></div><div class=3D"gmail_default"=
 style=3D""><font face=3D"courier new, monospace">+ =C2=A0&quot; so that it=
 is run by the system dependant boot process.&quot;)</font></div><div class=
=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">+</font=
></div><div class=3D"gmail_default" style=3D""><font face=3D"courier new, m=
onospace">+ =C2=A0 =C2=A0&quot;\v&quot;</font></div><div class=3D"gmail_def=
ault" style=3D""><font face=3D"courier new, monospace">=C2=A0 =C2=A0N_(&quo=
t;INSTALL_DEVICE must be system device filename.\n&quot;</font></div><div c=
lass=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">- =
=C2=A0 =C2=A0 &quot;%s copies GRUB images into %s.=C2=A0 On some platforms,=
 it&quot;</font></div><div class=3D"gmail_default" style=3D""><font face=3D=
"courier new, monospace">- =C2=A0 =C2=A0 &quot; may also install GRUB into =
the boot sector.&quot;),=C2=A0</font></div><div class=3D"gmail_default" sty=
le=3D""><font face=3D"courier new, monospace">+ =C2=A0 =C2=A0 &quot;%s copi=
es GRUB images into the boot directory %s.=C2=A0 On some platforms, it&quot=
;</font></div><div class=3D"gmail_default" style=3D""><font face=3D"courier=
 new, monospace">+ =C2=A0 =C2=A0 &quot; may also install GRUB into the boot=
 sector. On legacy BIOS systems this&quot;</font></div><div class=3D"gmail_=
default" style=3D""><font face=3D"courier new, monospace">+ =C2=A0 =C2=A0 &=
quot; is typically \&quot;embedded\&quot; in the 32K of blocks directly aft=
er the MBR&quot;</font></div><div class=3D"gmail_default" style=3D""><font =
face=3D"courier new, monospace">+ =C2=A0 =C2=A0 &quot; or another dedicated=
 partition. On EFI systems this may be a dedicated&quot;</font></div><div c=
lass=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">+ =
=C2=A0 =C2=A0 &quot; FAT partition or HFS+ partition for MAC based systems.=
&quot;</font></div><div class=3D"gmail_default" style=3D""><font face=3D"co=
urier new, monospace">+ =C2=A0 =C2=A0 &quot; &quot;</font></div><div class=
=3D"gmail_default" style=3D""><font face=3D"courier new, monospace">+ =C2=
=A0 =C2=A0 &quot; For more details run \&quot;info grub Installation\&quot;=
&quot;</font></div><div class=3D"gmail_default" style=3D""><font face=3D"co=
urier new, monospace">+ =C2=A0 =C2=A0 ),</font></div><div class=3D"gmail_de=
fault" style=3D""><font face=3D"courier new, monospace">=C2=A0 =C2=A0NULL, =
help_filter, NULL</font></div><div class=3D"gmail_default" style=3D""><font=
 face=3D"courier new, monospace">=C2=A0};</font></div><div class=3D"gmail_d=
efault" style=3D""><font face=3D"courier new, monospace">=C2=A0</font></div=
><div class=3D"gmail_default" style=3D""><font face=3D"courier new, monospa=
ce">--=C2=A0</font></div><div class=3D"gmail_default" style=3D""><font face=
=3D"courier new, monospace">2.1.4</font></div><div style=3D"font-family:&#3=
9;courier new&#39;,monospace;font-size:small"><br></div></div><div class=3D=
"gmail_extra"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-style:s=
olid;border-left-color:rgb(204,204,204);padding-left:1ex">
</blockquote></div><br></div></div>

--001a1141dbceb3499b0532410ad8--

