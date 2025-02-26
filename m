Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6381C021B8
	for <grub-devel@archiver.kernel.org>; Wed, 26 Feb 2025 13:44:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnHhe-0003Qc-DU; Wed, 26 Feb 2025 08:43:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tnHhY-0003Q6-NY
 for grub-devel@gnu.org; Wed, 26 Feb 2025 08:43:53 -0500
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1tnHhU-00035C-6E
 for grub-devel@gnu.org; Wed, 26 Feb 2025 08:43:50 -0500
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-6e44fda56e3so8366806d6.1
 for <grub-devel@gnu.org>; Wed, 26 Feb 2025 05:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1740577424; x=1741182224; darn=gnu.org;
 h=cc:to:subject:message-id:date:references:mime-version:from
 :in-reply-to:from:to:cc:subject:date:message-id:reply-to;
 bh=RXbHuIHp5Kpy5DvkwVStlD0Aw9bmqX1aEWACNjBk9GQ=;
 b=VRt2ewWSSqgRueyu9QLMU7KQz29m5W31uvJMgdUZgNUFOPAfBDgbmQ0qFDutl2tLbD
 /29q+ohQutpI324luUtkR3sB9x37eo+g8QMka7EKwfKnQLqt3IaQ2BRjtAUwdCcJiCKx
 tcOqX1A1TfayKOva8I20yM4/BKzeEG279dj/xrwe2p9dq4rLkJPCf2ErqtMkyZxgkjCA
 VxN2eji/g412v+2GLtXr5Ssm8NwA6jvXTc3XTHPrr/0gO/jBv2/X37YYYUKLeBv7gKD/
 RJtCT7Ms9FKghAiwLoo2N9NIto5uc+5jVKJ+cJox6vlBYgRzBgKKaK9jL6hw7vLBiVPe
 N64A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740577424; x=1741182224;
 h=cc:to:subject:message-id:date:references:mime-version:from
 :in-reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RXbHuIHp5Kpy5DvkwVStlD0Aw9bmqX1aEWACNjBk9GQ=;
 b=mAEvybg9nZTtK6En7O7sgrSFhIrGSzu2L6vNWlZqsFBvLBZHLAI+caY4SYtRDeRQ4e
 zgiiiC7221iMEMhsXtOXnmuwGBHmlj+DXIYQ0Db7bvuwMhyKcw+yroSe8Lm7pPnc9Xx0
 24B+iYllYT7Z79hvut+//MZUFBPmBN9LLZcK5Wb4grIPZTyXl136bdKzTFhwUhRlwPEf
 oKbwjDZkdyHnRx5Ln3DklhybH4bqsH5cmJ3qfpTodG53GsSfc2PLNL+wxfWujkqu/zYL
 nWRN3ffgvJ2ILQUdG3hNS9NC6ILQZE5GEE7sCyZULVwIBfhzFkhbwhGwjtepQ6VFJl44
 6/9Q==
X-Gm-Message-State: AOJu0YwFUfEsJ5QwWDzM7baLnEUAUdXZAC6sTt0bOl0XhmHvBCv03+1K
 PI3yJYvOj4sKcIUBvOIFDFb5uzHHg2AtNTFwzH1udi0BcBKoa+kA0a0XKmkI8ZVjmUJ7nYNj0o8
 2a41CJdzX/S5dqo8Kv0rZj/asO8nLl/XhIf2row==
X-Gm-Gg: ASbGnctO/ltK6yE4DvriGuLQO/xxM/L2sS1mJ8GGpEWgt8A3NX8LbkBMphM/Lz/AbcG
 gekPLlapYwW9OOxUXGYZwgy1xEiEbKeWdcdRDiYn/qInSd69D/8H0Trp+AP+dLd55u3CB1KjuXn
 C4VgmFI1yvcA==
X-Google-Smtp-Source: AGHT+IGLI9JLyLvwfjtS9qwUhEwvEP6EkwodLZSGPZIS4l7gdv4WkH6Bs1NIucDcue2LQM5QWPxgCZ3F7NoCABCzpTE=
X-Received: by 2002:a05:6214:29cd:b0:6e4:3dde:d8c1 with SMTP id
 6a1803df08f44-6e6a264bf0emr341214446d6.19.1740577424412; Wed, 26 Feb 2025
 05:43:44 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 26 Feb 2025 05:43:43 -0800
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Wed, 26 Feb 2025 05:43:43 -0800
In-Reply-To: <20250226133906.y2akicmvuovpkwdk@tomti.i.net-space.pl>
Mime-Version: 1.0
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
 <20241209064832.87166-1-duanyayong@bytedance.com>
 <20241219194736.pi42bgabi5bracrq@tomti.i.net-space.pl>
 <CAOfAXCEXCQq5r7wfvyxoyZNfDtgmG-oYxiZESBY+rAaGgbLFhQ@mail.gmail.com>
 <CAOfAXCEEH1gC+NbG+9_w3fYgg3pCUs+Wf4HHQCCdMcxqZesOUQ@mail.gmail.com>
 <20250225153458.j6yfl6jpxzew4dsh@tomti.i.net-space.pl>
 <CAOfAXCGRmF-0pV2qbRR7m4G+pifHe4UywACyU_=C6xmOc3g_SA@mail.gmail.com>
 <20250226133906.y2akicmvuovpkwdk@tomti.i.net-space.pl>
Date: Wed, 26 Feb 2025 05:43:43 -0800
X-Gm-Features: AQ5f1JpRKEOIqURlqWdjZwj2y4sOINTrOCfHQa6x4-cdcoUD6YtGtutT0QaxIqw
Message-ID: <CAOfAXCHY9x0HDUwSjoe+2XqXrT3_GpAr5Oz1oH4L96-aY+UM9A@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
 unserialized rdtsc
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=duanyayong@bytedance.com; helo=mail-qv1-xf32.google.com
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
Content-Type: multipart/mixed; boundary="===============3673278243626055467=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3673278243626055467==
Content-Type: multipart/alternative; boundary="0000000000001634e7062f0bc38f"

--0000000000001634e7062f0bc38f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Got it! Thanks so much!

-------------------------------------------------------------------
Best Regards,
Will Duan  Data-SYS-STE-OS
3F, T2B, Xinjiangwan Square, Yangpu District, Shanghai
-------------------------------------------------------------------
From: "Daniel Kiper"<dkiper@net-space.pl>
Date: Wed, Feb 26, 2025, 21:39
Subject: Re: [External] Re: [PATCH] BugFix: grub menu gets stuck due to
unserialized rdtsc
To: "=E6=AE=B5=E4=BA=9A=E5=8B=87"<duanyayong@bytedance.com>
Cc: <grub-devel@gnu.org>, <shekairui@bytedance.com>, <
jinke.fan@bytedance.com>, <huchunhua.435@bytedance.com>, <
likunkun.123@bytedance.com>, "Li Yongqiang"<liyongqiang@huaqin.com>, "Sun
Ming"<simon.sun@huaqin.com>
On Tue, Feb 25, 2025 at 07:19:58PM -0800, =E6=AE=B5=E4=BA=9A=E5=8B=87 via G=
rub-devel wrote:
> Hi,
>
> That's alright!
> May I know if the first patch is allowed to be merged? And how long will
it be
> merged approximately=EF=BC=9F
> So that I can track it after that time! Thanks!

Sorry, I thought the first patch is earlier version of the second.
Both will be merged by the end of this week.

Daniel

--0000000000001634e7062f0bc38f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body><div id=3D"editor_version_7.37.0_Wjsl34aV" style=
=3D"word-break:break-word"><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">Got it! Thanks s=
o much!</div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-heig=
ht:1.6"><div dir=3D"auto" style=3D"font-size:14px"><br></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" s=
tyle=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font-=
family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">----=
---------------------------------------------------------------</span></spa=
n></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></di=
v></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><di=
v dir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><spa=
n style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb=
(31,35,41)"><span style=3D"background-color:rgb(255,255,255)">Best Regards,=
</span></span></span></span><span style=3D"font-size:14px"><span style=3D"f=
ont-family:LarkHackSafariFont,LarkEmojiFont,LarkChineseQuote,-apple-system,=
&quot;Helvetica Neue&quot;,Tahoma,&quot;PingFang SC&quot;,&quot;Microsoft Y=
ahei&quot;,Arial,&quot;Hiragino Sans GB&quot;,sans-serif,&quot;Apple Color =
Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;"><span s=
tyle=3D"color:rgb(31,35,41)"><span style=3D"background-color:rgb(255,255,25=
5)"><span>=C2=A0<wbr></span></span></span></span></span></div></div><div st=
yle=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" =
style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"font=
-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)"><sp=
an style=3D"background-color:rgb(255,255,255)">Will Duan=C2=A0 Data-SYS-STE=
-OS</span></span></span></span></div></div><div style=3D"margin-top:4px;mar=
gin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">=
<span style=3D"font-size:14px"><span style=3D"font-family:&quot;PingFang SC=
&quot;,&quot;Segoe UI&quot;,Arial,&quot;Microsoft YaHei&quot;,=E5=BE=AE=E8=
=BD=AF=E9=9B=85=E9=BB=91,=E5=AE=8B=E4=BD=93,sans-serif"><span style=3D"colo=
r:rgb(42,47,69)"><span style=3D"background-color:rgb(255,255,255)">3F, T2B,=
 Xinjiangwan Square, Yangpu District, Shanghai</span></span></span></span><=
/div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6">=
<div dir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><=
span style=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:=
rgb(31,35,41)">------------------------------------------------------------=
-------</span></span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr=
></span></span></div></div></div><div class=3D"history-quote-wrapper" id=3D=
"lark-mail-quote-174057735"><div><div style=3D"border-left:none;padding-lef=
t:0px" class=3D"adit-html-block adit-html-block--collapsed"><div><div class=
=3D"adit-html-block__attr history-quote-meta-wrapper history-quote-gap-tag"=
 id=3D"lark-mail-meta-F8jIw41OZ" style=3D"padding:12px;background:rgb(245,2=
46,247);color:rgb(31,35,41);border-radius:4px;margin-top:24px;margin-bottom=
:12px"><div id=3D"lark-mail-quote-076238aee7e534dcf8f9139522f9413d"><div st=
yle=3D"word-break:break-word"><div style=3D"" class=3D"lme-line-signal"><sp=
an style=3D"white-space:nowrap">From: </span> <span style=3D"white-space:no=
wrap">&quot;Daniel Kiper&quot;&lt;<a class=3D"quote-head-meta-mailto" style=
=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;color:i=
nherit" href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt;</sp=
an></div><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-spa=
ce:nowrap">Date: </span> Wed, Feb 26, 2025, 21:39</div><div style=3D"" clas=
s=3D"lme-line-signal"><span style=3D"white-space:nowrap">Subject: </span> R=
e: [External] Re: [PATCH] BugFix: grub menu gets stuck due to unserialized =
rdtsc</div><div style=3D"" class=3D"lme-line-signal"><span style=3D"white-s=
pace:nowrap">To: </span> <span style=3D"white-space:nowrap">&quot;=E6=AE=B5=
=E4=BA=9A=E5=8B=87&quot;&lt;<a class=3D"quote-head-meta-mailto" style=3D"wh=
ite-space:pre-wrap;word-break:break-word;text-decoration:none;color:inherit=
" href=3D"mailto:duanyayong@bytedance.com">duanyayong@bytedance.com</a>&gt;=
</span></div><div style=3D"" class=3D"lme-line-signal"><span style=3D"white=
-space:nowrap">Cc: </span> <span style=3D"white-space:nowrap">&lt;<a class=
=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-=
word;text-decoration:none;color:inherit" href=3D"mailto:grub-devel@gnu.org"=
>grub-devel@gnu.org</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;=
<a class=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-brea=
k:break-word;text-decoration:none;color:inherit" href=3D"mailto:shekairui@b=
ytedance.com">shekairui@bytedance.com</a>&gt;</span>, <span style=3D"white-=
space:nowrap">&lt;<a class=3D"quote-head-meta-mailto" style=3D"white-space:=
pre-wrap;word-break:break-word;text-decoration:none;color:inherit" href=3D"=
mailto:jinke.fan@bytedance.com">jinke.fan@bytedance.com</a>&gt;</span>, <sp=
an style=3D"white-space:nowrap">&lt;<a class=3D"quote-head-meta-mailto" sty=
le=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;color=
:inherit" href=3D"mailto:huchunhua.435@bytedance.com">huchunhua.435@bytedan=
ce.com</a>&gt;</span>, <span style=3D"white-space:nowrap">&lt;<a class=3D"q=
uote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:break-word;=
text-decoration:none;color:inherit" href=3D"mailto:likunkun.123@bytedance.c=
om">likunkun.123@bytedance.com</a>&gt;</span>, <span style=3D"white-space:n=
owrap">&quot;Li Yongqiang&quot;&lt;<a class=3D"quote-head-meta-mailto" styl=
e=3D"white-space:pre-wrap;word-break:break-word;text-decoration:none;color:=
inherit" href=3D"mailto:liyongqiang@huaqin.com">liyongqiang@huaqin.com</a>&=
gt;</span>, <span style=3D"white-space:nowrap">&quot;Sun Ming&quot;&lt;<a c=
lass=3D"quote-head-meta-mailto" style=3D"white-space:pre-wrap;word-break:br=
eak-word;text-decoration:none;color:inherit" href=3D"mailto:simon.sun@huaqi=
n.com">simon.sun@huaqin.com</a>&gt;</span></div></div></div></div><div><div=
 class=3D"lme-line-signal">On Tue, Feb 25, 2025 at 07:19:58PM -0800, =E6=AE=
=B5=E4=BA=9A=E5=8B=87 via Grub-devel wrote:
<br>&gt; Hi,=C2=A0
<br>&gt;
<br>&gt; That&#39;s alright!
<br>&gt; May I know if the first patch is allowed to be merged? And how lon=
g will it be
<br>&gt; merged approximately=EF=BC=9F
<br>&gt; So that I can track it after that time! Thanks!
<br>
<br>Sorry, I thought the first patch is earlier version of the second.
<br>Both will be merged by the end of this week.
<br>
<br>Daniel<br></div></div></div></div></div></div></body></html>

--0000000000001634e7062f0bc38f--


--===============3673278243626055467==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3673278243626055467==--

