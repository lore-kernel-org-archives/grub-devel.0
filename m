Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hnTRq-0003L0-Pe
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2019 15:49:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55698)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hnTRn-0003Kq-8U
 for grub-devel@gnu.org; Tue, 16 Jul 2019 15:49:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hnTRj-0002Kt-EO
 for grub-devel@gnu.org; Tue, 16 Jul 2019 15:49:09 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:40570)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hnTRi-0002Ic-Df
 for grub-devel@gnu.org; Tue, 16 Jul 2019 15:49:07 -0400
Received: by mail-ed1-x533.google.com with SMTP id k8so21721214eds.7
 for <grub-devel@gnu.org>; Tue, 16 Jul 2019 12:49:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=2A0+AlNjP5Zz1ve0BI3alRq1ziWNOfNwEer/1ultxnQ=;
 b=B5dWCzcFYZHMFpUY/EaCLExkaQMdgU4Vi+S1P5YDbHKfuazfSfiAUMql2EplraTGOP
 qMw75K9SCLaZLkUNKUE53nB0dDQt78hV3o2wikwnf81YIV2wfeuDO86aG05Yyy+hYA0G
 czAqVgJClYBJIzY+RCCnGFu+ukJlQgdj35nOTPz1w07Fu1esXebzgTWpi/gbMbGbL0O9
 p+DhMFGMKN8jZR/ynnmD30/QntcZRnAe0U2v+jQPCD68E+5ySk4guYYYE+SjVh2PcotI
 tJ6lmC7hGtNjaGGzgYd6kfmYGZQxwDo/pGfZkQw5TO0nlQKgb8ePBDC9MkBulBg8YLBL
 s4yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=2A0+AlNjP5Zz1ve0BI3alRq1ziWNOfNwEer/1ultxnQ=;
 b=na2nDsxjGu0JEr+t8wwfx1jvpduCAWM5De0DQuYHrMxHAqbVjPHOSkZ+cAfrUMiepD
 JOaCFKp/1cwla98CR6ZStVqe2OWRwH7J9RIgRN+zX+BDKcnVBszxnWqEP0kZPHX5kU3s
 hTcw/7SpIBUqlO+2ltZPi/VJO7qkUaeI0+7aXWIQkD1KvmiSXDBd1B94GPg+Yj3r/hSK
 VDfKM0FLVOLVYMcjEobnvtbHtwGQtTof8OBOBX5EYN+fA/faKFIasUi9woEjcqOBGIMb
 EZGgLkCCr1iSbpCuQB5dylnKjVBAWgLDxiVfkAvlPR3uztej0gJYLN5VYJKl/0mTyZ4D
 QJwg==
X-Gm-Message-State: APjAAAX73aH08la8VQgvn63jP7UneU39QkpFd4dazJEQDYu4OxjeVtCh
 a0nmZR44Zcdc9C+8O42fjS79OaBeK9sH/9K2zoyIGw==
X-Google-Smtp-Source: APXvYqwde0bp27Y90/Zfs8SjjWaClX9E471F1KkR1PVpDUhQUUlcXICCIOUgRM3axTG7qCnfFGuw7HtdaJhRBs+qVzM=
X-Received: by 2002:a17:906:7c8d:: with SMTP id
 w13mr26968305ejo.264.1563306541948; 
 Tue, 16 Jul 2019 12:49:01 -0700 (PDT)
MIME-Version: 1.0
References: <CAEXYV_ZkzDQUAzSb_s8kn5eTSmbUybjXtZZzdpf7XLRO-=XY_A@mail.gmail.com>
In-Reply-To: <CAEXYV_ZkzDQUAzSb_s8kn5eTSmbUybjXtZZzdpf7XLRO-=XY_A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 16 Jul 2019 21:48:51 +0200
Message-ID: <CAEaD8JOTj9yDJMFSJKiWaHH4kJt1fgGoH+BqM-00626NkLsYyA@mail.gmail.com>
Subject: Re: [PATCH] grub-core/commands/basic_math.c: New commands to perform
 basic math operations on variables
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000001ba4de058dd1abcd"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::533
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Jul 2019 19:49:14 -0000

--0000000000001ba4de058dd1abcd
Content-Type: text/plain; charset="UTF-8"

On Tue, 16 Jul 2019, 19:15 glenn tanner, <glenntanner3@gmail.com> wrote:

> Added new commands to add and subtract values from grub variables, was
> desirable for automated testing. Compiled and tested under x86_64-efi.
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 474a63e68..c383f0157 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2503,3 +2503,8 @@ module = {
>   common = commands/i386/wrmsr.c;
>   enable = x86;
> };
> +
> +module = {
> +  name = basic_math;
> +  common = commands/basic_math.c;
> +};
> diff --git a/grub-core/commands/basic_math.c
> b/grub-core/commands/basic_math.c
> new file mode 100644
> index 000000000..9337cd5b1
> --- /dev/null
> +++ b/grub-core/commands/basic_math.c
> @@ -0,0 +1,134 @@
> +/* basic_math.c - basic math functions.  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2008,2009,2010  Free Software Foundation, Inc.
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
> +
> +/* what any module needs */
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/extcmd.h>
> +#include <grub/i18n.h>
> +#include <grub/mm.h>
> +/* what my module needs */
> +#include <grub/env.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static grub_err_t
> +grub_cmd_add (grub_extcmd_context_t ctxt __attribute__ ((unused)), int
> argc, char **args)
> +{
> +  unsigned int i;
> +  int ret, value_int=0, arg_int=0, digit;
> +  const char *value;
> +  char buf[512];
> +
> +  if (argc != 2)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable and value
> required"));
> +
> +  value = grub_env_get (args[0]);
> +  if (!value)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable must be
> defined"));
> +
> +  for (i=0;i<grub_strlen(value);i++) {
> +    if (grub_isdigit((int)value[i])) {
> +      digit = value[i] - '0';
> +      value_int = (10*value_int) + digit;
>
This should be grub_strtol and not custom loop

> +    }
> +  }
> +
> +  for (i=0;i<grub_strlen(args[1]);i++) {
> +    if (grub_isdigit((int)args[1][i])) {
> +      digit = args[1][i] - '0';
> +      arg_int = (10*arg_int) + digit;
> +    } else {
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Value must be a
> positive interger"));
> +    }
> +  }
> +
> +  ret=value_int+arg_int;
> +  /* grub_printf ("%d\n", ret); */
> +
> +  grub_snprintf (buf, sizeof (buf), "%d", ret);
> +  /* grub_printf ("%s\n", buf); */
> +  grub_env_set (args[0], buf);
> +  return 0;
> +}
> +
> +static grub_err_t
> +grub_cmd_sub (grub_extcmd_context_t ctxt __attribute__ ((unused)), int
> argc, char **args)
> +{
> +  unsigned int i;
> +  int ret, value_int=0, arg_int=0, digit;
> +  const char *value;
> +  char buf[512];
> +
> +  if (argc != 2)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable and value
> required"));
> +
> +  value = grub_env_get (args[0]);
> +  if (!value)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable must be
> defined"));
> +
> +  for (i=0;i<grub_strlen(value);i++) {
> +    if (grub_isdigit((int)value[i])) {
> +      digit = value[i] - '0';
> +      value_int = (10*value_int) + digit;
> +    }
> +  }
> +
> +  for (i=0;i<grub_strlen(args[1]);i++) {
> +    if (grub_isdigit((int)args[1][i])) {
> +      digit = args[1][i] - '0';
> +      arg_int = (10*arg_int) + digit;
> +    } else {
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Value must be a
> positive interger"));
> +    }
> +  }
> +
> +  if (arg_int > value_int)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Result may not be
> negitive"));
> +
> +  ret=value_int-arg_int;
> +  /* grub_printf ("%d\n", ret); */
> +
> +  grub_snprintf (buf, sizeof (buf), "%d", ret);
> +  /* grub_printf ("%s\n", buf); */
> +  grub_env_set (args[0], buf);
> +  return 0;
> +}
> +
> +static grub_extcmd_t cmd_add, cmd_sub;
> +
>
> +GRUB_MOD_INIT(basic_math)
> +{
> +  cmd_add =
> +    grub_register_extcmd ("add", grub_cmd_add, 0,
> +                         N_("<variable_name> <value>"),
> +                         N_("Add value to variable."),
> +                         0);
> +  cmd_sub =
> +    grub_register_extcmd ("sub", grub_cmd_sub, 0,
> +                         N_("<variable_name> <value>"),
> +                         N_("Subtract value from variable."),
> +                         0);
> +}
> +
> +GRUB_MOD_FINI(basic_math)
> +{
> +  grub_unregister_extcmd (cmd_add);
> +  grub_unregister_extcmd (cmd_sub);
> +}
>
> --
> Regards,
> Glenn Tanner
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001ba4de058dd1abcd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><div class=3D"gmail_quote"><div dir=3D"ltr" clas=
s=3D"gmail_attr">On Tue, 16 Jul 2019, 19:15 glenn tanner, &lt;<a href=3D"ma=
ilto:glenntanner3@gmail.com">glenntanner3@gmail.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><font color=3D"#00000=
0" face=3D"monospace">Added new commands to add and subtract values from gr=
ub variables, was desirable=C2=A0for automated testing. Compiled and tested=
 under x86_64-efi.</font></div><div><span style=3D"font-family:monospace"><=
span style=3D"color:rgb(0,0,0)"><br></span></span></div><div><span style=3D=
"font-family:monospace"><span style=3D"color:rgb(0,0,0)">diff --git a/grub-=
core/Makefile.core.def b/grub-core/Makefile.core.def
</span><br>index 474a63e68..c383f0157 100644
<br>--- a/grub-core/Makefile.core.def
<br>+++ b/grub-core/Makefile.core.def
<br>@@ -2503,3 +2503,8 @@ module =3D {
<br> =C2=A0=C2=A0common =3D commands/i386/wrmsr.c;
<br> =C2=A0=C2=A0enable =3D x86;
<br> };
<br>+
<br>+module =3D {
<br>+ =C2=A0name =3D basic_math;
<br>+ =C2=A0common =3D commands/basic_math.c;
<br>+};
<br>diff --git a/grub-core/commands/basic_math.c b/grub-core/commands/basic=
_math.c
<br>new file mode 100644
<br>index 000000000..9337cd5b1
<br>--- /dev/null
<br>+++ b/grub-core/commands/basic_math.c
<br>@@ -0,0 +1,134 @@
<br>+/* basic_math.c - basic math functions. =C2=A0*/
<br>+/*
<br>+ * =C2=A0GRUB =C2=A0-- =C2=A0GRand Unified Bootloader
<br>+ * =C2=A0Copyright (C) 2008,2009,2010 =C2=A0Free Software Foundation, =
Inc.
<br>+ *
<br>+ * =C2=A0GRUB is free software: you can redistribute it and/or modify
<br>+ * =C2=A0it under the terms of the GNU General Public License as publi=
shed by
<br>+ * =C2=A0the Free Software Foundation, either version 3 of the License=
, or
<br>+ * =C2=A0(at your option) any later version.
<br>+ *
<br>+ * =C2=A0GRUB is distributed in the hope that it will be useful,
<br>+ * =C2=A0but WITHOUT ANY WARRANTY; without even the implied warranty o=
f
<br>+ * =C2=A0MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 Se=
e the
<br>+ * =C2=A0GNU General Public License for more details.
<br>+ *
<br>+ * =C2=A0You should have received a copy of the GNU General Public Lic=
ense
<br>+ * =C2=A0along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.=
gnu.org/licenses/" target=3D"_blank" rel=3D"noreferrer">http://www.gnu.org/=
licenses/</a>&gt;.
<br>+ */
<br>+
<br>+/* what any module needs */
<br>+#include &lt;grub/dl.h&gt;
<br>+#include &lt;grub/misc.h&gt;
<br>+#include &lt;grub/extcmd.h&gt;
<br>+#include &lt;grub/i18n.h&gt;
<br>+#include &lt;grub/mm.h&gt;
<br>+/* what my module needs */
<br>+#include &lt;grub/env.h&gt;
<br>+
<br>+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);
<br>+
<br>+static grub_err_t
<br>+grub_cmd_add (grub_extcmd_context_t ctxt __attribute__ ((unused)), int=
 argc, char **args)
<br>+{
<br>+ =C2=A0unsigned int i;
<br>+ =C2=A0int ret, value_int=3D0, arg_int=3D0, digit;
<br>+ =C2=A0const char *value;
<br>+ =C2=A0char buf[512];
<br>+ =C2=A0=C2=A0<br>+ =C2=A0if (argc !=3D 2)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable and value required&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0value =3D grub_env_get (args[0]);
<br>+ =C2=A0if (!value)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable must be defined&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(value);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)value[i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D value[i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0value_int =3D (10*value_int) + digit;
<br></span></div></div></blockquote></div></div><div dir=3D"auto">This shou=
ld be grub_strtol and not custom loop</div><div dir=3D"auto"><div class=3D"=
gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div><span sty=
le=3D"font-family:monospace">+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(args[1]);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)args[1][i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D args[1][i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0arg_int =3D (10*arg_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0} else {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMEN=
T, N_(&quot;Value must be a positive interger&quot;));
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0ret=3Dvalue_int+arg_int;
<br>+ =C2=A0/* grub_printf (&quot;%d\n&quot;, ret); */
<br>+ =C2=A0=C2=A0<br>+ =C2=A0grub_snprintf (buf, sizeof (buf), &quot;%d&qu=
ot;, ret);
<br>+ =C2=A0/* grub_printf (&quot;%s\n&quot;, buf); */
<br>+ =C2=A0grub_env_set (args[0], buf);
<br>+ =C2=A0return 0;
<br>+}
<br>+
<br>+static grub_err_t
<br>+grub_cmd_sub (grub_extcmd_context_t ctxt __attribute__ ((unused)), int=
 argc, char **args)
<br>+{
<br>+ =C2=A0unsigned int i;
<br>+ =C2=A0int ret, value_int=3D0, arg_int=3D0, digit;
<br>+ =C2=A0const char *value;
<br>+ =C2=A0char buf[512];
<br>+ =C2=A0=C2=A0<br>+ =C2=A0if (argc !=3D 2)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable and value required&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0value =3D grub_env_get (args[0]);
<br>+ =C2=A0if (!value)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Variable must be defined&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(value);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)value[i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D value[i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0value_int =3D (10*value_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0for (i=3D0;i&lt;grub_strlen(args[1]);i++) {
<br>+ =C2=A0=C2=A0=C2=A0if (grub_isdigit((int)args[1][i])) {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0digit =3D args[1][i] - &#39;0&#39;;
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0arg_int =3D (10*arg_int) + digit;
<br>+ =C2=A0=C2=A0=C2=A0} else {
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMEN=
T, N_(&quot;Value must be a positive interger&quot;));
<br>+ =C2=A0=C2=A0=C2=A0}
<br>+ =C2=A0}
<br>+ =C2=A0=C2=A0<br>+ =C2=A0if (arg_int &gt; value_int)
<br>+ =C2=A0=C2=A0=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
Result may not be negitive&quot;));
<br>+ =C2=A0=C2=A0<br>+ =C2=A0ret=3Dvalue_int-arg_int;
<br>+ =C2=A0/* grub_printf (&quot;%d\n&quot;, ret); */
<br>+ =C2=A0=C2=A0<br>+ =C2=A0grub_snprintf (buf, sizeof (buf), &quot;%d&qu=
ot;, ret);
<br>+ =C2=A0/* grub_printf (&quot;%s\n&quot;, buf); */
<br>+ =C2=A0grub_env_set (args[0], buf);
<br>+ =C2=A0return 0;
<br>+}
<br>+
<br>+static grub_extcmd_t cmd_add, cmd_sub;
<br>+
<br>
<br>+GRUB_MOD_INIT(basic_math)
<br>+{
<br>+ =C2=A0cmd_add =3D
<br>+ =C2=A0=C2=A0=C2=A0grub_register_extcmd (&quot;add&quot;, grub_cmd_add=
, 0,
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;&lt;variable_name&gt; &lt;value&gt;&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;Add value to variable.&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
0);
<br>+ =C2=A0cmd_sub =3D
<br>+ =C2=A0=C2=A0=C2=A0grub_register_extcmd (&quot;sub&quot;, grub_cmd_sub=
, 0,
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;&lt;variable_name&gt; &lt;value&gt;&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
N_(&quot;Subtract value from variable.&quot;),
<br>+ =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
0);
<br>+}
<br>+
<br>+GRUB_MOD_FINI(basic_math)
<br>+{
<br>+ =C2=A0grub_unregister_extcmd (cmd_add);
<br>+ =C2=A0grub_unregister_extcmd (cmd_sub);
<br>+}</span></div><div><div dir=3D"ltr" class=3D"m_2431333766601762890gmai=
l_signature" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div><br>-=
-<br>Regards,<br>Glenn Tanner</div></div></div></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000001ba4de058dd1abcd--

