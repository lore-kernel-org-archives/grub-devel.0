Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95DFBCDE009
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 13:54:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stowa-0003Tt-Vf; Thu, 26 Sep 2024 09:54:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1stjaj-00025u-QQ
 for grub-devel@gnu.org; Thu, 26 Sep 2024 04:11:14 -0400
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <duanyayong@bytedance.com>)
 id 1stjah-0000jK-I5
 for grub-devel@gnu.org; Thu, 26 Sep 2024 04:11:13 -0400
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-6cb25aad5dfso6091996d6.3
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 01:11:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1727338265; x=1727943065; darn=gnu.org;
 h=cc:to:subject:message-id:date:mime-version:from:from:to:cc:subject
 :date:message-id:reply-to;
 bh=DVkB36UJrwCO/zJVhqwNVp5k0eWwFnINWoIHeIXNk7k=;
 b=A76C24qsNnM54szhFn+Sr9cuhRJFBQ1au3sWDpdeUPcIHwSXjFSAEcoVa7hGfPebEc
 ByHuj3Yn5mxeB24nMi1Fk4ADaCr1DXdoawofhAuJyD4giOIUrIMAZdTiZMbiy55tXKg2
 aWOk9t5eFB2VqsLm970N1NTdW9Me2d9us73ZBeRzXZL2XUOImYhrD0AOdKm/ypc583HP
 qBhq4jOGvDjfz3E8Ao304q8UBJ+SLdUZWMp4qKsh8MQLQk9Fn9BvO94PZ4f9XbN+FLl5
 GAsk8DjFia8jJFuJomGzyySUSFrchZ6ZW+pjUE5SP2P5GazOm+07yUnQLW5OeuaGSOIH
 9ZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727338265; x=1727943065;
 h=cc:to:subject:message-id:date:mime-version:from:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DVkB36UJrwCO/zJVhqwNVp5k0eWwFnINWoIHeIXNk7k=;
 b=pgtbyn6RIR+ZEqgB5Arikk/+ZMYaiYx+aKOltb1Hpd6zBFgA1OCXEC4a7i1agtsKH9
 WPqSeEa/a4xOPZcxLoHqh66ZOeAVG9t0W/aWrexVgXewezFKdpw5HkSMwwEMxbBvpR6L
 3Feo6VsB+Y6DaHjgGkZVc0G6mNGw9nL8D7AgiLbBlUq3A5+5VRtJ3Oquo/dMWAGwI2ah
 wBbcB2lzXe8kN3PK8hV8iWD+M3h/tVz66AtD5MPPME7HSXpNeThUkcNjx3IStwQC/7hP
 gYiJyvXOFokRmb0ZMIBnskBObHu9JgSxRw4LL2KonK/pjtsQXnx+D+NEqQrajBs5it3r
 K5fw==
X-Gm-Message-State: AOJu0YxGVEirtmQ+aMG+Pnm13LEM+7j9Dp2gT3WEKcI1GT/5phOvkLtM
 cCBhnQbqYiIhSGsVEfUY0OuK7rC99ALQ3olg0n0fK8ExwZWFMr3TfQACENCtZisa7dzPf/hddzJ
 jb3/rwNCxSmqxm/Hqi4EVzDjP/5OjfI/bpqtoVRQUgcBll2B9
X-Google-Smtp-Source: AGHT+IHdMBILQgf+c1gTF+jGu9L70OMbADV/hzgH8Ny5azst5Yk0IcdKx83QiEqNKZ8WBC1P7lDynCDNc/NPavQFHuI=
X-Received: by 2002:a05:6214:5b8a:b0:6c3:54a4:eea1 with SMTP id
 6a1803df08f44-6cb1dd0a42emr80693366d6.9.1727338265222; Thu, 26 Sep 2024
 01:11:05 -0700 (PDT)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST; 
 Thu, 26 Sep 2024 03:11:04 -0500
Mime-Version: 1.0
Date: Thu, 26 Sep 2024 03:11:04 -0500
Message-ID: <CAOfAXCH8uK0m_4dDnbhrWGkG6RmtmTaLkCq4W0ZWpurcKk+3zA@mail.gmail.com>
Subject: grub menu gets stuck issue report and fix patch merge request
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000b4ef380623014740"
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=duanyayong@bytedance.com; helo=mail-qv1-xf35.google.com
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
 "sunming@huaqin.com" <sunming@huaqin.com>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000b4ef380623014740
Content-Type: multipart/alternative; boundary="000000000000b4ef37062301473e"

--000000000000b4ef37062301473e
Content-Type: text/plain; charset="UTF-8"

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

--000000000000b4ef37062301473e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div id=3D"editor_version_7.26.0_jr9Xkhro" style=3D"word-break:break-word">=
<div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D=
"auto" style=3D"font-size:14px">Hi All,</div></div><div style=3D"margin-top=
:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-siz=
e:14px"><br></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line=
-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><b>We are working o=
n Debian 10 OS version and Intel Xeon-2775TE HW model platform. We found a =
grub issue that grub menu will be stuck with a 1/200 ratio in AC power on/o=
ff stress test. After multiple validation and we co-worked with Intel, we f=
ound the root cause is unreliable &quot;rdtsc&quot; instruction usage.=C2=
=A0</b></div></div><div style=3D"margin-top:4px;margin-bottom:4px;line-heig=
ht:1.6"><div dir=3D"auto" style=3D"font-size:14px"><br></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" s=
tyle=3D"font-size:14px"><b>And I already raised a bug with url: </b><b><a c=
lass=3D"not-doclink" href=3D"https://savannah.gnu.org/bugs/index.php?66257"=
 target=3D"_blank" rel=3D"noopener noreferrer" style=3D"text-decoration:non=
e;color:rgb(20,86,240)">https://savannah.gnu.org/bugs/index.php?66257</a></=
b><b>=C2=A0and attached related fix patch both to bug ticket and this mail&=
#39;s attachment. In patch, I did a detailed explanation and some informati=
on from Intel&#39;s expert. We are eager to merge this fix with grub so tha=
t all GNU grub users will meet this issue any more.</b></div></div><div sty=
le=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" s=
tyle=3D"font-size:14px"><b>If there is any problem, please let us know by m=
ail or bug ticket.</b></div></div><div style=3D"margin-top:4px;margin-botto=
m:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><b>We are=
 all looking forward to your feedback!</b></div></div><div style=3D"margin-=
top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-=
size:14px"><br></div></div><div style=3D"margin-top:4px;margin-bottom:4px;l=
ine-height:1.6"><div dir=3D"auto" style=3D"font-size:14px"><span style=3D"f=
ont-size:14px"><span style=3D"font-family:arial,helvetica,sans-serif"><span=
 style=3D"color:rgb(31,35,41)">--------------------------------------------=
-----------------------</span></span></span><span style=3D"font-size:14px">=
<span>=C2=A0<wbr></span></span></div></div><div style=3D"margin-top:4px;mar=
gin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-size:14px">=
<span style=3D"font-size:14px"><span style=3D"font-family:arial,helvetica,s=
ans-serif"><span style=3D"color:rgb(31,35,41)">Best Regards,</span></span><=
/span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span></div><=
/div><div style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div d=
ir=3D"auto" style=3D"font-size:14px"><span style=3D"font-size:14px"><span s=
tyle=3D"font-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31=
,35,41)">Will Duan</span></span></span></div></div><div style=3D"margin-top=
:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"auto" style=3D"font-siz=
e:14px"><span style=3D"font-size:14px"><span style=3D"font-family:arial,hel=
vetica,sans-serif"><span style=3D"color:rgb(31,35,41)">Shanghai Yangpu Dist=
rict DouYin New Jiangwan Square T2B 3F</span></span></span></div></div><div=
 style=3D"margin-top:4px;margin-bottom:4px;line-height:1.6"><div dir=3D"aut=
o" style=3D"font-size:14px"><span style=3D"font-size:14px"><span style=3D"f=
ont-family:arial,helvetica,sans-serif"><span style=3D"color:rgb(31,35,41)">=
-------------------------------------------------------------------</span><=
/span></span><span style=3D"font-size:14px"><span>=C2=A0<wbr></span></span>=
</div></div></div>

--000000000000b4ef37062301473e--

--000000000000b4ef380623014740
Content-Type: application/octet-stream; 
	name="0001-BugFix-grub-menu-gets-stuck-due-to-unreliable-rdtsc-.patch"
Content-Disposition: attachment; 
	filename="0001-BugFix-grub-menu-gets-stuck-due-to-unreliable-rdtsc-.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 6a56eb69837c07cf_0.1

RnJvbSA2NGMwYTA2NWZmZGU3MWQ4OGE1MzUwZTA3Y2Y5NThjNjVhODBmYWYyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBEdWFuIFlheW9uZyA8ZHVhbnlheW9uZ0BieXRlZGFuY2UuY29t
PgpEYXRlOiBUaHUsIDI2IFNlcCAyMDI0IDEzOjQ3OjA5ICswODAwClN1YmplY3Q6IFtQQVRDSF0g
QnVnRml4OiBncnViIG1lbnUgZ2V0cyBzdHVjayBkdWUgdG8gdW5yZWxpYWJsZSByZHRzYwogaW5z
dHJ1Y3Rpb24uCgpUaGlzIHBhdGNoIGlzIHVzZWQgdG8gZml4IGdydWIgbWVudSBnZXRzIHN0dWNr
IGluIHNlcnZlcgpBQyBwb3dlcm9uL3Bvd2Vyb2ZmIHN0cmVzcyB0ZXN0IG9mIHg4Nl82NCwgd2hp
Y2ggaXMgcmVwcm9kdWNlZCB3aXRoIDEvMjAwCnJhdGlvLiBUaGUgcm9vdCBjYXVzZSBhbmFseXNp
cyBhcyBiZWxvdzoKClEuIFdoYXQncyB0aGUgY29kZSBsb2dpYz8KQS4gImdydWJfdHNjX2luaXQi
IGZ1bmN0aW9uIHdpbGwgaW5pdCB0c2MgYnkgc2V0dGluZyBncnViX3RzY19yYXRlLCB3aGljaCBj
YWxsIHN0YWNrIGlzOgogICBncnViX3RzY19pbml0IC0+IGdydWJfdHNjX2NhbGlicmF0ZV9mcm9t
X3BtdGltZXIgLT4gZ3J1Yl9kaXZtb2Q2NAogICBBbW9uZywgImdydWJfZGl2bW9kNjQiIGZ1bmN0
aW9uIG5lZWRzICJ0c2NfZGlmZiIgYXMgdGhlIHNlY29uZCBwYXJhbWV0ZXIuIEluICJncnViX3Bt
dGltZXJfd2FpdF9jb3VudF90c2MiLCB3ZSB3aWxsIGNhbGwgImdydWJfZ2V0X3RzYyIgZnVuY3Rp
b24gdG8gZ2V0IHRpbWUgc3RhbXAgY291bnRlciB2YWx1ZSB0byBhc3NpZ24gdG8gInN0YXJ0X3Rz
YyIgdmFyaWFibGUsIGFuZCBnZXQgaW50byAid2hpbGUoMSkiIGxvb3Agc3BhY2UgdG8gZ2V0ICJl
bmRfdHNjIiB2YXJpYWJsZSB2YWx1ZSB3aXRoIHNhbWUgZnVuY3Rpb24sIGFmdGVyIDM1ODAgdGlj
a3MsIHJldHVybiAiZW5kX3RzYyAtIHN0YXJ0X3RzYyIuIEFjdHVhbGx5LCAicmR0c2MiIGluc3Ry
dWN0aW9uIHdpbGwgYmUgY2FsbGVkIGluICJncnViX2dldF90c2MiLCBidXQgInJkdHNjIiBpbnN0
cnVjdGlvbiBpcyBub3QgcmVsaWFibGUoZm9yIHRoZSByZWFzb24gc2VlIHRoZSBuZXh0IHF1ZXN0
aW9uKSwgd2hpY2ggd2lsbCBjYXVzZSAidHNjX2RpZmYiIHRvIGJlIGEgdmVyeSBiaWcgbnVtYmVy
IGxhcmdlciB0aGFuICgxVUwgPDwgMzIpIG9yIGEgbmVnYXRpdmUgbnVtYmVyLCBzbyB0aGF0IGdy
dWJfdHNjX3JhdGUgd2lsbCBiZSB6ZXJvLiBXaGVuICJydW5fbWVudSIgZnVuY3Rpb24gaXMgc3Rh
cnR1cCwgYW5kIGNhbGxzICJncnViX3RzY19nZXRfdGltZV9tcyIgZnVuY3Rpb24gdG8gZ2V0IGN1
cnJlbnQgdGltZSB0byBjaGVjayBpZiB0aW1lb3V0IHRpbWUgcmVhY2gsIGF0IHRoaXMgdGltZSwg
ImdydWJfdHNjX2dldF90aW1lX21zIiBmdW5jdGlvbiB3aWxsIHJldHVybiB6ZXJvIGR1ZSB0byB6
ZXJvICJncnViX3RzY19yYXRlIiB2YXJpYWJsZSwgdGhlbiBncnViIG1lbnUgZ2V0cyBzdHVjay4u
LgoKUS4gV2hhdCdzIHRoZSBkaWZmZXJlbmNlIGJldHdlZW4gcmR0c2MgYW5kIHJkdHNjcCBpbnN0
cnVjdGlvbnMKaW4geDg2XzY0IGFyY2hpdGVjdHVyZT8gSGVyZSBpcyBtb3JlIGV4cGxhbmF0aW9u
cyBmcm9tIEludGVsCk1hbnVhbCBwZXIgY2hlY2sgd2l0aCBJbnRlbCBPUyBleHBlcnQgYXMgYmVs
b3c6CgpBLiBUaGUgUkRUU0MgaW5zdHJ1Y3Rpb24gaXMgbm90IGEgc2VyaWFsaXppbmcgaW5zdHJ1
Y3Rpb24uIEl0IGRvZXMgbm90IG5lY2Vzc2FyaWx5IHdhaXQgdW50aWwgYWxsIHByZXZpb3VzIGlu
c3RydWN0aW9ucyBoYXZlIGJlZW4gZXhlY3V0ZWRiZWZvcmUgcmVhZGluZyB0aGUgY291bnRlci4g
U2ltaWxhcmx5LCBzdWJzZXF1ZW50IGluc3RydWN0aW9ucyBtYXkgYmVnaW4gZXhlY3V0aW9uIGJl
Zm9yZSB0aGUgcmVhZCBvcGVyYXRpb24gaXMgcGVyZm9ybWVkLiBUaGUgZm9sbG93aW5nIGl0ZW1z
IG1heSBndWlkZSBzb2Z0d2FyZSBzZWVraW5nIHRvIG9yZGVyIGV4ZWN1dGlvbnMgb2YgUkRUU0M6
CiAgLSBJZiBzb2Z0d2FyZSByZXF1aXJlcyBSRFRTQyB0byBiZSBleGVjdXRlZCBvbmx5IGFmdGVy
IGFsbCBwcmV2aW91c3MgaW5zdHJ1Y3Rpb25zIGhhdmUgZXhlY3V0ZWQgYW5kIGFsbCBwcmV2aW91
cyBsb2FkcyBhcmUgZ2xvYmFsbHkgdmlzaWJsZSwgMSBpdCBjYW4gZXhlY3V0ZSBMRkVOQ0UgaW1t
ZWRpYXRlbHkgYmVmb3JlIFJEVFNDLgogIC0gSWYgc29mdHdhcmUgcmVxdWlyZXMgUkRUU0MgdG8g
YmUgZXhlY3V0ZWQgb25seSBhZnRlciBhbGwgcHJldmlvdXNzIGluc3RydWN0aW9ucyBoYXZlIGV4
ZWN1dGVkIGFuZCBhbGwgcHJldmlvdXMgbG9hZHMgYW5kIHN0b3JlcyBhcmVnbG9iYWxseSB2aXNp
YmxlLCBpdCBjYW4gZXhlY3V0ZSB0aGUgc2VxdWVuY2UgTUZFTkNFO0xGRU5DRSBpbW1lZGlhdGVs
eSBiZWZvcmUgUkRUU0MuCiAgLSBJZiBzb2Z0d2FyZSByZXF1aXJlcyBSRFRTQyB0byBiZSBleGVj
dXRlZCBwcmlvciB0byBleGVjdXRpb24gb2YgYW55IHN1bGJzZXF1ZW50IGluc3RydWN0aW9uIChp
bmNsdWRpbmcgYW55IG1lbW9yeSBhY2Nlc3NlcyksIGl0IGNhbiBleGVjdXRlIHRoZSBzZXF1ZW5j
ZSBMRkVOQ0UgaW1tZWRpYXRlbHkgYWZ0ZXIgUkRUU0MuCgpBLiBUaGUgUkRUU0NQIGluc3RydWN0
aW9uIGlzIG5vdCBhIHNlcmlhbGl6aW5nIGluc3RydWN0aW9uLCBidXQgaXQgZG9lcyB3YWl0IHVu
dGlsIGFsbCBwcmV2aW91cyBpbnN0cnVjdGlvbnMgaGF2ZSBleGVjdXRlZCBhbmQgYWxsIHByZXZp
b3VzIGxvYWRzIGFyZSBnbG9iYWxseSB2aXNpYmxlLiAxIEJ1dCBpdCBkb2VzIG5vdCB3YWl0IGZv
ciBwcmV2aW91cyBzdG9yZXMgdG8gYmUgZ2xvYmFsbHkgdmlzaWJsZSwgYW5kIHN1YnNlcXVlbnQg
aW5zdHJ1Y3Rpb25zIG1heSBiZWdpbiBleGVjdXRpb24gYmVmb3JlIHRoZSByZWFkIG9wZXJhdGlv
biBpcyBwZXJmb3JtZWQuIFRoZSBmb2xsb3dpbmcgaXRlbXMgbWF5IGd1aWRlIHNvZnR3YXJlc2Vl
a2luZyB0byBvcmRlciBleGVjdXRpb25zIG9mIFJEVFNDUDoKICAtIElmIHNvZnR3YXJlIHJlcXVp
cmVzIFJEVFNDUCB0byBiZSBleGVjdXRlZCBvbmx5IGFmdGVyIGFsbCBwcmV2aW91cyBzdG9yZXMg
YXJlIGdsb2JhbGx5IHZpc2libGUsIGl0IGNhbiBleGVjdXRlIE1GRU5DRSBpbW1lZGlhdGVseWJl
Zm9yZSBSRFRTQ1AuCiAgLSBJZiBzb2Z0d2FyZSByZXF1aXJlcyBSRFRTQ1AgdG8gYmUgZXhlY3V0
ZWQgcHJpb3IgdG8gZXhlY3V0aW9uIG9mIGFueSBzdWJzZXF1ZW50IGluc3RydWN0aW9uIChpbmNs
dWRpbmcgYW55IG1lbW9yeSBhY2Nlc3NlcyksIGl0Y2FuIGV4ZWN1dGUgTEZFTkNFIGltbWVkaWF0
ZWx5IGFmdGVyIFJEVFNDUC4KClEuIFdoeSBkbyB3ZSBkbyB0aGlzIGZpeD8KCkEuIENoYW5naW5n
ICJyZHRzYyIgaW5zdHJ1Y3Rpb24gdG8gInJkdHNjcCIgdG8gbWFrZSBzdXJlIGRvIHJlYWQgY291
bnRlciBvcGVyYXRpb24gYWZ0ZXIgcHJldmlvdXMgaW5zdHJ1Y3Rpb24gaGF2ZSBleGVjdXRlZCBh
bmQgYWxsIHByZXZpb3VzIGxvYWRzIGFyZSBnbG9iYWxseSB2aXNpYWJsZSwgdGhhdCBtZWFucyB3
ZSBrZWVwIGN1cnJlbnQgYW5kIHByZXZpb3VzIGluc3RydWN0aW9uIHNlcmlhbGl6aW5nOyBhZGQg
ImxmZW5jZSIgbG9hZCBiYXJyaWVyIGluc3RydWN0aW9uIGFmdGVyICJyZHJzY3AiIGluc3RydWN0
aW9uLCB0aGF0IG1lYW5zIHdlIGtlZXAgY3VycmVudCBhbmQgc3Vic2VxdWVudCBpbnN0cnV0aW9u
IHNlcmlhbGl6aW5nLiBTbyB3ZSBtdXN0IGdldCBjb3JyZWN0IHRzYyB2YWx1ZSBpbiB0aGlzIHRp
bWVvdXQgY2hlY2sgc2NlbmFyaW8uCgpBLiBBZGRpbmcgImlmIChncnViX3RzY19yYXRlID09IDAp
IiBqdWRnZW1lbnQganVzdCBpbiBjYXNlIG90aGVyIHVua25vd24gaW5zdHJ1Y3Rpb24gZXhjZXB0
aW9uLCBzbyB0aGF0ICJncnViX3RzY19jYWxpYnJhdGVfZnJvbV9waXR8fGdydWJfdHNjX2NhbGli
cmF0ZV9mcm9tX2VmaSIgZ2V0dGluZyAiZ3J1Yl90c2NfcmF0ZSIgbWV0aG9kcyBoYXZlIGEgb3Bw
b3J0dW5pdHkgdG8gYmUgcGVyZm9ybWVkIGJ1dCBjYXVzaW5nIGdydWIgbWVudSBzdHVja2luZy4K
CkEuIEFmdGVyIHRoaXMgY2hhbmdlLCB3ZSBjYW5ub3QgcmVwcm9kdWNlIHRoaXMgaXNzdWUgdmlh
IDEwNjAgQUMgcG93ZXJvbi9wb3dlcm9mZiBzdHJlc3MgdGVzdCBjeWNsZXMuCgpTaWduZWQtb2Zm
LWJ5OiBEdWFuIFlheW9uZyA8ZHVhbnlheW9uZ0BieXRlZGFuY2UuY29tPgpTaWduZWQtb2ZmLWJ5
OiBMaSBZb25ncWlhbmcgPGxpeW9uZ3FpYW5nQGh1YXFpbi5jb20+ClNpZ25lZC1vZmYtYnk6IFN1
biBNaW5nIDxzaW1vbi5zdW5AaHVhcWluLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pMzg2L3Rz
Y19wbXRpbWVyLmMgfCAxMSArKysrKysrKysrKwogaW5jbHVkZS9ncnViL2kzODYvdHNjLmggICAg
ICAgICAgIHwgIDggKysrKy0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwg
NCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pMzg2L3RzY19wbXRp
bWVyLmMgYi9ncnViLWNvcmUva2Vybi9pMzg2L3RzY19wbXRpbWVyLmMKaW5kZXggNWMwM2M1MTBh
Li4wNGY3YzIwMDYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2kzODYvdHNjX3BtdGltZXIu
YworKysgYi9ncnViLWNvcmUva2Vybi9pMzg2L3RzY19wbXRpbWVyLmMKQEAgLTE0Myw1ICsxNDMs
MTYgQEAgZ3J1Yl90c2NfY2FsaWJyYXRlX2Zyb21fcG10aW1lciAodm9pZCkKICAgaWYgKHRzY19k
aWZmID09IDApCiAgICAgcmV0dXJuIDA7CiAgIGdydWJfdHNjX3JhdGUgPSBncnViX2Rpdm1vZDY0
ICgoMVVMTCA8PCAzMiksIHRzY19kaWZmLCAwKTsKKyAgLyoKKyAgICBTcGVjaWZpY2FsbHksIHdo
ZW4gdGhlIHRzY19kaWZmIChlbmRfdHNjIC0gc3RhcnRfdHNjKSBpcyBncmVhdGVyIHRoYW4gKDFV
TEwgPDwgMzIpLAorICAgIHRoZSByZXN1bHQgb2YgZ3J1Yl9kaXZtb2Q2NCgpIGJlY29tZXMgemVy
bywgY2F1c2luZyBncnViX3RzY19yYXRlIHRvIGFsd2F5cyBiZSB6ZXJvLgorICAgIEFzIGEgcmVz
dWx0LCBncnViX3RzY19nZXRfdGltZV9tcygpIGNvbnNpc3RlbnRseSByZXR1cm5zIHplcm8sIGFu
ZCB0aGUgZ3J1YiBtZW51CisgICAgY291bnRkb3duIGdldHMgc3R1Y2suIFRvIHJlc29sdmUgdGhp
cywgd2UgcmV0dXJuIDAgdG8gcHJvY2VlZCB0byB0aGUgbmV4dCBjYWxpYnJhdGlvbgorICAgIGZ1
bmN0aW9uIHdoZW4gZ3J1Yl90c2NfcmF0ZSBpcyB6ZXJvLgorICAqLworICBpZiAoZ3J1Yl90c2Nf
cmF0ZSA9PSAwKSB7CisgICAgcmV0dXJuIDA7CisgIH0KKwogICByZXR1cm4gMTsKIH0KZGlmZiAt
LWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3RzYy5oIGIvaW5jbHVkZS9ncnViL2kzODYvdHNjLmgK
aW5kZXggOTQ3ZTYyZmExLi41NDNkZTkzZTAgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2
L3RzYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3RzYy5oCkBAIC00NCwxMCArNDQsMTAgQEAg
Z3J1Yl9nZXRfdHNjICh2b2lkKQogICAvKiBUaGUgQ1BVSUQgaW5zdHJ1Y3Rpb24gaXMgYSAnc2Vy
aWFsaXppbmcnIGluc3RydWN0aW9uLCBhbmQKICAgICAgYXZvaWRzIG91dC1vZi1vcmRlciBleGVj
dXRpb24gb2YgdGhlIFJEVFNDIGluc3RydWN0aW9uLiAqLwogICBncnViX2NwdWlkICgwLGEsYixj
LGQpOwotICAvKiBSZWFkIFRTQyB2YWx1ZS4gIFdlIGNhbm5vdCB1c2UgIj1BIiwgc2luY2UgdGhp
cyB3b3VsZCB1c2UKLSAgICAgJXJheCBvbiB4ODZfNjQuICovCi0gIGFzbSB2b2xhdGlsZSAoInJk
dHNjIjoiPWEiIChsbyksICI9ZCIgKGhpKSk7Ci0KKyAgLyoKKyAgICBVc2UgdGhlIHJkdHNjcCBj
b21tYW5kIGluc3RlYWQgb2YgUkRUU0MgdG8gcHJvdmlkZSBiZXR0ZXIgb3JkZXJpbmcgZ3VhcmFu
dGVlcy4KKyAgKi8KKyAgYXNtIHZvbGF0aWxlICgicmR0c2NwXG5cdCIibGZlbmNlXG5cdCI6Ij1h
IihsbyksICI9ZCIoaGkpKTsKICAgcmV0dXJuICgoKGdydWJfdWludDY0X3QpIGhpKSA8PCAzMikg
fCBsbzsKIH0KIAotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoK
--000000000000b4ef380623014740
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000b4ef380623014740--

