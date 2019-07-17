Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hnnNu-0000Ru-LI
	for mharc-grub-devel@gnu.org; Wed, 17 Jul 2019 13:06:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34490)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <pozharovartyom@gmail.com>) id 1hnnNr-0000Rl-HT
 for grub-devel@gnu.org; Wed, 17 Jul 2019 13:06:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pozharovartyom@gmail.com>) id 1hnnNp-0004a4-C0
 for grub-devel@gnu.org; Wed, 17 Jul 2019 13:06:27 -0400
Received: from mail-yw1-xc30.google.com ([2607:f8b0:4864:20::c30]:43913)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pozharovartyom@gmail.com>)
 id 1hnnNn-0004Xr-H5
 for grub-devel@gnu.org; Wed, 17 Jul 2019 13:06:24 -0400
Received: by mail-yw1-xc30.google.com with SMTP id n205so10972702ywb.10
 for <grub-devel@gnu.org>; Wed, 17 Jul 2019 10:06:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=cioDiU75Qm7N1769hcOlY3GfYe8gFJHsXa4E6sYsGc8=;
 b=jotCh6mo44s3kpY9wOeM1seX2UgvXvEX1ozFfzQRcg7QXzkZHQ+jhOiWKGWgQKoVhy
 Vzk5hzoY9ysA7YGuH9yGBkTLPz+fW23Hga90pi4gwpPdaNzEY9OOaS3Wzgpg6rWjskuO
 eF6rXt204Co77PvpIXoJh03uZaqkQJe9XPOmB/b+YuUszQGpYFneq1Gd1QQ7MOvpRtE4
 znzZcbRfPFUiEmuNkxD7L/Yv7pjmSqumQg9iq4Tl/w5khprRpSH/WcWOTh+92FhDcOY/
 hMHrTERk5b2PF5WGLaIsWs4X0J+9EYYkQpEuIFjE7EZKIN9kjV4DaJRX8Mia8vjH0k3h
 uyYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=cioDiU75Qm7N1769hcOlY3GfYe8gFJHsXa4E6sYsGc8=;
 b=YZSX9htpq+74LUtfVJpuO4mLG/RlM3nzK7Bpqy4ZPRUfcF/v7mux3T3xQYjOBNear3
 V0QmVo44Vrsv+ogVb3UzfM23DbG9Xh+fZfakk2VMi+vPRcxnkVAA1pSE7kz3xF6yBmxF
 kdYZASbcGkTC7aZM13yuq00vY7OIscKdKmdNq5hu/UGCe7W2Da057MFccuzBZlhZ7hH0
 6+T3RJiVMxcIZq7DFek00r3zAydGXZx0bi2LTceAw0Rn8Wu8tr7mUo4svIdLhXPsmh/6
 wEfCXLA/MUM9y7jjuktM4Q6CnRcqoW56do+J0JLQRNVIauMgENTa5oskicVMDZKcKqA4
 pjkQ==
X-Gm-Message-State: APjAAAXph7TYwEQu5dEQaJlP9J6uGUiwUdR9D62oAyLX0uWpnjPG5UA1
 zLVlLLuncYJ9qvK/u1iAfsmrsbjGxOTdRgxsw/+peVxM
X-Google-Smtp-Source: APXvYqxvDFDCXMmQvtmhQnlmNkmY0f1euW5RwcNG9LtMuD5+9nBScoyRxKuQW+n8XS0w6jmkFbwcw5VxnMm7NDUYx1M=
X-Received: by 2002:a81:3308:: with SMTP id z8mr24290872ywz.298.1563383177682; 
 Wed, 17 Jul 2019 10:06:17 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.95.1563379213.16389.grub-devel@gnu.org>
In-Reply-To: <mailman.95.1563379213.16389.grub-devel@gnu.org>
From: Artyom Pozharov <pozharovartyom@gmail.com>
Date: Wed, 17 Jul 2019 20:06:06 +0300
Message-ID: <CANrL=y-NZ_GR8C4kifpbWVvKiW=MNLpeU598mx_4u81VNk7JSQ@mail.gmail.com>
Subject: Re: Grub-devel Digest, Vol 185, Issue 13
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000f422e5058de382b7"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::c30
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
X-List-Received-Date: Wed, 17 Jul 2019 17:06:29 -0000

--000000000000f422e5058de382b7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Sorry, do you know about my bug (Grub-installation to UEFI with HP 250 G6)?
I am worrying, because I have been waiting for answer a long time.

=D1=81=D1=80, 17 =D0=B8=D1=8E=D0=BB. 2019 =D0=B3., 19:01 <grub-devel-reques=
t@gnu.org>:

> Send Grub-devel mailing list submissions to
>         grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>         https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>         grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>         grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>    1. Re: [PATCH] grub-core/commands/basic_math.c: New commands to
>       perform basic math operations on variables
>       (Vladimir 'phcoder' Serbinenko)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Tue, 16 Jul 2019 21:48:51 +0200
> From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Subject: Re: [PATCH] grub-core/commands/basic_math.c: New commands to
>         perform basic math operations on variables
> Message-ID:
>         <
> CAEaD8JOTj9yDJMFSJKiWaHH4kJt1fgGoH+BqM-00626NkLsYyA@mail.gmail.com>
> Content-Type: text/plain; charset=3D"utf-8"
>
> On Tue, 16 Jul 2019, 19:15 glenn tanner, <glenntanner3@gmail.com> wrote:
>
> > Added new commands to add and subtract values from grub variables, was
> > desirable for automated testing. Compiled and tested under x86_64-efi.
> >
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index 474a63e68..c383f0157 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -2503,3 +2503,8 @@ module =3D {
> >   common =3D commands/i386/wrmsr.c;
> >   enable =3D x86;
> > };
> > +
> > +module =3D {
> > +  name =3D basic_math;
> > +  common =3D commands/basic_math.c;
> > +};
> > diff --git a/grub-core/commands/basic_math.c
> > b/grub-core/commands/basic_math.c
> > new file mode 100644
> > index 000000000..9337cd5b1
> > --- /dev/null
> > +++ b/grub-core/commands/basic_math.c
> > @@ -0,0 +1,134 @@
> > +/* basic_math.c - basic math functions.  */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2008,2009,2010  Free Software Foundation, Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +/* what any module needs */
> > +#include <grub/dl.h>
> > +#include <grub/misc.h>
> > +#include <grub/extcmd.h>
> > +#include <grub/i18n.h>
> > +#include <grub/mm.h>
> > +/* what my module needs */
> > +#include <grub/env.h>
> > +
> > +GRUB_MOD_LICENSE ("GPLv3+");
> > +
> > +static grub_err_t
> > +grub_cmd_add (grub_extcmd_context_t ctxt __attribute__ ((unused)), int
> > argc, char **args)
> > +{
> > +  unsigned int i;
> > +  int ret, value_int=3D0, arg_int=3D0, digit;
> > +  const char *value;
> > +  char buf[512];
> > +
> > +  if (argc !=3D 2)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable and value
> > required"));
> > +
> > +  value =3D grub_env_get (args[0]);
> > +  if (!value)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable must be
> > defined"));
> > +
> > +  for (i=3D0;i<grub_strlen(value);i++) {
> > +    if (grub_isdigit((int)value[i])) {
> > +      digit =3D value[i] - '0';
> > +      value_int =3D (10*value_int) + digit;
> >
> This should be grub_strtol and not custom loop
>
> > +    }
> > +  }
> > +
> > +  for (i=3D0;i<grub_strlen(args[1]);i++) {
> > +    if (grub_isdigit((int)args[1][i])) {
> > +      digit =3D args[1][i] - '0';
> > +      arg_int =3D (10*arg_int) + digit;
> > +    } else {
> > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Value must be a
> > positive interger"));
> > +    }
> > +  }
> > +
> > +  ret=3Dvalue_int+arg_int;
> > +  /* grub_printf ("%d\n", ret); */
> > +
> > +  grub_snprintf (buf, sizeof (buf), "%d", ret);
> > +  /* grub_printf ("%s\n", buf); */
> > +  grub_env_set (args[0], buf);
> > +  return 0;
> > +}
> > +
> > +static grub_err_t
> > +grub_cmd_sub (grub_extcmd_context_t ctxt __attribute__ ((unused)), int
> > argc, char **args)
> > +{
> > +  unsigned int i;
> > +  int ret, value_int=3D0, arg_int=3D0, digit;
> > +  const char *value;
> > +  char buf[512];
> > +
> > +  if (argc !=3D 2)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable and value
> > required"));
> > +
> > +  value =3D grub_env_get (args[0]);
> > +  if (!value)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Variable must be
> > defined"));
> > +
> > +  for (i=3D0;i<grub_strlen(value);i++) {
> > +    if (grub_isdigit((int)value[i])) {
> > +      digit =3D value[i] - '0';
> > +      value_int =3D (10*value_int) + digit;
> > +    }
> > +  }
> > +
> > +  for (i=3D0;i<grub_strlen(args[1]);i++) {
> > +    if (grub_isdigit((int)args[1][i])) {
> > +      digit =3D args[1][i] - '0';
> > +      arg_int =3D (10*arg_int) + digit;
> > +    } else {
> > +      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Value must be a
> > positive interger"));
> > +    }
> > +  }
> > +
> > +  if (arg_int > value_int)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Result may not be
> > negitive"));
> > +
> > +  ret=3Dvalue_int-arg_int;
> > +  /* grub_printf ("%d\n", ret); */
> > +
> > +  grub_snprintf (buf, sizeof (buf), "%d", ret);
> > +  /* grub_printf ("%s\n", buf); */
> > +  grub_env_set (args[0], buf);
> > +  return 0;
> > +}
> > +
> > +static grub_extcmd_t cmd_add, cmd_sub;
> > +
> >
> > +GRUB_MOD_INIT(basic_math)
> > +{
> > +  cmd_add =3D
> > +    grub_register_extcmd ("add", grub_cmd_add, 0,
> > +                         N_("<variable_name> <value>"),
> > +                         N_("Add value to variable."),
> > +                         0);
> > +  cmd_sub =3D
> > +    grub_register_extcmd ("sub", grub_cmd_sub, 0,
> > +                         N_("<variable_name> <value>"),
> > +                         N_("Subtract value from variable."),
> > +                         0);
> > +}
> > +
> > +GRUB_MOD_FINI(basic_math)
> > +{
> > +  grub_unregister_extcmd (cmd_add);
> > +  grub_unregister_extcmd (cmd_sub);
> > +}
> >
> > --
> > Regards,
> > Glenn Tanner
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> -------------- next part --------------
> An HTML attachment was scrubbed...
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20190716/c23d53=
29/attachment.html
> >
>
> ------------------------------
>
> Subject: Digest Footer
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> ------------------------------
>
> End of Grub-devel Digest, Vol 185, Issue 13
> *******************************************
>

--000000000000f422e5058de382b7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Sorry, do you know about my bug (Grub-installation to UEF=
I with HP 250 G6)? I am worrying, because I have been waiting for answer a =
long time.</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gm=
ail_attr">=D1=81=D1=80, 17 =D0=B8=D1=8E=D0=BB. 2019 =D0=B3., 19:01  &lt;<a =
href=3D"mailto:grub-devel-request@gnu.org">grub-devel-request@gnu.org</a>&g=
t;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">Send Grub-devel mailing list su=
bmissions to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel@gnu.org" target=3D=
"_blank" rel=3D"noreferrer">grub-devel@gnu.org</a><br>
<br>
To subscribe or unsubscribe via the World Wide Web, visit<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://lists.gnu.org/mailman/listin=
fo/grub-devel" rel=3D"noreferrer noreferrer" target=3D"_blank">https://list=
s.gnu.org/mailman/listinfo/grub-devel</a><br>
or, via email, send a message with subject or body &#39;help&#39; to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-request@gnu.org" t=
arget=3D"_blank" rel=3D"noreferrer">grub-devel-request@gnu.org</a><br>
<br>
You can reach the person managing the list at<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-owner@gnu.org" tar=
get=3D"_blank" rel=3D"noreferrer">grub-devel-owner@gnu.org</a><br>
<br>
When replying, please edit your Subject line so it is more specific<br>
than &quot;Re: Contents of Grub-devel digest...&quot;<br>
<br>
<br>
Today&#39;s Topics:<br>
<br>
=C2=A0 =C2=A01. Re: [PATCH] grub-core/commands/basic_math.c: New commands t=
o<br>
=C2=A0 =C2=A0 =C2=A0 perform basic math operations on variables<br>
=C2=A0 =C2=A0 =C2=A0 (Vladimir &#39;phcoder&#39; Serbinenko)<br>
<br>
<br>
----------------------------------------------------------------------<br>
<br>
Message: 1<br>
Date: Tue, 16 Jul 2019 21:48:51 +0200<br>
From: &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mail=
to:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.co=
m</a>&gt;<br>
To: The development of GRUB 2 &lt;<a href=3D"mailto:grub-devel@gnu.org" tar=
get=3D"_blank" rel=3D"noreferrer">grub-devel@gnu.org</a>&gt;<br>
Subject: Re: [PATCH] grub-core/commands/basic_math.c: New commands to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 perform basic math operations on variables<br>
Message-ID:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;<a href=3D"mailto:CAEaD8JOTj9yDJMFSJKiWaHH4=
kJt1fgGoH%2BBqM-00626NkLsYyA@mail.gmail.com" target=3D"_blank" rel=3D"noref=
errer">CAEaD8JOTj9yDJMFSJKiWaHH4kJt1fgGoH+BqM-00626NkLsYyA@mail.gmail.com</=
a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;utf-8&quot;<br>
<br>
On Tue, 16 Jul 2019, 19:15 glenn tanner, &lt;<a href=3D"mailto:glenntanner3=
@gmail.com" target=3D"_blank" rel=3D"noreferrer">glenntanner3@gmail.com</a>=
&gt; wrote:<br>
<br>
&gt; Added new commands to add and subtract values from grub variables, was=
<br>
&gt; desirable for automated testing. Compiled and tested under x86_64-efi.=
<br>
&gt;<br>
&gt; diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def=
<br>
&gt; index 474a63e68..c383f0157 100644<br>
&gt; --- a/grub-core/Makefile.core.def<br>
&gt; +++ b/grub-core/Makefile.core.def<br>
&gt; @@ -2503,3 +2503,8 @@ module =3D {<br>
&gt;=C2=A0 =C2=A0common =3D commands/i386/wrmsr.c;<br>
&gt;=C2=A0 =C2=A0enable =3D x86;<br>
&gt; };<br>
&gt; +<br>
&gt; +module =3D {<br>
&gt; +=C2=A0 name =3D basic_math;<br>
&gt; +=C2=A0 common =3D commands/basic_math.c;<br>
&gt; +};<br>
&gt; diff --git a/grub-core/commands/basic_math.c<br>
&gt; b/grub-core/commands/basic_math.c<br>
&gt; new file mode 100644<br>
&gt; index 000000000..9337cd5b1<br>
&gt; --- /dev/null<br>
&gt; +++ b/grub-core/commands/basic_math.c<br>
&gt; @@ -0,0 +1,134 @@<br>
&gt; +/* basic_math.c - basic math functions.=C2=A0 */<br>
&gt; +/*<br>
&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt; + *=C2=A0 Copyright (C) 2008,2009,2010=C2=A0 Free Software Foundation,=
 Inc.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or modify=
<br>
&gt; + *=C2=A0 it under the terms of the GNU General Public License as publ=
ished by<br>
&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Licens=
e, or<br>
&gt; + *=C2=A0 (at your option) any later version.<br>
&gt; + *<br>
&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty =
of<br>
&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 S=
ee the<br>
&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt; + *<br>
&gt; + *=C2=A0 You should have received a copy of the GNU General Public Li=
cense<br>
&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
&gt; + */<br>
&gt; +<br>
&gt; +/* what any module needs */<br>
&gt; +#include &lt;grub/dl.h&gt;<br>
&gt; +#include &lt;grub/misc.h&gt;<br>
&gt; +#include &lt;grub/extcmd.h&gt;<br>
&gt; +#include &lt;grub/i18n.h&gt;<br>
&gt; +#include &lt;grub/mm.h&gt;<br>
&gt; +/* what my module needs */<br>
&gt; +#include &lt;grub/env.h&gt;<br>
&gt; +<br>
&gt; +GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +grub_cmd_add (grub_extcmd_context_t ctxt __attribute__ ((unused)), in=
t<br>
&gt; argc, char **args)<br>
&gt; +{<br>
&gt; +=C2=A0 unsigned int i;<br>
&gt; +=C2=A0 int ret, value_int=3D0, arg_int=3D0, digit;<br>
&gt; +=C2=A0 const char *value;<br>
&gt; +=C2=A0 char buf[512];<br>
&gt; +<br>
&gt; +=C2=A0 if (argc !=3D 2)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;Vari=
able and value<br>
&gt; required&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 value =3D grub_env_get (args[0]);<br>
&gt; +=C2=A0 if (!value)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;Vari=
able must be<br>
&gt; defined&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 for (i=3D0;i&lt;grub_strlen(value);i++) {<br>
&gt; +=C2=A0 =C2=A0 if (grub_isdigit((int)value[i])) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 digit =3D value[i] - &#39;0&#39;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 value_int =3D (10*value_int) + digit;<br>
&gt;<br>
This should be grub_strtol and not custom loop<br>
<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 for (i=3D0;i&lt;grub_strlen(args[1]);i++) {<br>
&gt; +=C2=A0 =C2=A0 if (grub_isdigit((int)args[1][i])) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 digit =3D args[1][i] - &#39;0&#39;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 arg_int =3D (10*arg_int) + digit;<br>
&gt; +=C2=A0 =C2=A0 } else {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&qu=
ot;Value must be a<br>
&gt; positive interger&quot;));<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 ret=3Dvalue_int+arg_int;<br>
&gt; +=C2=A0 /* grub_printf (&quot;%d\n&quot;, ret); */<br>
&gt; +<br>
&gt; +=C2=A0 grub_snprintf (buf, sizeof (buf), &quot;%d&quot;, ret);<br>
&gt; +=C2=A0 /* grub_printf (&quot;%s\n&quot;, buf); */<br>
&gt; +=C2=A0 grub_env_set (args[0], buf);<br>
&gt; +=C2=A0 return 0;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_err_t<br>
&gt; +grub_cmd_sub (grub_extcmd_context_t ctxt __attribute__ ((unused)), in=
t<br>
&gt; argc, char **args)<br>
&gt; +{<br>
&gt; +=C2=A0 unsigned int i;<br>
&gt; +=C2=A0 int ret, value_int=3D0, arg_int=3D0, digit;<br>
&gt; +=C2=A0 const char *value;<br>
&gt; +=C2=A0 char buf[512];<br>
&gt; +<br>
&gt; +=C2=A0 if (argc !=3D 2)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;Vari=
able and value<br>
&gt; required&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 value =3D grub_env_get (args[0]);<br>
&gt; +=C2=A0 if (!value)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;Vari=
able must be<br>
&gt; defined&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 for (i=3D0;i&lt;grub_strlen(value);i++) {<br>
&gt; +=C2=A0 =C2=A0 if (grub_isdigit((int)value[i])) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 digit =3D value[i] - &#39;0&#39;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 value_int =3D (10*value_int) + digit;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 for (i=3D0;i&lt;grub_strlen(args[1]);i++) {<br>
&gt; +=C2=A0 =C2=A0 if (grub_isdigit((int)args[1][i])) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 digit =3D args[1][i] - &#39;0&#39;;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 arg_int =3D (10*arg_int) + digit;<br>
&gt; +=C2=A0 =C2=A0 } else {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&qu=
ot;Value must be a<br>
&gt; positive interger&quot;));<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 if (arg_int &gt; value_int)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;Resu=
lt may not be<br>
&gt; negitive&quot;));<br>
&gt; +<br>
&gt; +=C2=A0 ret=3Dvalue_int-arg_int;<br>
&gt; +=C2=A0 /* grub_printf (&quot;%d\n&quot;, ret); */<br>
&gt; +<br>
&gt; +=C2=A0 grub_snprintf (buf, sizeof (buf), &quot;%d&quot;, ret);<br>
&gt; +=C2=A0 /* grub_printf (&quot;%s\n&quot;, buf); */<br>
&gt; +=C2=A0 grub_env_set (args[0], buf);<br>
&gt; +=C2=A0 return 0;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static grub_extcmd_t cmd_add, cmd_sub;<br>
&gt; +<br>
&gt;<br>
&gt; +GRUB_MOD_INIT(basic_math)<br>
&gt; +{<br>
&gt; +=C2=A0 cmd_add =3D<br>
&gt; +=C2=A0 =C2=A0 grub_register_extcmd (&quot;add&quot;, grub_cmd_add, 0,=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0N_(&quot;&lt;variable_name&gt; &lt;value&gt;&quot;),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0N_(&quot;Add value to variable.&quot;),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A00);<br>
&gt; +=C2=A0 cmd_sub =3D<br>
&gt; +=C2=A0 =C2=A0 grub_register_extcmd (&quot;sub&quot;, grub_cmd_sub, 0,=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0N_(&quot;&lt;variable_name&gt; &lt;value&gt;&quot;),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0N_(&quot;Subtract value from variable.&quot;),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A00);<br>
&gt; +}<br>
&gt; +<br>
&gt; +GRUB_MOD_FINI(basic_math)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_unregister_extcmd (cmd_add);<br>
&gt; +=C2=A0 grub_unregister_extcmd (cmd_sub);<br>
&gt; +}<br>
&gt;<br>
&gt; --<br>
&gt; Regards,<br>
&gt; Glenn Tanner<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
&gt;<br>
-------------- next part --------------<br>
An HTML attachment was scrubbed...<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20190716/c23d5329/attachment.html" rel=3D"noreferrer noreferrer" target=
=3D"_blank">https://lists.gnu.org/archive/html/grub-devel/attachments/20190=
716/c23d5329/attachment.html</a>&gt;<br>
<br>
------------------------------<br>
<br>
Subject: Digest Footer<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
<br>
<br>
------------------------------<br>
<br>
End of Grub-devel Digest, Vol 185, Issue 13<br>
*******************************************<br>
</blockquote></div>

--000000000000f422e5058de382b7--

