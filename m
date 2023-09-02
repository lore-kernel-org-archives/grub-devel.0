Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3638CC71153
	for <grub-devel@archiver.kernel.org>; Sat,  2 Sep 2023 20:03:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qcWq7-0004rD-5e; Sat, 02 Sep 2023 16:03:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qcWq5-0004if-6V
 for grub-devel@gnu.org; Sat, 02 Sep 2023 16:03:25 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qcWq2-0002ZL-PP
 for grub-devel@gnu.org; Sat, 02 Sep 2023 16:03:24 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-401bdff4cb4so2138805e9.3
 for <grub-devel@gnu.org>; Sat, 02 Sep 2023 13:03:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1693685000; x=1694289800; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=LEwHsQ/t49MSMZiOYYRAMSHiXnho5lz6ayjAJ/rc5zA=;
 b=rrm4qx6rgKDds/CtmcNEQCfvVFEMJUgvorWbaGzTEgl3HUUACAN59KdKnmK1u3qeaU
 Xkpa40cHjSAOIuEetqn8yYdbrDhDmSPJXn6FrLMqXKHTOo3ptnqwFIB8pbDPqlHx70dW
 u11EOKunRgcMVXUJIupgt6epni4rh4f07tEUbRgp1s3DNSuTkgmFptDvMo2fOwxoVwan
 vB0gFvgtyKLhJa4vbbsYSbWP/AygACjAJPdG69WNQPL2rVXdQv6WzYExyy6QotRcMrsF
 Yik/akMn9EmSJiUPg4Vr96WstORpkJkuRxkESHbO6oh1JY2cWURDEOjbCrakDQfIT362
 lGCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693685000; x=1694289800;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LEwHsQ/t49MSMZiOYYRAMSHiXnho5lz6ayjAJ/rc5zA=;
 b=ho9K3z3/bt2xnIPq4qTVx2sHqzOOZGActeQgVi6jSzpiHZdltQDsx/5XpEpWxIUqvI
 qhF/WVxvqBpY/nkxoxDBwgZ9w3Qcqs5lRWudeaxF+dUsDAYlrXJzrcir4ex69VGNrpAD
 QF+kMGsRp4Jv0UNNnSJd3qkpxyZj1yRxSLA5454dYKF+eS+DMH3TbUZXYa7xddblx3c2
 3ARtEZG4EyBMofQu6AN3XHPzEo+Oh7BttH+DMrErGBEmep2+ccgK2PiQyy9ZHkqUgnmu
 tfaYqgrJiO2tpJ6R66Ii5CwCDa0ITvI5SLyO3z0LpZ1yLlHJ/C6ZZsYn4U/1txQDyavO
 1/Rw==
X-Gm-Message-State: AOJu0YyjHWgJNeOO9LpsFiH4vNgOM7Y9MIfwY920fVVdaizIyAT6fSKa
 u0it5r1l2/iO+Jxih7833G0Sk/JaFhf5IC6br5oYpZBhzJ8TnQ==
X-Google-Smtp-Source: AGHT+IFwDLAoav3t074xV+XOISFT/gfyLHM5lsej1DYHGG+7Cl3+7Ohy/hmJxvrfQBX9l7iv2DzpxxcCSg73LXAoupI=
X-Received: by 2002:a05:600c:ac3:b0:401:bbeb:97c4 with SMTP id
 c3-20020a05600c0ac300b00401bbeb97c4mr4618894wmr.37.1693684999812; Sat, 02 Sep
 2023 13:03:19 -0700 (PDT)
MIME-Version: 1.0
References: <20230902021624.3518323-1-development@efficientek.com>
In-Reply-To: <20230902021624.3518323-1-development@efficientek.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 2 Sep 2023 22:03:08 +0200
Message-ID: <CAEaD8JPjW9hLBX1_h+mOP4YLtROVkUbXmis=9-swqr91sUuf8Q@mail.gmail.com>
Subject: Re: [PATCH] misc: Set grub_errno on all failures in grub_xvasprintf()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32f.google.com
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
Content-Type: multipart/mixed; boundary="===============4409913344360873657=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4409913344360873657==
Content-Type: multipart/alternative; boundary="000000000000c67c87060465c4a0"

--000000000000c67c87060465c4a0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2 problems:
1) Did you audit that all call places either clear or propagate error?
2) We use standard error message "out of memory". This allows it to be
translated and not be too technical.

Le sam. 2 sept. 2023, 04:17, Glenn Washburn <development@efficientek.com> a
=C3=A9crit :

> When failing to allocate the preallocate buffer, grub_xvasprintf()
> returns NULL, but does not set grub_errno. Returning NULL is sufficient
> for a caller to determine there was an error. However, some usages of
> grub_xvasprintf() check for a NULL return value and then return
> grub_errno, which could return some previously set error code or
> potentially even a success code.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/kern/misc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index b57249acb81b..afb41bd63a6a 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -1232,6 +1232,7 @@ grub_xvasprintf (const char *fmt, va_list ap)
>        if (!ret)
>         {
>           free_printf_args (&args);
> +         grub_error (GRUB_ERR_OUT_OF_MEMORY, "grub_xvasprintf failed to
> allocate memory of size %" PRIuGRUB_SIZE, as);
>           return NULL;
>         }
>
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000c67c87060465c4a0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>2 problems:</div><div dir=3D"auto">1) Did you audit =
that all call places either clear or propagate error?</div><div dir=3D"auto=
">2) We use standard error message &quot;out of memory&quot;. This allows i=
t to be translated and not be too technical.<br><br><div class=3D"gmail_quo=
te" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 2 sept. 2023=
, 04:17, Glenn Washburn &lt;<a href=3D"mailto:development@efficientek.com">=
development@efficientek.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">When failing to allocate the preallocate buffer, grub_=
xvasprintf()<br>
returns NULL, but does not set grub_errno. Returning NULL is sufficient<br>
for a caller to determine there was an error. However, some usages of<br>
grub_xvasprintf() check for a NULL return value and then return<br>
grub_errno, which could return some previously set error code or<br>
potentially even a success code.<br>
<br>
Signed-off-by: Glenn Washburn &lt;<a href=3D"mailto:development@efficientek=
.com" target=3D"_blank" rel=3D"noreferrer">development@efficientek.com</a>&=
gt;<br>
---<br>
=C2=A0grub-core/kern/misc.c | 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index b57249acb81b..afb41bd63a6a 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -1232,6 +1232,7 @@ grub_xvasprintf (const char *fmt, va_list ap)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!ret)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 free_printf_args (&amp;args);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_OUT_OF_MEMORY, &quo=
t;grub_xvasprintf failed to allocate memory of size %&quot; PRIuGRUB_SIZE, =
as);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return NULL;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-- <br>
2.34.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000c67c87060465c4a0--


--===============4409913344360873657==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4409913344360873657==--

