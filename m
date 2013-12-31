Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vxrk6-00066h-HH
	for mharc-grub-devel@gnu.org; Tue, 31 Dec 2013 00:19:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50483)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andreas@heider.io>) id 1Vxrjx-0005xn-Up
	for grub-devel@gnu.org; Tue, 31 Dec 2013 00:19:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andreas@heider.io>) id 1Vxrjs-0007fq-01
	for grub-devel@gnu.org; Tue, 31 Dec 2013 00:19:41 -0500
Received: from ks35366.kimsufi.com ([213.251.186.122]:59213 helo=meetr.de)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andreas@heider.io>) id 1Vxrjr-0007fV-Jr
	for grub-devel@gnu.org; Tue, 31 Dec 2013 00:19:35 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by meetr.de (Postfix) with ESMTP id 804FD4E05DD
	for <grub-devel@gnu.org>; Tue, 31 Dec 2013 06:19:34 +0100 (CET)
Received: from meetr.de ([127.0.0.1])
	by localhost (ks35366.kimsufi.com [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id LsZxzU+74F49 for <grub-devel@gnu.org>;
	Tue, 31 Dec 2013 06:19:29 +0100 (CET)
Received: from [192.168.0.11] (p4FECB82B.dip0.t-ipconnect.de [79.236.184.43])
	(Authenticated sender: andreas@meetr.de)
	by meetr.de (Postfix) with ESMTPSA id 5DDCA4E01D1
	for <grub-devel@gnu.org>; Tue, 31 Dec 2013 06:19:28 +0100 (CET)
From: Andreas Heider <andreas@heider.io>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_995860DB-338F-403A-8825-020E87A786FA"
Message-Id: <9E759670-3BD7-402E-AEB3-53BEB72476EB@heider.io>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: [PATCH] Add apple_set_os command
Date: Tue, 31 Dec 2013 06:19:28 +0100
References: <1388419466-2023-1-git-send-email-andreas@heider.io>
	<CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 213.251.186.122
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
X-List-Received-Date: Tue, 31 Dec 2013 05:19:48 -0000


--Apple-Mail=_995860DB-338F-403A-8825-020E87A786FA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252


Am 31.12.2013 um 00:11 schrieb SevenBits <sevenbitstech@gmail.com>:

> On Monday, December 30, 2013, Andreas Heider wrote:
> The EFI on current macbooks configures hardware differently depending
> on wether it is booting Mac OS X or a different os, for example
> disabling the internal GPU completely on some models.
>=20
> Mac OS X identifies itself using a custom EFI protocol.
>=20
> This adds a command that fakes the os identification, making all
> hardware accessible.
>=20
> Just a question: I do a lot of booting Linux on MacBooks, and I =
frequently suffer from this issue. How do we know that this code =
actually works? I'm not criticizing your code or anything, but how can =
you verify that identifying as Apple fixes these issues, or even that =
this patch works correctly. I'm only asking because I'm very interested =
in this if it works.

This depends, it just notifies all interested EFI drivers that they=92re =
booting Mac OS X, so there=92s no general answer. On my laptop this =
stops the integrated gnu from being disabled, so you could see it in =
lspci. But I guess you should see some difference in dmesg before and =
after.

There might be side effects of other things breaking in osx-mode due to =
the different configuration, so I implemented this as a optional command =
and not the default.=20

Also, this is just one of the ways Apple detects osx vs other operating =
systems, for example this does not help with acpi_osi=3DDarwin.

If you want to test it I=92m interested if apple_set_os changes anything =
noteworthy on older models. They only started to support bootcamp via =
EFI this year, so I suspect that the hardware disabling took place in =
the BIOS/CSM before.

> =20
> ---
>  grub-core/Makefile.core.def         |  6 +++
>  grub-core/commands/efi/applesetos.c | 82 =
+++++++++++++++++++++++++++++++++++++
>  2 files changed, 88 insertions(+)
>  create mode 100644 grub-core/commands/efi/applesetos.c
>=20
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 42443bc..dc9c4de 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -742,6 +742,12 @@ module =3D {
>  };
>=20
>  module =3D {
> +  name =3D applesetos;
> +  common =3D commands/efi/applesetos.c;
> +  enable =3D efi;
> +};
> +
> +module =3D {
>    name =3D blocklist;
>    common =3D commands/blocklist.c;
>  };
> diff --git a/grub-core/commands/efi/applesetos.c =
b/grub-core/commands/efi/applesetos.c
> new file mode 100644
> index 0000000..9464307
> --- /dev/null
> +++ b/grub-core/commands/efi/applesetos.c
> @@ -0,0 +1,82 @@
> +/* applesetos.c - Pretend to be Mac OS X. */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2013  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published =
by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +#include <grub/efi/api.h>
> +#include <grub/efi/efi.h>
> +#include <grub/command.h>
> +/* For NULL.  */
> +#include <grub/mm.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +#define GRUB_EFI_APPLE_SET_OS_PROTOCOL_GUID  \
> +  { 0xc5c5da95, 0x7d5c, 0x45e6, \
> +    { 0xb2, 0xf1, 0x3f, 0xd5, 0x2b, 0xb1, 0x00, 0x77 } \
> +  }
> +
> +struct grub_efi_apple_set_os_interface
> +{
> +  grub_efi_uint64_t version;
> +  void (*set_os_version) (const grub_efi_char8_t *os_version);
> +  void (*set_os_vendor) (const grub_efi_char8_t *os_vendor);
> +};
> +typedef struct grub_efi_apple_set_os_interface =
grub_efi_apple_set_os_interface_t;
>=20
> Out of curiosity: how did you find these?
> =20
> +
> +static const grub_efi_char8_t apple_os_version[] =3D "Mac OS X 10.9";
> +static const grub_efi_char8_t apple_os_vendor[]  =3D "Apple Inc.";
>=20
> Why are you making OS X 10.9 the default? Not every Mac can run 10.9. =
Ideally it would be very cool if you could figure out which version the =
user is running and identify as that.

AFAIK the os_version is never even read by the Apple EFI, so I just kept =
it as simple as possible. We could also just put GRUB as the version.
>=20
> Secondly, you should include fallbacks in case this is run on a =
machine that isn't a Mac, as then that GUID and protocol won't be =
defined. It should exit gracefully, perhaps with an error message.

It should fail with "Could not locate the apple set os protocol.=93.

> =20
> +
> +static grub_err_t
> +grub_cmd_apple_set_os (grub_command_t cmd __attribute__ ((unused)),
> +                       int argc __attribute__ ((unused)),
> +                       char **args __attribute__ ((unused)))
> +{
> +  grub_efi_guid_t apple_set_os_guid =3D =
GRUB_EFI_APPLE_SET_OS_PROTOCOL_GUID;
> +  grub_efi_apple_set_os_interface_t *set_os;
> +  set_os =3D grub_efi_locate_protocol (&apple_set_os_guid, 0);
> +  if (!set_os) {
> +    return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> +                       "Could not locate the apple set os =
protocol.");
> +  }
> +
> +  if (set_os->version !=3D 0)
> +    {
> +      efi_call_1 (set_os->set_os_version, apple_os_version);
> +      grub_printf("Set os version to %s\n", apple_os_version);
> +    }
> +
> +  if (set_os->version =3D=3D 2)
> +    {
> +      efi_call_1 (set_os->set_os_vendor, apple_os_vendor);
> +      grub_printf("Set os vendor to %s\n", apple_os_vendor);
> +    }
> +
> +  return 0;
> +}
> +
> +static grub_command_t cmd;
> +
> +GRUB_MOD_INIT(applesetos)
> +{
> +  cmd =3D grub_register_command ("apple_set_os", =
grub_cmd_apple_set_os, NULL,
> +                               "Register as Apple Inc. Mac OS X =
10.9.");
> +}
> +
> +GRUB_MOD_FINI(applesetos)
> +{
> +  grub_unregister_command (cmd);
> +}
> --
> 1.8.5.2
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--Apple-Mail=_995860DB-338F-403A-8825-020E87A786FA
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=windows-1252

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html =
charset=3Dwindows-1252"></head><body style=3D"word-wrap: break-word; =
-webkit-nbsp-mode: space; -webkit-line-break: =
after-white-space;"><br><div><div>Am 31.12.2013 um 00:11 schrieb =
SevenBits &lt;<a =
href=3D"mailto:sevenbitstech@gmail.com">sevenbitstech@gmail.com</a>&gt;:</=
div><br class=3D"Apple-interchange-newline"><blockquote type=3D"cite"><div=
 style=3D"font-family: Helvetica; font-size: 12px; font-style: normal; =
font-variant: normal; font-weight: normal; letter-spacing: normal; =
line-height: normal; orphans: auto; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: auto; word-spacing: =
0px; -webkit-text-stroke-width: 0px;">On Monday, December 30, 2013, =
Andreas Heider wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"margin: 0px 0px 0px 0.8ex; border-left-width: 1px; =
border-left-color: rgb(204, 204, 204); border-left-style: solid; =
padding-left: 1ex;">The EFI on current macbooks configures hardware =
differently depending<br>on wether it is booting Mac OS X or a different =
os, for example<br>disabling the internal GPU completely on some =
models.<br><br>Mac OS X identifies itself using a custom EFI =
protocol.<br><br>This adds a command that fakes the os identification, =
making all<br>hardware accessible.</blockquote><div><br></div><div>Just =
a question: I do a lot of booting Linux on MacBooks, and I frequently =
suffer from this issue. How do we know that this code actually works? =
I'm not criticizing your code or anything, but how can you verify that =
identifying as Apple fixes these issues, or even that this patch works =
correctly. I'm only asking because I'm very interested in this if it =
works.</div></div></blockquote><div><br></div><div>This depends, it just =
notifies all interested EFI drivers that they=92re booting Mac OS X, so =
there=92s no general answer. On my laptop this stops the integrated gnu =
from being disabled, so you could see it in lspci. But I guess you =
should see some difference in dmesg before and =
after.</div><div><br></div><div>There might be side effects of other =
things breaking in osx-mode due to the different configuration, so I =
implemented this as a optional command and not the =
default.&nbsp;</div><div><br></div><div>Also, this is just one of the =
ways Apple detects osx vs other operating systems, for example this does =
not help with acpi_osi=3DDarwin.</div><div><br></div><div>If you want to =
test it I=92m interested if apple_set_os changes anything noteworthy on =
older models. They only started to support bootcamp via EFI this year, =
so I suspect that the hardware disabling took place in the BIOS/CSM =
before.</div><br><blockquote type=3D"cite"><div style=3D"font-family: =
Helvetica; font-size: 12px; font-style: normal; font-variant: normal; =
font-weight: normal; letter-spacing: normal; line-height: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px;"><div>&nbsp;</div><blockquote =
class=3D"gmail_quote" style=3D"margin: 0px 0px 0px 0.8ex; =
border-left-width: 1px; border-left-color: rgb(204, 204, 204); =
border-left-style: solid; padding-left: =
1ex;">---<br>&nbsp;grub-core/Makefile.core.def &nbsp; &nbsp; &nbsp; =
&nbsp; | &nbsp;6 +++<br>&nbsp;grub-core/commands/efi/applesetos.c | 82 =
+++++++++++++++++++++++++++++++++++++<br>&nbsp;2 files changed, 88 =
insertions(+)<br>&nbsp;create mode 100644 =
grub-core/commands/efi/applesetos.c<br><br>diff --git =
a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>index =
42443bc..dc9c4de 100644<br>--- a/grub-core/Makefile.core.def<br>+++ =
b/grub-core/Makefile.core.def<br>@@ -742,6 +742,12 @@ module =3D =
{<br>&nbsp;};<br><br>&nbsp;module =3D {<br>+ &nbsp;name =3D =
applesetos;<br>+ &nbsp;common =3D commands/efi/applesetos.c;<br>+ =
&nbsp;enable =3D efi;<br>+};<br>+<br>+module =3D {<br>&nbsp; &nbsp;name =
=3D blocklist;<br>&nbsp; &nbsp;common =3D =
commands/blocklist.c;<br>&nbsp;};<br>diff --git =
a/grub-core/commands/efi/applesetos.c =
b/grub-core/commands/efi/applesetos.c<br>new file mode 100644<br>index =
0000000..9464307<br>--- /dev/null<br>+++ =
b/grub-core/commands/efi/applesetos.c<br>@@ -0,0 +1,82 @@<br>+/* =
applesetos.c - Pretend to be Mac OS X. */<br>+/*<br>+ * &nbsp;GRUB =
&nbsp;-- &nbsp;GRand Unified Bootloader<br>+ * &nbsp;Copyright (C) 2013 =
&nbsp;Free Software Foundation, Inc.<br>+ *<br>+ * &nbsp;GRUB is free =
software: you can redistribute it and/or modify<br>+ * &nbsp;it under =
the terms of the GNU General Public License as published by<br>+ * =
&nbsp;the Free Software Foundation, either version 3 of the License, =
or<br>+ * &nbsp;(at your option) any later version.<br>+ *<br>+ * =
&nbsp;GRUB is distributed in the hope that it will be useful,<br>+ * =
&nbsp;but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>+ * &nbsp;MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. =
&nbsp;See the<br>+ * &nbsp;GNU General Public License for more =
details.<br>+ *<br>+ * &nbsp;You should have received a copy of the GNU =
General Public License<br>+ * &nbsp;along with GRUB. &nbsp;If not, see =
&lt;<a href=3D"http://www.gnu.org/licenses/" =
target=3D"_blank">http://www.gnu.org/licenses/</a>&gt;.<br>+ =
*/<br>+#include &lt;grub/efi/api.h&gt;<br>+#include =
&lt;grub/efi/efi.h&gt;<br>+#include &lt;grub/command.h&gt;<br>+/* For =
NULL. &nbsp;*/<br>+#include &lt;grub/mm.h&gt;<br>+<br>+GRUB_MOD_LICENSE =
("GPLv3+");<br>+<br>+#define GRUB_EFI_APPLE_SET_OS_PROTOCOL_GUID =
&nbsp;\<br>+ &nbsp;{ 0xc5c5da95, 0x7d5c, 0x45e6, \<br>+ &nbsp; &nbsp;{ =
0xb2, 0xf1, 0x3f, 0xd5, 0x2b, 0xb1, 0x00, 0x77 } \<br>+ =
&nbsp;}<br>+<br>+struct grub_efi_apple_set_os_interface<br>+{<br>+ =
&nbsp;grub_efi_uint64_t version;<br>+ &nbsp;void (*set_os_version) =
(const grub_efi_char8_t *os_version);<br>+ &nbsp;void (*set_os_vendor) =
(const grub_efi_char8_t *os_vendor);<br>+};<br>+typedef struct =
grub_efi_apple_set_os_interface =
grub_efi_apple_set_os_interface_t;</blockquote><div><br></div><div>Out =
of curiosity: how did you find these?</div><div>&nbsp;</div><blockquote =
class=3D"gmail_quote" style=3D"margin: 0px 0px 0px 0.8ex; =
border-left-width: 1px; border-left-color: rgb(204, 204, 204); =
border-left-style: solid; padding-left: 1ex;">+<br>+static const =
grub_efi_char8_t apple_os_version[] =3D "Mac OS X 10.9";<br>+static =
const grub_efi_char8_t apple_os_vendor[] &nbsp;=3D "Apple =
Inc.";</blockquote><div><br></div><div>Why are you making OS X 10.9 the =
default? Not every Mac can run 10.9. Ideally it would be very cool if =
you could figure out which version the user is running and identify as =
that.</div></div></blockquote><div><br></div>AFAIK the os_version is =
never even read by the Apple EFI, so I just kept it as simple as =
possible. We could also just put GRUB as the =
version.</div><div><blockquote type=3D"cite"><div style=3D"font-family: =
Helvetica; font-size: 12px; font-style: normal; font-variant: normal; =
font-weight: normal; letter-spacing: normal; line-height: normal; =
orphans: auto; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: auto; word-spacing: 0px; =
-webkit-text-stroke-width: 0px;"><div><br></div><div>Secondly, you =
should include fallbacks in case this is run on a machine that isn't a =
Mac, as then that GUID and protocol won't be defined. It should exit =
gracefully, perhaps with an error =
message.</div></div></blockquote><div><br></div>It should fail with =
"Could not locate the apple set os protocol.=93.</div><div><br><blockquote=
 type=3D"cite"><div style=3D"font-family: Helvetica; font-size: 12px; =
font-style: normal; font-variant: normal; font-weight: normal; =
letter-spacing: normal; line-height: normal; orphans: auto; text-align: =
start; text-indent: 0px; text-transform: none; white-space: normal; =
widows: auto; word-spacing: 0px; -webkit-text-stroke-width: =
0px;"><div>&nbsp;</div><blockquote class=3D"gmail_quote" style=3D"margin: =
0px 0px 0px 0.8ex; border-left-width: 1px; border-left-color: rgb(204, =
204, 204); border-left-style: solid; padding-left: 1ex; position: =
static; z-index: auto;">+<br>+static =
grub_err_t<br>+grub_cmd_apple_set_os (grub_command_t cmd __attribute__ =
((unused)),<br>+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; int argc __attribute__ ((unused)),<br>+ &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
char **args __attribute__ ((unused)))<br>+{<br>+ &nbsp;grub_efi_guid_t =
apple_set_os_guid =3D GRUB_EFI_APPLE_SET_OS_PROTOCOL_GUID;<br>+ =
&nbsp;grub_efi_apple_set_os_interface_t *set_os;<br>+ &nbsp;set_os =3D =
grub_efi_locate_protocol (&amp;apple_set_os_guid, 0);<br>+ &nbsp;if =
(!set_os) {<br>+ &nbsp; &nbsp;return grub_error =
(GRUB_ERR_FILE_NOT_FOUND,<br>+ &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "Could not locate the apple set os =
protocol.");<br>+ &nbsp;}<br>+<br>+ &nbsp;if (set_os-&gt;version !=3D =
0)<br>+ &nbsp; &nbsp;{<br>+ &nbsp; &nbsp; &nbsp;efi_call_1 =
(set_os-&gt;set_os_version, apple_os_version);<br>+ &nbsp; &nbsp; =
&nbsp;grub_printf("Set os version to %s\n", apple_os_version);<br>+ =
&nbsp; &nbsp;}<br>+<br>+ &nbsp;if (set_os-&gt;version =3D=3D 2)<br>+ =
&nbsp; &nbsp;{<br>+ &nbsp; &nbsp; &nbsp;efi_call_1 =
(set_os-&gt;set_os_vendor, apple_os_vendor);<br>+ &nbsp; &nbsp; =
&nbsp;grub_printf("Set os vendor to %s\n", apple_os_vendor);<br>+ &nbsp; =
&nbsp;}<br>+<br>+ &nbsp;return 0;<br>+}<br>+<br>+static grub_command_t =
cmd;<br>+<br>+GRUB_MOD_INIT(applesetos)<br>+{<br>+ &nbsp;cmd =3D =
grub_register_command ("apple_set_os", grub_cmd_apple_set_os, NULL,<br>+ =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "Register as Apple Inc. Mac OS X =
10.9.");<br>+}<br>+<br>+GRUB_MOD_FINI(applesetos)<br>+{<br>+ =
&nbsp;grub_unregister_command =
(cmd);<br>+}<br>--<br>1.8.5.2<br><br><br>_________________________________=
______________<br>Grub-devel mailing =
list<br><a>Grub-devel@gnu.org</a><br><a =
href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" =
target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br=
></blockquote>_______________________________________________<br>Grub-deve=
l mailing list<br><a =
href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a =
href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.g=
nu.org/mailman/listinfo/grub-devel</a></div></blockquote></div><br></body>=
</html>=

--Apple-Mail=_995860DB-338F-403A-8825-020E87A786FA--

