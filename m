Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A6ACC4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 16:11:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0l9G-0007sA-1N; Wed, 08 Nov 2023 11:11:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0l9E-0007qk-6i
 for grub-devel@gnu.org; Wed, 08 Nov 2023 11:11:20 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r0l9C-0001jR-LD
 for grub-devel@gnu.org; Wed, 08 Nov 2023 11:11:19 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45048 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2207600AbjKHQLQ (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 Nov 2023 17:11:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 Nov 2023 17:11:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH 4/9] kern/ieee1275/init: ppc64: Check early for
 sufficiently large chunk
Message-ID: <20231108161114.ftj2t4ktbielhdod@tomti.i.net-space.pl>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-5-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231031175031.370824-5-stefanb@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgMDE6NTA6MjZQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBJZiBhIHNpbmdsZSBtZW1vcnkgYmxvY2sgaXMgcmVxdWVzdGVkIChHUlVCX01NX0FE
RF9SRUdJT05fQ09OU0VDVVRJVkUpCj4gdGhlbiBjaGVjayBlYXJseSBvbiB3aGV0aGVyIHRoZSBn
aXZlbiBibG9jayBmcm9tIHRoZSBtZW1vcnkgbWFwIGlzCj4gYmlnIGVub3VnaCB0byBzYXRpc2Z5
IHRoZSByZXF1ZXN0Lgo+Cj4gU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBs
aW51eC5pYm0uY29tPgo+IENjOiBIYXJpIEJhdGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5jb20+
Cj4gQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmlibS5jb20+Cj4gQ2M6IE1pY2hh
ZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1hbi5pZC5hdT4KPiBDYzogQ2Fyb2x5biBTY2hlcnJlciA8
Y3BzY2hlcnJAdXMuaWJtLmNvbT4KPiBDYzogTWFoZXNoIFNhbGdhb25rYXIgPG1haGVzaEBsaW51
eC5pYm0uY29tPgo+IENjOiBTb3VyYWJoIEphaW4gPHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+
Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDQgKysrKwo+ICAxIGZp
bGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tl
cm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gaW5k
ZXggZTA5ZGI0MTkyLi5hMGNlOWQ1NWUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVl
ZTEyNzUvaW5pdC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gQEAg
LTMyOCw2ICszMjgsMTAgQEAgcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnVi
X3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCj4gICAgaWYgKHR5cGUgIT0g
R1JVQl9NRU1PUllfQVZBSUxBQkxFKQo+ICAgICAgcmV0dXJuIDA7Cj4KPiArICAvKiBJZiBhIHNw
ZWNpZmljIHNpemUgd2FzIHJlcXVlc3RlZDogaXMgdGhpcyBjaHVuayBiaWcgZW5vdWdoPyAqLwo+
ICsgIGlmIChyY3ItPmZsYWdzICYgR1JVQl9NTV9BRERfUkVHSU9OX0NPTlNFQ1VUSVZFICYmIGxl
biA8IHJjci0+dG90YWwpCj4gKyAgICByZXR1cm4gMDsKCkRvIHdlIHJlYWxseSBuZWVkIHRoYXQ/
IFNhbWUgY2hlY2sgaXMgYSBmZXcgbGluZXMgYmVsb3cuIElmIHdlIG5lZWQgYm90aApjaGVja3Mg
dGhlIGNvbW1pdCBtZXNzYWdlIHNob3VsZCBleHBsYWluIHdoeS4gQW5kIEkgd291bGQgYWRkIGNv
bW1lbnRzCmJlZm9yZSBpZnMgZXhwbGFpbmluZyB3aGF0IHRoZXkgZG8gYW5kIHdoeSB0aGV5IGFy
ZSBuZWVkZWQvZGlmZmVyZW50Ly4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
