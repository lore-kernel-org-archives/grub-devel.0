Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D877C54E5D
	for <grub-devel@archiver.kernel.org>; Tue, 19 Mar 2024 10:07:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmWNR-0004GK-A2; Tue, 19 Mar 2024 06:07:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rmWNP-0004Fh-55
 for grub-devel@gnu.org; Tue, 19 Mar 2024 06:07:23 -0400
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rmWNM-0004Kv-VO
 for grub-devel@gnu.org; Tue, 19 Mar 2024 06:07:22 -0400
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4146178270dso5907595e9.1
 for <grub-devel@gnu.org>; Tue, 19 Mar 2024 03:07:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710842839; x=1711447639; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=22m8F5eHnsE6I2JCG0BhWJG1Y5otjS1Oa7T2DIPkqvQ=;
 b=WZ9xZprI0c/u5nJEzN40p63V1zT+4T66tua2q8/sWVKAQGFSngWbCV2+rJPH+O3IQx
 c4l7zXGf55m6br4WoeSl0Qq952BHSwkd7Jg1eDKSpgAB738Nk60ASb/LRx45HiyqJPXW
 qCPgvgKn+D6u62In11sCtGQdBnHsFlihYZjx0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710842839; x=1711447639;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=22m8F5eHnsE6I2JCG0BhWJG1Y5otjS1Oa7T2DIPkqvQ=;
 b=jma2Ew3E3bsoKniyTeVlR6ZE2aD76IThrvtxXTyXwNOdQxHfebHFjEKgkP7YEIIDKt
 NuilCQL0wnphuA90IRq8TYbsoPCsphPFpARz456fHiXNHwC2O6x5m6eXamSOeCM/r03h
 3AtZZdA8DI/OdzHrxIxQ939XRy8xyj+HM3Uguw6HjDPxIv5i7QMDLlc2TGDcmr0imnta
 bFoSnusWsYlODl3JZfbSnLd+cTBwIe/6CO/QBAEa2/8kqzz++i3SxEqMcj9TXGK4zXpO
 iIBev06GTjNHQ3AZWB9tFEkDiQa6KHedggQVbH3HHotAjl9D5dC6R4seU0HQrTiD4qLy
 Yw8g==
X-Gm-Message-State: AOJu0YxIj9CSLFXSh1cDWPjSTI32KZI9FEwqZ5zau2mkJtMgjkJRigWk
 w3M7KPfhVPHcTi43JnVME6rASgryR2MSXQSEzb4JGqEyNLQP4zV24Vk1nWMtxbY=
X-Google-Smtp-Source: AGHT+IECcFdhl0pRbNSvdU2cfGnY0CD+EqLRB7uBA/J+1I2E/bml/msXTE5CRyPb5CGdgRevL0VsUg==
X-Received: by 2002:a05:600c:5022:b0:414:e6e:756a with SMTP id
 n34-20020a05600c502200b004140e6e756amr2052727wmr.9.1710842839052; 
 Tue, 19 Mar 2024 03:07:19 -0700 (PDT)
Received: from localhost ([85.31.135.62]) by smtp.gmail.com with ESMTPSA id
 r8-20020a05600c458800b0041409cabb39sm9594865wmo.18.2024.03.19.03.07.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Mar 2024 03:07:18 -0700 (PDT)
Date: Tue, 19 Mar 2024 11:07:18 +0100
To: Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: Re: [PATCH 2/7] multiboot2: Allow 64-bit entry tags
Message-ID: <Zflj1gEwdeAU45US@macbook>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-3-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240313150748.791236-3-ross.lagerwall@citrix.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=roger.pau@cloud.com; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.374,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: =?utf-8?q?Roger_Pau_Monn=C3=A9_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>, grub-devel@gnu.org,
 xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBNYXIgMTMsIDIwMjQgYXQgMDM6MDc6NDNQTSArMDAwMCwgUm9zcyBMYWdlcndhbGwg
d3JvdGU6Cj4gQmluYXJpZXMgbWF5IGJlIGJ1aWx0IHdpdGggZW50cnkgcG9pbnRzIGFib3ZlIDRH
LiBXaGlsZSBib290bG9hZGVycyBtYXkKPiByZWxvY2F0ZSB0aGVtIGJlbG93IDRHLCBpdCBzaG91
bGQgYmUgcG9zc2libGUgZm9yIHRoZSBiaW5hcnkgdG8gc3BlY2lmeQo+IHRob3NlIGVudHJ5IHBv
aW50cy4gVGhlcmVmb3JlLCBleHRlbmQgdGhlIG11bHRpYm9vdDIgcHJvdG9jb2wgc3VjaCB0aGF0
Cj4gNjQgYml0IGFkZHJlc3NlcyBhcmUgYWxsb3dlZCBmb3IgZW50cnkgcG9pbnRzLiBUaGUgZXh0
ZW5zaW9uIGlzIGRvbmUgaW4KPiBhIGJhY2t3YXJkcy1jb21wYXRpYmxlIHdheS4KPiAKPiBTaWdu
ZWQtb2ZmLWJ5OiBSb3NzIExhZ2Vyd2FsbCA8cm9zcy5sYWdlcndhbGxAY2l0cml4LmNvbT4KPiAt
LS0KPiAgZG9jL211bHRpYm9vdC50ZXhpIHwgMzIgKysrKysrKysrKysrKysrKysrKy0tLS0tLS0t
LS0tLS0KPiAgZG9jL211bHRpYm9vdDIuaCAgIHwgIDYgKysrKystCj4gIDIgZmlsZXMgY2hhbmdl
ZCwgMjQgaW5zZXJ0aW9ucygrKSwgMTQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2Rv
Yy9tdWx0aWJvb3QudGV4aSBiL2RvYy9tdWx0aWJvb3QudGV4aQo+IGluZGV4IGQxMjcxOWM3NDRl
Yi4uMDQ5YWZhYjUzYzFmIDEwMDY0NAo+IC0tLSBhL2RvYy9tdWx0aWJvb3QudGV4aQo+ICsrKyBi
L2RvYy9tdWx0aWJvb3QudGV4aQo+IEBAIC01MjIsMTIgKzUyMiwxMiBAQCBoZWFkZXIuCj4gIAo+
ICBAZXhhbXBsZQo+ICBAZ3JvdXAKPiAtICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsKPiAt
dTE2ICAgICB8IHR5cGUgPSAzICAgICAgICAgIHwKPiAtdTE2ICAgICB8IGZsYWdzICAgICAgICAg
ICAgIHwKPiAtdTMyICAgICB8IHNpemUgICAgICAgICAgICAgIHwKPiAtdTMyICAgICB8IGVudHJ5
X2FkZHIgICAgICAgIHwKPiAtICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsKPiArICAgICAg
ICAgICstLS0tLS0tLS0tLS0tLS0tLS0tKwo+ICt1MTYgICAgICAgfCB0eXBlID0gMyAgICAgICAg
ICB8Cj4gK3UxNiAgICAgICB8IGZsYWdzICAgICAgICAgICAgIHwKPiArdTMyICAgICAgIHwgc2l6
ZSAgICAgICAgICAgICAgfAo+ICt1MzIgLyB1NjQgfCBlbnRyeV9hZGRyICAgICAgICB8Cj4gKyAg
ICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsKCkkgbWlnaHQgYmUgY29uZnVzZWQsIGJ1dCB0
aGlzIGVudHJ5IHBvaW50IGlzIHVzZWQgaW4gMzJiaXQgcHJvdGVjdGVkCm1vZGUsIGFuZCBoZW5j
ZSBhIDY0Yml0IHZhbHVlIGlzIHNpbXBseSBpbXBvc3NpYmxlIHRvIHVzZSBhY2NvcmRpbmcgdG8K
dGhlIHByb3RvY29sIGluICIzLjMgSTM4NiBtYWNoaW5lIHN0YXRlIi4KClVubGVzcyB0aGF0IHNl
Y3Rpb24gaXMgZXhwYW5kZWQgdG8gZGVzY3JpYmUgb3RoZXIgcHJvdG9jb2xzIHRoYXQgdXNlCnRo
ZSBlbnRyeSBhZGRyZXNzIGluIGEgd2F5IHdoZXJlIDY0Yml0cyBjb3VsZCBiZSBtZWFuaW5nZnVs
IGl0IHNlZW1zCnBvaW50bGVzcyB0byBleHBhbmQgdGhlIGZpZWxkLgoKPiAgQGVuZCBncm91cAo+
ICBAZW5kIGV4YW1wbGUKPiAgCj4gQEAgLTUzOCw3ICs1MzgsMTAgQEAgVGhlIG1lYW5pbmcgb2Yg
ZWFjaCBpcyBhcyBmb2xsb3dzOgo+ICAKPiAgQGl0ZW0gZW50cnlfYWRkcgo+ICBUaGUgcGh5c2lj
YWwgYWRkcmVzcyB0byB3aGljaCB0aGUgYm9vdCBsb2FkZXIgc2hvdWxkIGp1bXAgaW4gb3JkZXIg
dG8KPiAtc3RhcnQgcnVubmluZyB0aGUgb3BlcmF0aW5nIHN5c3RlbS4KPiArc3RhcnQgcnVubmlu
ZyB0aGUgb3BlcmF0aW5nIHN5c3RlbS4gQHNhbXB7ZW50cnlfYWRkcn0gbWF5IGJlIHNwZWNpZmll
ZAo+ICtlaXRoZXIgYXMgYSBAc2FtcHt1MzJ9IG9yIEBzYW1we3U2NH0uIFRoZSBib290bG9hZGVy
IHNob3VsZCB1c2UgdGhlCj4gK2hlYWRlciBzaXplIHRvIGRldGVybWluZSB0aGUgc2l6ZSBvZiBA
c2FtcHtlbnRyeV9hZGRyfS4KPiArCj4gIEBlbmQgdGFibGUKPiAgCj4gIEBzdWJzZWN0aW9uIEVG
SSBpMzg2IGVudHJ5IGFkZHJlc3MgdGFnIG9mIE11bHRpYm9vdDIgaGVhZGVyCj4gQEAgLTU3Mywx
MiArNTc2LDEyIEBAIHRhZyBvZiBNdWx0aWJvb3QyIGhlYWRlciBhcmUgaWdub3JlZC4KPiAgCj4g
IEBleGFtcGxlCj4gIEBncm91cAo+IC0gICAgICAgICstLS0tLS0tLS0tLS0tLS0tLS0tKwo+IC11
MTYgICAgIHwgdHlwZSA9IDkgICAgICAgICAgfAo+IC11MTYgICAgIHwgZmxhZ3MgICAgICAgICAg
ICAgfAo+IC11MzIgICAgIHwgc2l6ZSAgICAgICAgICAgICAgfAo+IC11MzIgICAgIHwgZW50cnlf
YWRkciAgICAgICAgfAo+IC0gICAgICAgICstLS0tLS0tLS0tLS0tLS0tLS0tKwo+ICsgICAgICAg
ICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0rCj4gK3UxNiAgICAgICB8IHR5cGUgPSA5ICAgICAgICAg
IHwKPiArdTE2ICAgICAgIHwgZmxhZ3MgICAgICAgICAgICAgfAo+ICt1MzIgICAgICAgfCBzaXpl
ICAgICAgICAgICAgICB8Cj4gK3UzMiAvIHU2NCB8IGVudHJ5X2FkZHIgICAgICAgIHwKPiArICAg
ICAgICAgICstLS0tLS0tLS0tLS0tLS0tLS0tKwoKVGhpcyBkb2VzIHNlZW0gc2Vuc2libGUuCgpU
aGFua3MsIFJvZ2VyLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
