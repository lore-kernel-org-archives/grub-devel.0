Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7729C54E67
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 15:43:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprtM-0003m2-Jt; Thu, 28 Mar 2024 11:42:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rprtF-0003VG-55
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:42:06 -0400
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <roger.pau@cloud.com>)
 id 1rprtC-0007YP-JR
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:42:04 -0400
Received: by mail-qv1-xf35.google.com with SMTP id
 6a1803df08f44-696a221c53aso18644536d6.0
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 08:41:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711640519; x=1712245319; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=C/b9EW8sje77PTTNIGYtPc1axX0bFt5Eme1G5thvfvc=;
 b=Ku5Sop+hI08bsw2sbJRsZ1DujI2omtmUWJ1duKzX1AnQb7j71AmVDUDw/KLi9pE1fn
 YE/vtjs4PPgY5c0g/pESwA2z+m2NHH83DLZYuHJMwRvD3cyeCCT9FgXYV6U9yZiSNmb4
 Pdl0UhegotvcPE4c6/gPvnhwu/8V59JPhYKhs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711640519; x=1712245319;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=C/b9EW8sje77PTTNIGYtPc1axX0bFt5Eme1G5thvfvc=;
 b=TwCu5Yjp+fntFVmopFmAFha1Db0LYs/JMO0Ba79ZlByxzJJKGR22DwuLe3bvls9+Gu
 vfdDTHgPLiTGKdze61obN0Ct5c/oW9JuPsC5dd8wlwErHSf0LQ5eUi/AJ2ZnMCtP/3pJ
 XLtLmny4MU/8gjeQRhB5ycFmqDolPOmodVv6DU0mxeZRh9BXU5Cs32bhYfz76VQqvW3J
 bFRuC7xE53bNvzDgiEorgkojpX5kL08yOQDMUzU9tLm08HjMbxOQLONuQizubMoItuV1
 mTtl3gVnXFITUDoXfDi7DXrpNv453XB1rCMg3vKEdkL071pHwiyuXpC9c1UDbeLO28+W
 /8xg==
X-Gm-Message-State: AOJu0YzprlMRYlgBfPtNr8vJYNZ6+SVUPiVIcXiWD0eZrTqrcfY+EW/V
 TyUD+r0/syBqYL2nb+qImCPm8etjIuF/o2ZupHK6Va6t1XZWPHkF+kTUId1poxZQXrWN6k7WLX6
 C
X-Google-Smtp-Source: AGHT+IGoOhykmiav7iQ36Wyyjj+EkVpThIxLqz+L20QQI6eklHcF4NTteDPIG4hXB4pfvyH+RnqUqw==
X-Received: by 2002:a0c:eb87:0:b0:692:494f:f0aa with SMTP id
 x7-20020a0ceb87000000b00692494ff0aamr4344811qvo.9.1711640518870; 
 Thu, 28 Mar 2024 08:41:58 -0700 (PDT)
Received: from localhost ([85.31.135.62]) by smtp.gmail.com with ESMTPSA id
 mw5-20020a05621433c500b00696abfe8e3csm736444qvb.63.2024.03.28.08.41.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Mar 2024 08:41:58 -0700 (PDT)
Date: Thu, 28 Mar 2024 16:41:56 +0100
To: Ross Lagerwall <ross.lagerwall@citrix.com>
Subject: Re: [PATCH 2/7] multiboot2: Allow 64-bit entry tags
Message-ID: <ZgWPxHAfINmiPAJG@macbook>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-3-ross.lagerwall@citrix.com>
 <Zflj1gEwdeAU45US@macbook>
 <CAG7k0Eq8WFSysMLsg-=FA1GtSR82afXEfHP+cv6gZ_NGn8LrAg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAG7k0Eq8WFSysMLsg-=FA1GtSR82afXEfHP+cv6gZ_NGn8LrAg@mail.gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=roger.pau@cloud.com; helo=mail-qv1-xf35.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBNYXIgMjgsIDIwMjQgYXQgMDM6MDU6NDdQTSArMDAwMCwgUm9zcyBMYWdlcndhbGwg
d3JvdGU6Cj4gT24gVHVlLCBNYXIgMTksIDIwMjQgYXQgMTA6MDfigK9BTSBSb2dlciBQYXUgTW9u
bsOpIDxyb2dlci5wYXVAY2l0cml4LmNvbT4gd3JvdGU6Cj4gPgo+ID4gT24gV2VkLCBNYXIgMTMs
IDIwMjQgYXQgMDM6MDc6NDNQTSArMDAwMCwgUm9zcyBMYWdlcndhbGwgd3JvdGU6Cj4gPiA+IEJp
bmFyaWVzIG1heSBiZSBidWlsdCB3aXRoIGVudHJ5IHBvaW50cyBhYm92ZSA0Ry4gV2hpbGUgYm9v
dGxvYWRlcnMgbWF5Cj4gPiA+IHJlbG9jYXRlIHRoZW0gYmVsb3cgNEcsIGl0IHNob3VsZCBiZSBw
b3NzaWJsZSBmb3IgdGhlIGJpbmFyeSB0byBzcGVjaWZ5Cj4gPiA+IHRob3NlIGVudHJ5IHBvaW50
cy4gVGhlcmVmb3JlLCBleHRlbmQgdGhlIG11bHRpYm9vdDIgcHJvdG9jb2wgc3VjaCB0aGF0Cj4g
PiA+IDY0IGJpdCBhZGRyZXNzZXMgYXJlIGFsbG93ZWQgZm9yIGVudHJ5IHBvaW50cy4gVGhlIGV4
dGVuc2lvbiBpcyBkb25lIGluCj4gPiA+IGEgYmFja3dhcmRzLWNvbXBhdGlibGUgd2F5Lgo+ID4g
Pgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBSb3NzIExhZ2Vyd2FsbCA8cm9zcy5sYWdlcndhbGxAY2l0
cml4LmNvbT4KPiA+ID4gLS0tCj4gPiA+ICBkb2MvbXVsdGlib290LnRleGkgfCAzMiArKysrKysr
KysrKysrKysrKysrLS0tLS0tLS0tLS0tLQo+ID4gPiAgZG9jL211bHRpYm9vdDIuaCAgIHwgIDYg
KysrKystCj4gPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDE0IGRlbGV0
aW9ucygtKQo+ID4gPgo+ID4gPiBkaWZmIC0tZ2l0IGEvZG9jL211bHRpYm9vdC50ZXhpIGIvZG9j
L211bHRpYm9vdC50ZXhpCj4gPiA+IGluZGV4IGQxMjcxOWM3NDRlYi4uMDQ5YWZhYjUzYzFmIDEw
MDY0NAo+ID4gPiAtLS0gYS9kb2MvbXVsdGlib290LnRleGkKPiA+ID4gKysrIGIvZG9jL211bHRp
Ym9vdC50ZXhpCj4gPiA+IEBAIC01MjIsMTIgKzUyMiwxMiBAQCBoZWFkZXIuCj4gPiA+Cj4gPiA+
ICBAZXhhbXBsZQo+ID4gPiAgQGdyb3VwCj4gPiA+IC0gICAgICAgICstLS0tLS0tLS0tLS0tLS0t
LS0tKwo+ID4gPiAtdTE2ICAgICB8IHR5cGUgPSAzICAgICAgICAgIHwKPiA+ID4gLXUxNiAgICAg
fCBmbGFncyAgICAgICAgICAgICB8Cj4gPiA+IC11MzIgICAgIHwgc2l6ZSAgICAgICAgICAgICAg
fAo+ID4gPiAtdTMyICAgICB8IGVudHJ5X2FkZHIgICAgICAgIHwKPiA+ID4gLSAgICAgICAgKy0t
LS0tLS0tLS0tLS0tLS0tLS0rCj4gPiA+ICsgICAgICAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0r
Cj4gPiA+ICt1MTYgICAgICAgfCB0eXBlID0gMyAgICAgICAgICB8Cj4gPiA+ICt1MTYgICAgICAg
fCBmbGFncyAgICAgICAgICAgICB8Cj4gPiA+ICt1MzIgICAgICAgfCBzaXplICAgICAgICAgICAg
ICB8Cj4gPiA+ICt1MzIgLyB1NjQgfCBlbnRyeV9hZGRyICAgICAgICB8Cj4gPiA+ICsgICAgICAg
ICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0rCj4gPgo+ID4gSSBtaWdodCBiZSBjb25mdXNlZCwgYnV0
IHRoaXMgZW50cnkgcG9pbnQgaXMgdXNlZCBpbiAzMmJpdCBwcm90ZWN0ZWQKPiA+IG1vZGUsIGFu
ZCBoZW5jZSBhIDY0Yml0IHZhbHVlIGlzIHNpbXBseSBpbXBvc3NpYmxlIHRvIHVzZSBhY2NvcmRp
bmcgdG8KPiA+IHRoZSBwcm90b2NvbCBpbiAiMy4zIEkzODYgbWFjaGluZSBzdGF0ZSIuCj4gPgo+
ID4gVW5sZXNzIHRoYXQgc2VjdGlvbiBpcyBleHBhbmRlZCB0byBkZXNjcmliZSBvdGhlciBwcm90
b2NvbHMgdGhhdCB1c2UKPiA+IHRoZSBlbnRyeSBhZGRyZXNzIGluIGEgd2F5IHdoZXJlIDY0Yml0
cyBjb3VsZCBiZSBtZWFuaW5nZnVsIGl0IHNlZW1zCj4gPiBwb2ludGxlc3MgdG8gZXhwYW5kIHRo
ZSBmaWVsZC4KPiAKPiBJIGNoYW5nZWQgdGhpcyBiZWNhdXNlIHRoZSBzYW1lIGJpbmFyeSBpcyBi
ZWluZyB1c2VkIGZvciBib3RoIEJJT1MgYm9vdAo+IGFuZCBVRUZJIGJvb3QsIHRoZXJlZm9yZSBp
dCBtYXkgaGF2ZSBhIGJhc2UgYWRkcmVzcyBhYm92ZSA0IEdpQi4KPiBEZXNwaXRlIHRoYXQsIGl0
IGlzIGV4cGVjdGVkIHRoYXQgR1JVQiB3b3VsZCByZWxvY2F0ZSB0aGUgYmluYXJ5IGJlbG93Cj4g
NCBHaUIgc28gQklPUyBib290IHdvdWxkIHN0aWxsIHdvcmsuCgpSaWdodCwgZm9yIFVFRkkgYm9v
dCBpdCdzIHBvc3NpYmxlIHRvIGhhdmUgZW50cnkgYWRkcmVzc2VzIGFib3ZlIDRHQiwKYmVjYXVz
ZSB0aGUgZW50cnkgcG9pbnQgaXMgY2FsbGVkIGluIGxvbmcgbW9kZSB3aXRoIGlkZW50aXR5IHBh
Z2UKdGFibGVzIChhbmQgaGVuY2UgeW91IGNhbiBwdXQgYWRkcmVzc2VzIGluICVyaXAgcGFzdCB0
aGUgNEdCCmJvdW5kYXJ5KS4KCkhvd2V2ZXIgdGhlIG11bHRpYm9vdCBlbnRyeSBwb2ludCBwdXRz
IHRoZSBDUFUgaW4gMzJiaXQgcHJvdGVjdGVkCm1vZGUsIGFuZCBoZW5jZSAlZWlwIGNhbiBvbmx5
IGhvbGQgYSB2YWx1ZSBiZWxvdyB0aGUgNEdCIGJvdW5kYXJ5LgoKSXQncyB0ZWNobmljYWxseSBp
bXBvc3NpYmxlIHRvIHVzZSBhbiBlbnRyeSBwb2ludCBhYm92ZSA0R0IsIHVubGVzcwp0aGVyZSdz
IHNvbWV0aGluZyB0aGF0IEknbSBtaXNzaW5nIHRoYXQgY2hhbmdlcyB0aGUgaW5pdGlhbCBDUFUg
c3RhdGUKZm9yIHRoZSBtdWx0aWJvb3QyIGVudHJ5IHBvaW50LgoKVGhhbmtzLCBSb2dlci4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
