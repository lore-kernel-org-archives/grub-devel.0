Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC76EC021BE
	for <grub-devel@archiver.kernel.org>; Wed, 26 Feb 2025 03:20:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tn7xy-0007Uz-1a; Tue, 25 Feb 2025 22:20:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tn7xv-0007UH-MZ
 for grub-devel@gnu.org; Tue, 25 Feb 2025 22:20:08 -0500
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tn7xr-0001He-1j
 for grub-devel@gnu.org; Tue, 25 Feb 2025 22:20:06 -0500
Received: by mail-qv1-xf2b.google.com with SMTP id
 6a1803df08f44-6e677921db0so42988926d6.0
 for <grub-devel@gnu.org>; Tue, 25 Feb 2025 19:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1740539999; x=1741144799; darn=gnu.org;
 h=cc:to:subject:message-id:date:mime-version:from:in-reply-to
 :references:from:to:cc:subject:date:message-id:reply-to;
 bh=rcwgufodonmm7Ed7nPf8+JuMwuFuiE9im1F6wFiz72o=;
 b=VPi2xC3hHA4yDT/ope9v1RMFGB6EZ2kiZAlcFl5P2PhSP9kaR3z8JPnXpHaigctV7p
 WxsOIKjHIKvib2JXSulwZEmHWQfcI5Oqzpk0YGBMTJrGpq2/pDvoMJ9qe8Q9X8MJNt1j
 GaGYmSHqvR2q0GEoo8W6NAKGCF20f3Kv9wu2fMvwUuMRxwZ7xZRu51GL/J5Y0IbPureZ
 O/I0fwqk5g12KdH0vIEs4zABe/lNL6Wvf7d3SY8E0+4ZP3UIJYKb7KLf5AYs+f7HrRll
 khJKI+uhrkqkxjMkPrwJLu2nuCLRVqnzI7jBJp0cPve1rBNw2wMgQx0KFvPLwR+r/S1s
 XnuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740539999; x=1741144799;
 h=cc:to:subject:message-id:date:mime-version:from:in-reply-to
 :references:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=rcwgufodonmm7Ed7nPf8+JuMwuFuiE9im1F6wFiz72o=;
 b=t5NSpraepHiIy6PT5hR5ZQ+NB68pFDzJdBOAVNv+y0Fgj5gSHNnW8LJSgNwsnayKAz
 cpZ/nqpPdPKUBI8ZfY2iTHanPkp03tN+EbM2u6YBvh2jgn4KuQTKevWL6siwMkqbveZr
 NcafuR53NzBgZjtHr7c9BF8bsKwb5ggNC9VnykpFXq9EoYAcjn8mCIK4jmpAEk+JcyZR
 4c1nAf0wr8qlPiJKJYFGULL+EI8v97n2aF30BKp67YF1UemLhWHeaGtGvivtqCacYw7N
 c+oPZS5LApBxNEw+Iqn3WtK63s0cqIF1sGjQ+NMGRy2p670b/MnpEIxugyfFakcXNy69
 mlGQ==
X-Gm-Message-State: AOJu0Yy280GmmO2hmQY2bgBky2/BrTCSjJr7tvOSWHDTi08wChUjDGid
 AG85qupSRP7pP+o8TLKSjNAssNOuf3//N0yRciDdyHB//7HyOxXpqPCajn0y4kHGIdyVIlAq5Qa
 FT1UYNneEBWrWZ7ThbPAfPugmxozypFf7sHnApg==
X-Gm-Gg: ASbGnctuHq4orNKLkXNPtn7GcRqmyfV1lBuqUcVwKOfqstEVmHE3V5EEIW0fXjBcBjS
 qxf00fJWYot5MSDDlwll76eklGsEgSOPgDQjzDAsthLoD3H0kJe6JIVX1mviJUk7xs7iDnjcnHd
 ZDpf/kJaSdqQ==
X-Google-Smtp-Source: AGHT+IFjAA1JxROiaviP9o5HAUKr31MDK8XD3ing02Ug2Cg8HOrzBMaFL1mx8VGluLZoINsGBtaUpZAHDyCNywLsDZY=
X-Received: by 2002:ad4:434d:0:b0:6e8:89bd:2b50 with SMTP id
 6a1803df08f44-6e889bd30e3mr5817106d6.7.1740539999145; Tue, 25 Feb 2025
 19:19:59 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Tue, 25 Feb 2025 19:19:58 -0800
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Tue, 25 Feb 2025 19:19:58 -0800
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
 <20241209064832.87166-1-duanyayong@bytedance.com>
 <20241219194736.pi42bgabi5bracrq@tomti.i.net-space.pl>
 <CAOfAXCEXCQq5r7wfvyxoyZNfDtgmG-oYxiZESBY+rAaGgbLFhQ@mail.gmail.com>
 <CAOfAXCEEH1gC+NbG+9_w3fYgg3pCUs+Wf4HHQCCdMcxqZesOUQ@mail.gmail.com>
 <20250225153458.j6yfl6jpxzew4dsh@tomti.i.net-space.pl>
In-Reply-To: <20250225153458.j6yfl6jpxzew4dsh@tomti.i.net-space.pl>
Mime-Version: 1.0
Date: Tue, 25 Feb 2025 19:19:58 -0800
X-Gm-Features: AQ5f1JqLZaC6Izc2mLs9SVVHQxpfR4LXjtkJZBozlHcEzqUkniCTqBGhb7WvCTA
Message-ID: <CAOfAXCGRmF-0pV2qbRR7m4G+pifHe4UywACyU_=C6xmOc3g_SA@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
 unserialized rdtsc
To: Daniel Kiper <dkiper@net-space.pl>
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
Cc: =?UTF-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>, grub-devel@gnu.org,
 shekairui@bytedance.com, jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Content-Type: multipart/mixed; boundary="===============4594238215830233086=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4594238215830233086==
Content-Type: multipart/alternative; boundary="0000000000005de7b9062f030c4a"

--0000000000005de7b9062f030c4a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

That's alright!
May I know if the first patch is allowed to be merged? And how long will it
be merged approximately=EF=BC=9F
So that I can track it after that time! Thanks!
-------------------------------------------------------------------
Best Regards,
Will Duan  Data-SYS-STE-OS
3F, T2B, Xinjiangwan Square, Yangpu District, Shanghai
-------------------------------------------------------------------
From: "Daniel Kiper"<dkiper@net-space.pl>
Date: Tue, Feb 25, 2025, 23:35
Subject: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
unserialized rdtsc
To: "=E6=AE=B5=E4=BA=9A=E5=8B=87"<duanyayong@bytedance.com>
Cc: <grub-devel@gnu.org>, <shekairui@bytedance.com>, <
jinke.fan@bytedance.com>, <huchunhua.435@bytedance.com>, <
likunkun.123@bytedance.com>, "Li Yongqiang"<liyongqiang@huaqin.com>, "Sun
Ming"<simon.sun@huaqin.com>
Hi,

On Mon, Feb 24, 2025 at 10:41:38PM -0800, =E6=AE=B5=E4=BA=9A=E5=8B=87 wrote=
:
> Hello Daniel,
> May I know the Merge Plan of Grub Master branch?
> From this time, we almost check grub master changes every day
> and take enough patience to wait for the bugfix to be merged.
> But we found the recent update of master branch has no our
> two bugfix patches. If there are any extra problems, we sincerely hope
> we can know it, so that we can plan our OS release.
>
> Our two bugfix patches:
> https://lists.gnu.org/archive/html/grub-devel/2024-11/msg00222.html
> https://lists.gnu.org/archive/html/grub-devel/2025-01/msg00051.html

The second one is queued for push. It should happen no later than by
the end of the week. Sorry for delay...

Daniel

--0000000000005de7b9062f030c4a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.37.0_aIdWeJEP" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Hi,=C2=A0</div><=
/div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div d=
ir=3D"auto" style=3D"font-size:14px"><br></div></div><div style=3D"margin-t=
op:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-s=
ize:14px">That&#39;s alright!</div></div><div style=3D"margin-top:4px;margi=
n-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Ma=
y I know if the first patch is allowed to be merged? And how long will it b=
e merged approximately=EF=BC=9F</div></div><div style=3D"margin-top:4px;mar=
gin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">=
So that I can track it after that time! Thanks!</div></div><div style=3D"ma=
rgin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"=
font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-family:a=
rial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">------------=
-------------------------------------------------------</span></span></span=
><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div>=
<div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D=
"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=
=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,=
41)"><span style=3D"background-color:rgb(255,255,255)">Best Regards,</span>=
</span></span></span><span style=3D"font-size:14px"><span style=3D"font-fam=
ily:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,&quot;H=
elvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Yahei&qu=
ot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color Emoji&q=
uot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span style=3D=
"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,255)"><sp=
an>=C2=A0<wbr></span></span></span></span></span></div></div><div style=3D"=
margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=
=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-fami=
ly:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)"><span st=
yle=3D"background-color:rgb(255,255,255)">Will Duan=C2=A0 Data-SYS-STE-OS</=
span></span></span></span></div></div><div style=3D"margin-top:4px;margin-b=
ottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span=
 style=3D"font-size:14px"><span style=3D"font-family:&quot;PingFang SC&quot=
;,&quot;Segoe UI&quot;,Arial,&quot;Microsoft YaHei&quot;,=E5=BE=AE=E8=BD=AF=
=E9=9B=85=E9=BB=91,=E5=AE=8B=E4=BD=93,sans-serif"><span style=3D"color:rgb(=
42,47,69)"><span style=3D"background-color:rgb(255,255,255)">3F, T2B, Xinji=
angwan Square, Yangpu District, Shanghai</span></span></span></span></div><=
/div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div d=
ir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><span s=
tyle=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31=
,35,41)">------------------------------------------------------------------=
-</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></spa=
n></span></div></div></div><div class=3D"history-quote-wrapper" id=3D"lark-=
mail-quote-174053992"><div><div style=3D"border-left:none;padding-left:0px"=
 class=3D"adit-html-block adit-html-block--collapsed"><div><div class=3D"ad=
it-html-block__attr history-quote-meta-wrapper history-quote-gap-tag" id=3D=
"lark-mail-meta-fRu5unyXk" style=3D"padding:12px;background:rgb(245,246,247=
);color:rgb(31,35,41);border-radius:4px;margin-top:24px;margin-bottom:12px"=
><div id=3D"lark-mail-quote-793a4ac7cc52db52923d1a5a4979b4aa"><div style=3D=
"word-break:break-word"><div style=3D"" class=3D"lme-line-signal"><span sty=
le=3D"white-space:nowrap">From: </span> <span style=3D"white-space:nowrap">=
&quot;Daniel Kiper&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"wh=
ite-space:pre-wrap;word-break:break-word;text-decoration:none;color:inherit=
" href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt;</span></d=
iv><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-space:now=
rap">Date: </span> Tue, Feb 25, 2025, 23:35</div><div style=3D"" class=3D"l=
me-line-signal"><span style=3D"white-space:nowrap">Subject: </span> [Extern=
al] Re: [PATCH] BugFix: grub menu gets stuck due to unserialized rdtsc</div=
><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-space:nowra=
p">To: </span> <span style=3D"white-space:nowrap">&quot;=E6=AE=B5=E4=BA=9A=
=E5=8B=87&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space=
:pre-wrap;word-break:break-word;text-decoration:none;color:inherit" href=3D=
"mailto:duanyayong@bytedance.com">duanyayong@bytedance.com</a>&gt;</span></=
div><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-space:no=
wrap">Cc: </span> <span style=3D"white-space:nowrap">&lt;<a class=3D"quote-=
head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word;text-=
decoration:none;color:inherit" href=3D"mailto:grub-devel@gnu.org">grub-deve=
l@gnu.org</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;<a class=
=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-=
word;text-decoration:none;color:inherit" href=3D"mailto:shekairui@bytedance=
.com">shekairui@bytedance.com</a>&gt;</span>, <span style=3D"white-space:no=
wrap">&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap=
;word-break:break-word;text-decoration:none;color:inherit" href=3D"mailto:j=
inke.fan@bytedance.com">jinke.fan@bytedance.com</a>&gt;</span>, <span style=
=3D"white-space:nowrap">&lt;<a class=3D"quote-head-meta-mailto" style=3D"wh=
ite-space:pre-wrap;word-break:break-word;text-decoration:none;color:inherit=
" href=3D"mailto:huchunhua.435@bytedance.com">huchunhua.435@bytedance.com</=
a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;<a class=3D"quote-hea=
d-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word;text-dec=
oration:none;color:inherit" href=3D"mailto:likunkun.123@bytedance.com">liku=
nkun.123@bytedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&=
quot;Li Yongqiang&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"whi=
te-space:pre-wrap;word-break:break-word;text-decoration:none;color:inherit"=
 href=3D"mailto:liyongqiang@huaqin.com">liyongqiang@huaqin.com</a>&gt;</spa=
n>, <span style=3D"white-space:nowrap">&quot;Sun Ming&quot;&lt;<a class=3D"=
quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word=
;text-decoration:none;color:inherit" href=3D"mailto:simon.sun@huaqin.com">s=
imon.sun@huaqin.com</a>&gt;</span></div></div></div></div><div><div class=
=3D"lme-line-signal">Hi,
<br>
<br>On Mon, Feb 24, 2025 at 10:41:38PM -0800, =E6=AE=B5=E4=BA=9A=E5=8B=87 w=
rote:
<br>&gt; Hello Daniel,
<br>&gt; May I know the Merge Plan=C2=A0of Grub Master branch?=C2=A0
<br>&gt; From this time, we almost check grub master changes every day
<br>&gt; and take enough patience to wait for the bugfix to be merged.
<br>&gt; But we found the recent update of master branch has no our
<br>&gt; two bugfix patches. If there are any extra problems, we sincerely =
hope
<br>&gt; we can know it, so that we can plan our OS release.
<br>&gt;
<br>&gt; Our two bugfix patches:
<br><span>&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-devel/202=
4-11/msg00222.html" target=3D"_blank">https://lists.gnu.org/archive/html/gr=
ub-devel/2024-11/msg00222.html</a>
</span><br><span>&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-de=
vel/2025-01/msg00051.html" target=3D"_blank">https://lists.gnu.org/archive/=
html/grub-devel/2025-01/msg00051.html</a>
</span><br>
<br>The second one is queued for push. It should happen no later than by
<br>the end of the week. Sorry for delay...
<br>
<br>Daniel<br></div></div></div></div></div></div></body></html>

--0000000000005de7b9062f030c4a--


--===============4594238215830233086==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4594238215830233086==--

