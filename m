Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32029E677E0
	for <grub-devel@archiver.kernel.org>; Sat,  2 Nov 2024 04:10:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t75Su-0007nR-Qm; Sat, 02 Nov 2024 00:10:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1t75St-0007nH-GC
 for grub-devel@gnu.org; Sat, 02 Nov 2024 00:10:19 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1t75Sr-00053R-RN
 for grub-devel@gnu.org; Sat, 02 Nov 2024 00:10:19 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-43163667f0eso21311515e9.0
 for <grub-devel@gnu.org>; Fri, 01 Nov 2024 21:10:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730520614; x=1731125414; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oAMbSyY6rHkF81DOPFjjf259ZNM9yJEpoefbSbH3/6E=;
 b=jqp63Ne/fiT3QNu9UyPAN3RUi3zgASCM8F3gJG2S7Exets3wfe/y8J3ILcZU1nGT/9
 4CVK4MGV2dSPWoDHu4K5SR98AtSVdqq2l9uiI6P0zviPYwGU0m2v5lMfcjxXcQH1bD1j
 dv820JbhTkQmOjxRU9mpHs3FfsQdbqaOyRfMAZL7wKQQ6uDbqXmHsxeOmKWVaTIYPIf4
 wRKTv9y9G22/hYrBVs1YWKXwNifCdvT+5rPMvcC+mavLAOAboCkomAWVLHjpxFJbMtV9
 i34qAl4fd2fW4fLcQwfIK245qaG5N8fVC6Xq6JO0EOGD4zMt5IvLUtd7zNCLmxICuykL
 xcpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730520614; x=1731125414;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=oAMbSyY6rHkF81DOPFjjf259ZNM9yJEpoefbSbH3/6E=;
 b=nLqjbCPo/uuhoz8I8hWiHPGyoi7ggOHl0u9tmyD0+pft905rXlPhMFCeJDVPCunBDJ
 TUESFk6ly+tM2Pon1NX6OmGCrb5ZEskl1rWT2B7gZvL5NlORhBCkKkFiWl4vlHlMCkJ9
 Jxe1p9eo3d+lICvcDntLxMAyXa1tcKkEKEb7FAMh8/u/yrDqmx4z5St89hc7AZ6kNrwS
 VtfdC/dgsnQMD1mrUVG3at1TknR0uLurk8Er6rkC0QhCl7tukR/2hAkYR2Qb8jcGgZbQ
 361R7cnyeM1Cyqydy2avr1MFEHL6W3Cj4cRvk6NMndYVdrxW4qN2oN1vto+/KOKfNVfq
 pZzg==
X-Gm-Message-State: AOJu0Yxvid1GVhVe0cPTfw6hEhKcBUxiciPpE9ct0vVNAg9MyApwm7dT
 ByKMTd0sPE16hb+RaJ72HipLhmwD0es6zXUKthSm780VX4CyEqrtZFCDgjWbNiDiWWWzANzjKn2
 7Mh9Xw+DcPPV71DoeejlbbGh2slJE2R+c
X-Google-Smtp-Source: AGHT+IENftNHzgIDN2SSg21mlHveixpEDJho5MK8MRnRA+qO0xO2FOnvgOPU/2hesTEXHykRV4tFxzgHcUec/1h1lyA=
X-Received: by 2002:a05:600c:1f81:b0:431:5aea:95f with SMTP id
 5b1f17b1804b1-4328324da11mr42678845e9.16.1730520613755; Fri, 01 Nov 2024
 21:10:13 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWeDv7_H5WEsqNf5x4gqGUXuLuApmbOigHGC0S56RRLH4A@mail.gmail.com>
 <CAOCpoWcyLiPUkPwZkTVCOQyrO3_VVQjq1X3VEK7mtfbjZR5qDg@mail.gmail.com>
 <CAOCpoWcktBQDLK1CVvXL27av1MgZeCTFcyWhOCOx0256r8Ps2Q@mail.gmail.com>
In-Reply-To: <CAOCpoWcktBQDLK1CVvXL27av1MgZeCTFcyWhOCOx0256r8Ps2Q@mail.gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 2 Nov 2024 00:10:02 -0400
Message-ID: <CAOCpoWeubEf+nJDzbXmnRPvSz4tSiu==93BCu4G488j760oGuw@mail.gmail.com>
Subject: Re: [PATCH 0/3 v8] LVM Cachevol and Integrity volumes break entire
 LVM VG
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGVsbG8sIHlldCBhbm90aGVyIGZyaWVuZGx5IHBva2UgdGhhdCB0aGlzIGhhcyBiZWVuIHdhaXRp
bmcgYXJvdW5kIGZvciBzZXZlcmFsCm1vbnRocyBmb3IgYSByZXZpZXcsIGFuZCBJJ2QgbG92ZSB0
byBnZXQgdGhpcyBidWcgZml4ZWQgc29vbmVyIHJhdGhlciB0aGFuIGxhdGVyClBhdHJpY2sKCgpP
biBUdWUsIE9jdCAyMiwgMjAyNCBhdCAxMDo0NuKAr0FNIFBhdHJpY2sgUGxlbmVmaXNjaCA8c2lt
b25wYXRwQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBIZWxsbywgYSBmcmllbmRseSBwb2tlIHRoYXQg
dGhpcyBoYXMgYmVlbiB3YWl0aW5nIGFyb3VuZCBmb3Igc2V2ZXJhbAo+IG1vbnRocyBmb3IgYSBy
ZXZpZXcKPiBQYXRyaWNrCj4KPiBPbiBNb24sIFNlcCAxNiwgMjAyNCBhdCA3OjA34oCvUE0gUGF0
cmljayBQbGVuZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29tPiB3cm90ZToKPiA+Cj4gPiBIZWxs
bywgSSdkIGxvdmUgdG8gZ2V0IHRoaXMgbGF0ZXN0IHZlcnNpb24gcmV2aWV3ZWQgYXQgc29tZSBw
b2ludAo+ID4KPiA+IFRoYW5rcywKPiA+IFBhdHJpY2sKPiA+Cj4gPgo+ID4gT24gVHVlLCBBdWcg
MTMsIDIwMjQgYXQgODo1MOKAr1BNIFBhdHJpY2sgUGxlbmVmaXNjaCA8c2ltb25wYXRwQGdtYWls
LmNvbT4gd3JvdGU6Cj4gPiA+Cj4gPiA+IEluIGFuIGVmZm9ydCB0byBzb2x2ZQo+ID4gPiBodHRw
czovL2J1Z3MuZGViaWFuLm9yZy9jZ2ktYmluL2J1Z3JlcG9ydC5jZ2k/YnVnPTEwNjExNjggZm9y
IG15c2VsZiwKPiA+ID4gSSBpbXBsZW1lbnRlZCBiYXNpYyBzdXBwb3J0IGZvciBjYWNoZXZvbCBh
bmQgaW50ZWdyaXR5IHZvbHVtZXMgaW4gTFZNLgo+ID4gPgo+ID4gPiBUaGlzIGlzIGp1c3QgYW4g
ZXh0ZW5zaW9uIG9mIHRoZSBjYWNoZXBvb2wgc3VwcG9ydCB0aGF0IGFscmVhZHkKPiA+ID4gZXhp
c3RlZCwgYW5kIGp1c3QgbGlrZSB0aGF0IHN1cHBvcnQsIEkgaWdub3JlIGFsbCBvZiB0aGUgbWV0
YWRhdGEgYW5kCj4gPiA+IGp1c3QgZ28gZm9yIHRoZSBkYXRhLiBUaGlzIG9idmlvdXNseSBtZWFu
cyB0aGF0IHdyaXRpbmcgdG8gIndyaXRlYmFjayIKPiA+ID4gY2FjaGVwb29scywgYW5kIGFueSBy
YWlkaW50ZWdyaXR5IHZvbHVtZXMgd2lsbCBjYXVzZSBjb3JydXB0aW9uIGFzCj4gPiA+IGJlZm9y
ZSwgYnV0IGFzIGdydWIgb25seSByZWFkcyBmaWxlcywgSSB0aGluayB0aGF0IHNob3VsZCBiZSBm
aW5lLgo+ID4gPgo+ID4gPiBXaXRob3V0IHRoZXNlIHBhdGNoZXMsIGEgc3lzdGVtIHdpdGggL2Jv
b3Qgb24gYSBMViB3aXRoIGNhY2hldm9sIG9yCj4gPiA+IGludGVncml0eSB2b2x1bWVzIHdpbGwg
ZmFpbCB0byBib290Cj4gPiA+Cj4gPiA+IFRoZXNlIHBhdGNoZXMgYXJlIGFsc28gYXZhaWxhYmxl
IGF0dGFjaGVkIGFuZCBhdAo+ID4gPiBodHRwczovL2dpdGh1Yi5jb20vYnl0ZWl0MTAxL2dydWIy
L2NvbW1pdHMvZ3J1Yi1sdm1pbnRlZ3JpdHkvCj4gPiA+Cj4gPiA+IFBsZWFzZSBpZ25vcmUgdGhl
IG9uZXMgbm90IGxhYmVsZWQgInY4IiwgYXMgSSBoYWQgYSBjaGVycnkgcGlja2luZwo+ID4gPiBl
cnJvci4gSG93IGRvIHlvdSBlZGl0IHBhdGNoZXMgc2FuZWx5Pwo+ID4gPgo+ID4gPiBQYXRyaWNr
IFBsZW5lZmlzY2ggKDMpOgo+ID4gPiAgIGRpc2svbHZtOiBNYWtlIGNhY2hlX2x2IG1vcmUgZ2Vu
ZXJpYyBhcyBpZ25vcmVkX2ZlYXR1cmVfbHYKPiA+ID4gICBkaXNrL2x2bTogUmVtb3ZlIHVudXNl
ZCBjYWNoZV9wb29sCj4gPiA+ICAgbHZtOiBBZGQgc3VwcG9ydCBmb3IgY2FjaGV2b2wgYW5kIGlu
dGVncml0eSBsdgo+ID4gPgo+ID4gPiAgZ3J1Yi1jb3JlL2Rpc2svZGlza2ZpbHRlci5jIHwgICA2
ICstCj4gPiA+ICBncnViLWNvcmUvZGlzay9sdm0uYyAgICAgICAgfCAyNjcgKysrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0tLS0tCj4gPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDEzNiBpbnNl
cnRpb25zKCspLCAxMzcgZGVsZXRpb25zKC0pCj4gPiA+Cj4gPiA+IC0tCj4gPiA+IDIuMzkuMgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
