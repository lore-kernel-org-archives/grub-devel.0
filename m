Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A863C103E2E7
	for <grub-devel@archiver.kernel.org>; Wed, 11 Mar 2026 22:16:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0RqO-000373-Sr; Wed, 11 Mar 2026 18:15:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0RqM-00031Z-Jx
 for grub-devel@gnu.org; Wed, 11 Mar 2026 18:15:54 -0400
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1w0RqK-0005fh-Bw
 for grub-devel@gnu.org; Wed, 11 Mar 2026 18:15:54 -0400
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-b940f962a82so46985866b.2
 for <grub-devel@gnu.org>; Wed, 11 Mar 2026 15:15:50 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773267349; cv=none;
 d=google.com; s=arc-20240605;
 b=Oox0MvEQZCnimmlpvfJyG18SWlP1r2/PF7tYh4vpKWykT/hReUlJA2KdT7keT71HkD
 EGKNOufi2Y1HR8NVAWitFPMfRrW+s/TVmvF1sCZ5cgttNtxfymiZxijfAJuOM5roffJv
 sobtj1Gx8DRkLQQ/KLd7Hw0I7g1dco44FJzz3GFTJxF93auO7bnej4gDTRo4wOv2T7kc
 htvTy7nNNj+iqZczE1X6H4QXKzP5BPJfynlr8UW7LQabra4eihy0FBsVomMO6xCVZd3T
 zUPrXGYM822krG4G0JjZB1flOw3QHc2fGLWl88/3cRCdzj+3nyB5mljqrZIF5aAbuoKv
 zthA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=5zUnEyNwraSyuvh21uqUHJgwFctQc4mh8pmMsPjC0ww=;
 fh=m5jCd5M6XKI1NXz/oOQr2flQneyuOwwHDX8JRqvh6QU=;
 b=B/zGZjlh3BENBrJKKk5+x8HQwh7rZWmSmWJ1A/Q/Gx0AtXLUb6/7PvCj1oZpO7EqIe
 X75Zq2MZiK323iIdm2qzKWhd68CTgupOJNL7WMThLCPx/sOhFBahbEUwTnS5jczLfnvt
 ahJQmKmTXPNueZsX/pHgYFGX1MAi23mCFm/Equshg859a2i/n560M0h5DJdwu2y8SvoS
 OqvJYxofDfUBm+CjZW7notDbvbayI6clz00PXtVVil2xJARPzzVSvBQF9SOkrRXzpzKS
 iU8RkKIch5egJJ3cxcs8+SDuGNiIvPUjbfk+hi6D6TqfK8wjOzMTP6UErN1djUzccmWp
 FVHw==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773267349; x=1773872149; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=5zUnEyNwraSyuvh21uqUHJgwFctQc4mh8pmMsPjC0ww=;
 b=kKYJ7k17B8Jw8BsMuf+/TkPlycsXgJ/GVAvamrhp2KZUjsCNQbtlwX1iCdc3Su7Hts
 zumWTIIej6YCssNryJDTT+TrOwjmT5R7qXI+yDGW1vJe+H5epJXpPsMy89yTq9oNEObU
 IGwPaZX2QGI3ihxnCg7sRHb2zKTWW1dHXTAbCi9OfTfPLk0zrRMVJiDCE9ye+nsQ6tGE
 psqjewDhCgMIYLkPnusGxca9jYgJSCq+u+6xIjI4Z35zK4x7EPyBgNstTjx5mYarkHlk
 a92gtfSHKo8lD3KtbNdA/xYEhXE89svCZ9KlrIyc8qjL8Ohq6wr15OJedhh/TXAWuK0o
 g5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1773267349; x=1773872149;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5zUnEyNwraSyuvh21uqUHJgwFctQc4mh8pmMsPjC0ww=;
 b=U9VJLfWVf52vvKJ1U/rJHFfuhgPzRziZ6uPxINPae6YoSAxcKasaF0YWD1R4Rq+knw
 sW1fQBGs2jJbfaiPzsLdem06srr53ROL4O3RV3MVuszRga+eaNWKPLOB9HCEW9hNbF5j
 MEVKH/hhDXD0Chh6uyp0WXC4lUjB7c+KgaEJq9kuJtGp8VmbnN8lLq2anLguhIpsqlo/
 +TaiOXnKq8nmX+lbol8OMxbMPoIEix/FchGhNrnvTPLa0i7ct6C2q+tFep5zO7yOCczR
 cgNB/aUenzSQg1X5vF2p/8KtPUCxpz/qQBWtHLJLWDo7IItElkx5hEht/+/WoZUD8/f0
 JrnQ==
X-Gm-Message-State: AOJu0YxcBFkgAg+p4MoYkXcqRC5FUF5oovJ0b1/hZVxpCCSgvw/5WFyb
 OxnuqlsLuzPIJIWPwIWta+vREbPpn3kHaGvZdptXvEz/rFlaSHRG60G01h0gds27kEV+o7ARLFH
 AEmT7b6QZQkWwIoPKwX/o/xhw5hQjk8kVhQ==
X-Gm-Gg: ATEYQzxiYrG07QUhpjrIdjvkbhhcj2szPjnUPO8gYOw+Sf8rAromCSxCbGDVIh2ae38
 8Dh9sFPyL8OVwQPh9ib0baUb3/iPL4ru0tJ2A2r/3bVIzgWs7vi1/wrauNllQqNrLGeUnjLmQ7N
 W3Q4R4ThViParuEAYj2CVtUteQOT6vbHkleNT05Id7Bymfm7zlb9v4sNcQZL+WB3Dva28aIBWDv
 NzNwJUMw4ICIQIwTeglEoFIlT6uDmC12bFWkRxTCmLAJayZLYEeYK6Js6Nn2Tq2+AmCTwtts058
 ujijOVc=
X-Received: by 2002:a17:906:fe4e:b0:b93:5fa8:d7f9 with SMTP id
 a640c23a62f3a-b972e5b0978mr249877966b.56.1773267348411; Wed, 11 Mar 2026
 15:15:48 -0700 (PDT)
MIME-Version: 1.0
References: <20260311144619.1195186-1-lsandova@redhat.com>
In-Reply-To: <20260311144619.1195186-1-lsandova@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 11 Mar 2026 18:15:37 -0400
X-Gm-Features: AaiRm51tHcznpFT1SJJFUpRrgwKP3FG1v8tZ367mLYpPrMm6c5updSPdj7G4ZBE
Message-ID: <CA+04=DaUXoSC5KLq6UtPg7ptoXWAhMqogrMcta=JfOhGk0hWJg@mail.gmail.com>
Subject: Re: [PATCH] SECURITY: Update security team members names/fingerprints
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62b.google.com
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
Content-Type: multipart/mixed; boundary="===============8155558218515578447=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8155558218515578447==
Content-Type: multipart/alternative; boundary="00000000000064da6c064cc6fabc"

--00000000000064da6c064cc6fabc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed-by: Andrew Hamilton <adhamilt@gmail.com>

On Wed, Mar 11, 2026 at 10:47=E2=80=AFAM Leo Sandoval via Grub-devel <
grub-devel@gnu.org> wrote:

> Daniel has stepped down [1] whereas Marta and Leo are joining the securit=
y
> team.
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2026-02/msg00021.html
>
> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
> Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  SECURITY | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/SECURITY b/SECURITY
> index 1c3e8ef36f..96ee0a4726 100644
> --- a/SECURITY
> +++ b/SECURITY
> @@ -49,9 +49,11 @@ on each step of the process.
>
>  While there's currently no bug bounty program we appreciate every report=
.
>
> -* Contact: Daniel Kiper <daniel.kiper@oracle.com> and
> -           Daniel Kiper <dkiper@net-space.pl>
> -* PGP Key Fingerprint: BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 216=
6
> +* Contact: Marta Lewandowska <mlewando@redhat.com>
> +* PGP Key Fingerprint: 5B21 5739 7348 6620 C0FF  7073 DDF0 92F7 4C8F 619=
B
> +
> +* Contact: Leonardo Sandoval Gonzalez <lsandova@redhat.com>
> +* PGP Key Fingerprint: DFB6 2CC1 A987 E6C7 6EBF  8143 916E C070 8CDF DDF=
D
>
>  * Contact: Alex Burmashev <alexander.burmashev@oracle.com>
>  * PGP Key Fingerprint: 50A4 EC06 EF7E B84D 67E0  3BB6 2AE2 C87E 28EF 2E6=
E
> --
> 2.52.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000064da6c064cc6fabc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Reviewed-by: Andrew Hamilton &lt;<a href=3D"mailto:adhami=
lt@gmail.com">adhamilt@gmail.com</a>&gt;</div><div><br><div class=3D"gmail_=
quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, =
Mar 11, 2026 at 10:47=E2=80=AFAM Leo Sandoval via Grub-devel &lt;<a href=3D=
"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">Daniel has stepped down [1] whereas Marta and Le=
o are joining the security<br>
team.<br>
<br>
[1] <a href=3D"https://lists.gnu.org/archive/html/grub-devel/2026-02/msg000=
21.html" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/archive=
/html/grub-devel/2026-02/msg00021.html</a><br>
<br>
Signed-off-by: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com"=
 target=3D"_blank">mlewando@redhat.com</a>&gt;<br>
Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" targ=
et=3D"_blank">lsandova@redhat.com</a>&gt;<br>
Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" =
target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0SECURITY | 8 +++++---<br>
=C2=A01 file changed, 5 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/SECURITY b/SECURITY<br>
index 1c3e8ef36f..96ee0a4726 100644<br>
--- a/SECURITY<br>
+++ b/SECURITY<br>
@@ -49,9 +49,11 @@ on each step of the process.<br>
<br>
=C2=A0While there&#39;s currently no bug bounty program we appreciate every=
 report.<br>
<br>
-* Contact: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" tar=
get=3D"_blank">daniel.kiper@oracle.com</a>&gt; and<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Daniel Kiper &lt;<a href=3D"mailt=
o:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt;<br>
-* PGP Key Fingerprint: BE5C 2320 9ACD DACE B20D=C2=A0 B0A2 8C81 89F1 988C =
2166<br>
+* Contact: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com" ta=
rget=3D"_blank">mlewando@redhat.com</a>&gt;<br>
+* PGP Key Fingerprint: 5B21 5739 7348 6620 C0FF=C2=A0 7073 DDF0 92F7 4C8F =
619B<br>
+<br>
+* Contact: Leonardo Sandoval Gonzalez &lt;<a href=3D"mailto:lsandova@redha=
t.com" target=3D"_blank">lsandova@redhat.com</a>&gt;<br>
+* PGP Key Fingerprint: DFB6 2CC1 A987 E6C7 6EBF=C2=A0 8143 916E C070 8CDF =
DDFD<br>
<br>
=C2=A0* Contact: Alex Burmashev &lt;<a href=3D"mailto:alexander.burmashev@o=
racle.com" target=3D"_blank">alexander.burmashev@oracle.com</a>&gt;<br>
=C2=A0* PGP Key Fingerprint: 50A4 EC06 EF7E B84D 67E0=C2=A0 3BB6 2AE2 C87E =
28EF 2E6E<br>
-- <br>
2.52.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--00000000000064da6c064cc6fabc--


--===============8155558218515578447==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8155558218515578447==--

