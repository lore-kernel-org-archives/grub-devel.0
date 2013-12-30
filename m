Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vxm06-0002t2-Q7
	for mharc-grub-devel@gnu.org; Mon, 30 Dec 2013 18:11:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39221)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vxm03-0002rR-JV
	for grub-devel@gnu.org; Mon, 30 Dec 2013 18:11:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vxlzv-000604-Bq
	for grub-devel@gnu.org; Mon, 30 Dec 2013 18:11:55 -0500
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:60996)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vxlzv-0005zz-4b
	for grub-devel@gnu.org; Mon, 30 Dec 2013 18:11:47 -0500
Received: by mail-ob0-f180.google.com with SMTP id wo20so12111526obc.39
	for <grub-devel@gnu.org>; Mon, 30 Dec 2013 15:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=PSB0tWLh/gLGFViZzoiHJi1vHp6fEjUkKuS/B/Rb9Bw=;
	b=aaww4K6WK0vw2wsbLVMS+1hEyj1XzqxGZHBSS3pQZBaXzv0cx1rh6l3fjiaDBXUjS2
	AHWEJFAxJiV2QuGQBe6muzXzZTWOEXySGc3aA9fa24++n3vZk+XvdHAGHDPNemWYVTXr
	tdDHAYE/TXzUtErstNpOc5AEJxbjgUF/NvA7NMwHCEI3crOvxdKWNcnXZ03hkNiaGb+W
	m9eEob/SbrhXaKffsBt4zkA7dqXNBJzU4l8688Y3saibHNQ+fMUNP4Nd7K8pyUiRhvCk
	YZ6TbNtXo3/ZASZNoLxgGE44wLZZk26XNxbXvlwIxx/8tMFwfVrd4W+pzkSEwUkrmiCv
	ZJBQ==
MIME-Version: 1.0
X-Received: by 10.182.40.201 with SMTP id z9mr21054960obk.45.1388445106307;
	Mon, 30 Dec 2013 15:11:46 -0800 (PST)
Received: by 10.182.161.71 with HTTP; Mon, 30 Dec 2013 15:11:46 -0800 (PST)
In-Reply-To: <1388419466-2023-1-git-send-email-andreas@heider.io>
References: <1388419466-2023-1-git-send-email-andreas@heider.io>
Date: Mon, 30 Dec 2013 18:11:46 -0500
Message-ID: <CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
Subject: Re: [PATCH] Add apple_set_os command
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c33b025a07d804eec89127
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Mon, 30 Dec 2013 23:11:57 -0000

--001a11c33b025a07d804eec89127
Content-Type: text/plain; charset=ISO-8859-1

On Monday, December 30, 2013, Andreas Heider wrote:

> The EFI on current macbooks configures hardware differently depending
> on wether it is booting Mac OS X or a different os, for example
> disabling the internal GPU completely on some models.
>
> Mac OS X identifies itself using a custom EFI protocol.
>
> This adds a command that fakes the os identification, making all
> hardware accessible.


Just a question: I do a lot of booting Linux on MacBooks, and I frequently
suffer from this issue. How do we know that this code actually works? I'm
not criticizing your code or anything, but how can you verify that
identifying as Apple fixes these issues, or even that this patch works
correctly. I'm only asking because I'm very interested in this if it works.


> ---
>  grub-core/Makefile.core.def         |  6 +++
>  grub-core/commands/efi/applesetos.c | 82
> +++++++++++++++++++++++++++++++++++++
>  2 files changed, 88 insertions(+)
>  create mode 100644 grub-core/commands/efi/applesetos.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 42443bc..dc9c4de 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -742,6 +742,12 @@ module = {
>  };
>
>  module = {
> +  name = applesetos;
> +  common = commands/efi/applesetos.c;
> +  enable = efi;
> +};
> +
> +module = {
>    name = blocklist;
>    common = commands/blocklist.c;
>  };
> diff --git a/grub-core/commands/efi/applesetos.c
> b/grub-core/commands/efi/applesetos.c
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
> + *  it under the terms of the GNU General Public License as published by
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
> +typedef struct grub_efi_apple_set_os_interface
> grub_efi_apple_set_os_interface_t;


Out of curiosity: how did you find these?


> +
> +static const grub_efi_char8_t apple_os_version[] = "Mac OS X 10.9";
> +static const grub_efi_char8_t apple_os_vendor[]  = "Apple Inc.";


Why are you making OS X 10.9 the default? Not every Mac can run 10.9.
Ideally it would be very cool if you could figure out which version the
user is running and identify as that.

Secondly, you should include fallbacks in case this is run on a machine
that isn't a Mac, as then that GUID and protocol won't be defined. It
should exit gracefully, perhaps with an error message.


> +
> +static grub_err_t
> +grub_cmd_apple_set_os (grub_command_t cmd __attribute__ ((unused)),
> +                       int argc __attribute__ ((unused)),
> +                       char **args __attribute__ ((unused)))
> +{
> +  grub_efi_guid_t apple_set_os_guid = GRUB_EFI_APPLE_SET_OS_PROTOCOL_GUID;
> +  grub_efi_apple_set_os_interface_t *set_os;
> +  set_os = grub_efi_locate_protocol (&apple_set_os_guid, 0);
> +  if (!set_os) {
> +    return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> +                       "Could not locate the apple set os protocol.");
> +  }
> +
> +  if (set_os->version != 0)
> +    {
> +      efi_call_1 (set_os->set_os_version, apple_os_version);
> +      grub_printf("Set os version to %s\n", apple_os_version);
> +    }
> +
> +  if (set_os->version == 2)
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
> +  cmd = grub_register_command ("apple_set_os", grub_cmd_apple_set_os,
> NULL,
> +                               "Register as Apple Inc. Mac OS X 10.9.");
> +}
> +
> +GRUB_MOD_FINI(applesetos)
> +{
> +  grub_unregister_command (cmd);
> +}
> --
> 1.8.5.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c33b025a07d804eec89127
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Monday, December 30, 2013, Andreas Heider  wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">The EFI on current macbooks configures hardware differently d=
epending<br>

on wether it is booting Mac OS X or a different os, for example<br>
disabling the internal GPU completely on some models.<br>
<br>
Mac OS X identifies itself using a custom EFI protocol.<br>
<br>
This adds a command that fakes the os identification, making all<br>
hardware accessible.</blockquote><div><br></div><div>Just a question: I do =
a lot of booting Linux on MacBooks, and I frequently suffer from this issue=
. How do we know that this code actually works? I&#39;m not criticizing you=
r code or anything, but how can you verify that identifying as Apple fixes =
these issues, or even that this patch works correctly. I&#39;m only asking =
because I&#39;m very interested in this if it works.</div>
<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
---<br>
=A0grub-core/Makefile.core.def =A0 =A0 =A0 =A0 | =A06 +++<br>
=A0grub-core/commands/efi/applesetos.c | 82 +++++++++++++++++++++++++++++++=
++++++<br>
=A02 files changed, 88 insertions(+)<br>
=A0create mode 100644 grub-core/commands/efi/applesetos.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 42443bc..dc9c4de 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -742,6 +742,12 @@ module =3D {<br>
=A0};<br>
<br>
=A0module =3D {<br>
+ =A0name =3D applesetos;<br>
+ =A0common =3D commands/efi/applesetos.c;<br>
+ =A0enable =3D efi;<br>
+};<br>
+<br>
+module =3D {<br>
=A0 =A0name =3D blocklist;<br>
=A0 =A0common =3D commands/blocklist.c;<br>
=A0};<br>
diff --git a/grub-core/commands/efi/applesetos.c b/grub-core/commands/efi/a=
pplesetos.c<br>
new file mode 100644<br>
index 0000000..9464307<br>
--- /dev/null<br>
+++ b/grub-core/commands/efi/applesetos.c<br>
@@ -0,0 +1,82 @@<br>
+/* applesetos.c - Pretend to be Mac OS X. */<br>
+/*<br>
+ * =A0GRUB =A0-- =A0GRand Unified Bootloader<br>
+ * =A0Copyright (C) 2013 =A0Free Software Foundation, Inc.<br>
+ *<br>
+ * =A0GRUB is free software: you can redistribute it and/or modify<br>
+ * =A0it under the terms of the GNU General Public License as published by=
<br>
+ * =A0the Free Software Foundation, either version 3 of the License, or<br=
>
+ * =A0(at your option) any later version.<br>
+ *<br>
+ * =A0GRUB is distributed in the hope that it will be useful,<br>
+ * =A0but WITHOUT ANY WARRANTY; without even the implied warranty of<br>
+ * =A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. =A0See the<br>
+ * =A0GNU General Public License for more details.<br>
+ *<br>
+ * =A0You should have received a copy of the GNU General Public License<br=
>
+ * =A0along with GRUB. =A0If not, see &lt;<a href=3D"http://www.gnu.org/li=
censes/" target=3D"_blank">http://www.gnu.org/licenses/</a>&gt;.<br>
+ */<br>
+#include &lt;grub/efi/api.h&gt;<br>
+#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+/* For NULL. =A0*/<br>
+#include &lt;grub/mm.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+#define GRUB_EFI_APPLE_SET_OS_PROTOCOL_GUID =A0\<br>
+ =A0{ 0xc5c5da95, 0x7d5c, 0x45e6, \<br>
+ =A0 =A0{ 0xb2, 0xf1, 0x3f, 0xd5, 0x2b, 0xb1, 0x00, 0x77 } \<br>
+ =A0}<br>
+<br>
+struct grub_efi_apple_set_os_interface<br>
+{<br>
+ =A0grub_efi_uint64_t version;<br>
+ =A0void (*set_os_version) (const grub_efi_char8_t *os_version);<br>
+ =A0void (*set_os_vendor) (const grub_efi_char8_t *os_vendor);<br>
+};<br>
+typedef struct grub_efi_apple_set_os_interface grub_efi_apple_set_os_inter=
face_t;</blockquote><div><br></div><div>Out of curiosity: how did you find =
these?</div><div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

+<br>
+static const grub_efi_char8_t apple_os_version[] =3D &quot;Mac OS X 10.9&q=
uot;;<br>
+static const grub_efi_char8_t apple_os_vendor[] =A0=3D &quot;Apple Inc.&qu=
ot;;</blockquote><div><br></div><div>Why are you making OS X 10.9 the defau=
lt? Not every Mac can run 10.9. Ideally it would be very cool if you could =
figure out which version the user is running and identify as that.</div>
<div><br></div><div>Secondly, you should include fallbacks in case this is =
run on a machine that isn&#39;t a Mac, as then that GUID and protocol won&#=
39;t be defined. It should exit gracefully, perhaps with an error message.<=
/div>
<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
+<br>
+static grub_err_t<br>
+grub_cmd_apple_set_os (grub_command_t cmd __attribute__ ((unused)),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int argc __attribute__ ((unus=
ed)),<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 char **args __attribute__ ((u=
nused)))<br>
+{<br>
+ =A0grub_efi_guid_t apple_set_os_guid =3D GRUB_EFI_APPLE_SET_OS_PROTOCOL_G=
UID;<br>
+ =A0grub_efi_apple_set_os_interface_t *set_os;<br>
+ =A0set_os =3D grub_efi_locate_protocol (&amp;apple_set_os_guid, 0);<br>
+ =A0if (!set_os) {<br>
+ =A0 =A0return grub_error (GRUB_ERR_FILE_NOT_FOUND,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &quot;Could not locate the ap=
ple set os protocol.&quot;);<br>
+ =A0}<br>
+<br>
+ =A0if (set_os-&gt;version !=3D 0)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0efi_call_1 (set_os-&gt;set_os_version, apple_os_version);<br>
+ =A0 =A0 =A0grub_printf(&quot;Set os version to %s\n&quot;, apple_os_versi=
on);<br>
+ =A0 =A0}<br>
+<br>
+ =A0if (set_os-&gt;version =3D=3D 2)<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0efi_call_1 (set_os-&gt;set_os_vendor, apple_os_vendor);<br>
+ =A0 =A0 =A0grub_printf(&quot;Set os vendor to %s\n&quot;, apple_os_vendor=
);<br>
+ =A0 =A0}<br>
+<br>
+ =A0return 0;<br>
+}<br>
+<br>
+static grub_command_t cmd;<br>
+<br>
+GRUB_MOD_INIT(applesetos)<br>
+{<br>
+ =A0cmd =3D grub_register_command (&quot;apple_set_os&quot;, grub_cmd_appl=
e_set_os, NULL,<br>
+ =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 &quot;Registe=
r as Apple Inc. Mac OS X 10.9.&quot;);<br>
+}<br>
+<br>
+GRUB_MOD_FINI(applesetos)<br>
+{<br>
+ =A0grub_unregister_command (cmd);<br>
+}<br>
--<br>
1.8.5.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote>

--001a11c33b025a07d804eec89127--

