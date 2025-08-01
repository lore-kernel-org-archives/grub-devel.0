Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EF6B7C87FCB
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 13:52:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhqBA-0005Ep-Ph; Fri, 01 Aug 2025 09:52:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uhqB8-00051j-D1
 for grub-devel@gnu.org; Fri, 01 Aug 2025 09:52:10 -0400
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uhqB6-0004er-Bj
 for grub-devel@gnu.org; Fri, 01 Aug 2025 09:52:10 -0400
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-55b7e35a452so2458742e87.2
 for <grub-devel@gnu.org>; Fri, 01 Aug 2025 06:52:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754056326; x=1754661126; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=a7NMzHFAWbzlQ4Vs3NTXgSk2kxUOZOiHEVB8LAITc1s=;
 b=aI/w//ktzs9/XTMs0p0i0xkbP91prDrtSka60FV0OXuIe5CawP4OSztr9SM24KQUPc
 V4EMQP/3JjtgInqkALqSFFRsIEjeYYE2o+HK9UMDGG9DXckDP64PZjAfL7XPUHlIpzdn
 3U4Iw9NWKyBDlzgw1AIi9BAxLiskkJVKPW8Yx2Y/SRam3XRdu883jUqfJTpaUGth8cRe
 vsuBdtg+Xo6NUHrGBpxehrvnI7Uld3fBdAUg/xsRoo1chFYG6Kpf0BGniaYj1lxOcyye
 mk6Mm88CzjmMsIUw9jOMZBTnVILkfZ/I2hk6SvYKKVYQXBsvpG2UYKedKgGy17IDZGNQ
 cjUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754056326; x=1754661126;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=a7NMzHFAWbzlQ4Vs3NTXgSk2kxUOZOiHEVB8LAITc1s=;
 b=SErhEXFEWGGVM1i8eJGEcXSEOh3d8Vos411einuQhHzo9LcoaQ/Muz9H9fNOSKCPBF
 vIuzFOfMxi4rO69fgN1ZGcN1WqPaSnf5fDq4lJrbvbH1zR9VLN+xzGLszaFAX2ikSo+x
 6PyDrRwq36NSBB1cU+FxjEt3L3ekhHzKkTNWVW0MTOiMOPCQKRAPezoJwSXMUrO1HiF7
 x4MGbo/i5uB0a/MOP1znvFTyPxbmVTH4InP27jzAo16brJzKM64qxWRQ554oAdmkzBZ5
 BelMB9mQ3eUSuLEQnF2sG3jXfQ44RN589cbyR4Rxs5x2YACSwPWsxRib7jBxxk9Ll8jF
 ocrw==
X-Gm-Message-State: AOJu0Yz0YNt8lLpUq2DZOjuSmwdHKcBc9tzlGdg0UX7wxzFGReHWh+BF
 yBOFXqVKkbfNNux0e4m9BiRTblTD8P40YowLwkPviqLz7xQXUZbQdPqFrQ0DI16g0rC91OQtsTK
 fbfTCAbeVb+Dg/E01yNTCsjOOFHwMORg=
X-Gm-Gg: ASbGncuH+YlA/X4BEB+KBZN0gMPyFuABrbWyEWY6oL4MOKh9eJndWMANDh04ukfnhPE
 p0V1XAxesg/essUMT7/jT3jJtBxLoAGKN4UpxFk0bhlb9Ze3PXT36cJKCyTsluqlaiqw2E54Y4W
 FA12MZshtByXpWAyilFrNDxpl7HtB7TJKQH21xejJT9iab/nH7OEv3LKKXdEIC07G5RlVnJ1d95
 smA8M7N
X-Google-Smtp-Source: AGHT+IH5lo8kfAfipL0xymMlVrSKXBHnuXptoOMJMT72cMBrCPmt5KgYJNMPEEuvWpXUNrK6etzQCXY5jMuUCHLqxeE=
X-Received: by 2002:a05:6512:6d2:b0:55b:8253:2cbe with SMTP id
 2adb3069b0e04-55b82532e68mr3024422e87.42.1754056326023; Fri, 01 Aug 2025
 06:52:06 -0700 (PDT)
MIME-Version: 1.0
References: <20250727015436.250101-1-alec.r.brown@oracle.com>
 <20250727015436.250101-2-alec.r.brown@oracle.com>
In-Reply-To: <20250727015436.250101-2-alec.r.brown@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 1 Aug 2025 16:51:54 +0300
X-Gm-Features: Ac12FXweTWHRplfh9JLmhphjNoCfvTA4apRmXHFznXWQ2Vhv3Fnd0SLmP-D2FQc
Message-ID: <CAEaD8JPZJ7+Dz0YWU-sqAPmTubTpRTYVyyi_7ti-BZsoAYvn2g@mail.gmail.com>
Subject: Re: [PATCH v5 1/5] kern/misc: Implement grub_strtok()
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>, 
 Leo Sandoval <lsandova@redhat.com>, Marta Lewandowska <mlewando@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8879537380278352880=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8879537380278352880==
Content-Type: multipart/alternative; boundary="0000000000003a8fd2063b4e10c5"

--0000000000003a8fd2063b4e10c5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please don't put it into kernel unless it's used by the kernel. lib/ would
be a better fit

Regards
Vladimir 'phcoder' Serbinenko

Le dim. 27 juil. 2025, 04:54, Alec Brown <alec.r.brown@oracle.com> a =C3=A9=
crit :

> Add the functions grub_strtok() and grub_strtok_r() to help parse strings
> into
> tokens separated by characters in the 'delim' parameter. These functions
> are
> present in gnulib but calling them directly from the gnulib code is quite
> challenging since the call "#include <string.h>" would include the header
> file
> grub-core/lib/posix_wrap/string.h instead of grub-core/lib/gnulib/string.=
h,
> where strtok() and strtok_r() are declared. Since this overlap is quite
> problematic, the simpler solution was to implement the code in the GRUB
> based
> on gnulib's implementation. For more information on these functions, visi=
t
> the
> Linux Programmer's Manual("man strtok").
>
> Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
> ---
>  grub-core/kern/misc.c | 62 +++++++++++++++++++++++++++++++++++++++++++
>  include/grub/misc.h   |  3 +++
>  2 files changed, 65 insertions(+)
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 2b7922393..258f91893 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -401,6 +401,68 @@ grub_strword (const char *haystack, const char
> *needle)
>    return 0;
>  }
>
> +char *
> +grub_strtok_r (char *s, const char *delim, char **save_ptr)
> +{
> +  char *token;
> +  const char *c;
> +  bool is_delim;
> +
> +  if (s =3D=3D NULL)
> +    s =3D *save_ptr;
> +
> +  /* Scan leading delimiters. */
> +  while (*s !=3D '\0')
> +    {
> +      is_delim =3D false;
> +      for (c =3D delim; *c !=3D '\0'; c++)
> +       {
> +         if (*s =3D=3D *c)
> +           {
> +             is_delim =3D true;
> +             break;
> +           }
> +       }
> +      if (is_delim =3D=3D true)
> +       s++;
> +      else
> +       break;
> +    }
> +
> +  if (*s =3D=3D '\0')
> +    {
> +      *save_ptr =3D s;
> +      return NULL;
> +    }
> +
> +  /* Find the end of the token. */
> +  token =3D s;
> +  while (*s !=3D '\0')
> +    {
> +      for (c =3D delim; *c !=3D '\0'; c++)
> +       {
> +         if (*s =3D=3D *c)
> +           {
> +             *s =3D '\0';
> +             *save_ptr =3D s + 1;
> +             return token;
> +           }
> +       }
> +      s++;
> +    }
> +
> +  *save_ptr =3D s;
> +  return token;
> +}
> +
> +char *
> +grub_strtok (char *s, const char *delim)
> +{
> +  static char *last;
> +
> +  return grub_strtok_r (s, delim, &last);
> +}
> +
>  int
>  grub_isspace (int c)
>  {
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index e087e7b3e..9522d7305 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -126,6 +126,9 @@ char *EXPORT_FUNC(grub_strchr) (const char *s, int c)=
;
>  char *EXPORT_FUNC(grub_strrchr) (const char *s, int c);
>  int EXPORT_FUNC(grub_strword) (const char *s, const char *w);
>
> +char *EXPORT_FUNC(grub_strtok_r) (char *s, const char *delim, char
> **save_ptr);
> +char *EXPORT_FUNC(grub_strtok) (char *s, const char *delim);
> +
>  /* Copied from gnulib.
>     Written by Bruno Haible <bruno@clisp.org>, 2005. */
>  static inline char *
> --
> 2.27.0
>
>

--0000000000003a8fd2063b4e10c5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Please don&#39;t put it into kernel unless it&#39;s =
used by the kernel. lib/ would be a better fit</div><div><br></div><div dat=
a-smartmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbi=
nenko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container"><=
div dir=3D"ltr" class=3D"gmail_attr">Le dim. 27 juil. 2025, 04:54, Alec Bro=
wn &lt;<a href=3D"mailto:alec.r.brown@oracle.com">alec.r.brown@oracle.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Add the =
functions grub_strtok() and grub_strtok_r() to help parse strings into<br>
tokens separated by characters in the &#39;delim&#39; parameter. These func=
tions are<br>
present in gnulib but calling them directly from the gnulib code is quite<b=
r>
challenging since the call &quot;#include &lt;string.h&gt;&quot; would incl=
ude the header file<br>
grub-core/lib/posix_wrap/string.h instead of grub-core/lib/gnulib/string.h,=
<br>
where strtok() and strtok_r() are declared. Since this overlap is quite<br>
problematic, the simpler solution was to implement the code in the GRUB bas=
ed<br>
on gnulib&#39;s implementation. For more information on these functions, vi=
sit the<br>
Linux Programmer&#39;s Manual(&quot;man strtok&quot;).<br>
<br>
Signed-off-by: Alec Brown &lt;<a href=3D"mailto:alec.r.brown@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">alec.r.brown@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/misc.c | 62 ++++++++++++++++++++++++++++++++++++++++++=
+<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0|=C2=A0 3 +++<br>
=C2=A02 files changed, 65 insertions(+)<br>
<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 2b7922393..258f91893 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -401,6 +401,68 @@ grub_strword (const char *haystack, const char *needle=
)<br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
+char *<br>
+grub_strtok_r (char *s, const char *delim, char **save_ptr)<br>
+{<br>
+=C2=A0 char *token;<br>
+=C2=A0 const char *c;<br>
+=C2=A0 bool is_delim;<br>
+<br>
+=C2=A0 if (s =3D=3D NULL)<br>
+=C2=A0 =C2=A0 s =3D *save_ptr;<br>
+<br>
+=C2=A0 /* Scan leading delimiters. */<br>
+=C2=A0 while (*s !=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 is_delim =3D false;<br>
+=C2=A0 =C2=A0 =C2=A0 for (c =3D delim; *c !=3D &#39;\0&#39;; c++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*s =3D=3D *c)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_delim =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (is_delim =3D=3D true)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0s++;<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (*s =3D=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *save_ptr =3D s;<br>
+=C2=A0 =C2=A0 =C2=A0 return NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 /* Find the end of the token. */<br>
+=C2=A0 token =3D s;<br>
+=C2=A0 while (*s !=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 for (c =3D delim; *c !=3D &#39;\0&#39;; c++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*s =3D=3D *c)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*s =3D &#39;\0&#39;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*save_ptr =3D s + 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return token;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 s++;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 *save_ptr =3D s;<br>
+=C2=A0 return token;<br>
+}<br>
+<br>
+char *<br>
+grub_strtok (char *s, const char *delim)<br>
+{<br>
+=C2=A0 static char *last;<br>
+<br>
+=C2=A0 return grub_strtok_r (s, delim, &amp;last);<br>
+}<br>
+<br>
=C2=A0int<br>
=C2=A0grub_isspace (int c)<br>
=C2=A0{<br>
diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
index e087e7b3e..9522d7305 100644<br>
--- a/include/grub/misc.h<br>
+++ b/include/grub/misc.h<br>
@@ -126,6 +126,9 @@ char *EXPORT_FUNC(grub_strchr) (const char *s, int c);<=
br>
=C2=A0char *EXPORT_FUNC(grub_strrchr) (const char *s, int c);<br>
=C2=A0int EXPORT_FUNC(grub_strword) (const char *s, const char *w);<br>
<br>
+char *EXPORT_FUNC(grub_strtok_r) (char *s, const char *delim, char **save_=
ptr);<br>
+char *EXPORT_FUNC(grub_strtok) (char *s, const char *delim);<br>
+<br>
=C2=A0/* Copied from gnulib.<br>
=C2=A0 =C2=A0 Written by Bruno Haible &lt;<a href=3D"mailto:bruno@clisp.org=
" target=3D"_blank" rel=3D"noreferrer">bruno@clisp.org</a>&gt;, 2005. */<br=
>
=C2=A0static inline char *<br>
-- <br>
2.27.0<br>
<br>
</blockquote></div>

--0000000000003a8fd2063b4e10c5--


--===============8879537380278352880==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8879537380278352880==--

