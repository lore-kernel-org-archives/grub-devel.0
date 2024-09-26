Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA621CCFA15
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 07:59:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stjPM-0004Ne-0x; Thu, 26 Sep 2024 03:59:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1stjPJ-0004Cu-0O
 for grub-devel@gnu.org; Thu, 26 Sep 2024 03:59:25 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1stjPH-0007kS-1n
 for grub-devel@gnu.org; Thu, 26 Sep 2024 03:59:24 -0400
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id EF4A23F180
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 07:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1727337558;
 bh=5TaaAHnc/PZFVj/GQDMhWVcm2tNihjS73McWzd+qEj8=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=aaX/war2DJ9ep/pN5hUYyLVA/KOQekBVl8crUng6uL6NNH2LG37OXfD3f6u9mjuyh
 X6Yys/Gnxxrq2ALZjTI5CWn92dfVIwlJqQUq5R30bTJKQO8JN1BDjv3y+UqeMTyxMY
 DA12vNeq7WRN6aUf/WoQ1OrnDaUrH0uw+nXBJ81h3GsyA9us+JDnFX+h8Rd0Vsq7cw
 YxQaRWcahZWSDnyKfWpIEuSH1DekOQld05QxudniJP4tNnWahuLSbyYV3JOhYrc5Pn
 m/1qkkuwPX/43GsAfRdNSoSh2OJCQsC5NjWkg7mYe4AGnbv6+5hTU7b5Z7cDCHbSOw
 Vkm6Kxhag6hzA==
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-3e27a0f86a1so1039277b6e.2
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 00:59:18 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727337558; x=1727942358;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5TaaAHnc/PZFVj/GQDMhWVcm2tNihjS73McWzd+qEj8=;
 b=ZNnH+4ilExeCsWI++A/NrJQTpqEPdZwzSAscn+i+WmJSiq1ZuyEs6DTgF+gvxCZk4R
 zcx6S1ZYpcGdZt5Tw6DLE49jcfpNk7opmdls2OBOFUpzU87IyRLAC6PBDKKz1+CbrkYz
 dKm22MTba0Q8BDWldLRrvMIpkx9HXSzUT2qUb+F/mR2zV8foiWBMNiaF3zZ2kgqYhMkN
 bjVSmbBwiNRZj99anJig/5GmG5E2KuGYMO/Pd7Y0o1LJyTKOxEqym1AUP3VkpQFUJG71
 1wPPacUHPMqmklvBcUbfaGLV0YcfHu72kccVSFmQWCkrcDYmSOoO3RcVrATqlweqieOk
 Ohjg==
X-Gm-Message-State: AOJu0YyNg+ypK62mI9cupAiz9CF55d5PcZGtcdQzeTwXl+PcNRpnWg5L
 LMxENGZ690fva0lHCEw8dH9/H2mt3wZviYEk15iiFZeFi42HBnMlPUyoeyq3iGjGLqPkv0kwGHo
 /kz3Ty6Jd2YEkcKiNdf3Hg0oc+rFIfVKCnvrL0pTqz6BaucE+MCsTGucAZPARYpjNUPagXN2pzj
 ALaUlnIvzcTk3mplQ2jckqYp4UUEZ/D46PNKdslJXxCaJyOeY=
X-Received: by 2002:a05:6808:2f15:b0:3d9:e22a:8f9e with SMTP id
 5614622812f47-3e29b7e457cmr6659359b6e.39.1727337557855; 
 Thu, 26 Sep 2024 00:59:17 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFQDJwLhSwcUF4q+KJJEVfA2JMc3S8wd4FxUrlqOAZm4eHgX+LR0yvH2NwWwWRrd/+tmmhSsNxhFHYvIDtq+cs=
X-Received: by 2002:a05:6808:2f15:b0:3d9:e22a:8f9e with SMTP id
 5614622812f47-3e29b7e457cmr6659351b6e.39.1727337557517; Thu, 26 Sep 2024
 00:59:17 -0700 (PDT)
MIME-Version: 1.0
References: <CAPUGrJHniaiw3WH9v1q9ets375R_3gqUTd8=eA+NXgkAazOkag@mail.gmail.com>
 <39399c3a-fac8-4fe5-9742-234a13692f03@oracle.com>
In-Reply-To: <39399c3a-fac8-4fe5-9742-234a13692f03@oracle.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 26 Sep 2024 08:59:06 +0100
Message-ID: <CAAfJHtovDt+q2BA0D57aMWc-p4Kh0B4c2q8ksH7g4R2qaOjzAA@mail.gmail.com>
Subject: Re: small mkconfig patch
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.108,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_NOVOWEL=0.5 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIG1haW4gR1JVQjIgY29uZmlnIGlzIHN0aWxsIGF0IC9ib290L2dydWIvZ3J1Yi5jZmcgb24g
RGViaWFuIGFuZAppdHMgZGVyaXZhdGl2ZXMgdG9kYXkuCgpNYXRlCgpPbiBXZWQsIFNlcCAyNSwg
MjAyNCBhdCAxMDo1NOKAr1BNIFJvc3MgUGhpbGlwc29uIHZpYSBHcnViLWRldmVsCjxncnViLWRl
dmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gT24gOS8yNS8yNCAxMTo0NSBBTSwgZ2FicmllbC5iYXJy
b3Mgd3JvdGU6Cj4gPiBIaS4gV2l0aCBtb3N0IGV2ZXJ5IHByb2plY3QgdXNpbmcgLmNvbmYgbm93
YWRheXMsIGkgaGFwcGVuZWQgdG8gd2FzdGUKPiA+IHNvbWUgdGltZSB3aGVuIEkgaGFkIHRvIGlu
c3RhbGwgZ3J1YiB3aXRob3V0IG15IGF1dG9tYXRpb24gc2NyaXB0cwo+ID4geWVzdGVyZGF5LiBJ
IHRoaW5rIHRoaXMgd291bGQgaGVscCBuZXcgdXNlcnMgY29taW5nIGZyb20gdGhlIG5ldy1jb25m
IHdvcmxkLgo+ID4KPiA+IC0tLSB1dGlsL2dydWItbWtjb25maWcuaW4KPiA+IDxodHRwczovL3Vy
bGRlZmVuc2UuY29tL3YzL19faHR0cDovL2dydWItbWtjb25maWcuaW5fXzshIUFDV1Y1TjlNMlJW
OTloUSFKNUlPNzBCVlpIYVNIYkM4a28yU1dpRXNzNTFMN0JLZjVqUFl4d3dCY1ZUMW80elM1a3pG
STlIemw5T0tVUXpsN3hsU1N2eDVOUTF0UUc1NG03UGEwdDMtZU9KViQ+Cj4gPiArKysgdXRpbC9n
cnViLW1rY29uZmlnLmluCj4gPiA8aHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6Ly9n
cnViLW1rY29uZmlnLmluX187ISFBQ1dWNU45TTJSVjk5aFEhSjVJTzcwQlZaSGFTSGJDOGtvMlNX
aUVzczUxTDdCS2Y1alBZeHd3QmNWVDFvNHpTNWt6Rkk5SHpsOU9LVVF6bDd4bFNTdng1TlExdFFH
NTRtN1BhMHQzLWVPSlYkPgo+ID4gQEAgLTU2LDYgKzU2LDcgQEAgZXhwb3J0IFRFWFRET01BSU5E
SVI9IkBsb2NhbGVkaXJAIgo+ID4gICB1c2FnZSAoKSB7Cj4gPiAgICAgICBnZXR0ZXh0X3ByaW50
ZiAiVXNhZ2U6ICVzIFtPUFRJT05dXG4iICIkc2VsZiIKPiA+ICAgICAgIGdldHRleHQgIkdlbmVy
YXRlIGEgZ3J1YiBjb25maWcgZmlsZSI7IGVjaG8KPiA+ICsgICAgZ2V0dGV4dCAiVXN1YWxseSBl
eHBlY3RlZCBhcyAvYm9vdC9ncnViL2dydWIuY2ZnIjsgZWNobwo+Cj4gT24gcmVjZW50IGluc3Rh
bGxhdGlvbnMgb2YgR1JVQjIgdGhlIGNvbmZpZyBmaWxlIGlzIHVzdWFsbHkgZm91bmQgaW4KPiAv
Ym9vdC9ncnViMiBvciAvYm9vdC9lZmkvRUZJLzx2ZW5kb3I+Lwo+Cj4gRG9lcyB0aGlzIHRvb2wg
dXN1YWxseSBnZW5lcmF0ZSBpdCBpbiAvYm9vdC9ncnViIHdoZW4gcnVuPwo+Cj4gVGhhbmtzCj4g
Um9zcwo+Cj4gPiAgICAgICBlY2hvCj4gPiAgICAgICBwcmludF9vcHRpb25faGVscCAiLW8sIC0t
b3V0cHV0PSQoZ2V0dGV4dCBGSUxFKSIgIiQoZ2V0dGV4dAo+ID4gIm91dHB1dCBnZW5lcmF0ZWQg
Y29uZmlnIHRvIEZJTEUgW2RlZmF1bHQ9c3Rkb3V0XSIpIgo+ID4gICAgICAgcHJpbnRfb3B0aW9u
X2hlbHAgIi1oLCAtLWhlbHAiICIkKGdldHRleHQgInByaW50IHRoaXMgbWVzc2FnZSBhbmQKPiA+
IGV4aXQiKSIKPiA+Cj4gPgo+ID4gY2hlZXJzLAo+ID4gLS0gZ2FicmllbAo+ID4KPiA+IF9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gPiBHcnViLWRldmVs
IG1haWxpbmcgbGlzdAo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBodHRwczovL3VybGRlZmVu
c2UuY29tL3YzL19faHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbF9fOyEhQUNXVjVOOU0yUlY5OWhRIUo1SU83MEJWWkhhU0hiQzhrbzJTV2lFc3M1MUw3Qktm
NWpQWXh3d0JjVlQxbzR6UzVrekZJOUh6bDlPS1VRemw3eGxTU3Z4NU5RMXRRRzU0bTdQYTBpWDY3
NlFnJAo+Cj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Xwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
