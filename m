Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 23B6FC021B8
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 13:46:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpSar-0006hc-Rc; Tue, 04 Mar 2025 08:45:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tpSao-0006hG-A4
 for grub-devel@gnu.org; Tue, 04 Mar 2025 08:45:54 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tpSam-0001g5-7I
 for grub-devel@gnu.org; Tue, 04 Mar 2025 08:45:53 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-30bc9cbeac1so9032301fa.1
 for <grub-devel@gnu.org>; Tue, 04 Mar 2025 05:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741095950; x=1741700750; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=fU6PEOqmNY/E9yDyXwUHoYHvn5TlmF77aLlDKe0CJNc=;
 b=kttg50vIWBA4qHZTm93T/wHpNV5mWEBBC4yH8HDyJfR6KL92iJncMLXGbIjnek3RAA
 La96eAMsyU31ZqQ2OGXTSJ38UyNzx1C1QfzZb2eu/FYi5FzgNDD11OOi+GfwP6l1kogP
 bFH6ZkTKLVVR3+A2gZ9hOulo83OFBMZfY+swzG2y1tZPIBt/jzOPxzlXPanzvtEF4mnf
 J3AemWuNpsswgnhaQ9hKVuFRCSQM/RZtiaWfeHKs0Go/pMZN3JSOLb+pao+UTEU3qJLH
 +FbqYHk+iw3b+3WtQ9EhqfDVLfC7JsiVAjQkq+spYrkX6NqNCR5tfAYhyM82Mp6vUjAd
 55nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741095950; x=1741700750;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=fU6PEOqmNY/E9yDyXwUHoYHvn5TlmF77aLlDKe0CJNc=;
 b=eS+uPs4Az+flEf5TwoWel9Rjtp7HMgZ/PejCFBA+oZlhFkm2QIWYRlX48yHphoy8eh
 F4fhjeSsAc54c4zKR01nSFdpnFHfmqtPDrKkKF6tWBZ92MrBp5d9tKP/3w17fLJ05UO6
 08HpHyFlCAe/ewbd/Gf4QKwXzkjeeVGOxFgc4ci4xmurY/fsq7yM6NQbWauXQIgieQZ5
 Y89bWDEIINoVGF6VbQoSuW4oMj1EmbBCjD7RNfVYf5/Y6o07LeNnaAhQiS6vNj4lLhYB
 qUZnCX4saWxAQsI7i7VKe/HeZ3Bbt6rlEU6VF/zZYwtT7GqepckGYW80ltTEY5rCONZr
 syFQ==
X-Gm-Message-State: AOJu0YxVSR3EGOMb4sHl91jzY96LBdTxhun8GvzzCwHuV+y+UqM+TIT1
 p0cg5i05FWQt7XHJ4f1LDJ6bMONDzn4n8V+62SznIqys8ogVFIZHKqjqpD1SIJUBXEYEeGIZ1jX
 elrvpF4CrSZEKHJPeiXsFv0oTUAafLA==
X-Gm-Gg: ASbGncuwoz5W2kP7s/NPLe6gy9u34OUOk+qNznc9ZXHPVKyqlRje1MrNJW7GGHtcTOX
 kNxl0NsM8MnRg8mB6VCsAkcY+1RwiCV+/3+xugLhVXDmONcONQbGGDm6GuNsTq4OsJK9LcZWhas
 m34aqVxlS5Ukt8Ox7UJwOecEUPWw==
X-Google-Smtp-Source: AGHT+IGno1PyyVz7253jCdG3fFfNvcMGbxpTjU/z2Lq0XONUxRk1j1rtXrJn1qHZr4lhPCRVK8/LRrYjR0e4JlLQbs8=
X-Received: by 2002:a2e:bc0f:0:b0:30b:b987:b676 with SMTP id
 38308e7fff4ca-30bb987b8b0mr27471451fa.2.1741095949604; Tue, 04 Mar 2025
 05:45:49 -0800 (PST)
MIME-Version: 1.0
References: <20250302210440.8442-1-phcoder@gmail.com>
 <20250304132516.7sgex3lma2tauvlw@tomti.i.net-space.pl>
In-Reply-To: <20250304132516.7sgex3lma2tauvlw@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 4 Mar 2025 16:45:39 +0300
X-Gm-Features: AQ5f1JqiMNVKMmw_u6D6BLl0R8a_YHe5ots-W6_2L8segeBnxIDBsFv3_-Yyrmk
Message-ID: <CAEaD8JPBfzTwX0QqT6MURsHi9_jgq4UyoLPmRcD3D2J0x-w4Tg@mail.gmail.com>
Subject: Re: [PATCH] bsd: Fix type passed for the kernel
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
Content-Type: multipart/mixed; boundary="===============7014606885910756744=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7014606885910756744==
Content-Type: multipart/alternative; boundary="00000000000098a2ee062f847dc5"

--00000000000098a2ee062f847dc5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 4 mars 2025, 16:25, Daniel Kiper <dkiper@net-space.pl> a =C3=A9crit=
 :

> On Mon, Mar 03, 2025 at 12:04:31AM +0300, Vladimir Serbinenko wrote:
> > FreeBSD loader always passes "elf kernel". -CURRENT kernel accepts only
>
> What is "-CURRENT"?
>
Basically HEAD/master in FreeBSD world.

>
> > "elf kernel", older kernel accepts either.
>
> You repeat "elf kernel" twice. I think something is off here...
>
No, it's correct. We pass elf64 kernel but FreeBSD passes and across only
elf kernel

>
> > Tested on FreeBSD and DragonFlyBSD
> >
> > Reference:
> https://cgit.freebsd.org/src/commit/?id=3Db72ae900d4348118829fe04abdc11b6=
20930c30f
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
>
> Daniel
>

--00000000000098a2ee062f847dc5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 4 mars 2025, 16:25, Dani=
el Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>=
&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, =
Mar 03, 2025 at 12:04:31AM +0300, Vladimir Serbinenko wrote:<br>
&gt; FreeBSD loader always passes &quot;elf kernel&quot;. -CURRENT kernel a=
ccepts only<br>
<br>
What is &quot;-CURRENT&quot;?<br></blockquote></div></div><div dir=3D"auto"=
>Basically HEAD/master in FreeBSD world.</div><div dir=3D"auto"><div class=
=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; &quot;elf kernel&quot;, older kernel accepts either.<br>
<br>
You repeat &quot;elf kernel&quot; twice. I think something is off here...<b=
r></blockquote></div></div><div dir=3D"auto">No, it&#39;s correct. We pass =
elf64 kernel but FreeBSD passes and across only elf kernel</div><div dir=3D=
"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
&gt; Tested on FreeBSD and DragonFlyBSD<br>
&gt;<br>
&gt; Reference: <a href=3D"https://cgit.freebsd.org/src/commit/?id=3Db72ae9=
00d4348118829fe04abdc11b620930c30f" rel=3D"noreferrer noreferrer" target=3D=
"_blank">https://cgit.freebsd.org/src/commit/?id=3Db72ae900d4348118829fe04a=
bdc11b620930c30f</a><br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
<br>
Daniel<br>
</blockquote></div></div></div>

--00000000000098a2ee062f847dc5--


--===============7014606885910756744==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7014606885910756744==--

