Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B112EF99EC
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 07:21:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr9y4-0002T1-A6; Sat, 14 Feb 2026 02:21:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vr9y2-0002SY-HJ
 for grub-devel@gnu.org; Sat, 14 Feb 2026 02:21:26 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1vr9xz-0007pa-Hs
 for grub-devel@gnu.org; Sat, 14 Feb 2026 02:21:25 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-38709eaf012so11891771fa.0
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 23:21:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1771053681; cv=none;
 d=google.com; s=arc-20240605;
 b=BjAFXjaw9xnbm7P2kO+k/u0cWkJnTxeNC1Id9dHjRAO0H/47gBCTKXiHtIGvcgtUtv
 KqYMzfUmlz4in/cVoBrH6woRpkYTLBAeVx2cXfTQtqO4xqrZSp6Ubr7znEd00udFKGD9
 wICIhn2LJwDbMwee3hfmGw6DBdkWXKXWuTLvKMTjocLgQZsSzgp1uuaMjsjWSjx60B96
 JOINoesmzo4PDjsUhjOe75IeUN0p5yeokn31wDVw0nAvS5smQ7jMwkIHQ4S3ekByAs2E
 brj254B7lmYgI7T4XkHCZBjruZlCSw/4rEdJQW1CP4ojcDn212ixo0srkMTEvbYms9hY
 1jpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=fyt4CsHoUQQnSXxoNeQbcrzXXM/vcXGEd3tZAhvW0QQ=;
 fh=pISVtopjlPdgx9oNLoJWnjmq3Pqm8YVUtkp9igxWJFA=;
 b=JkqyXK9PWyjl80qDoP2ke4HIHzuxFXwbi31FkUV4V6x28L+XiMpDBekTr7XIzX4bLk
 CkFCUuzofZfgYog6Tnvd/M5qeA2YpLZwcz7pB7CrVT3W/RAb1iD46VE9zYNN3gIlU7Z4
 4lrxEI/NhDkXVpQI7WjQtE1Bk9+wf0YkE8Z4qd4Kvo4Lr+FMyrIi1Fz8jLMw4f0vL1Mt
 Wlm+4TJxzFifdsb9Aba9jLMLJhx6nmzY7305hvME/RbzIniCBI4uOfq0AXLVu4/jitAP
 zUwRViKnyfj7x4aHcrogANBeHL4dfqYCqOgOGZMVdFn+2xSBDiF3F1BnuA1TmjuSOhwP
 xMhw==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771053681; x=1771658481; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=fyt4CsHoUQQnSXxoNeQbcrzXXM/vcXGEd3tZAhvW0QQ=;
 b=L6yRD4GiF6GGP2As2y9jQdqyQ0UF8Plo0UlpNzlKif1QSTslSWSaPfaIj91jw9zbrr
 SIflSSQ04h6XBu0jYEDtZEWUmTsde/asxeHBYkLlha35ORTdMpHF4iWU8BIhAInB6Akj
 9BwlgIW06VOZ8ecfAivUXf3tGBRErgQQoo3F/gx68OjHI+yNc9gnxCl9WVLIRB8vCOMw
 ATDkY7UPj8xozpXCp76Hx0wg2si+Qki4YC2LpHcDKmKH947LHUY6EMDScTKJH6B4gNhC
 Y2UZplB/kcg1peImSHObRIIDK0B8BtnmOj1wcrofewb2B9LfHtKz5dQCDZNhJjHkhh9h
 rIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771053681; x=1771658481;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=fyt4CsHoUQQnSXxoNeQbcrzXXM/vcXGEd3tZAhvW0QQ=;
 b=IkAjeohilbxkR8sN0tqcuGDnOXUp9+vgw0JTLMushNoIxT2r39XHSIdBjc3mvUcqSj
 TYt6TbX/qqXDmVEw/cMr0Kg/TRTjr7/xdyhseJrK9ylvWIJs2qUWlvykHMQzCTdEpVct
 vGClsDAdwA1I88cS4Zt+PnMiCf/ZGxTxlxxsdh3+K049x6p9PUPsc8tPhxXL4K1O9avD
 9BMYgcae8BcSoWc0ML/kIweMdaxG0LXZ0eY6L/ph3+HIftrOmenJOW2NSacii0hTD5TE
 w+UwAquqbcOhNxvf23kWW1vXzS2JADWzg4KSeefpDwhfLdjPv8tJZ6BXA/9BuQm6X2mW
 Loxw==
X-Gm-Message-State: AOJu0YzT7IbSPqetTNmnZwdUCP0ZfEyOlIbbfCexfKwmgAvsDkKhFNtd
 pkTpf+SyBXTOzj5TIMSy8XtOVvmQmbMDMPX+P1klsLEKztiMBNKBqBjFLgNQSF8xBxuYELO6qfz
 fKJVOvHHmeli5R0JzKmMoFPIZRf1/eYcazNUT
X-Gm-Gg: AZuq6aIrIkg39+zVfoCQcami3swSv+sqyGBVQrvFvh6yls2FfEqWVF1i7L20QIMomEo
 IXiHoiZNaFsT1coRnFqBD6J9jgWCcd1E4EhS5xcjTCCg8xc36s7O3XGpywB16YSoeZqUP5FlwAd
 k+tx+kCxjXEVRhFUdCL7ZPfyiI2a3yTfxOg25U0k0J5OTA9gEvDhfXofa9n134eaXMNc2BB/UNE
 pFtERoGvB+do8K0m9D2nU1s7cCjgrDokGATqz996477TC46kJuyAjZJLZQTCZhNvSRn4MUAeXLB
 dPl3IFZJ
X-Received: by 2002:a05:651c:31cd:b0:383:1b75:b9bf with SMTP id
 38308e7fff4ca-388105640e2mr13084361fa.28.1771053681045; Fri, 13 Feb 2026
 23:21:21 -0800 (PST)
MIME-Version: 1.0
References: <cover.1771028573.git.nvinson234@gmail.com>
 <e85cb1d01ad73140919894a7163edf02cb29137e.1771028573.git.nvinson234@gmail.com>
In-Reply-To: <e85cb1d01ad73140919894a7163edf02cb29137e.1771028573.git.nvinson234@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 14 Feb 2026 10:21:09 +0300
X-Gm-Features: AZwV_QhRYg1uyi7FaWwbN4zvPny7D4vOr7Zb5It6fycoKngP2mZdlAW3kF6q4so
Message-ID: <CAEaD8JPyUgb9+=MwFF_m4eoRx5K9kFCxtNPEbScT9773TjCHqg@mail.gmail.com>
Subject: Re: [PATCH v3 4/9] Revert "configure: Print a more helpful error if
 autoconf-archive is not installed"
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x236.google.com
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
Content-Type: multipart/mixed; boundary="===============6480268309882721925=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6480268309882721925==
Content-Type: multipart/alternative; boundary="00000000000089751b064ac391bf"

--00000000000089751b064ac391bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Can you explain why?

Regards
Vladimir 'phcoder' Serbinenko

Le sam. 14 f=C3=A9vr. 2026, 04:06, Nicholas Vinson <nvinson234@gmail.com> a
=C3=A9crit :

> This reverts commit ac042f3f58d33ce9cd5ff61750f06da1a1d7b0eb.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  configure.ac | 5 -----
>  1 file changed, 5 deletions(-)
>
> diff --git a/configure.ac b/configure.ac
> index 2827ae2c1..dfef2e278 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1792,11 +1792,6 @@ LIBS=3D""
>  # Defined in acinclude.m4.
>  grub_ASM_USCORE
>  grub_PROG_TARGET_CC
> -
> -# The error message produced by autoconf if autoconf-archive is not
> installed is
> -# quite misleading and not very helpful. So, try point people in the
> right direction.
> -m4_ifndef([AX_CHECK_LINK_FLAG], [m4_fatal([autoconf-archive is missing.
> You must install it to generate the configure script.])])
> -
>  if test "x$TARGET_APPLE_LINKER" !=3D x1 ; then
>  AX_CHECK_LINK_FLAG([-Wl,--image-base,0x400000],
>      [TARGET_IMG_BASE_LDOPT=3D"-Wl,--image-base"],
> --
> 2.53.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000089751b064ac391bf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Can you explain why?</div><div><br></div><div data-s=
martmail=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinen=
ko<br></div></div><br><div class=3D"gmail_quote gmail_quote_container"><div=
 dir=3D"ltr" class=3D"gmail_attr">Le sam. 14 f=C3=A9vr. 2026, 04:06, Nichol=
as Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinson234@gmail.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This re=
verts commit ac042f3f58d33ce9cd5ff61750f06da1a1d7b0eb.<br>
<br>
Signed-off-by: Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com" =
target=3D"_blank" rel=3D"noreferrer">nvinson234@gmail.com</a>&gt;<br>
---<br>
=C2=A0<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a> | 5 -----<br>
=C2=A01 file changed, 5 deletions(-)<br>
<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" =
target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D=
"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
index 2827ae2c1..dfef2e278 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
@@ -1792,11 +1792,6 @@ LIBS=3D&quot;&quot;<br>
=C2=A0# Defined in acinclude.m4.<br>
=C2=A0grub_ASM_USCORE<br>
=C2=A0grub_PROG_TARGET_CC<br>
-<br>
-# The error message produced by autoconf if autoconf-archive is not instal=
led is<br>
-# quite misleading and not very helpful. So, try point people in the right=
 direction.<br>
-m4_ifndef([AX_CHECK_LINK_FLAG], [m4_fatal([autoconf-archive is missing. Yo=
u must install it to generate the configure script.])])<br>
-<br>
=C2=A0if test &quot;x$TARGET_APPLE_LINKER&quot; !=3D x1 ; then<br>
=C2=A0AX_CHECK_LINK_FLAG([-Wl,--image-base,0x400000],<br>
=C2=A0 =C2=A0 =C2=A0[TARGET_IMG_BASE_LDOPT=3D&quot;-Wl,--image-base&quot;],=
<br>
-- <br>
2.53.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000089751b064ac391bf--


--===============6480268309882721925==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6480268309882721925==--

