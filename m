Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E3CBCDE009
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 13:54:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stowa-0003Ta-VH; Thu, 26 Sep 2024 09:54:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1stkTB-0002tM-OB
 for grub-devel@gnu.org; Thu, 26 Sep 2024 05:07:30 -0400
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1stkT9-0007av-E3
 for grub-devel@gnu.org; Thu, 26 Sep 2024 05:07:29 -0400
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-6c524b4f8b9so6477466d6.3
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 02:07:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1727341642; x=1727946442; darn=gnu.org;
 h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=hU8Udlz9aAwoH56ge8xNpbuvpNfwgU6WnAcyyg5aQLA=;
 b=Rr+GMItwRMzseJuO3H+Y6zsagzg0Pl1zFbt1WHcMYoicb2hFDfWJ87mpdFw5VraD+5
 PROZvrzsM5gFNcchx72fFtiYa0QWmWGNdongvPs7xF3W9q/3wFA1PO847ed0EcS+7ljI
 jzegFim67p4qCvJJie4qZ5S34wrh53wOiJnrt4xppE8s3x5NGFxOoRLMF2nk7n9NJRV2
 JfhNiOTfO279lXnVo5jswejtZxrFeob+CQNwJl7q8Ei+9NF9B1QiwjA58MwfXoGaCxSi
 CHpLXje08tlzuf9O0cvFA6lIfmu48O5rAovqF5EGIsNPXIsjmStpLyhihc22a9XBk9vh
 qrxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727341642; x=1727946442;
 h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hU8Udlz9aAwoH56ge8xNpbuvpNfwgU6WnAcyyg5aQLA=;
 b=Jw19cAsuRG+u6rNum937bKSCiF5MP+YEJTHaCrc86z2pgyc7yKToyj/IZOeV1ivrfl
 WB8wnLtKlYciMy7sfVNH+S2WfHG5KW/oRg+FDMpcsdVA5k1c2yaX8yQS8GCd6wpReMeH
 cc2YlabrLzCoVmpDRJzPUGQFHQN80lpavKrVwCcYGoQviHdHeQkHEd7Js4ufBufyT4qI
 1eSGWrHHnbbtmC2v4gdqsKQ7/poJKBfMLIslaB4vmzAe+yi9L0f822A6RWyl+LfXEbP6
 YNNuOYLEEE6rDswn5ESkcqScoGyKHJZ8QBhDB6zfHt1YcT26ip3h/bAe4OHj3bvzwiTb
 9Icw==
X-Gm-Message-State: AOJu0YwkXRgByYdpCVnN2lciMZB3V8VxKWlfQ933I9Mi/wVTrlz9mOp+
 TKovPAbgmaknoHlTjGy+DcpQMuz3Karwz9C7EtCIKlYtG7fswR0YsZ4KfjVElh4iy1Rs9/mAygx
 NciCFiEUlNbXrsFuoaP7F13t8V8kfCCFAxuWpfw8Oc7gzy77l
X-Google-Smtp-Source: AGHT+IFmKiSM1huqHMmt5AFltaXWiw6HcKD1HaJg0Q5Vz3XC2WgeJUf9+tNxhfJMTKpnjnXmEnQZQptT8CNBaY6AW0A=
X-Received: by 2002:a05:6214:440b:b0:6c3:7030:d28a with SMTP id
 6a1803df08f44-6cb1de31edemr70244256d6.43.1727341642257; Thu, 26 Sep 2024
 02:07:22 -0700 (PDT)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Thu, 26 Sep 2024 02:07:21 -0700
Mime-Version: 1.0
In-Reply-To: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
References: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
Date: Thu, 26 Sep 2024 02:07:21 -0700
Message-ID: <CAOfAXCHBOLzYqDnFGBFMC2S4XRMKmzY86Ha81-SsKkmS6mJE9A@mail.gmail.com>
Subject: grub menu gets stuck issue report and fix patch merge request
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=duanyayong@bytedance.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 26 Sep 2024 09:54:05 -0400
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
 "simon.sun@huaqin.com" <simon.sun@huaqin.com>
Content-Type: multipart/mixed; boundary="===============6748410071821663143=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6748410071821663143==
Content-Type: multipart/alternative; boundary="000000000000fe2dff0623021025"

--000000000000fe2dff0623021025
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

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

--000000000000fe2dff0623021025
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.26.0_aWtXIFT3" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span>Sorry for =
correcting the mail address from <a href=3D"mailto:sunming@huaqin.com" targ=
et=3D"_blank">sunming@huaqin.com</a>=C2=A0to <a href=3D"simon.sun@huaqin.co=
m." target=3D"_blank">simon.sun@huaqin.com.</a></span></div></div><div styl=
e=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" st=
yle=3D"font-size:14px"><br></div></div><div style=3D"margin-top:4px;margin-=
bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><spa=
n style=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,sans-=
serif"><span style=3D"color:rgb(31,35,41)">--------------------------------=
-----------------------------------</span></span></span><span style=3D"font=
-size:14px"><span>=C2=A0<wbr></span></span></div></div><div style=3D"margin=
-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font=
-size:14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial=
,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">Best Regards,</s=
pan></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></=
span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height=
:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:1=
4px"><span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"=
color:rgb(31,35,41)">=E6=AE=B5=E4=BA=9A=E5=8B=87=C2=A0 Data-SYS-STE-=E6=93=
=8D=E4=BD=9C=E7=B3=BB=E7=BB=9F</span></span></span><span style=3D"font-size=
:14px"><span>=C2=A0<wbr></span></span></div></div><div style=3D"margin-top:=
4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size=
:14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial,helv=
etica,sans-serif"><span style=3D"color:rgb(31,35,41)">=E4=B8=8A=E6=B5=B7=E5=
=B8=82=E6=9D=A8=E6=B5=A6=E5=8C=BA=E6=8A=96=E9=9F=B3=E6=96=B0=E6=B1=9F=E6=B9=
=BE=E5=B9=BF=E5=9C=BA T2B 3F</span></span></span></div></div><div style=3D"=
margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=
=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-fami=
ly:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">--------=
-----------------------------------------------------------</span></span></=
span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div></=
div></div><div class=3D"history-quote-wrapper" id=3D"lark-mail-quote-172734=
157"><div><div style=3D"border-left:none;padding-left:0px" class=3D"adit-ht=
ml-block adit-html-block--collapsed"><div><div class=3D"adit-html-block__at=
tr history-quote-meta-wrapper history-quote-gap-tag" id=3D"lark-mail-meta-L=
mOVdK6lL" style=3D"padding:12px;background:rgb(245,246,247);color:rgb(31,35=
,41);border-radius:4px;margin-top:24px;margin-bottom:12px"><div id=3D"lark-=
mail-quote-8870b62c7518eb960bd8089677ff6604"><div style=3D"word-break:break=
-word"><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-space=
:nowrap">From: </span> <span style=3D"white-space:nowrap">&quot;=E6=AE=B5=
=E4=BA=9A=E5=8B=87&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"wh=
ite-space:pre-wrap;word-break:break-word;text-decoration:none;color:inherit=
" href=3D"mailto:duanyayong@bytedance.com">duanyayong@bytedance.com</a>&gt;=
</span></div><div style=3D"" class=3D"lme-line-signal"><span style=3D"white=
-space:nowrap">Date: </span> Thu, Sep 26, 2024, 16:11</div><div style=3D"" =
class=3D"lme-line-signal"><span style=3D"white-space:nowrap">Subject: </spa=
n> grub menu gets stuck issue report and fix patch merge request</div><div =
style=3D"" class=3D"lme-line-signal"><span style=3D"white-space:nowrap">To:=
 </span> <span style=3D"white-space:nowrap"><span>&quot;<a href=3D"mailto:g=
rub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&quot;&lt;</span=
><a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-bre=
ak:break-word;text-decoration:none;color:inherit" href=3D"mailto:grub-devel=
@gnu.org">grub-devel@gnu.org</a>&gt;</span></div><div style=3D"" class=3D"l=
me-line-signal"><span style=3D"white-space:nowrap">Cc: </span> <span style=
=3D"white-space:nowrap">&quot;=E4=BD=98=E5=BC=80=E9=94=90&quot;&lt;<a class=
=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-=
word;text-decoration:none;color:inherit" href=3D"mailto:shekairui@bytedance=
.com">shekairui@bytedance.com</a>&gt;</span>, <span style=3D"white-space:no=
wrap">&quot;=E8=83=A1=E6=98=A5=E5=8D=8E&quot;&lt;<a class=3D"quote-head-met=
a-mailto" style=3D"white-space:pre-wrap;word-break:break-word;text-decorati=
on:none;color:inherit" href=3D"mailto:huchunhua.435@bytedance.com">huchunhu=
a.435@bytedance.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&quo=
t;=E7=8E=8B=E5=BC=BA&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"=
white-space:pre-wrap;word-break:break-word;text-decoration:none;color:inher=
it" href=3D"mailto:wangqiang.wq.frank@bytedance.com">wangqiang.wq.frank@byt=
edance.com</a>&gt;</span>, <span style=3D"white-space:nowrap"><span>&quot;<=
a href=3D"mailto:liyongqiang@huaqin.com" target=3D"_blank">liyongqiang@huaq=
in.com</a>&quot;&lt;</span><a class=3D"quote-head-meta-mailto" style=3D"whi=
te-space:pre-wrap;word-break:break-word;text-decoration:none;color:inherit"=
 href=3D"mailto:liyongqiang@huaqin.com">liyongqiang@huaqin.com</a>&gt;</spa=
n>, <span style=3D"white-space:nowrap"><span>&quot;<a href=3D"mailto:sunmin=
g@huaqin.com" target=3D"_blank">sunming@huaqin.com</a>&quot;&lt;</span><a c=
lass=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:br=
eak-word;text-decoration:none;color:inherit" href=3D"mailto:sunming@huaqin.=
com">sunming@huaqin.com</a>&gt;</span></div></div></div></div><div><div sty=
le=3D"word-break:break-word" id=3D"editor_version_7.26.0_jr9Xkhro"><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-=
size:14px" dir=3D"auto" class=3D"lme-line-signal">Hi All,</div></div><div s=
tyle=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"fon=
t-size:14px" dir=3D"auto" class=3D"lme-line-signal"><br></div></div><div st=
yle=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font=
-size:14px" dir=3D"auto" class=3D"lme-line-signal"><b>We are working on Deb=
ian 10 OS version and Intel Xeon-2775TE HW model platform. We found a grub =
issue that grub menu will be stuck with a 1/200 ratio in AC power on/off st=
ress test. After multiple validation and we co-worked with Intel, we found =
the root cause is unreliable &quot;rdtsc&quot; instruction usage.=C2=A0</b>=
</div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"=
><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-signal"><br><=
/div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6">=
<div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-signal"><b>And=
 I already raised a bug with url: </b><b><a rel=3D"nofollow noopener norefe=
rrer" style=3D"text-decoration:none;color:rgb(20,86,240)" href=3D"https://s=
avannah.gnu.org/bugs/index.php?66257" class=3D"not-doclink">https://savanna=
h.gnu.org/bugs/index.php?66257</a></b><b>=C2=A0and attached related fix pat=
ch both to bug ticket and this mail&#39;s attachment. In patch, I did a det=
ailed explanation and some information from Intel&#39;s expert. We are eage=
r to merge this fix with grub so that all GNU grub users will meet this iss=
ue any more.</b></div></div><div style=3D"margin-top:4px;margin-bottom:4px;=
line-height:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-li=
ne-signal"><b>If there is any problem, please let us know by mail or bug ti=
cket.</b></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-he=
ight:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-sign=
al"><b>We are all looking forward to your feedback!</b></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-=
size:14px" dir=3D"auto" class=3D"lme-line-signal"><br></div></div><div styl=
e=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-s=
ize:14px" dir=3D"auto" class=3D"lme-line-signal"><span style=3D"font-size:1=
4px"><span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"=
color:rgb(31,35,41)">------------------------------------------------------=
-------------</span></span></span><span style=3D"font-size:14px"><span>=C2=
=A0<wbr></span></span></div></div><div style=3D"margin-top:4px;margin-botto=
m:4px;line-height:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"=
lme-line-signal"><span style=3D"font-size:14px"><span style=3D"font-family:=
arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">Best Regard=
s,</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></sp=
an></span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-h=
eight:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-sig=
nal"><span style=3D"font-size:14px"><span style=3D"font-family:arial,helvet=
ica,sans-serif"><span style=3D"color:rgb(31,35,41)">Will Duan</span></span>=
</span></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-heig=
ht:1.6"><div style=3D"font-size:14px" dir=3D"auto" class=3D"lme-line-signal=
"><span style=3D"font-size:14px"><span style=3D"font-family:arial,helvetica=
,sans-serif"><span style=3D"color:rgb(31,35,41)">Shanghai Yangpu District D=
ouYin New Jiangwan Square T2B 3F</span></span></span></div></div><div style=
=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div style=3D"font-si=
ze:14px" dir=3D"auto" class=3D"lme-line-signal"><span style=3D"font-size:14=
px"><span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"c=
olor:rgb(31,35,41)">-------------------------------------------------------=
------------</span></span></span><span style=3D"font-size:14px"><span>=C2=
=A0<wbr></span></span></div></div></div></div></div></div></div></div></bod=
y></html>

--000000000000fe2dff0623021025--


--===============6748410071821663143==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6748410071821663143==--

