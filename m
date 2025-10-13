Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2E67BCCD183
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 13:12:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8IKp-0000Jk-1s; Mon, 13 Oct 2025 09:11:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1v8FIV-0005qY-IW
 for grub-devel@gnu.org; Mon, 13 Oct 2025 05:56:55 -0400
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1v8FIP-0000V9-1t
 for grub-devel@gnu.org; Mon, 13 Oct 2025 05:56:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=fu-berlin.de; s=fub01; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:From:
 Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Content-ID:Content-Description:In-Reply-To:
 References; bh=9dp9CjMrfdDnOrEuKBkUMyGU6/JVsy5dqfSIBGeotYU=; t=1760349409;
 x=1760954209; b=oRP3L5hL4WIzGy0CZvcmro1KNzDILP1YcZMnGGz8gyA6xhkORGYGwcCUBPZbS
 NBoNPqFLzRW78wprOeTzgjWbgW1/1yXUamn/aIblu95R7Rxrsl6EeJEmOUjJrGlN4tcoYxxNWUJF2
 EzATkpfJNEyJg1dTs5q4YPnzPDbZtCuCKl4LSlAtv9YrNc7uyfNSwCGXL+ywKloanRUmz6WSaUiwM
 E1bnMeNNDguYdl6SzrVLODl4qFko/JUn5B37PzJ+mzvqw9CAt3jjZmyl3GRFtMGtMN7LLaNHoOwLx
 SaGjB9QB5Opu3O4D4XH1MASKmtKw0Sy07Av1OZ+2VyMTT2MYzg==;
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.98) with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1v8FII-00000001K6z-25jJ; Mon, 13 Oct 2025 11:56:42 +0200
Received: from p5b13aa34.dip0.t-ipconnect.de ([91.19.170.52]
 helo=[192.168.178.61]) by inpost2.zedat.fu-berlin.de (Exim 4.98)
 with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1v8FII-00000002cW7-19hC; Mon, 13 Oct 2025 11:56:42 +0200
Message-ID: <18e2fc1d3990570c673e74ce6ec6d73abc2e8699.camel@physik.fu-berlin.de>
Subject: Re: [PATCH v3] Mandatory install device check for PowerPC
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, 	mchang@suse.com, msuchanek@suse.com, Avnish
 Chouhan <avnish@linux.ibm.com>
Date: Mon, 13 Oct 2025 11:56:41 +0200
In-Reply-To: <20251013093959.25163-1-avnish@linux.ibm.com>
References: <20251013093959.25163-1-avnish@linux.ibm.com>
User-Agent: Evolution 3.58.0 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.170.52
X-ZEDAT-Hint: PO
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 13 Oct 2025 09:11:28 -0400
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

SGVsbG8gQXZuaXNoLAoKT24gTW9uLCAyMDI1LTEwLTEzIGF0IDE1OjA5ICswNTMwLCBBdm5pc2gg
Q2hvdWhhbiB3cm90ZToKPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwv
Z3J1Yi1pbnN0YWxsLmMKPiBpbmRleCAwNjAyNDY1Li5mNzM4OWIzIDEwMDY0NAo+IC0tLSBhL3V0
aWwvZ3J1Yi1pbnN0YWxsLmMKPiArKysgYi91dGlsL2dydWItaW5zdGFsbC5jCj4gQEAgLTEyODks
NiArMTI4OSwxOSBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQo+ICAJICAgICAgaXNf
cHJlcCA9IDA7Cj4gIAkgICAgfQo+ICAJfQo+ICsjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykKPiAr
ICAgICBlbHNlCj4gKyAgICAgICB7Cj4gKyAgICAgICAgIC8qCj4gKwkgICAqIEFzIHRoZSBtYWNo
aW5lIGhhcyBiZWVuIGRldGVjdGVkIGFzIFBvd2VyUEMgYW5kIG5vdCB0aGUgUG93ZXJNYWMuIFdl
IG5lZWQgdG8gY2hlY2sKCkkgaGF2ZSBub3QgbG9va2VkIGF0IHRoZSBwYXRjaCBjb250ZXh0IGhl
cmUsIHNvIEknbSBqdXN0IGFza2luZzogV2hlcmUgYXJlIHlvdSBjaGVja2luZyB0aGF0IHRoZQp0
YXJnZXQgbWFjaGluZSBpcyBub3QgYSBQb3dlck1hYyB3aGVyZSBpbnN0YWxsYXRpb24gaXNuJ3Qg
cGVyZm9ybWVkIG9uIGEgZGV2aWNlIGJ1dCBpbnRvIGEgZGlyZWN0b3J5PwoKU2hvdWxkIHRoZXJl
IGJlIGEgY2hlY2sgd2hldGhlciAtLW1hY3BwYy1kaXJlY3RvcnkgaXMgc2V0PwoKQWxzbywgbWlu
b3Igbml0cGljazogSXQgc2hvdWxkIGJlIGp1c3QgIkFzIHRoZSBtYWNoaW5lIGhhcyBiZWVuIGRl
dGVjdGVkIGFzIFBvd2VyUEMgYW5kIG5vdCBhIFBvd2VyTWFjIi4KCj4gKwkgICAqIHdoZXRoZXIg
dGhlIGluc3RhbGxfZGV2aWNlIGhhcyBiZWVuIG1lbnRpb25lZCB3aGlsZSBpbnN0YWxsaW5nLiBJ
ZiBubyBkZXZpY2UgaGFzIGJlZW4KPiArCSAgICogbWVudGlvbmVkLCB3ZSBuZWVkIHRvIGV4aXQg
YW5kIG1hcmsgaXQgYXMgYW4gZXJyb3IgYXMgdGhlIGluc3RhbGxfZGV2aWNlIGlzIHJlcXVpcmVk
IGZvcgo+ICsJICAgKiBQb3dlclBDIGluc3RhbGxhdGlvbi4gQW4gaW5zdGFsbGF0aW9uIHdpdGgg
bm8gZGV2aWNlIG1lbnRpb25lZCBtYXkgbGVhZCB0byBjb3JydXB0aW9ucy4KPiArCSAgICovCj4g
KyAgICAgICAgICBpZiAoIWluc3RhbGxfZGV2aWNlKQo+ICsgICAgICAgICAgICBncnViX3V0aWxf
ZXJyb3IgKCIlcyIsIF8oImluc3RhbGwgZGV2aWNlIGlzbid0IHNwZWNpZmllZCByZXF1aXJlZCBm
b3IgUG93ZXJQQyIpKTsKPiArICAgICAgIH0KPiArI2VuZGlmIC8qIF9fcG93ZXJwY19fICovCj4g
ICAgICB9Cj4gIAo+ICAgIHNpemVfdCBuZGV2ID0gMDsKCkFkcmlhbgoKLS0gCiAuJydgLiAgSm9o
biBQYXVsIEFkcmlhbiBHbGF1Yml0ego6IDonIDogIERlYmlhbiBEZXZlbG9wZXIKYC4gYCcgICBQ
aHlzaWNpc3QKICBgLSAgICBHUEc6IDYyRkYgOEE3NSA4NEUwIDI5NTYgOTU0NiAgMDAwNiA3NDI2
IDNCMzcgRjVCNSBGOTEzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
