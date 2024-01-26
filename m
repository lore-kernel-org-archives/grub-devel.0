Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42D3FC47422
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 20:26:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTSly-0008M0-JG; Fri, 26 Jan 2024 15:25:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rTSlv-0008Lk-5S
 for grub-devel@gnu.org; Fri, 26 Jan 2024 15:25:55 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rTSlt-0005Iw-EH
 for grub-devel@gnu.org; Fri, 26 Jan 2024 15:25:54 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2cf45305403so7322651fa.2
 for <grub-devel@gnu.org>; Fri, 26 Jan 2024 12:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706300751; x=1706905551; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=l5HZSLjWyDrGAe7MnT/w8+nmyqI2AJtlffL+YVFQg6s=;
 b=QqpiuBif20HYuQZLOqxdCD7BTKtwRShbD1YSRiuyaCUq3vXXJbfIDhrGlselod1exC
 fARiQdkOUasGs30UCIihFqfJsFE1WjyKx642RGBHp25PVVj/pL6kS+rssZINvkmCHQgv
 5q1Ee6TFB+L44E8NmGhwfaRB0V4KgdJucm3VX28ypEz6rx+9n4FCDwrMXeD4uxAmszV7
 4S0C+ULZM0bx+1YdKn6ZChynju1l+CaOTnxk8SW3he/OShzznsIsWGHKQ42IEChVDb6R
 SwqcA5bkbQaMzIIEql8Jk8p3tdprPW00JH9GfS3Y8Y9MF4YGUzDwX+Y/kNt9r4gg5E8U
 ssEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706300751; x=1706905551;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=l5HZSLjWyDrGAe7MnT/w8+nmyqI2AJtlffL+YVFQg6s=;
 b=DhAJF6updqnRPuBDM0IGZdYkpXLhGCGoIhPFAoXf6vCyRWsD/3FxZS5R2WlacDSZSf
 KApF4/b+lYLXhy41OT8xtuUrmBUKt1hMsEVr3D24+lTKoyMZMEM+YOLKtBd0hAqV7T2R
 p2RWBjLrem89wetEco3LBOVTWnWwOb6bR4c2D85gZtRLTvAqDHwY6xJVOd4V7x0xMcnA
 P9nJK3xq9t/vH8BiuJDRRqkDRfmlTQRmvSM8tP7mOMRhtaVmCVEQfwHXDBW3XATyhCE7
 RjwJZdOKms00Px4y4rGahgiimte7BcG3Yrh53rPF5FgbgDcVZt26OcW6bC8s1b9n5mEP
 iA4g==
X-Gm-Message-State: AOJu0YxRMB9Zlon4ExM2tzi5FwiHBtVfUeeCDUnaW6WXEiVG9rPAMql0
 RgHtc+ooDYGw7r5/3iWpYyDryriuFaR+2YOa91kIbnVz23ZEdD17dRNgWmLDJU8UmGc8bYecuxk
 Q+SEpaVhB5tt5evl1WieKZ88kP8s+No81Ybrnww==
X-Google-Smtp-Source: AGHT+IHzP5lZJu2RgJlnZwxdkb9ilxur4nUX+cF8NgCS0t7Qy5Btrf1j27ub8ELvmTBGyjdMHjvJATxuZUXNGwXEO9k=
X-Received: by 2002:a05:651c:2126:b0:2cd:c206:9141 with SMTP id
 a38-20020a05651c212600b002cdc2069141mr209665ljq.14.1706300750683; Fri, 26 Jan
 2024 12:25:50 -0800 (PST)
MIME-Version: 1.0
References: <20240124062637.2271127-1-alec.r.brown@oracle.com>
 <CAEaD8JMeuWMKe4UYtXsoP6sGB7dR5QkUKzGWqtD62jfxY43n1w@mail.gmail.com>
 <20240126201429.7fw7ju65ebm32kjj@tomti.i.net-space.pl>
In-Reply-To: <20240126201429.7fw7ju65ebm32kjj@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Jan 2024 23:25:38 +0300
Message-ID: <CAEaD8JNtNNmoDENPTj=WpTiUxmNVGhvh7BYwxLqNWixc0M6GEw@mail.gmail.com>
Subject: Re: [PATCH] cli_lock: Added build option to block command line
 interface
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============8860387119319940070=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8860387119319940070==
Content-Type: multipart/alternative; boundary="0000000000001fe421060fdf1a32"

--0000000000001fe421060fdf1a32
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 26 janv. 2024, 23:15, Daniel Kiper <dkiper@net-space.pl> a =C3=A9cr=
it :

> On Fri, Jan 26, 2024 at 02:12:31AM +0300, Vladimir 'phcoder' Serbinenko
> wrote:
> > Please detail your use case. GRUB already had user framework in the sam=
e
> > problem space.
>
> I am not sure what exactly you mean by "user framework". Could you
> elaborate or point us code examples?
>

https://www.gnu.org/software/grub/manual/grub/grub.html#Authentication-and-=
authorisation

>
> Anyway, we need a mechanism to disallow access to CLI, arguments editing
> for kernels, etc. I.e. user cannot change widely understood boot config
> even being at the console.
>
Yes and it's exactly what happens as soon as superuser is set. Basically
this patch is equivalent to having a superuser without a valid password.
AFAIR it's achieved by setting superuser's but not issuing password
commands. If not we can have password_deny command.

>
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001fe421060fdf1a32
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 26 janv. 2024, 23:15, Daniel Kiper &lt;<a href=
=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">On Fri, Jan 26, 2024 at 02:12:=
31AM +0300, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Please detail your use case. GRUB already had user framework in the sa=
me<br>
&gt; problem space.<br>
<br>
I am not sure what exactly you mean by &quot;user framework&quot;. Could yo=
u<br>
elaborate or point us code examples?<br></blockquote></div></div><div dir=
=3D"auto"><br></div><div dir=3D"auto"><a href=3D"https://www.gnu.org/softwa=
re/grub/manual/grub/grub.html#Authentication-and-authorisation">https://www=
.gnu.org/software/grub/manual/grub/grub.html#Authentication-and-authorisati=
on</a><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">
<br>
Anyway, we need a mechanism to disallow access to CLI, arguments editing<br=
>
for kernels, etc. I.e. user cannot change widely understood boot config<br>
even being at the console.<br></blockquote></div></div><div dir=3D"auto">Ye=
s and it&#39;s exactly what happens as soon as superuser is set. Basically =
this patch is equivalent to having a superuser without a valid password. AF=
AIR it&#39;s achieved by setting superuser&#39;s but not issuing password c=
ommands. If not we can have password_deny command.</div><div dir=3D"auto"><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000001fe421060fdf1a32--


--===============8860387119319940070==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8860387119319940070==--

