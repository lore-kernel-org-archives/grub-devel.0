Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B51EFCA0EEB
	for <grub-devel@archiver.kernel.org>; Tue, 12 Sep 2023 14:18:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qg4DK-0004OB-VW; Tue, 12 Sep 2023 10:18:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qg4Cy-0003la-7b
 for grub-devel@gnu.org; Tue, 12 Sep 2023 10:17:40 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qg4Ct-0001LK-VM
 for grub-devel@gnu.org; Tue, 12 Sep 2023 10:17:39 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id 52A6D240027
 for <grub-devel@gnu.org>; Tue, 12 Sep 2023 16:17:31 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1694528251; bh=2IzJBfxhXTyyktjTKEUFu9dCgoDXet6fBiYd83JsBF0=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=CrDMi59v4owejU/1r5qF4nDItTXlBXnXFLdusrGYPQv2ppOUvzXu8prGMorqyNbDG
 MbQ1DdGdUgekvGAK0ANXbkv8z/3amay/M3wIkGAC/phjKMBXScBm/G9Ckzqiu6iwsK
 xPbPYYgQ/K3+P7pTCUPOaUr2v7v59A+UdlWA1lx3nd5vyljtmonEu0fAI6Z1R/YqDu
 dqV/j5QIAc4TE9jUp8GatVk0Cy1jc4D1qCJ2XZ0MJdeLDladox429EE67EO5172xmV
 mL/QGn1D0oblD94xyCSU2PnHykXZq/Da5qEuHlm0qT5gwCnEHwYSSkSjeTNKQbX78S
 qO2BHspxi+g8w==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RlQdk6mbFz9rxP
 for <grub-devel@gnu.org>; Tue, 12 Sep 2023 16:17:30 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <20230911124430.330bc57b.olaf@aepfle.de>
 <e54cbd26-3c11-59ba-1989-769d30990855@posteo.de>
 <880e02a9-f956-9ece-7696-f6d0bd7e93d5@gmail.com>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <eb95310c-395c-7a49-00ab-1319d3ed3b72@posteo.de>
Date: Tue, 12 Sep 2023 14:17:27 +0000
MIME-Version: 1.0
In-Reply-To: <880e02a9-f956-9ece-7696-f6d0bd7e93d5@gmail.com>
Received-SPF: pass client-ip=185.67.36.65; envelope-from=darkpenguin@posteo.de;
 helo=mout01.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTIvMDkvMjMgMTY6MTAsIE5pY2hvbGFzIFZpbnNvbiB3cm90ZToKPiBPbiA5LzExLzIzIDA3
OjE1LCBkYXJrcGVuZ3VpbiB3cm90ZToKPj4gSG1tbSwgdGhpcyBpcyBhY3R1YWxseSBhIGdvb2Qg
aWRlYS4gR3J1YiBkb2VzIGRldGVybWluZSB0aGUgYm9vdCBkZXZpY2UKPj4gYnkgYW5hbHl6aW5n
IGZzdGFiLCBkb2Vzbid0IGl0PyBXaHkgZG9lcyBpdCB0aGVuIHVzZSBlaXRoZXIgVVVJRHMgb3IK
Pj4gZGV2aWNlIHBhdGhzLCBiYXNlZCBvbiBhIGNvbmZpZ3VyYXRpb24gaW4gYSBzZXBhcmF0ZSBm
aWxlLCBpbnN0ZWFkIG9mCj4+IHNpbXBseSByZXVzaW5nIGV4YWN0bHkgd2hhdCBpdCBoYXMgZm91
bmQgc3BlY2lmaWVkIGluIGZzdGFiPyBUaGF0IHdvdWxkCj4+IGhhdmUgYmVlbiB1bmRlcnN0YW5k
YWJsZSBpbiB0aGUgcGFzdCwgd2hlbiBtYXliZSBHcnViIGRpZCBub3Qgc3VwcG9ydAo+PiBVVUlE
cyBvciBsYWJlbHMsIHNvIHRoZSBhbGdvcml0aG0gd291bGQgaGF2ZSBiZWVuICJmaW5kIHRoZSBz
cGVjaWZpZWQKPj4gZGV2aWNlLCB0aGVuIGZpbmQgaXRzIHBhdGggYW5kIHVzZSB0aGF0Ii4gQnV0
IG5vdyB3ZSBjYW4gc2ltcGx5IHJldXNlCj4+IGV4YWN0bHkgd2hhdCdzIHNwZWNpZmllZCBpbiBm
c3RhYiwgY2FuJ3Qgd2U/IChUaG91Z2ggSSdtIGFmcmFpZCBmaWd1cmluZwo+PiBvdXQgdGhhdCBw
cm9jZXNzIGlzIGJleW9uZCBteSBza2lsbCBvciBjYXBhY2l0eSBhdCB0aGUgbW9tZW50LikKPj4K
PiBZb3UgY2FuIHdyaXRlIGFuIGVudHJ5IGludG8gL2V0Yy9mc3RhYiB0aGF0IGlkZW50aWZpZXMg
dGhlIHRoZSByb290ZnMgYnkgCj4gbGFiZWwsIHV1aWQsIG9yIHNvbWV0aGluZyBlbHNlIHRoYXQn
cyBzdXBwb3J0ZWQgYnkgYG1vdW50YCwgdGhlIGluaXQgCj4gc3lzdGVtIHdpbGwgY29ycmVjdGx5
IHJlbW91bnQgdGhlIHJvb3RmcyB1c2luZyB0aGF0IGVudHJ5LCBidXQgaWYgeW91IAo+IHRvbGQg
dGhlIGtlcm5lbCB0byBkbyBpdCwgaXQnZCBwYW5pYyB3aXRoIGFuIGVycm9yIChtb3N0IGxpa2Vs
eSAidW5rbm93biAKPiBibG9jay1kZXZpY2UiKSBiZWNhdXNlIHRoZSBrZXJuZWwgaXMgbGltaXRl
ZCB0byBzdXBwb3J0aW5nIGEgdmVyeSBzbWFsbCAKPiBzdWJzZXQgb2YgbWV0aG9kcy5UaGUgc2Ft
ZSBhcmd1bWVudCBob2xkIHdpdGggaW5pdHJhbWZzIGltYWdlcyB0b287IAo+IGhvd2V2ZXIsIHRo
ZSBkZS1mYWN0byBzdGFuZGFyZCBpcyB0aGF0IGluaXRyYW1mcyBpbWFnZXMgc3VwcG9ydCAKPiBy
b290PVVVSUQ9Li4uIHdoZXJlIHRoZSBVVUlEIGlzIHRoZSBmcyBVVUlELiBUaGVyZWZvcmUsIGl0
J3MgYXNzdW1lZCAKPiB0aGF0IHdpdGggYW4gaW5pdHJhbWZzLCB5b3UgY2FuIG1vdW50IHdpdGgg
ZGV2aWNlIG5hbWUsIHBhcnRpdGlvbiB1dWlkLCAKPiBvciBmcy11dWlkLiBXaXRob3V0IGFuIGlu
aXRyYW1mcywgYm9vdGluZyBjYW4gb25seSBiZSBkb25lIHVzaW5nIGRldmljZSAKPiBuYW1lIGFu
ZCBwYXJ0aXRpb24gdXVpZC4KPiAKPiBQdXQgc2ltcGx5LCB0aGUgcm9vdGZzIGVudHJ5IGluIC9l
dGMvZnN0YWIgKGFzc3VtaW5nIGl0IGhhcyBvbmUpIGNhbm5vdCAKPiBiZSB1c2VkIHRvIGRldGVy
bWluZSBob3cgdG8gbW91bnQgdGhlIGRldmljZSBhdCBib290IHRpbWUgYmVjYXVzZSB0aGUgCj4g
ZW50cnkgbWlnaHQgdXNlIGEgbWV0aG9kIHRoYXQgbmVpdGhlciB0aGUga2VybmVsIG5vciB0aGUg
aW5pdHJhbWZzIHN1cHBvcnRzLgoKU28gdGhlbi4uLiBHZXQgd2hhdGV2ZXIgaXMgc3BlY2lmaWVk
IGluIGZzdGFiLCB0aGVuIHRyeSB0byB1c2UgdGhhdAphcy1pcywgb3IgZmFsbCBiYWNrIHRvIGVp
dGhlciBVVUlEIG9mIGRldmljZSBuYW1lIGFzIHBlcgpHUlVCX0VOQUJMRV9MSU5VWF9VVUlEID8K
ClRoZXJlIGFyZSBub3cgbGFiZWxzLCB3aGljaCBzZWVtIHRvIGJlIHN1cHBvcnRlZCBieSBhbnkg
b2YgdGhvc2UgKG9yCm5vdD8pOyB3aGF0IGVsc2UgY291bGQgdGhlcmUgYmUgaW4gZnN0YWIgdGhh
dCdzIG5vdCBzdXBwb3J0ZWQgYnkKZ3J1Yi9rZXJuZWw/CgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
