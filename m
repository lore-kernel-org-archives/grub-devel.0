Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 636B0D12D79
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 06:43:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAO7t-0007aL-6x; Mon, 11 Nov 2024 01:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tAO7p-0007WE-Pr
 for grub-devel@gnu.org; Mon, 11 Nov 2024 01:42:14 -0500
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tAO7m-0000jr-Sk
 for grub-devel@gnu.org; Mon, 11 Nov 2024 01:42:13 -0500
Received: by mail-qv1-xf2b.google.com with SMTP id
 6a1803df08f44-6cbce8d830dso30658176d6.1
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 22:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1731307329; x=1731912129; darn=gnu.org;
 h=cc:to:subject:message-id:date:mime-version:in-reply-to:references
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=rXr4KLM9G3TghPph1F1R/lX/5+H2Xm3u14pM9p0wSH4=;
 b=jkd1iHTjoaSSEM55cDuQayXnt8Bvi29s8c28ma6m9xgL6D0xlEf6UfSNtjdJYmAFzl
 hE59D7xBEL5eF94hqoS6VltCdR2Tk0h0eAU40cEdjvKBkArJf/VpFeqkwwQE/W1pfPUp
 Zz2uA+dylqbILsYyT4SudL5mHnd3pYzV7ZSeSzRnyfEWtdDoLOT9rfTsWPSRW8NWDHHz
 PiQiMBKw9h2AQyCy87UT0DhFVitl9OJ9tERclnbOqVWDIDoi07+yHOtwNWdoqnfGxNbq
 D+oVQgCwZ1mM5DWYFxKgL8/IMaijtsWPlfz+dTNv/I7b9oVpTy6jVOpzHYEZ52KvVMp2
 5STw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731307329; x=1731912129;
 h=cc:to:subject:message-id:date:mime-version:in-reply-to:references
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=rXr4KLM9G3TghPph1F1R/lX/5+H2Xm3u14pM9p0wSH4=;
 b=Mq748K5JnGUrNjZX3HdGj8+DPk+DkTgd3HX6sWj0k1JS92yc35mj7G0tHfTVRpr861
 04Mco1xD2M1t5hErEbcazLkf7ARqCSlMgp+MrYpBXQRNrbWY3+uCkcecQLiG5Om7w9Fp
 GlgBvvW33xkzAuuxaHMgKYW7YPGgMEpmzYJAgfGoPxeD1N1OH+dZ03p5uNmFHO+IlSaS
 HjILMMVMlEqFsG92SbFo4CKVfqIfX7XHPUCtiNPtbu5c6sq/0tquzmpPIbXBNON3eW2B
 dXpW7jo2pYcNQVU5X2oIldp2+Ct4rEkv6LqCvxuWl0g3m3tsl5owoRyzlnfqVQaYUsfX
 R+cQ==
X-Gm-Message-State: AOJu0YyAY5jGGhVCy5vPMKSEHlI1Bp2VZGXdnu2zQ2OaMOu1/+ldRtDs
 KRtJyI0JGOxmq7T8gXG5u5Njhy/0Z6S9kt3yGC8QPD0mjzPOTZGxBRGMqClguypl0Zw+8ojwkg0
 T4cfjoTKIyWnmHW7hS/mS40c9cyg6CK78E4Vkrg==
X-Google-Smtp-Source: AGHT+IFPwUzOHk/AQy7tFlLB/kA0OxP3OsYrOY+l+30fiXP/o3Jcy+PFM8Wo7l+78lynw42J4A/0DH9luVmxEOp5dro=
X-Received: by 2002:a05:6214:450a:b0:6cb:7de8:feb9 with SMTP id
 6a1803df08f44-6d39e1a6ec8mr175973376d6.34.1731307329479; Sun, 10 Nov 2024
 22:42:09 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Sun, 10 Nov 2024 22:42:08 -0800
References: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
 <20241108121643.692638b8@crass-HP-ZBook-15-G2>
In-Reply-To: <20241108121643.692638b8@crass-HP-ZBook-15-G2>
Mime-Version: 1.0
Date: Sun, 10 Nov 2024 22:42:08 -0800
Message-ID: <CAOfAXCHFh7V_2-K16vT0+mzjR5KnJd9MXQMn5mWCQegJGJ0ekA@mail.gmail.com>
Subject: Re: [External] Re: grub menu gets stuck issue report and fix patch
 merge request
To: development@efficientek.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=duanyayong@bytedance.com; helo=mail-qv1-xf2b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: =?utf-8?b?5q615Lqa5YuHIHZpYSBHcnViLWRldmVs?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>,
 grub-devel <grub-devel@gnu.org>,
 =?UTF-8?B?5L2Y5byA6ZSQ?= <shekairui@bytedance.com>,
 =?UTF-8?B?6IOh5pil5Y2O?= <huchunhua.435@bytedance.com>,
 =?UTF-8?B?546L5by6?= <wangqiang.wq.frank@bytedance.com>,
 Li Yongqiang <liyongqiang@huaqin.com>,
 "sunming@huaqin.com" <sunming@huaqin.com>, dkiper <dkiper@net-space.pl>
Content-Type: multipart/mixed; boundary="===============7569024713427518589=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7569024713427518589==
Content-Type: multipart/alternative; boundary="0000000000005efc0c06269d660a"

--0000000000005efc0c06269d660a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Glenn,

Thanks very much for your tips. We already re-sent the patch by `git
send-mail` with theme "*[PATCH] BugFix: grub menu gets stuck due to
unreliable rdtsc instruction*" and cc @Daniel to get his attention to this
patch.
Waiting for your feedback.

-------------------------------------------------------------------
Best Regards,
Yayong Duan
T2B 3F, Tik Yin New Jiangwan Plaza, Yangpu District, Shanghai, China
-------------------------------------------------------------------
From: "Glenn Washburn"<development@efficientek.com>
Date: Sat, Nov 9, 2024, 02:17
Subject: [External] Re: grub menu gets stuck issue report and fix patch
merge request
To: "=E6=AE=B5=E4=BA=9A=E5=8B=87 via Grub-devel"<grub-devel@gnu.org>
Cc: "=E6=AE=B5=E4=BA=9A=E5=8B=87"<duanyayong@bytedance.com>, "=E4=BD=98=E5=
=BC=80=E9=94=90"<shekairui@bytedance.com>, "=E8=83=A1=E6=98=A5=E5=8D=8E"<
huchunhua.435@bytedance.com>, "=E7=8E=8B=E5=BC=BA"<wangqiang.wq.frank@byted=
ance.com>, "
liyongqiang@huaqin.com"<liyongqiang@huaqin.com>, "sunming@huaqin.com"<
sunming@huaqin.com>
Hi =E6=AE=B5=E4=BA=9A=E5=8B=87,

I think you will get more of a response if you use git-send to send
this patch inline (not attached), and to CC Daniel (Daniel Kiper
<dkiper@net-space.pl>). And do periodically check back in. I have the
feeling that Daniel is overwhelmed with some large patch sets and may
take some time to get to this.

Glenn

On Thu, 26 Sep 2024 03:11:04 -0500
=E6=AE=B5=E4=BA=9A=E5=8B=87 via Grub-devel <grub-devel@gnu.org> wrote:

> Hi All,
>
> *We are working on Debian 10 OS version and Intel Xeon-2775TE HW model
> platform. We found a grub issue that grub menu will be stuck with a 1/200
> ratio in AC power on/off stress test. After multiple validation and we
> co-worked with Intel, we found the root cause is unreliable "rdtsc"
> instruction usage. *
>
> *And I already raised a bug with url:
> **https://savannah.gnu.org/bugs/index.php?66257
> <https://savannah.gnu.org/bugs/index.php?66257>** and attached related
fix
> patch both to bug ticket and this mail's attachment. In patch, I did a
> detailed explanation and some information from Intel's expert. We are
eager
> to merge this fix with grub so that all GNU grub users will meet this
issue
> any more.*
> *If there is any problem, please let us know by mail or bug ticket.*
> *We are all looking forward to your feedback!*
>
> -------------------------------------------------------------------
> Best Regards,
> Will Duan
> Shanghai Yangpu District DouYin New Jiangwan Square T2B 3F
> -------------------------------------------------------------------

--0000000000005efc0c06269d660a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.26.0_DSuERb8t" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Hi Glenn,</div><=
/div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div d=
ir=3D"auto" style=3D"font-size:14px"><br></div></div><div style=3D"margin-t=
op:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-s=
ize:14px">Thanks very much for your tips. We already re-sent the patch by `=
git send-mail` with theme &quot;<b>[PATCH] BugFix: grub menu gets stuck due=
 to unreliable rdtsc instruction</b>&quot; and cc @Daniel to get his attent=
ion to this patch.</div></div><div style=3D"margin-top:4px;margin-bottom:4p=
x;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Waiting for y=
our feedback.</div></div><div style=3D"margin-top:4px;margin-bottom:4px;lin=
e-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><br></div></div><d=
iv style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"a=
uto" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D=
"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)=
">-------------------------------------------------------------------</span=
></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></spa=
n></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.=
6"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px=
"><span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"col=
or:rgb(31,35,41)">Best Regards,</span></span></span><span style=3D"font-siz=
e:14px"><span>=C2=A0<wbr></span></span></div></div><div style=3D"margin-top=
:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-siz=
e:14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial,hel=
vetica,sans-serif"><span style=3D"color:rgb(31,35,41)">Yayong Duan</span></=
span></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line=
-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"font=
-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span st=
yle=3D"color:rgb(31,35,41)">T2B 3F, Tik Yin New Jiangwan Plaza, Yangpu Dist=
rict, Shanghai, China</span></span></span></div></div><div style=3D"margin-=
top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-=
size:14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial,=
helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">-----------------=
--------------------------------------------------</span></span></span><spa=
n style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div></div=
><div class=3D"history-quote-wrapper" id=3D"lark-mail-quote-173130725"><div=
><div id=3D"lark-mail-quote-173130707" class=3D"history-quote-wrapper"><div=
 class=3D"adit-html-block adit-html-block--collapsed" style=3D"border-left:=
none;padding-left:0px"><div><div style=3D"padding:12px;background:rgb(245,2=
46,247);color:rgb(31,35,41);border-radius:4px;margin-top:24px;margin-bottom=
:12px" id=3D"lark-mail-meta-sbpepqdgc" class=3D"adit-html-block__attr histo=
ry-quote-meta-wrapper history-quote-gap-tag"><div id=3D"lark-mail-quote-292=
fa483c0c35c0605c494fab1412d07"><div style=3D"word-break:break-word"><div cl=
ass=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">From:=
 </span> <span style=3D"white-space:nowrap">&quot;Glenn Washburn&quot;&lt;<=
a href=3D"mailto:development@efficientek.com" style=3D"white-space:pre-wrap=
;word-break:break-word;text-decoration:none;color:inherit" class=3D"quote-h=
ead-meta-mailto">development@efficientek.com</a>&gt;</span></div><div class=
=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">Date: </=
span> Sat, Nov 9, 2024, 02:17</div><div class=3D"lme-line-signal" style=3D"=
"><span style=3D"white-space:nowrap">Subject: </span> [External] Re: grub m=
enu gets stuck issue report and fix patch merge request</div><div class=3D"=
lme-line-signal" style=3D""><span style=3D"white-space:nowrap">To: </span> =
<span style=3D"white-space:nowrap">&quot;=E6=AE=B5=E4=BA=9A=E5=8B=87 via Gr=
ub-devel&quot;&lt;<a href=3D"mailto:grub-devel@gnu.org" style=3D"white-spac=
e:pre-wrap;word-break:break-word;text-decoration:none;color:inherit" class=
=3D"quote-head-meta-mailto">grub-devel@gnu.org</a>&gt;</span></div><div cla=
ss=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">Cc: </=
span> <span style=3D"white-space:nowrap">&quot;=E6=AE=B5=E4=BA=9A=E5=8B=87&=
quot;&lt;<a href=3D"mailto:duanyayong@bytedance.com" style=3D"white-space:p=
re-wrap;word-break:break-word;text-decoration:none;color:inherit" class=3D"=
quote-head-meta-mailto">duanyayong@bytedance.com</a>&gt;</span>, <span styl=
e=3D"white-space:nowrap">&quot;=E4=BD=98=E5=BC=80=E9=94=90&quot;&lt;<a href=
=3D"mailto:shekairui@bytedance.com" style=3D"white-space:pre-wrap;word-brea=
k:break-word;text-decoration:none;color:inherit" class=3D"quote-head-meta-m=
ailto">shekairui@bytedance.com</a>&gt;</span>, <span style=3D"white-space:n=
owrap">&quot;=E8=83=A1=E6=98=A5=E5=8D=8E&quot;&lt;<a href=3D"mailto:huchunh=
ua.435@bytedance.com" style=3D"white-space:pre-wrap;word-break:break-word;t=
ext-decoration:none;color:inherit" class=3D"quote-head-meta-mailto">huchunh=
ua.435@bytedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&qu=
ot;=E7=8E=8B=E5=BC=BA&quot;&lt;<a href=3D"mailto:wangqiang.wq.frank@bytedan=
ce.com" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration=
:none;color:inherit" class=3D"quote-head-meta-mailto">wangqiang.wq.frank@by=
tedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap"><span>&quot;=
<a href=3D"mailto:liyongqiang@huaqin.com" target=3D"_blank">liyongqiang@hua=
qin.com</a>&quot;&lt;</span><a href=3D"mailto:liyongqiang@huaqin.com" style=
=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;color:i=
nherit" class=3D"quote-head-meta-mailto">liyongqiang@huaqin.com</a>&gt;</sp=
an>, <span style=3D"white-space:nowrap"><span>&quot;<a href=3D"mailto:sunmi=
ng@huaqin.com" target=3D"_blank">sunming@huaqin.com</a>&quot;&lt;</span><a =
href=3D"mailto:sunming@huaqin.com" style=3D"white-space:pre-wrap;word-break=
:break-word;text-decoration:none;color:inherit" class=3D"quote-head-meta-ma=
ilto">sunming@huaqin.com</a>&gt;</span></div></div></div></div><div><div cl=
ass=3D"lme-line-signal">Hi =E6=AE=B5=E4=BA=9A=E5=8B=87,
<br>
<br>I think you will get more of a response if you use git-send to send
<br>this patch inline (not attached), and to CC Daniel (Daniel Kiper
<br><span>&lt;<a href=3D"mailto:dkiper@net-space.pl" target=3D"_blank">dkip=
er@net-space.pl</a>&gt;). And do periodically check back in. I have the
</span><br>feeling that Daniel is overwhelmed with some large patch sets an=
d may
<br>take some time to get to this.
<br>
<br>Glenn
<br>
<br>On Thu, 26 Sep 2024 03:11:04 -0500
<br><span>=E6=AE=B5=E4=BA=9A=E5=8B=87 via Grub-devel &lt;<a href=3D"mailto:=
grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt; wrote:
</span><br>
<br>&gt; Hi All,
<br>&gt;=20
<br>&gt; *We are working on Debian 10 OS version and Intel Xeon-2775TE HW m=
odel
<br>&gt; platform. We found a grub issue that grub menu will be stuck with =
a 1/200
<br>&gt; ratio in AC power on/off stress test. After multiple validation an=
d we
<br>&gt; co-worked with Intel, we found the root cause is unreliable &quot;=
rdtsc&quot;
<br>&gt; instruction usage. *
<br>&gt;=20
<br>&gt; *And I already raised a bug with url:
<br><span>&gt; **<a href=3D"https://savannah.gnu.org/bugs/index.php?66257" =
target=3D"_blank">https://savannah.gnu.org/bugs/index.php?66257</a>
</span><br><span>&gt; &lt;<a href=3D"https://savannah.gnu.org/bugs/index.ph=
p?66257" target=3D"_blank">https://savannah.gnu.org/bugs/index.php?66257</a=
>&gt;** and attached related fix
</span><br>&gt; patch both to bug ticket and this mail&#39;s attachment. In=
 patch, I did a
<br>&gt; detailed explanation and some information from Intel&#39;s expert.=
 We are eager
<br>&gt; to merge this fix with grub so that all GNU grub users will meet t=
his issue
<br>&gt; any more.*
<br>&gt; *If there is any problem, please let us know by mail or bug ticket=
.*
<br>&gt; *We are all looking forward to your feedback!*
<br>&gt;=20
<br>&gt; ------------------------------------------------------------------=
-
<br>&gt; Best Regards,
<br>&gt; Will Duan
<br>&gt; Shanghai Yangpu District DouYin New Jiangwan Square T2B 3F
<br>&gt; ------------------------------------------------------------------=
-<br></div></div></div></div></div></div></div></body></html>

--0000000000005efc0c06269d660a--


--===============7569024713427518589==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7569024713427518589==--

