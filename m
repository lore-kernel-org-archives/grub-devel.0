Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 522DFEE7FF4
	for <grub-devel@archiver.kernel.org>; Mon, 11 Sep 2023 11:16:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfetP-0007GC-Sd; Mon, 11 Sep 2023 07:15:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfetM-0007Fc-56
 for grub-devel@gnu.org; Mon, 11 Sep 2023 07:15:44 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfetI-0005DF-Oh
 for grub-devel@gnu.org; Mon, 11 Sep 2023 07:15:43 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id DEE89240029
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 13:15:35 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1694430935; bh=NmzMBcSNiM7DjJeSYCiUmzCPdUDsJsvNcTDI2rj6Fb0=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=qfbGZnI4/8p9j5yqpeIKZhpsYvVkwqOSdjaITdFH2tQb0kziaxcywIehJ7APKjDKY
 E1APPJvEJE6J2IUvYBO2vNbCkuOypfTrU8BXELsKz+tdxQ8T3UVn5i69KCktHmnF6j
 B1Nt0SwiqtVdBcnjAYD64iJBoj/6MjMXOWi7oYifZeFSTuoudhncUKZiUKKLXM3UnR
 mNKzvClpXK8oAXIO25ETDv92AW4MOAgo7pl55aN3K0L/a4gwrfEnodMdT8dNSBV5QH
 HiPxRW0JMDkZu0CyVSTG8tpxe8Wb7AKTHtEO69Tgqd1apvMUsowQLY3LABPSx6ggzJ
 /n+lq8B40Orgg==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RkkfH3fkdz6twR
 for <grub-devel@gnu.org>; Mon, 11 Sep 2023 13:15:35 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <20230911124430.330bc57b.olaf@aepfle.de>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <e54cbd26-3c11-59ba-1989-769d30990855@posteo.de>
Date: Mon, 11 Sep 2023 11:15:32 +0000
MIME-Version: 1.0
In-Reply-To: <20230911124430.330bc57b.olaf@aepfle.de>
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

SG1tbSwgdGhpcyBpcyBhY3R1YWxseSBhIGdvb2QgaWRlYS4gR3J1YiBkb2VzIGRldGVybWluZSB0
aGUgYm9vdCBkZXZpY2UKYnkgYW5hbHl6aW5nIGZzdGFiLCBkb2Vzbid0IGl0PyBXaHkgZG9lcyBp
dCB0aGVuIHVzZSBlaXRoZXIgVVVJRHMgb3IKZGV2aWNlIHBhdGhzLCBiYXNlZCBvbiBhIGNvbmZp
Z3VyYXRpb24gaW4gYSBzZXBhcmF0ZSBmaWxlLCBpbnN0ZWFkIG9mCnNpbXBseSByZXVzaW5nIGV4
YWN0bHkgd2hhdCBpdCBoYXMgZm91bmQgc3BlY2lmaWVkIGluIGZzdGFiPyBUaGF0IHdvdWxkCmhh
dmUgYmVlbiB1bmRlcnN0YW5kYWJsZSBpbiB0aGUgcGFzdCwgd2hlbiBtYXliZSBHcnViIGRpZCBu
b3Qgc3VwcG9ydApVVUlEcyBvciBsYWJlbHMsIHNvIHRoZSBhbGdvcml0aG0gd291bGQgaGF2ZSBi
ZWVuICJmaW5kIHRoZSBzcGVjaWZpZWQKZGV2aWNlLCB0aGVuIGZpbmQgaXRzIHBhdGggYW5kIHVz
ZSB0aGF0Ii4gQnV0IG5vdyB3ZSBjYW4gc2ltcGx5IHJldXNlCmV4YWN0bHkgd2hhdCdzIHNwZWNp
ZmllZCBpbiBmc3RhYiwgY2FuJ3Qgd2U/IChUaG91Z2ggSSdtIGFmcmFpZCBmaWd1cmluZwpvdXQg
dGhhdCBwcm9jZXNzIGlzIGJleW9uZCBteSBza2lsbCBvciBjYXBhY2l0eSBhdCB0aGUgbW9tZW50
LikKCgpPbiAxMS8wOS8yMyAxNDo0NCwgT2xhZiBIZXJpbmcgd3JvdGU6Cj4gU3VuLCAxMCBTZXAg
MjAyMyAwOTozMDoyNCArMDAwMCBkYXJrcGVuZ3VpbiA8ZGFya3Blbmd1aW5AcG9zdGVvLmRlPjoK
PiAKPj4gU3BlY2lmeWluZyB0aGUgYm9vdCBkZXZpY2UgYnkgaXRzIGxhYmVsIHJhdGhlciB0aGFu
IGl0cyBVVUlEIGNhbiBiZQo+PiBwcmV0dHkgdXNlZnVsIGluIHZhcmlvdXMgc2l0dWF0aW9ucyAo
ZS5nLiBtdWx0aXBsZSB0ZXN0IFZNcykuCj4gCj4gWWVzLCB0aGlzIGlzIHZlcnkgdHJ1ZS4KPiAK
PiBJdCBpcyB1cCB0byB0aGUgbG9jYWwgYWRtaW4gdG8gZGVjaWRlIGhvdyB0aGUgdmFyaW91cyBi
bG9jayBkZXZpY2VzCj4gYXJlIHN1cHBvc2VkIHRvIGJlIG1vdW50ZWQuIFRoZSBkZXRhaWxzIGhv
dyBpdCBtdXN0IGJlIGRvbmUgaXMKPiBjb25maWd1cmVkIGJ5IHRoZSBsb2NhbCBhZG1pbiB2aWEg
dGhlIHdlbGwgZXN0YWJsaXNoIGZpbGUgL2V0Yy9mc3RhYiwKPiBhbmQgb2YgY291cnNlIG90aGVy
IGJsb2NrIGRldmljZSByZWxhdGVkIGNvbmZpZ3VyYXRpb24gZmlsZXMuCj4gCj4gQXMgeW91IGhh
dmUgbm90ZWQsIGFueSBzdWNoIGRlY2lzaW9uIGlzIG91dHJpZ2h0IGlnbm9yZWQgYnkgZ3J1YjIu
Cj4gCj4gU28gaW5zdGVhZCBvZiBhZGRpbmcgbW9yZSB0byB0aGUgZXhpc3RpbmcgYXJyb2dhbmNl
LCBwbGVhc2UgcmVtb3ZlCj4gdGhlIG9mZmVuZGluZyBjb2RlIGFuZCBpbXBsZW1lbnQgc29tZXRo
aW5nIHRoYXQgcmVzcGVjdHMgdGhlIGxvY2FsCj4gY29uZmlndXJhdGlvbiBmaWxlcy4KPiAKPiBU
aGFuayB5b3UuCj4gCj4gCj4gT2xhZgo+IAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnVi
LWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
