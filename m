Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2F5C0CD98F0
	for <grub-devel@archiver.kernel.org>; Sun, 21 Jun 2026 13:39:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wbIOA-0005BS-9R; Sun, 21 Jun 2026 09:39:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francois.tonneau@gmail.com>)
 id 1wbIO8-0005B5-Kz
 for grub-devel@gnu.org; Sun, 21 Jun 2026 09:39:04 -0400
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <francois.tonneau@gmail.com>)
 id 1wbIO7-0006IG-34
 for grub-devel@gnu.org; Sun, 21 Jun 2026 09:39:04 -0400
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-69796a9f04bso693460a12.0
 for <grub-devel@gnu.org>; Sun, 21 Jun 2026 06:39:02 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782049141; cv=none;
 d=google.com; s=arc-20240605;
 b=i2namseJSrNJ/ZQofgOSTqBnn7AeI8xobni6O/29L+lms7mJhmF/ZwxsQChGzGzX6y
 3WIbKH8MkxpSIJstZXYmXfUIVTVsA6y5LNNQgp84wHxd6Yj3KG13Prk/SpeXwQnuPqOj
 oglaxlqMu5HjoqH4kDX9UBPEw3nHAdoUZFsUeemjH77LBO8e5xVsDb3ba4OWfK/wksBU
 8SMnqddyb3lCR2Dg15Wpwu9s4hDT2Af+7tFM6jGgAbZRgrIne1g5tRp0ynsZDOhmU21n
 Z1OPfihO+qY7I9F+Ek9M8aRdMqsHeF0z6kan42ImpvIMqSiVyXes1dVKDImCoB6xnVpU
 0D4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=LqmIgonF0fvAqUTe31cf3QOzoidnNN8k39umXrkaRMA=;
 fh=dXb8IbwJZ84KrMp9q78qpPal19eqJPUE8LRa1cYSccw=;
 b=gMf9uY5tgS5Hj4bXvN7JPR4my67ArtyGXU66/m5bHbH8RZdxcfGaQtf3H6avUkzPFr
 X6EN6WJghUPsqgFjim0+b4+ZKWP2uK1kNB4j2ddm8BP/5YVhVkgrr5vwTFVo+rxW2msM
 7hUpYyWTZJs7X4GzOx/VfDDysTCvovoS0EtINXcJMHumAueB0brNPGhbvZmkxlJCdQmE
 29FGt5s0TyoShabjzvVf9rsOiOSCObfZKs4SBF7p5QzYK4nWC7sqlFXXTwxo0V5eBNrt
 QXtrmV6wv53JVU0S5KtLgKjtPPiTgBu3H96/1TAmggcPqwUdG0WvIiihhVRp2Bm7sM0g
 QjCQ==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1782049141; x=1782653941; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=LqmIgonF0fvAqUTe31cf3QOzoidnNN8k39umXrkaRMA=;
 b=TKBRABAzXiJHu0cqFcfDN6h6tK7fR9TiwKsTvB2Q6LmeMOX1mqm/bdyLQMf5QI+fNp
 x7zJ0xfeehu+Lz3g7AES4E1pycjjGun+LcgxRxrzdBG/do+CsB2dheej7ZM7e6b1yHEq
 7Wh8vnHy1leFIquDkW8ffy8LQQRJpJAvE+gumfAaE5S5dL3KUNVDNnKaE/pIS+334iiP
 /mZ1xeA53FXNT5CHDwq/SDRcITr/Ru4SY0UhATaUgBcTdZeb2jhm2r5dSshBIyRWYVVs
 uxkKCUe6bFN+qgzuDQIl5Peh+6UxyQAQ8kf5DCw32ZHaMOn45lVYiYJRg7TpqDhYbBsx
 yXZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1782049141; x=1782653941;
 h=to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LqmIgonF0fvAqUTe31cf3QOzoidnNN8k39umXrkaRMA=;
 b=CxppGyE/RL+o4mvPcHIjSA+b0m0PrbNb6wKYvNHCbiCLxu2GU+A+hP9Nk0o040qsMl
 uj7OE2FWwrrv0w0/GvGZDi3nB6ItiquZOPYBOWWXVI2gt0Yu4mq0E7Zc2Bddfncil47c
 0fu6slS+jE3FayeuyDWadUkDBHdgOI3iBA0UpjTzMvmfKSaDaY3C174DI2bMFsjszEB5
 IO76hdIk+jqHT0PoA9iKdJRZv4rCFiib3EllO1F/joNOOf/71y8jYOnjS3mXaM74T8Dl
 Z/U5pTQfLoDSMuaIVbRA3jryDsulGAEPIYVqW5Mx1s5FhYJidSNdt0Y3D7T7cXtFqC62
 DPQg==
X-Gm-Message-State: AOJu0YwSN+BW5AUbJhOrVDWJ8wb+MKiYNhbWqmLtRIJWxrZ8F4smSQLE
 qGX/EKWztZfR0wJL6nAGu9g1B75hw6k2yIyrckepK8VFXdXMvTrD2bCx2x8xBaV5gDhuIArhYJN
 87fe6bTeL28lFdGD1RVlgBirKu7kch7YNvQ==
X-Gm-Gg: AfdE7ckpCHWlLLjoNTyd3co+x3Y3AGryiNpU1q4IJ5cUoLcaf48VLBV9Ae5cr93RVHa
 WHOFnCvwGYaaFvhhSKdPd4uY64FIuplb2qSwss9A262HOJDYb3jeAYhmpAg4Mz64GxTbqKZnOoL
 wP6hvjZ9+74d99gvXB3MsUjEqjSbXR2H1DNp00/MPhSS5NjzDu46xL1ajxlwiM2z1G2SRdsJu13
 abA1yWgOX0nMSFNko12e4bDajSg9XWfApL0tZMS+3dQy9miuPpcmjKcBWQIdzweMG6BJhGUuaFg
 xxvzgZKPQ0g/i2NJCNhJmLIfdQkDYzqRQf7sCdtAUhotIDwyRojvVpebtVJgOlg=
X-Received: by 2002:a05:6402:11cd:b0:695:a5a0:2738 with SMTP id
 4fb4d7f45d1cf-69775e63da2mr2699220a12.10.1782049141450; Sun, 21 Jun 2026
 06:39:01 -0700 (PDT)
MIME-Version: 1.0
From: Francois Tonneau <francois.tonneau@gmail.com>
Date: Sun, 21 Jun 2026 10:38:50 -0300
X-Gm-Features: AVVi8Cdpxk1QagcxRGOUNFUBUjNSq48EXEA1PYe3uBaMqwN7FIeG5ZfA37x0dgY
Message-ID: <CACae=Tb1YMy7r55HwXSMwARgwTejKkuT0ebEHgkJkn8cyjN0=w@mail.gmail.com>
Subject: Re: problems due to wallpaper/background picture
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=francois.tonneau@gmail.com; helo=mail-ed1-x529.google.com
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
Content-Type: multipart/mixed; boundary="===============6422875937401795031=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6422875937401795031==
Content-Type: multipart/alternative; boundary="0000000000000c6a9c0654c3a6b3"

--0000000000000c6a9c0654c3a6b3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I realized that my message should have better been sent to help-grub
instead of grub-devel, so feel free to ignore.

With apologies,
Fran=C3=A7ois Tonneau

--0000000000000c6a9c0654c3a6b3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:verdana,=
sans-serif;font-size:small">I realized that my message should have better b=
een sent to help-grub instead of grub-devel, so feel free to ignore.</div><=
div class=3D"gmail_default" style=3D"font-family:verdana,sans-serif;font-si=
ze:small"><br></div><div class=3D"gmail_default" style=3D"font-family:verda=
na,sans-serif;font-size:small">With apologies,</div><div class=3D"gmail_def=
ault" style=3D"font-family:verdana,sans-serif;font-size:small">Fran=C3=A7oi=
s Tonneau</div><div class=3D"gmail_default" style=3D"font-family:verdana,sa=
ns-serif;font-size:small"><br></div></div>

--0000000000000c6a9c0654c3a6b3--


--===============6422875937401795031==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6422875937401795031==--

