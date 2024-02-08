Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB153C4828F
	for <grub-devel@archiver.kernel.org>; Thu,  8 Feb 2024 19:53:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rYAS6-00043q-27; Thu, 08 Feb 2024 14:52:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1rYAS2-00043Z-45
 for grub-devel@gnu.org; Thu, 08 Feb 2024 14:52:50 -0500
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1rYAS0-000802-Gk
 for grub-devel@gnu.org; Thu, 08 Feb 2024 14:52:49 -0500
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5114c05806eso241688e87.1
 for <grub-devel@gnu.org>; Thu, 08 Feb 2024 11:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1707421966; x=1708026766; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Hgc1XzsJggfDeQgB+Y+c3v8m7+8IPFTzEJwk7IvEZcg=;
 b=ZSV+YXZREKoFXkcMtyL2q/dgeGFrJWcruzfRFdbFc0B/RfsjkxrEjtJowErwt0pIvd
 Kg6YtLDmSfaJyyVa7q66cBrqXW2sWlkdJFFtAcfh8qzgvGQtDw6ksXKo128sckUBlPYT
 ZIl3zE7Tpbjc+9wivSucUd60l4zr1KD3v4eZUgLUZVc7pXnP0ICo4vwSScjsNUEAFCNe
 IETUMwhAvPcwLXQi+z0nWGee4jb9I664o4VOj7oGK3EJxxMGV1GjWRBZxO2/zn63COVQ
 KW8MZmyUcBJgqo3WNWkPv7WUtfpyBxBMFh8QbH+YD5naoWejVUH+bKChSrSetAPUtvtB
 pa4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707421966; x=1708026766;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Hgc1XzsJggfDeQgB+Y+c3v8m7+8IPFTzEJwk7IvEZcg=;
 b=RjlBiSLZfhrZjqYPGOPYBIXBrqp08+QuL4K8wjLWSiJlGFeMy0TU+n9NjKscVlmKsa
 EyFShHJi9q3DUEkKdda1pDeErciD3ZyILWvkToBwwZjG7MqmPEI3/Z0kHf/ViWFzj9Az
 kB0FEGLp5qUV5lWvUic5fsOP+cQm4zW+46VlaHa6EIerPu/Jf1U8mnyYMKu3KHcIWVT1
 3WTngkfsKv0BCQtNiYZJiAUOKdOp256jfgxLQ8MnXW2MkFQMdjJKM8D7FB5/ue6YlR4j
 vl2iLJOGEowrxFEsdbZ67f5XMnCOI9u5MdmmJcUw9nBV4MlB8OQBGmK9aOIXCQo5N9Ew
 oyOw==
X-Gm-Message-State: AOJu0YwAwb6Bnk2FsNQfxWjVuCyIwaLlVOVJMK6PXDMzhr7SDLUCJ/bk
 imLfjGhjXPhdkTh71fLFpWzGHxXe/lys7W7McHv2g8fcgk5uMqvCYmh+iYwN3Cg0y3lbfrhkQ5J
 sdqFFNG7XOBN0RuEZDXJivP4cJ6LpA9Om
X-Google-Smtp-Source: AGHT+IG+0fKFCD24pqA9ulqg9Mu4vyfxpvSvgYjUc7cHwHtSYtOvDgk2tgJRHKTscX4zpVeprX7BONYSrCbwtC0EQOo=
X-Received: by 2002:a2e:9cd1:0:b0:2d0:9076:e9cc with SMTP id
 g17-20020a2e9cd1000000b002d09076e9ccmr265857ljj.29.1707421965808; Thu, 08 Feb
 2024 11:52:45 -0800 (PST)
MIME-Version: 1.0
References: <CAOCpoWfu3biJrC4uk_geGmskepuO4vP4VFGjnu=nvaEFmRqWrA@mail.gmail.com>
 <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
In-Reply-To: <20240208165700.m4jpgih6wyrnjdae@tomti.i.net-space.pl>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Thu, 8 Feb 2024 14:52:37 -0500
Message-ID: <CAOCpoWdDozmaN5dzOrj+4-6-O-R0m5299cOUupg3jmnH7Lr56w@mail.gmail.com>
Subject: Re: [PATCH] LVM Cachevol and Integrity volumes break entire LVM VG
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=simonpatp@gmail.com; helo=mail-lf1-x12d.google.com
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
Content-Type: multipart/mixed; boundary="===============5977896974804423304=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5977896974804423304==
Content-Type: multipart/alternative; boundary="000000000000c0f9c10610e427bf"

--000000000000c0f9c10610e427bf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hmm, what would the logical parts be? The solution for both cachevol and
integrity is the same.

I do know another part needs to be added as I still need to investigate
some warnings, but I'll likely need to do that this weekend when I have
some more time.

Patric

On Thu, Feb 8, 2024 at 11:57=E2=80=AFAM Daniel Kiper <dkiper@net-space.pl> =
wrote:

> On Mon, Jan 29, 2024 at 04:37:30PM -0500, Patrick Plenefisch wrote:
> > In an effort to solve
> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1061168
> > for myself, I implemented basic support for cachevol and integrity
> volumes in
> > LVM.
> >
> > This is just an extension of the cachepool support that already existed=
,
> and
> > just like that support, I ignore all of the metadata and just go for th=
e
> data.
> > This obviously means that writing to "writeback" cachepools, and any
> > raidintegrity volumes will cause corruption as before, but as grub only
> reads
> > files, I think that should be fine.
>
> I think this patch should be split into two or more logical parts. Could
> you do that? Please do not forget to add your Signed-off-by to every patc=
h.
> Last but not least, every patch should have proper commit message.
>
> Daniel
>

--000000000000c0f9c10610e427bf
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hmm, what would the logical parts be? The solution fo=
r both cachevol and integrity is the same.</div><div><br></div><div>I do kn=
ow another part needs to be added as I still need to investigate some warni=
ngs, but I&#39;ll likely need to do that this weekend when I have some more=
 time.</div><div><br></div><div>Patric<br></div></div><br><div class=3D"gma=
il_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Feb 8, 2024 at 11:5=
7=E2=80=AFAM Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper=
@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddi=
ng-left:1ex">On Mon, Jan 29, 2024 at 04:37:30PM -0500, Patrick Plenefisch w=
rote:<br>
&gt; In an effort to solve <a href=3D"https://bugs.debian.org/cgi-bin/bugre=
port.cgi?bug=3D1061168" rel=3D"noreferrer" target=3D"_blank">https://bugs.d=
ebian.org/cgi-bin/bugreport.cgi?bug=3D1061168</a><br>
&gt; for myself, I implemented basic support for cachevol and integrity vol=
umes in<br>
&gt; LVM.<br>
&gt;<br>
&gt; This is just an extension of the cachepool support that already existe=
d, and<br>
&gt; just like that support, I ignore all of the metadata and just go for t=
he data.<br>
&gt; This obviously means that writing to &quot;writeback&quot; cachepools,=
 and any<br>
&gt; raidintegrity volumes will cause corruption as before, but as grub onl=
y reads<br>
&gt; files, I think that should be fine.<br>
<br>
I think this patch should be split into two or more logical parts. Could<br=
>
you do that? Please do not forget to add your Signed-off-by to every patch.=
<br>
Last but not least, every patch should have proper commit message.<br>
<br>
Daniel<br>
</blockquote></div>

--000000000000c0f9c10610e427bf--


--===============5977896974804423304==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5977896974804423304==--

