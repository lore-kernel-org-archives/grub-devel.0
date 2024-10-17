Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 239ACD2F7FB
	for <grub-devel@archiver.kernel.org>; Thu, 17 Oct 2024 07:40:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1L6p-0002jL-KY; Thu, 17 Oct 2024 03:39:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1t1L6a-0002Wk-Ey
 for grub-devel@gnu.org; Thu, 17 Oct 2024 03:39:41 -0400
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1t1L6N-0000Wu-AG
 for grub-devel@gnu.org; Thu, 17 Oct 2024 03:39:24 -0400
Received: by mail-qv1-xf34.google.com with SMTP id
 6a1803df08f44-6cbe9914487so4316346d6.1
 for <grub-devel@gnu.org>; Thu, 17 Oct 2024 00:39:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1729150754; x=1729755554; darn=gnu.org;
 h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=1xqUmel4KnDQuFzn/AGm5qMw23eiPUcgv4IzJ7S4ciA=;
 b=VQNAzrxB5lc6Hl2UzEG9wHGSOCqvXzeQ4CrIfW9htzNJRtEl43Du4LnnqBTXEIKKnQ
 8LSlNdZbktrBiSfcRDmAwKKQSg9Oe/syzNNRWNhwwrmeSpMixPh9vpo+nhP8fG2kOWZ9
 4ReaJ4vrA68LUgCbPbvj42zSr2XApZLPoHjHaKas8YcEl+vIOW73tniGq7yKTxtNN0bK
 6t6cayHZDD2URgSEFM4kI+1LYhPqrZRPJIGdG8kj+y3Kzx2uZ0oD/f1sVicFP0WD5U+K
 ZIQZBNPD+J9RYpji82q7Egu+zpNY6UhRzz290BGvpupUKXN2f2NsJYFkNtK8yv5tgtgH
 90Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729150754; x=1729755554;
 h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1xqUmel4KnDQuFzn/AGm5qMw23eiPUcgv4IzJ7S4ciA=;
 b=Ap5mIdO4zn6WoARE3bN3sas3+uk4QfRYTeZGEV7LuAiegdiTeG2nA4vFuk/5pR+RwV
 KQThDQpSjoXH6buRZ+sPIp0SSITpJzF4B9D8WNz75yZfcBaA2bS3gv/VMzEvrl6W0re6
 WDgTcZDUgggOZftlKGw3OT+m9EvxagnK/e/OevjRmB2PRrEIL/AEri/kZipMIOKNthu8
 3/OHQr7j/QZ2YBz1yxc3b5Gbn4wWLW1YArhlmHehCsdxxDnG7scZBfSGXFLm+XGZ9Ew6
 5buTxtlBp5/N27J+I+cP0okm5dEyJrP/Iw3ixPBYGXBicd50P/Qg2IxvcnOC4Utq8zyh
 bQzQ==
X-Gm-Message-State: AOJu0YwA+hPs81Chp7Xi9jBHZqhUjdrSlvEpa5HU/sgNZTwL8aUsWjml
 4uEC5j845i7vo6+uIkiRrRRU6wz8SwQgK8G9HVR2japDxm/Fe8yRaDzldh45LSccyxlxNW2aqtJ
 cFzD0aCb0fUgHmqT03If7d3iM5uwaOD4Xn3k/TSFy5R/X4Ms2
X-Google-Smtp-Source: AGHT+IF8LNm43ttdFAfJsZ1+Om6uduxg5Kg+getSoKakZhzWx+4VpvSmoTgGEvHE2CzShiVOMoccn+cSHeJQy1tB89k=
X-Received: by 2002:a05:6214:3f83:b0:6cb:fe7f:27bf with SMTP id
 6a1803df08f44-6cbfe7f2a20mr224965406d6.35.1729150753676; Thu, 17 Oct 2024
 00:39:13 -0700 (PDT)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Thu, 17 Oct 2024 00:39:12 -0700
References: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
 <CAOfAXCHBOLzYqDnFGBFMC2S4XRMKmzY86Ha81-SsKkmS6mJE9A@mail.gmail.com>
Mime-Version: 1.0
In-Reply-To: <CAOfAXCHBOLzYqDnFGBFMC2S4XRMKmzY86Ha81-SsKkmS6mJE9A@mail.gmail.com>
Date: Thu, 17 Oct 2024 00:39:12 -0700
Message-ID: <CAOfAXCEnW7WdDYvziYQ1Xx4mRwv-6FyWEKwU3uNBtL9SGv2NcA@mail.gmail.com>
Subject: Re: grub menu gets stuck issue report and fix patch merge request
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=duanyayong@bytedance.com; helo=mail-qv1-xf34.google.com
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
 =?UTF-8?B?5L2Y5byA6ZSQ?= <shekairui@bytedance.com>,
 =?UTF-8?B?6IOh5pil5Y2O?= <huchunhua.435@bytedance.com>,
 =?UTF-8?B?546L5by6?= <wangqiang.wq.frank@bytedance.com>,
 "liyongqiang@huaqin.com" <liyongqiang@huaqin.com>,
 "simon.sun@huaqin.com" <simon.sun@huaqin.com>,
 =?UTF-8?B?5qiK6YeR56eR?= <jinke.fan@bytedance.com>
Content-Type: multipart/mixed; boundary="===============5518761631879224299=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5518761631879224299==
Content-Type: multipart/alternative; boundary="0000000000006fb6950624a748f0"

--0000000000006fb6950624a748f0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+Jinke Fan

-------------------------------------------------------------------
Best Regards,
=E6=AE=B5=E4=BA=9A=E5=8B=87  Data-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=
=9F
=E4=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=
=96=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F
-------------------------------------------------------------------
From: "=E6=AE=B5=E4=BA=9A=E5=8B=87"<duanyayong@bytedance.com>
Date: Thu, Sep 26, 2024, 17:07
Subject: grub menu gets stuck issue report and fix patch merge request
To: "grub-devel@gnu.org"<grub-devel@gnu.org>
Cc: "=E4=BD=98=E5=BC=80=E9=94=90"<shekairui@bytedance.com>, "=E8=83=A1=E6=
=98=A5=E5=8D=8E"<huchunhua.435@bytedance.com>,
"=E7=8E=8B=E5=BC=BA"<wangqiang.wq.frank@bytedance.com>, "liyongqiang@huaqin=
.com"<
liyongqiang@huaqin.com>, "simon.sun@huaqin.com"<simon.sun@huaqin.com>
Sorry for correcting the mail address from sunming@huaqin.com to
simon.sun@huaqin.com.

-------------------------------------------------------------------
Best Regards,
=E6=AE=B5=E4=BA=9A=E5=8B=87  Data-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=
=9F
=E4=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=
=96=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F
-------------------------------------------------------------------
From: "=E6=AE=B5=E4=BA=9A=E5=8B=87"<duanyayong@bytedance.com>
Date: Thu, Sep 26, 2024, 16:11
Subject: grub menu gets stuck issue report and fix patch merge request
To: "grub-devel@gnu.org"<grub-devel@gnu.org>
Cc: "=E4=BD=98=E5=BC=80=E9=94=90"<shekairui@bytedance.com>, "=E8=83=A1=E6=
=98=A5=E5=8D=8E"<huchunhua.435@bytedance.com>,
"=E7=8E=8B=E5=BC=BA"<wangqiang.wq.frank@bytedance.com>, "liyongqiang@huaqin=
.com"<
liyongqiang@huaqin.com>, "sunming@huaqin.com"<sunming@huaqin.com>
Hi All,

*We are working on Debian 10 OS version and Intel Xeon-2775TE HW model
platform. We found a grub issue that grub menu will be stuck with a 1/200
ratio in AC power on/off stress test. After multiple validation and we
co-worked with Intel, we found the root cause is unreliable "rdtsc"
instruction usage. *

*And I already raised a bug with url:
**https://savannah.gnu.org/bugs/index.php?66257
<https://savannah.gnu.org/bugs/index.php?66257>** and attached related fix
patch both to bug ticket and this mail's attachment. In patch, I did a
detailed explanation and some information from Intel's expert. We are eager
to merge this fix with grub so that all GNU grub users will meet this issue
any more.*
*If there is any problem, please let us know by mail or bug ticket.*
*We are all looking forward to your feedback!*

-------------------------------------------------------------------
Best Regards,
Will Duan
Shanghai Yangpu District DouYin New Jiangwan Square T2B 3F
-------------------------------------------------------------------

--0000000000006fb6950624a748f0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.26.0_RMo5i0OM" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">+Jinke Fan</div>=
</div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div =
dir=3D"auto" style=3D"font-size:14px"><br></div></div><div style=3D"margin-=
top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-=
size:14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial,=
helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">-----------------=
--------------------------------------------------</span></span></span><spa=
n style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div><div =
style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto=
" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"fo=
nt-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">B=
est Regards,</span></span></span><span style=3D"font-size:14px"><span>=C2=
=A0<wbr></span></span></div></div><div style=3D"margin-top:4px;margin-botto=
m:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span sty=
le=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif=
"><span style=3D"color:rgb(31,35,41)">=E6=AE=B5=E4=BA=9A=E5=8B=87=C2=A0 Dat=
a-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=9F</span></span></span><span st=
yle=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div><div styl=
e=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" st=
yle=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-f=
amily:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">=E4=
=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=96=
=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3F</span></span></span></div></=
div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div di=
r=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><span st=
yle=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,=
35,41)">-------------------------------------------------------------------=
</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span=
></span></div></div></div><div class=3D"history-quote-wrapper" id=3D"lark-m=
ail-quote-172915068"><div><div style=3D"border-left:none;padding-left:0px" =
class=3D"adit-html-block adit-html-block--collapsed"><div><div class=3D"adi=
t-html-block__attr history-quote-meta-wrapper history-quote-gap-tag" id=3D"=
lark-mail-meta-HkIa6rQSV" style=3D"padding:12px;background:rgb(245,246,247)=
;color:rgb(31,35,41);border-radius:4px;margin-top:24px;margin-bottom:12px">=
<div id=3D"lark-mail-quote-207fd9e75a057777330f9d361a73f195"><div style=3D"=
word-break:break-word"><div style=3D"" class=3D"lme-line-signal"><span styl=
e=3D"white-space:nowrap">From: </span> <span style=3D"white-space:nowrap">&=
quot;=E6=AE=B5=E4=BA=9A=E5=8B=87&quot;&lt;<a class=3D"quote-head-meta-mailt=
o" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none=
;color:inherit" href=3D"mailto:duanyayong@bytedance.com">duanyayong@bytedan=
ce.com</a>&gt;</span></div><div style=3D"" class=3D"lme-line-signal"><span =
style=3D"white-space:nowrap">Date: </span> Thu, Sep 26, 2024, 17:07</div><d=
iv style=3D"" class=3D"lme-line-signal"><span style=3D"white-space:nowrap">=
Subject: </span> grub menu gets stuck issue report and fix patch merge requ=
est</div><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-spa=
ce:nowrap">To: </span> <span style=3D"white-space:nowrap"><span>&quot;<a hr=
ef=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&q=
uot;&lt;</span><a class=3D"quote-head-meta-mailto" style=3D"white-space:pre=
-wrap;word-break:break-word;text-decoration:none;color:inherit" href=3D"mai=
lto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt;</span></div><div style=
=3D"" class=3D"lme-line-signal"><span style=3D"white-space:nowrap">Cc: </sp=
an> <span style=3D"white-space:nowrap">&quot;=E4=BD=98=E5=BC=80=E9=94=90&qu=
ot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;wo=
rd-break:break-word;text-decoration:none;color:inherit" href=3D"mailto:shek=
airui@bytedance.com">shekairui@bytedance.com</a>&gt;</span>, <span style=3D=
"white-space:nowrap">&quot;=E8=83=A1=E6=98=A5=E5=8D=8E&quot;&lt;<a class=3D=
"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-wor=
d;text-decoration:none;color:inherit" href=3D"mailto:huchunhua.435@bytedanc=
e.com">huchunhua.435@bytedance.com</a>&gt;</span>, <span style=3D"white-spa=
ce:nowrap">&quot;=E7=8E=8B=E5=BC=BA&quot;&lt;<a class=3D"quote-head-meta-ma=
ilto" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:n=
one;color:inherit" href=3D"mailto:wangqiang.wq.frank@bytedance.com">wangqia=
ng.wq.frank@bytedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap=
"><span>&quot;<a href=3D"mailto:liyongqiang@huaqin.com" target=3D"_blank">l=
iyongqiang@huaqin.com</a>&quot;&lt;</span><a class=3D"quote-head-meta-mailt=
o" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none=
;color:inherit" href=3D"mailto:liyongqiang@huaqin.com">liyongqiang@huaqin.c=
om</a>&gt;</span>, <span style=3D"white-space:nowrap"><span>&quot;<a href=
=3D"mailto:simon.sun@huaqin.com" target=3D"_blank">simon.sun@huaqin.com</a>=
&quot;&lt;</span><a class=3D"quote-head-meta-mailto" style=3D"white-space:p=
re-wrap;word-break:break-word;text-decoration:none;color:inherit" href=3D"m=
ailto:simon.sun@huaqin.com">simon.sun@huaqin.com</a>&gt;</span></div></div>=
</div></div><div><div><div style=3D"word-break:break-word" id=3D"editor_ver=
sion_7.26.0_aWtXIFT3"><div style=3D"margin-top:4px;margin-bottom:4px;line-h=
eight:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-sig=
nal"><span>Sorry for correcting the mail address from <a rel=3D"nofollow no=
opener noreferrer" href=3D"mailto:sunming@huaqin.com">sunming@huaqin.com</a=
>=C2=A0to <a rel=3D"nofollow noopener noreferrer" href=3D"http://simon.sun@=
huaqin.com.">simon.sun@huaqin.com.</a></span></div></div><div style=3D"marg=
in-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-size:14px"=
 dir=3D"auto" class=3D"lme-line-signal"><br></div></div><div style=3D"margi=
n-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-size:14px" =
dir=3D"auto" class=3D"lme-line-signal"><span style=3D"font-size:14px"><span=
 style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(=
31,35,41)">----------------------------------------------------------------=
---</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></s=
pan></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-=
height:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-si=
gnal"><span style=3D"font-size:14px"><span style=3D"font-family:arial,helve=
tica,sans-serif"><span style=3D"color:rgb(31,35,41)">Best Regards,</span></=
span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span><=
/div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6">=
<div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-signal"><span =
style=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,sans-se=
rif"><span style=3D"color:rgb(31,35,41)">=E6=AE=B5=E4=BA=9A=E5=8B=87=C2=A0 =
Data-SYS-STE-=E6=93=8D=E4=BD=9C=E7=B3=BB=E7=BB=9F</span></span></span><span=
 style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div><div s=
tyle=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"fon=
t-size:14px" dir=3D"auto" class=3D"lme-line-signal"><span style=3D"font-siz=
e:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span style=
=3D"color:rgb(31,35,41)">=E4=B8=8A=E6=B5=B7=E5=B8=82=E6=9D=A8=E6=B5=A6=E5=
=8C=BA=E6=8A=96=E9=9F=B3=E6=96=B0=E6=B1=9F=E6=B9=BE=E5=B9=BF=E5=9C=BA T2B 3=
F</span></span></span></div></div><div style=3D"margin-top:4px;margin-botto=
m:4px;line-height:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"=
lme-line-signal"><span style=3D"font-size:14px"><span style=3D"font-family:=
arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">-----------=
--------------------------------------------------------</span></span></spa=
n><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div=
></div><div id=3D"lark-mail-quote-172734157" class=3D"history-quote-wrapper=
"><div><div class=3D"adit-html-block adit-html-block--collapsed" style=3D"b=
order-left:none;padding-left:0px"><div><div style=3D"padding:12px;backgroun=
d:rgb(245,246,247);color:rgb(31,35,41);border-radius:4px;margin-top:24px;ma=
rgin-bottom:12px" id=3D"lark-mail-meta-LmOVdK6lL" class=3D"adit-html-block_=
_attr history-quote-meta-wrapper"><div id=3D"lark-mail-quote-8870b62c7518eb=
960bd8089677ff6604"><div style=3D"word-break:break-word"><div class=3D"lme-=
line-signal" style=3D""><span style=3D"white-space:nowrap">From: </span> <s=
pan style=3D"white-space:nowrap">&quot;=E6=AE=B5=E4=BA=9A=E5=8B=87&quot;&lt=
;<a rel=3D"nofollow noopener noreferrer" href=3D"mailto:duanyayong@bytedanc=
e.com" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:=
none;color:inherit" class=3D"quote-head-meta-mailto">duanyayong@bytedance.c=
om</a>&gt;</span></div><div class=3D"lme-line-signal" style=3D""><span styl=
e=3D"white-space:nowrap">Date: </span> Thu, Sep 26, 2024, 16:11</div><div c=
lass=3D"lme-line-signal" style=3D""><span style=3D"white-space:nowrap">Subj=
ect: </span> grub menu gets stuck issue report and fix patch merge request<=
/div><div class=3D"lme-line-signal" style=3D""><span style=3D"white-space:n=
owrap">To: </span> <span style=3D"white-space:nowrap"><span>&quot;<a class=
=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-=
word;text-decoration:none;color:inherit" rel=3D"nofollow noopener noreferre=
r" href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&quot;&lt;</spa=
n><a rel=3D"nofollow noopener noreferrer" href=3D"mailto:grub-devel@gnu.org=
" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;=
color:inherit" class=3D"quote-head-meta-mailto">grub-devel@gnu.org</a>&gt;<=
/span></div><div class=3D"lme-line-signal" style=3D""><span style=3D"white-=
space:nowrap">Cc: </span> <span style=3D"white-space:nowrap">&quot;=E4=BD=
=98=E5=BC=80=E9=94=90&quot;&lt;<a rel=3D"nofollow noopener noreferrer" href=
=3D"mailto:shekairui@bytedance.com" style=3D"white-space:pre-wrap;word-brea=
k:break-word;text-decoration:none;color:inherit" class=3D"quote-head-meta-m=
ailto">shekairui@bytedance.com</a>&gt;</span>, <span style=3D"white-space:n=
owrap">&quot;=E8=83=A1=E6=98=A5=E5=8D=8E&quot;&lt;<a rel=3D"nofollow noopen=
er noreferrer" href=3D"mailto:huchunhua.435@bytedance.com" style=3D"white-s=
pace:pre-wrap;word-break:break-word;text-decoration:none;color:inherit" cla=
ss=3D"quote-head-meta-mailto">huchunhua.435@bytedance.com</a>&gt;</span>, <=
span style=3D"white-space:nowrap">&quot;=E7=8E=8B=E5=BC=BA&quot;&lt;<a rel=
=3D"nofollow noopener noreferrer" href=3D"mailto:wangqiang.wq.frank@bytedan=
ce.com" style=3D"white-space:pre-wrap;word-break:break-word;text-decoration=
:none;color:inherit" class=3D"quote-head-meta-mailto">wangqiang.wq.frank@by=
tedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap"><span>&quot;=
<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-brea=
k:break-word;text-decoration:none;color:inherit" rel=3D"nofollow noopener n=
oreferrer" href=3D"mailto:liyongqiang@huaqin.com">liyongqiang@huaqin.com</a=
>&quot;&lt;</span><a rel=3D"nofollow noopener noreferrer" href=3D"mailto:li=
yongqiang@huaqin.com" style=3D"white-space:pre-wrap;word-break:break-word;t=
ext-decoration:none;color:inherit" class=3D"quote-head-meta-mailto">liyongq=
iang@huaqin.com</a>&gt;</span>, <span style=3D"white-space:nowrap"><span>&q=
uot;<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-=
break:break-word;text-decoration:none;color:inherit" rel=3D"nofollow noopen=
er noreferrer" href=3D"mailto:sunming@huaqin.com">sunming@huaqin.com</a>&qu=
ot;&lt;</span><a rel=3D"nofollow noopener noreferrer" href=3D"mailto:sunmin=
g@huaqin.com" style=3D"white-space:pre-wrap;word-break:break-word;text-deco=
ration:none;color:inherit" class=3D"quote-head-meta-mailto">sunming@huaqin.=
com</a>&gt;</span></div></div></div></div><div><div id=3D"editor_version_7.=
26.0_jr9Xkhro" style=3D"word-break:break-word"><div style=3D"margin-top:4px=
;margin-bottom:4px;line-height:1.6"><div class=3D"lme-line-signal" dir=3D"a=
uto" style=3D"font-size:14px">Hi All,</div></div><div style=3D"margin-top:4=
px;margin-bottom:4px;line-height:1.6"><div class=3D"lme-line-signal" dir=3D=
"auto" style=3D"font-size:14px"><br></div></div><div style=3D"margin-top:4p=
x;margin-bottom:4px;line-height:1.6"><div class=3D"lme-line-signal" dir=3D"=
auto" style=3D"font-size:14px"><b>We are working on Debian 10 OS version an=
d Intel Xeon-2775TE HW model platform. We found a grub issue that grub menu=
 will be stuck with a 1/200 ratio in AC power on/off stress test. After mul=
tiple validation and we co-worked with Intel, we found the root cause is un=
reliable &quot;rdtsc&quot; instruction usage.=C2=A0</b></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div class=3D"lme-l=
ine-signal" dir=3D"auto" style=3D"font-size:14px"><br></div></div><div styl=
e=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div class=3D"lme-li=
ne-signal" dir=3D"auto" style=3D"font-size:14px"><b>And I already raised a =
bug with url: </b><b><a rel=3D"nofollow noopener noreferrer" class=3D"not-d=
oclink" href=3D"https://savannah.gnu.org/bugs/index.php?66257" style=3D"tex=
t-decoration:none;color:rgb(20,86,240)">https://savannah.gnu.org/bugs/index=
.php?66257</a></b><b>=C2=A0and attached related fix patch both to bug ticke=
t and this mail&#39;s attachment. In patch, I did a detailed explanation an=
d some information from Intel&#39;s expert. We are eager to merge this fix =
with grub so that all GNU grub users will meet this issue any more.</b></di=
v></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><di=
v class=3D"lme-line-signal" dir=3D"auto" style=3D"font-size:14px"><b>If the=
re is any problem, please let us know by mail or bug ticket.</b></div></div=
><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div class=
=3D"lme-line-signal" dir=3D"auto" style=3D"font-size:14px"><b>We are all lo=
oking forward to your feedback!</b></div></div><div style=3D"margin-top:4px=
;margin-bottom:4px;line-height:1.6"><div class=3D"lme-line-signal" dir=3D"a=
uto" style=3D"font-size:14px"><br></div></div><div style=3D"margin-top:4px;=
margin-bottom:4px;line-height:1.6"><div class=3D"lme-line-signal" dir=3D"au=
to" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"=
font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)"=
>-------------------------------------------------------------------</span>=
</span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span=
></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6=
"><div class=3D"lme-line-signal" dir=3D"auto" style=3D"font-size:14px"><spa=
n style=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,sans-=
serif"><span style=3D"color:rgb(31,35,41)">Best Regards,</span></span></spa=
n><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></div=
><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div class=
=3D"lme-line-signal" dir=3D"auto" style=3D"font-size:14px"><span style=3D"f=
ont-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span=
 style=3D"color:rgb(31,35,41)">Will Duan</span></span></span></div></div><d=
iv style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div class=3D=
"lme-line-signal" dir=3D"auto" style=3D"font-size:14px"><span style=3D"font=
-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span st=
yle=3D"color:rgb(31,35,41)">Shanghai Yangpu District DouYin New Jiangwan Sq=
uare T2B 3F</span></span></span></div></div><div style=3D"margin-top:4px;ma=
rgin-bottom:4px;line-height:1.6"><div class=3D"lme-line-signal" dir=3D"auto=
" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"fo=
nt-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">-=
------------------------------------------------------------------</span></=
span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span><=
/div></div></div></div></div></div></div></div></div></div></div></div></di=
v></div></body></html>

--0000000000006fb6950624a748f0--


--===============5518761631879224299==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5518761631879224299==--

