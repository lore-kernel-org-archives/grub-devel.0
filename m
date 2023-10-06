Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B160E94115
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 20:50:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qorm0-0004rS-Id; Fri, 06 Oct 2023 16:50:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qorlz-0004r9-1r
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:50:11 -0400
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qorlx-0004Fm-06
 for grub-devel@gnu.org; Fri, 06 Oct 2023 16:50:10 -0400
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-6969b391791so2076848b3a.3
 for <grub-devel@gnu.org>; Fri, 06 Oct 2023 13:50:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696625407; x=1697230207; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=i0hBNvFfHVgg2//SzH7YPdNTGj17v8LUieDuD97wSqE=;
 b=lWx+MRlLg9afaarvZZYOGjheuJnYdpuet6xYUTojS28cFtvLx7XRVXfrX0fr8Wruvs
 wmAJvyO1gEzcaan8Yg9MS50Eu3wSlettClo9GQWpOufMDFes2Mv6b25s8epEFZ8nE/ab
 HcN65ldwkwhzkLp5HUTWi/ZBsFcrJT47XLbm32sjV3hTJg9w5rWDeF+Sy+dW4kKnMCqX
 VLllAvB2Js1WS/XCwdP4gKYpdcJ7iQ2Z5R3v8tFjTHUKux+tL3iHztO38oNl0f/7iL/N
 y6M+XBz6zQ6+aJH1ieJ4KXmcvZnGIQpEOLqcRvuQ0rchTHVW+8gRcu+zmfhuEJNb8nnd
 3NFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696625407; x=1697230207;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=i0hBNvFfHVgg2//SzH7YPdNTGj17v8LUieDuD97wSqE=;
 b=vG0mZ9BUOqhC5/PCzM5tbcg38Dgr+GeVzNWm7izoArHBC63osRtS7GvrqCGngoKWMF
 CNozGV3E37AIb/yHWXYPkzpmCxFLI8P6QMDEx8DcQfmJ/4hhEC0MMWciuCKSHTrRv6JU
 ZYMTuxKD+7CnHSI3QVy/UQmewtUEuq0RxG2gme7iSoeJxEyAhHXwcd/RL8OEAZ5bvrVO
 E06fczbZPsZFOzsBpCrpY/MVtG7cvIX4vZOLKasH21mZk5WcQliDOEX43iKkbeWWrubu
 YPLjarJVBODaVDRnoXk8aICfj0dZ96+MAmaXQTRBKgWruvvMwOf6uC0kAyUOSAGHRL7y
 whOA==
X-Gm-Message-State: AOJu0Yw8VnDuQRFCzctA57BRszpQXJA7XztFKKHRoE94sDMB0zxDEF1g
 16yESEQl8Sbq5AEwhTNiVU7TITr07mq2b0r99aJz9vsuZEazAA==
X-Google-Smtp-Source: AGHT+IGaFd/1iGl/+YXNEXYSUv6vmKCYwn9yM7SuDWApdbyxfuaQ24jTIGLRL3/ktrHdpA+++vYPXTrTR6PEwZkNer4=
X-Received: by 2002:a05:6a20:3251:b0:15d:e68d:a855 with SMTP id
 hm17-20020a056a20325100b0015de68da855mr8570238pzc.29.1696625407079; Fri, 06
 Oct 2023 13:50:07 -0700 (PDT)
MIME-Version: 1.0
References: <20230706214750.74065-1-iam@valdikss.org.ru>
 <CAEaD8JO3MyYsmRpwbtPyeBDQPNVyHvg0N4D2fmAk_qRS1dapfw@mail.gmail.com>
 <d8938e7a-4d96-121f-ef51-3d8220bbf1f4@valdikss.org.ru>
 <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
In-Reply-To: <aba72088-d72f-00aa-cae1-3cfd83001257@valdikss.org.ru>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Oct 2023 22:49:56 +0200
Message-ID: <CAEaD8JOfPLdc4vfhjhRWuCJDfC4Y_ErX3WF=uG_id7DX5wqCAg@mail.gmail.com>
Subject: Re: [PATCH 0/2] disk: use maximum number of sectors for LBA
To: ValdikSS <iam@valdikss.org.ru>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x436.google.com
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
Content-Type: multipart/mixed; boundary="===============1354194209865357817=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1354194209865357817==
Content-Type: multipart/alternative; boundary="000000000000b4bb5d0607126279"

--000000000000b4bb5d0607126279
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Is Windows XP slow as well?
We should avoid doing anything with firmware API that windows doesn't as
manufacturers use it as sole compatibility test and it's not unusual for
them to just not care about other OS. Like when they shipped bunch of
computers with ACPI code that is basically
if (_OSI("Linux")) {
...some stale code that will corrupt random RAM location...
}

Since then Linux doesn't identify as "Linux" anymore

Le ven. 6 oct. 2023, 22:28, ValdikSS <iam@valdikss.org.ru> a =C3=A9crit :

> On 06.10.2023 21:34, ValdikSS wrote:
> > What can change my mind:
> >> 1) Proof that windows does such calls
> >
> > Windows XP **bootloader** uses single-sector reads with int 13h to read
> > the kernel (just checked with qemu). But the kernel seem to use direct
> > IDE controller method reading.
>
> I was checking in the wrong place. Now, checking with seabios, Windows
> XP bootloader is reading by a single sector, and the kernel uses up to
> 63 sectors reading.
>
> disk_op d=3D0x000f3a20 lba=3D1145839 buf=3D0x00030000 count=3D5 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1145844 buf=3D0x00030000 count=3D59 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1145903 buf=3D0x00030000 count=3D4 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1145907 buf=3D0x00030000 count=3D60 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1145967 buf=3D0x00030000 count=3D3 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1145970 buf=3D0x00030000 count=3D61 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146031 buf=3D0x00030000 count=3D2 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146033 buf=3D0x00030000 count=3D62 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146095 buf=3D0x00030000 count=3D1 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146096 buf=3D0x00030000 count=3D63 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146159 buf=3D0x00030000 count=3D63 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146222 buf=3D0x00030000 count=3D1 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146223 buf=3D0x00030000 count=3D62 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146285 buf=3D0x00030000 count=3D2 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D1146287 buf=3D0x00030000 count=3D61 cmd=3D2
>
> syslinux reads by 127 all the time
>
> disk_op d=3D0x000f3a20 lba=3D6544 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D6671 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D6798 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D6925 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D7052 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D7179 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D7306 buf=3D0x00010000 count=3D127 cmd=3D2
> disk_op d=3D0x000f3a20 lba=3D7433 buf=3D0x00010000 count=3D127 cmd=3D2
>
> Currently GRUB falls back to CHS reading if LBA has failed.
>

--000000000000b4bb5d0607126279
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Is Windows XP slow as well?<div dir=3D"auto">We should av=
oid doing anything with firmware API that windows doesn&#39;t as manufactur=
ers use it as sole compatibility test and it&#39;s not unusual for them to =
just not care about other OS. Like when they shipped bunch of computers wit=
h ACPI code that is basically</div><div dir=3D"auto">if (_OSI(&quot;Linux&q=
uot;)) {</div><div dir=3D"auto">...some stale code that will corrupt random=
 RAM location...</div><div dir=3D"auto">}</div><div dir=3D"auto"><br></div>=
<div dir=3D"auto">Since then Linux doesn&#39;t identify as &quot;Linux&quot=
; anymore=C2=A0</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 6 oct. 2023, 22:28, ValdikSS &lt;<a href=3D"ma=
ilto:iam@valdikss.org.ru">iam@valdikss.org.ru</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">On 06.10.2023 21:34, ValdikSS wrote:=
<br>
&gt; What can change my mind:<br>
&gt;&gt; 1) Proof that windows does such calls<br>
&gt; <br>
&gt; Windows XP **bootloader** uses single-sector reads with int 13h to rea=
d <br>
&gt; the kernel (just checked with qemu). But the kernel seem to use direct=
 <br>
&gt; IDE controller method reading.<br>
<br>
I was checking in the wrong place. Now, checking with seabios, Windows <br>
XP bootloader is reading by a single sector, and the kernel uses up to <br>
63 sectors reading.<br>
<br>
disk_op d=3D0x000f3a20 lba=3D1145839 buf=3D0x00030000 count=3D5 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1145844 buf=3D0x00030000 count=3D59 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1145903 buf=3D0x00030000 count=3D4 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1145907 buf=3D0x00030000 count=3D60 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1145967 buf=3D0x00030000 count=3D3 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1145970 buf=3D0x00030000 count=3D61 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1146031 buf=3D0x00030000 count=3D2 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1146033 buf=3D0x00030000 count=3D62 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1146095 buf=3D0x00030000 count=3D1 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1146096 buf=3D0x00030000 count=3D63 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1146159 buf=3D0x00030000 count=3D63 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1146222 buf=3D0x00030000 count=3D1 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1146223 buf=3D0x00030000 count=3D62 cmd=3D2<br=
>
disk_op d=3D0x000f3a20 lba=3D1146285 buf=3D0x00030000 count=3D2 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D1146287 buf=3D0x00030000 count=3D61 cmd=3D2<br=
>
<br>
syslinux reads by 127 all the time<br>
<br>
disk_op d=3D0x000f3a20 lba=3D6544 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D6671 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D6798 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D6925 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D7052 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D7179 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D7306 buf=3D0x00010000 count=3D127 cmd=3D2<br>
disk_op d=3D0x000f3a20 lba=3D7433 buf=3D0x00010000 count=3D127 cmd=3D2<br>
<br>
Currently GRUB falls back to CHS reading if LBA has failed.<br>
</blockquote></div>

--000000000000b4bb5d0607126279--


--===============1354194209865357817==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1354194209865357817==--

