Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVpAx-00060p-7L
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 19:41:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53180)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1cVpAt-0005xk-02
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:41:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1cVpAq-0003Do-NC
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:41:27 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:33137)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sevenbitstech@gmail.com>)
	id 1cVpAq-0003C6-FH
	for grub-devel@gnu.org; Mon, 23 Jan 2017 19:41:24 -0500
Received: by mail-ot0-x244.google.com with SMTP id f9so17614884otd.0
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 16:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=v9q9pdHknj/3EvX0MKQXwXbkMKxwig3Re19n8XiWtI8=;
	b=B52ioA9ON9t5v2hUsicAKHqj83ju+88ReawB+rnD4RvsCt/hC5kCg/aVf6VIyGbPDY
	KXtE2JmxmP/ggt6gDeP+TlQWxHxeoMhT4b/GezNgzQWAuqnLDQxC3MYJq/jH+f2lLYzE
	WllD1Hzzk23HOg7i6srnMqz+z7BvhltntTf0WQUp6c1MMYn6pi9BMv3YcyxR4t3upi0F
	TQG1rgW32sGo3RGNDIle7hdJZgDgcZhM96WX3kBMRE9pdIk7mquOITH6tyg2gGO38mk1
	4ugVJNqwduI4QYDbA4al/wVdF2DockJcuIHYqsbqsp4CkMviHD21lrPMSJrjTIVokPyb
	xhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=v9q9pdHknj/3EvX0MKQXwXbkMKxwig3Re19n8XiWtI8=;
	b=EElGFI39D7sJFDSMkZHjbZrpI6vnSPMn3fhop7c5L03mxbvtqAydEKWHDFrohLXY/K
	dvFTu1XkSVL4uqG/0t0N2OY/cqJPnaQ/G/6Lsnx9MBcMEJ1mez7N4j4TLE+/TD1VoQbn
	fm0ViWdGxUeruUwrzjUdAarSdGMHPGLnvQ/+rK7Lu6mKUJlgAyA/SJrNlRyo/dxLxkeN
	2M9vD+EDFLXDi8oHU3/19ZNgdMn/P+hFJmXiWz30+tnhQgGJ6v0uZJKNaHCa+bflOHAx
	8U7mneKHCvIoa9KWyQRRzQer9DRU+2NgfB3kM7XQsEHGPh1bLObDv0+j9j9sg04st3jd
	Zk3g==
X-Gm-Message-State: AIkVDXIjFgQPbAJDQIOWbx9e6dbrvgsoD69MUons1Gy/0YRKdL7IqGNxomqi7+K6E2RwnveUcj0QdSG/nzeOrg==
X-Received: by 10.157.16.88 with SMTP id o24mr16770748oto.24.1485218482211;
	Mon, 23 Jan 2017 16:41:22 -0800 (PST)
MIME-Version: 1.0
References: <20170124002506.24070-1-mjg59@coreos.com>
In-Reply-To: <20170124002506.24070-1-mjg59@coreos.com>
From: SevenBits <sevenbitstech@gmail.com>
Date: Tue, 24 Jan 2017 00:41:11 +0000
Message-ID: <CAKCeAn8ydXM9N+pRP21D0NT=6O215Nqij3MaoVSb6zP4muuyXw@mail.gmail.com>
Subject: Re: [PATCH] Add efi getenv command
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Matthew Garrett <mjg59@coreos.com>
Content-Type: multipart/alternative; boundary=001a1141c5380bce570546cc6009
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c0f::244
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
X-List-Received-Date: Tue, 24 Jan 2017 00:41:29 -0000

--001a1141c5380bce570546cc6009
Content-Type: text/plain; charset=UTF-8

As someone who wrote a similar patch several years ago for a personal
project and submitted it to the list, what's the advantage of this patch
over the previous ones that have been submitted (other than, I believe, the
ability to set the GUID)?

On Mon, Jan 23, 2017 at 7:25 PM Matthew Garrett <mjg59@coreos.com> wrote:

> Add a command to obtain the contents of EFI firmware variables.
>
> ---
>
>  docs/grub.texi                  |   7 ++
>
>  grub-core/Makefile.core.def     |   7 ++
>
>  grub-core/commands/efi/getenv.c | 153
> ++++++++++++++++++++++++++++++++++++++++
>
>  3 files changed, 167 insertions(+)
>
>  create mode 100644 grub-core/commands/efi/getenv.c
>
>
>
> diff --git a/docs/grub.texi b/docs/grub.texi
>
> index b9ddb9b..4469638 100644
>
> --- a/docs/grub.texi
>
> +++ b/docs/grub.texi
>
> @@ -3818,6 +3818,7 @@ you forget a command, you can run the command
> @command{help}
>
>  * eval::                        Evaluate agruments as GRUB commands
>
>  * export::                      Export an environment variable
>
>  * false::                       Do nothing, unsuccessfully
>
> +* getenv::                      Retrieve an EFI firmware variable
>
>  * gettext::                     Translate a string
>
>  * gptsync::                     Fill an MBR based on GPT entries
>
>  * halt::                        Shut down your computer
>
> @@ -4258,6 +4259,12 @@ Do nothing, unsuccessfully.  This is mainly useful
> in control constructs
>
>  such as @code{if} and @code{while} (@pxref{Shell-like scripting}).
>
>  @end deffn
>
>
>
> +@node getenv
>
> +@subsection getenv
>
> +
>
> +@deffn Command getenv [@option{-e}] [@option{-g}] envvar
>
> +Retrieves an EFI variable with the name provided by @option{-e} and the
> GUID
>
> +provied by @option{-g} and stores it in environment variable @var{envvar}
>
>
>
>  @node gettext
>
>  @subsection gettext
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
>
> index 2dfa22a..db77a7f 100644
>
> --- a/grub-core/Makefile.core.def
>
> +++ b/grub-core/Makefile.core.def
>
> @@ -817,6 +817,13 @@ module = {
>
>  };
>
>
>
>  module = {
>
> +  name = getenv;
>
> +  common = commands/efi/getenv.c;
>
> +  enable = i386_efi;
>
> +  enable = x86_64_efi;
>
> +};
>
> +
>
> +module = {
>
>    name = gptsync;
>
>    common = commands/gptsync.c;
>
>  };
>
> diff --git a/grub-core/commands/efi/getenv.c
> b/grub-core/commands/efi/getenv.c
>
> new file mode 100644
>
> index 0000000..5a829f5
>
> --- /dev/null
>
> +++ b/grub-core/commands/efi/getenv.c
>
> @@ -0,0 +1,153 @@
>
> +/* getenv.c - retrieve EFI variables.  */
>
> +/*
>
> + *  GRUB  --  GRand Unified Bootloader
>
> + *  Copyright (C) 2009  Free Software Foundation, Inc.
>
> + *  Copyright (C) 2014  CoreOS, Inc.
>
> + *
>
> + *  GRUB is free software: you can redistribute it and/or modify
>
> + *  it under the terms of the GNU General Public License as published by
>
> + *  the Free Software Foundation, either version 3 of the License, or
>
> + *  (at your option) any later version.
>
> + *
>
> + *  GRUB is distributed in the hope that it will be useful,
>
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>
> + *  GNU General Public License for more details.
>
> + *
>
> + *  You should have received a copy of the GNU General Public License
>
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>
> + */
>
> +
>
> +#include <grub/efi/efi.h>
>
> +#include <grub/dl.h>
>
> +#include <grub/env.h>
>
> +#include <grub/err.h>
>
> +#include <grub/extcmd.h>
>
> +#include <grub/i18n.h>
>
> +#include <grub/misc.h>
>
> +#include <grub/mm.h>
>
> +
>
> +GRUB_MOD_LICENSE ("GPLv3+");
>
> +
>
> +static const struct grub_arg_option options_getenv[] = {
>
> +  {"var-name", 'e', 0,
>
> +   N_("Environment variable to query"),
>
> +   N_("VARNAME"), ARG_TYPE_STRING},
>
> +  {"var-guid", 'g', 0,
>
> +   N_("GUID of environment variable to query"),
>
> +   N_("GUID"), ARG_TYPE_STRING},
>
> +  {"binary", 'b', 0,
>
> +   N_("Read binary data and represent it as hex"),
>
> +   0, ARG_TYPE_NONE},
>
> +  {0, 0, 0, 0, 0, 0}
>
> +};
>
> +
>
> +enum options_getenv
>
> +{
>
> +  GETENV_VAR_NAME,
>
> +  GETENV_VAR_GUID,
>
> +  GETENV_BINARY,
>
> +};
>
> +
>
> +static grub_err_t
>
> +grub_cmd_getenv (grub_extcmd_context_t ctxt, int argc, char **args)
>
> +{
>
> +  struct grub_arg_list *state = ctxt->state;
>
> +  char *envvar = NULL, *guid = NULL, *bindata = NULL, *data = NULL;
>
> +  grub_size_t datasize;
>
> +  grub_efi_guid_t efi_var_guid;
>
> +  grub_efi_boolean_t binary = state[GETENV_BINARY].set;
>
> +  unsigned int i;
>
> +
>
> +  if (!state[GETENV_VAR_NAME].set || !state[GETENV_VAR_GUID].set)
>
> +    {
>
> +      grub_error (GRUB_ERR_INVALID_COMMAND, N_("-e and -g are required"));
>
> +      goto done;
>
> +    }
>
> +
>
> +  if (argc != 1)
>
> +    {
>
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unexpected arguments"));
>
> +      goto done;
>
> +    }
>
> +
>
> +  envvar = state[GETENV_VAR_NAME].arg;
>
> +  guid = state[GETENV_VAR_GUID].arg;
>
> +
>
> +  if (grub_strlen(guid) != 36 ||
>
> +      guid[8] != '-' ||
>
> +      guid[13] != '-' ||
>
> +      guid[18] != '-' ||
>
> +      guid[23] != '-')
>
> +    {
>
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid GUID"));
>
> +      goto done;
>
> +    }
>
> +
>
> +  /* Forgive me father for I have sinned */
>
> +  guid[8] = 0;
>
> +  efi_var_guid.data1 = grub_strtoul(guid, NULL, 16);
>
> +  guid[13] = 0;
>
> +  efi_var_guid.data2 = grub_strtoul(guid + 9, NULL, 16);
>
> +  guid[18] = 0;
>
> +  efi_var_guid.data3 = grub_strtoul(guid + 14, NULL, 16);
>
> +  efi_var_guid.data4[7] = grub_strtoul(guid + 34, NULL, 16);
>
> +  guid[34] = 0;
>
> +  efi_var_guid.data4[6] = grub_strtoul(guid + 32, NULL, 16);
>
> +  guid[32] = 0;
>
> +  efi_var_guid.data4[5] = grub_strtoul(guid + 30, NULL, 16);
>
> +  guid[30] = 0;
>
> +  efi_var_guid.data4[4] = grub_strtoul(guid + 28, NULL, 16);
>
> +  guid[28] = 0;
>
> +  efi_var_guid.data4[3] = grub_strtoul(guid + 26, NULL, 16);
>
> +  guid[26] = 0;
>
> +  efi_var_guid.data4[2] = grub_strtoul(guid + 24, NULL, 16);
>
> +  guid[23] = 0;
>
> +  efi_var_guid.data4[1] = grub_strtoul(guid + 21, NULL, 16);
>
> +  guid[21] = 0;
>
> +  efi_var_guid.data4[0] = grub_strtoul(guid + 19, NULL, 16);
>
> +
>
> +  data = grub_efi_get_variable(envvar, &efi_var_guid, &datasize);
>
> +
>
> +  if (!data || !datasize)
>
> +    {
>
> +      grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("No such variable"));
>
> +      goto done;
>
> +    }
>
> +
>
> +  if (binary)
>
> +    {
>
> +      bindata = grub_zalloc(datasize * 2 + 1);
>
> +      for (i=0; i<datasize; i++)
>
> +         grub_snprintf(bindata + i*2, 3, "%02x", data[i]);
>
> +
>
> +      if (grub_env_set (args[0], bindata))
>
> +       goto done;
>
> +    }
>
> +  else if (grub_env_set (args[0], data))
>
> +    {
>
> +      goto done;
>
> +    }
>
> +
>
> +  grub_errno = GRUB_ERR_NONE;
>
> +
>
> +done:
>
> +  grub_free(bindata);
>
> +  grub_free(data);
>
> +  return grub_errno;
>
> +}
>
> +
>
> +static grub_extcmd_t cmd_getenv;
>
> +
>
> +GRUB_MOD_INIT(getenv)
>
> +{
>
> +  cmd_getenv = grub_register_extcmd ("getenv", grub_cmd_getenv, 0,
>
> +                                  N_("-e envvar -g guidenv setvar"),
>
> +                                  N_("Read a firmware environment
> variable"),
>
> +                                  options_getenv);
>
> +}
>
> +
>
> +GRUB_MOD_FINI(getenv)
>
> +{
>
> +  grub_unregister_extcmd (cmd_getenv);
>
> +}
>
> --
>
> 2.9.3
>
>
>
>
>
> _______________________________________________
>
> Grub-devel mailing list
>
> Grub-devel@gnu.org
>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--001a1141c5380bce570546cc6009
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div>As someone who wrote a similar patch several years ago for a personal =
project and submitted it to the list, what&#39;s the advantage of this patc=
h over the previous ones that have been submitted (other than, I believe, t=
he ability to set the GUID)?</div><div><br><div class=3D"gmail_quote"><div>=
On Mon, Jan 23, 2017 at 7:25 PM Matthew Garrett &lt;<a href=3D"mailto:mjg59=
@coreos.com">mjg59@coreos.com</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">Add a command to obtain the contents of EFI firmware variables.<b=
r class=3D"gmail_msg"><br>---<br class=3D"gmail_msg"><br>=C2=A0docs/grub.te=
xi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A07 ++<br class=3D"gmail_msg"><br>=C2=A0grub-core/Makefile.core.def=C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A07 ++<br class=3D"gmail_msg"><br>=C2=A0grub-c=
ore/commands/efi/getenv.c | 153 ++++++++++++++++++++++++++++++++++++++++<br=
 class=3D"gmail_msg"><br>=C2=A03 files changed, 167 insertions(+)<br class=
=3D"gmail_msg"><br>=C2=A0create mode 100644 grub-core/commands/efi/getenv.c=
<br class=3D"gmail_msg"><br><br class=3D"gmail_msg"><br>diff --git a/docs/g=
rub.texi b/docs/grub.texi<br class=3D"gmail_msg"><br>index b9ddb9b..4469638=
 100644<br class=3D"gmail_msg"><br>--- a/docs/grub.texi<br class=3D"gmail_m=
sg"><br>+++ b/docs/grub.texi<br class=3D"gmail_msg"><br>@@ -3818,6 +3818,7 =
@@ you forget a command, you can run the command @command{help}<br class=3D=
"gmail_msg"><br>=C2=A0* eval::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Evaluate agruments as GRUB commands<=
br class=3D"gmail_msg"><br>=C2=A0* export::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Export an environment variabl=
e<br class=3D"gmail_msg"><br>=C2=A0* false::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Do nothing, unsuccessfu=
lly<br class=3D"gmail_msg"><br>+* getenv::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Retrieve an EFI firmware vari=
able<br class=3D"gmail_msg"><br>=C2=A0* gettext::=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Translate a string<br c=
lass=3D"gmail_msg"><br>=C2=A0* gptsync::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Fill an MBR based on GPT entries<b=
r class=3D"gmail_msg"><br>=C2=A0* halt::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Shut down your computer<br=
 class=3D"gmail_msg"><br>@@ -4258,6 +4259,12 @@ Do nothing, unsuccessfully.=
=C2=A0 This is mainly useful in control constructs<br class=3D"gmail_msg"><=
br>=C2=A0such as @code{if} and @code{while} (@pxref{Shell-like scripting}).=
<br class=3D"gmail_msg"><br>=C2=A0@end deffn<br class=3D"gmail_msg"><br><br=
 class=3D"gmail_msg"><br>+@node getenv<br class=3D"gmail_msg"><br>+@subsect=
ion getenv<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+@deffn =
Command getenv [@option{-e}] [@option{-g}] envvar<br class=3D"gmail_msg"><b=
r>+Retrieves an EFI variable with the name provided by @option{-e} and the =
GUID<br class=3D"gmail_msg"><br>+provied by @option{-g} and stores it in en=
vironment variable @var{envvar}<br class=3D"gmail_msg"><br><br class=3D"gma=
il_msg"><br>=C2=A0@node gettext<br class=3D"gmail_msg"><br>=C2=A0@subsectio=
n gettext<br class=3D"gmail_msg"><br>diff --git a/grub-core/Makefile.core.d=
ef b/grub-core/Makefile.core.def<br class=3D"gmail_msg"><br>index 2dfa22a..=
db77a7f 100644<br class=3D"gmail_msg"><br>--- a/grub-core/Makefile.core.def=
<br class=3D"gmail_msg"><br>+++ b/grub-core/Makefile.core.def<br class=3D"g=
mail_msg"><br>@@ -817,6 +817,13 @@ module =3D {<br class=3D"gmail_msg"><br>=
=C2=A0};<br class=3D"gmail_msg"><br><br class=3D"gmail_msg"><br>=C2=A0modul=
e =3D {<br class=3D"gmail_msg"><br>+=C2=A0 name =3D getenv;<br class=3D"gma=
il_msg"><br>+=C2=A0 common =3D commands/efi/getenv.c;<br class=3D"gmail_msg=
"><br>+=C2=A0 enable =3D i386_efi;<br class=3D"gmail_msg"><br>+=C2=A0 enabl=
e =3D x86_64_efi;<br class=3D"gmail_msg"><br>+};<br class=3D"gmail_msg"><br=
>+<br class=3D"gmail_msg"><br>+module =3D {<br class=3D"gmail_msg"><br>=C2=
=A0 =C2=A0name =3D gptsync;<br class=3D"gmail_msg"><br>=C2=A0 =C2=A0common =
=3D commands/gptsync.c;<br class=3D"gmail_msg"><br>=C2=A0};<br class=3D"gma=
il_msg"><br>diff --git a/grub-core/commands/efi/getenv.c b/grub-core/comman=
ds/efi/getenv.c<br class=3D"gmail_msg"><br>new file mode 100644<br class=3D=
"gmail_msg"><br>index 0000000..5a829f5<br class=3D"gmail_msg"><br>--- /dev/=
null<br class=3D"gmail_msg"><br>+++ b/grub-core/commands/efi/getenv.c<br cl=
ass=3D"gmail_msg"><br>@@ -0,0 +1,153 @@<br class=3D"gmail_msg"><br>+/* gete=
nv.c - retrieve EFI variables.=C2=A0 */<br class=3D"gmail_msg"><br>+/*<br c=
lass=3D"gmail_msg"><br>+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootload=
er<br class=3D"gmail_msg"><br>+ *=C2=A0 Copyright (C) 2009=C2=A0 Free Softw=
are Foundation, Inc.<br class=3D"gmail_msg"><br>+ *=C2=A0 Copyright (C) 201=
4=C2=A0 CoreOS, Inc.<br class=3D"gmail_msg"><br>+ *<br class=3D"gmail_msg">=
<br>+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<=
br class=3D"gmail_msg"><br>+ *=C2=A0 it under the terms of the GNU General =
Public License as published by<br class=3D"gmail_msg"><br>+ *=C2=A0 the Fre=
e Software Foundation, either version 3 of the License, or<br class=3D"gmai=
l_msg"><br>+ *=C2=A0 (at your option) any later version.<br class=3D"gmail_=
msg"><br>+ *<br class=3D"gmail_msg"><br>+ *=C2=A0 GRUB is distributed in th=
e hope that it will be useful,<br class=3D"gmail_msg"><br>+ *=C2=A0 but WIT=
HOUT ANY WARRANTY; without even the implied warranty of<br class=3D"gmail_m=
sg"><br>+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=
=A0 See the<br class=3D"gmail_msg"><br>+ *=C2=A0 GNU General Public License=
 for more details.<br class=3D"gmail_msg"><br>+ *<br class=3D"gmail_msg"><b=
r>+ *=C2=A0 You should have received a copy of the GNU General Public Licen=
se<br class=3D"gmail_msg"><br>+ *=C2=A0 along with GRUB.=C2=A0 If not, see =
&lt;<a href=3D"http://www.gnu.org/licenses/" rel=3D"noreferrer" class=3D"gm=
ail_msg" target=3D"_blank">http://www.gnu.org/licenses/</a>&gt;.<br class=
=3D"gmail_msg"><br>+ */<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"=
><br>+#include &lt;grub/efi/efi.h&gt;<br class=3D"gmail_msg"><br>+#include =
&lt;grub/dl.h&gt;<br class=3D"gmail_msg"><br>+#include &lt;grub/env.h&gt;<b=
r class=3D"gmail_msg"><br>+#include &lt;grub/err.h&gt;<br class=3D"gmail_ms=
g"><br>+#include &lt;grub/extcmd.h&gt;<br class=3D"gmail_msg"><br>+#include=
 &lt;grub/i18n.h&gt;<br class=3D"gmail_msg"><br>+#include &lt;grub/misc.h&g=
t;<br class=3D"gmail_msg"><br>+#include &lt;grub/mm.h&gt;<br class=3D"gmail=
_msg"><br>+<br class=3D"gmail_msg"><br>+GRUB_MOD_LICENSE (&quot;GPLv3+&quot=
;);<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+static const s=
truct grub_arg_option options_getenv[] =3D {<br class=3D"gmail_msg"><br>+=
=C2=A0 {&quot;var-name&quot;, &#39;e&#39;, 0,<br class=3D"gmail_msg"><br>+=
=C2=A0 =C2=A0N_(&quot;Environment variable to query&quot;),<br class=3D"gma=
il_msg"><br>+=C2=A0 =C2=A0N_(&quot;VARNAME&quot;), ARG_TYPE_STRING},<br cla=
ss=3D"gmail_msg"><br>+=C2=A0 {&quot;var-guid&quot;, &#39;g&#39;, 0,<br clas=
s=3D"gmail_msg"><br>+=C2=A0 =C2=A0N_(&quot;GUID of environment variable to =
query&quot;),<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0N_(&quot;GUID&quot;)=
, ARG_TYPE_STRING},<br class=3D"gmail_msg"><br>+=C2=A0 {&quot;binary&quot;,=
 &#39;b&#39;, 0,<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0N_(&quot;Read bin=
ary data and represent it as hex&quot;),<br class=3D"gmail_msg"><br>+=C2=A0=
 =C2=A00, ARG_TYPE_NONE},<br class=3D"gmail_msg"><br>+=C2=A0 {0, 0, 0, 0, 0=
, 0}<br class=3D"gmail_msg"><br>+};<br class=3D"gmail_msg"><br>+<br class=
=3D"gmail_msg"><br>+enum options_getenv<br class=3D"gmail_msg"><br>+{<br cl=
ass=3D"gmail_msg"><br>+=C2=A0 GETENV_VAR_NAME,<br class=3D"gmail_msg"><br>+=
=C2=A0 GETENV_VAR_GUID,<br class=3D"gmail_msg"><br>+=C2=A0 GETENV_BINARY,<b=
r class=3D"gmail_msg"><br>+};<br class=3D"gmail_msg"><br>+<br class=3D"gmai=
l_msg"><br>+static grub_err_t<br class=3D"gmail_msg"><br>+grub_cmd_getenv (=
grub_extcmd_context_t ctxt, int argc, char **args)<br class=3D"gmail_msg"><=
br>+{<br class=3D"gmail_msg"><br>+=C2=A0 struct grub_arg_list *state =3D ct=
xt-&gt;state;<br class=3D"gmail_msg"><br>+=C2=A0 char *envvar =3D NULL, *gu=
id =3D NULL, *bindata =3D NULL, *data =3D NULL;<br class=3D"gmail_msg"><br>=
+=C2=A0 grub_size_t datasize;<br class=3D"gmail_msg"><br>+=C2=A0 grub_efi_g=
uid_t efi_var_guid;<br class=3D"gmail_msg"><br>+=C2=A0 grub_efi_boolean_t b=
inary =3D state[GETENV_BINARY].set;<br class=3D"gmail_msg"><br>+=C2=A0 unsi=
gned int i;<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+=C2=A0=
 if (!state[GETENV_VAR_NAME].set || !state[GETENV_VAR_GUID].set)<br class=
=3D"gmail_msg"><br>+=C2=A0 =C2=A0 {<br class=3D"gmail_msg"><br>+=C2=A0 =C2=
=A0 =C2=A0 grub_error (GRUB_ERR_INVALID_COMMAND, N_(&quot;-e and -g are req=
uired&quot;));<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 goto done;<=
br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 }<br class=3D"gmail_msg"><br>+<br=
 class=3D"gmail_msg"><br>+=C2=A0 if (argc !=3D 1)<br class=3D"gmail_msg"><b=
r>+=C2=A0 =C2=A0 {<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 grub_er=
ror (GRUB_ERR_BAD_ARGUMENT, N_(&quot;unexpected arguments&quot;));<br class=
=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 goto done;<br class=3D"gmail_msg">=
<br>+=C2=A0 =C2=A0 }<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><b=
r>+=C2=A0 envvar =3D state[GETENV_VAR_NAME].arg;<br class=3D"gmail_msg"><br=
>+=C2=A0 guid =3D state[GETENV_VAR_GUID].arg;<br class=3D"gmail_msg"><br>+<=
br class=3D"gmail_msg"><br>+=C2=A0 if (grub_strlen(guid) !=3D 36 ||<br clas=
s=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 guid[8] !=3D &#39;-&#39; ||<br cl=
ass=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 guid[13] !=3D &#39;-&#39; ||<br=
 class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 guid[18] !=3D &#39;-&#39; ||=
<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 guid[23] !=3D &#39;-&#39;=
)<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 {<br class=3D"gmail_msg"><br>+=
=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;invalid GU=
ID&quot;));<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 goto done;<br =
class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 }<br class=3D"gmail_msg"><br>+<br cl=
ass=3D"gmail_msg"><br>+=C2=A0 /* Forgive me father for I have sinned */<br =
class=3D"gmail_msg"><br>+=C2=A0 guid[8] =3D 0;<br class=3D"gmail_msg"><br>+=
=C2=A0 efi_var_guid.data1 =3D grub_strtoul(guid, NULL, 16);<br class=3D"gma=
il_msg"><br>+=C2=A0 guid[13] =3D 0;<br class=3D"gmail_msg"><br>+=C2=A0 efi_=
var_guid.data2 =3D grub_strtoul(guid + 9, NULL, 16);<br class=3D"gmail_msg"=
><br>+=C2=A0 guid[18] =3D 0;<br class=3D"gmail_msg"><br>+=C2=A0 efi_var_gui=
d.data3 =3D grub_strtoul(guid + 14, NULL, 16);<br class=3D"gmail_msg"><br>+=
=C2=A0 efi_var_guid.data4[7] =3D grub_strtoul(guid + 34, NULL, 16);<br clas=
s=3D"gmail_msg"><br>+=C2=A0 guid[34] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[6] =3D grub_strtoul(guid + 32, NULL, 16);<br class=
=3D"gmail_msg"><br>+=C2=A0 guid[32] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[5] =3D grub_strtoul(guid + 30, NULL, 16);<br class=
=3D"gmail_msg"><br>+=C2=A0 guid[30] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[4] =3D grub_strtoul(guid + 28, NULL, 16);<br class=
=3D"gmail_msg"><br>+=C2=A0 guid[28] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[3] =3D grub_strtoul(guid + 26, NULL, 16);<br class=
=3D"gmail_msg"><br>+=C2=A0 guid[26] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[2] =3D grub_strtoul(guid + 24, NULL, 16);<br class=
=3D"gmail_msg"><br>+=C2=A0 guid[23] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[1] =3D grub_strtoul(guid + 21, NULL, 16);<br class=
=3D"gmail_msg"><br>+=C2=A0 guid[21] =3D 0;<br class=3D"gmail_msg"><br>+=C2=
=A0 efi_var_guid.data4[0] =3D grub_strtoul(guid + 19, NULL, 16);<br class=
=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+=C2=A0 data =3D grub_efi_g=
et_variable(envvar, &amp;efi_var_guid, &amp;datasize);<br class=3D"gmail_ms=
g"><br>+<br class=3D"gmail_msg"><br>+=C2=A0 if (!data || !datasize)<br clas=
s=3D"gmail_msg"><br>+=C2=A0 =C2=A0 {<br class=3D"gmail_msg"><br>+=C2=A0 =C2=
=A0 =C2=A0 grub_error (GRUB_ERR_FILE_NOT_FOUND, N_(&quot;No such variable&q=
uot;));<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 goto done;<br clas=
s=3D"gmail_msg"><br>+=C2=A0 =C2=A0 }<br class=3D"gmail_msg"><br>+<br class=
=3D"gmail_msg"><br>+=C2=A0 if (binary)<br class=3D"gmail_msg"><br>+=C2=A0 =
=C2=A0 {<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 bindata =3D grub_=
zalloc(datasize * 2 + 1);<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 =
for (i=3D0; i&lt;datasize; i++)<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0grub_snprintf(bindata + i*2, 3, &quot;%02x&quot;, data[=
i]);<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0=
 =C2=A0 if (grub_env_set (args[0], bindata))<br class=3D"gmail_msg"><br>+=
=C2=A0 =C2=A0 =C2=A0 =C2=A0goto done;<br class=3D"gmail_msg"><br>+=C2=A0 =
=C2=A0 }<br class=3D"gmail_msg"><br>+=C2=A0 else if (grub_env_set (args[0],=
 data))<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 {<br class=3D"gmail_msg">=
<br>+=C2=A0 =C2=A0 =C2=A0 goto done;<br class=3D"gmail_msg"><br>+=C2=A0 =C2=
=A0 }<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+=C2=A0 grub_=
errno =3D GRUB_ERR_NONE;<br class=3D"gmail_msg"><br>+<br class=3D"gmail_msg=
"><br>+done:<br class=3D"gmail_msg"><br>+=C2=A0 grub_free(bindata);<br clas=
s=3D"gmail_msg"><br>+=C2=A0 grub_free(data);<br class=3D"gmail_msg"><br>+=
=C2=A0 return grub_errno;<br class=3D"gmail_msg"><br>+}<br class=3D"gmail_m=
sg"><br>+<br class=3D"gmail_msg"><br>+static grub_extcmd_t cmd_getenv;<br c=
lass=3D"gmail_msg"><br>+<br class=3D"gmail_msg"><br>+GRUB_MOD_INIT(getenv)<=
br class=3D"gmail_msg"><br>+{<br class=3D"gmail_msg"><br>+=C2=A0 cmd_getenv=
 =3D grub_register_extcmd (&quot;getenv&quot;, grub_cmd_getenv, 0,<br class=
=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;-e=
 envvar -g guidenv setvar&quot;),<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Read a firmware environment variab=
le&quot;),<br class=3D"gmail_msg"><br>+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 options_getenv);<br class=3D"gmail_msg"><br>+}<br class=3D"gmail=
_msg"><br>+<br class=3D"gmail_msg"><br>+GRUB_MOD_FINI(getenv)<br class=3D"g=
mail_msg"><br>+{<br class=3D"gmail_msg"><br>+=C2=A0 grub_unregister_extcmd =
(cmd_getenv);<br class=3D"gmail_msg"><br>+}<br class=3D"gmail_msg"><br>--<b=
r class=3D"gmail_msg"><br>2.9.3<br class=3D"gmail_msg"><br><br class=3D"gma=
il_msg"><br><br class=3D"gmail_msg"><br>___________________________________=
____________<br class=3D"gmail_msg"><br>Grub-devel mailing list<br class=3D=
"gmail_msg"><br><a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" t=
arget=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg"><br><a href=
=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"noreferrer" c=
lass=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/listinfo=
/grub-devel</a><br class=3D"gmail_msg"><br></blockquote></div></div>

--001a1141c5380bce570546cc6009--

