Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 11854C83F2C
	for <grub-devel@archiver.kernel.org>; Sat,  2 Sep 2023 18:30:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qcVNX-0004Lq-5J; Sat, 02 Sep 2023 14:29:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVNU-0004Lc-1e
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:29:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVNS-0003cd-2l
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:29:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49986 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200376AbjIBS3m (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 2 Sep 2023 20:29:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 2 Sep 2023 20:29:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] misc: Set grub_errno on all failures in grub_xvasprintf()
Message-ID: <20230902182940.bgzne4pdrquu4zoe@tomti.i.net-space.pl>
References: <20230902021624.3518323-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230902021624.3518323-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gRnJpLCBTZXAgMDEsIDIwMjMgYXQgMDk6MTY6MjRQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gV2hlbiBmYWlsaW5nIHRvIGFsbG9jYXRlIHRoZSBwcmVhbGxvY2F0ZSBidWZmZXIs
IGdydWJfeHZhc3ByaW50ZigpCj4gcmV0dXJucyBOVUxMLCBidXQgZG9lcyBub3Qgc2V0IGdydWJf
ZXJybm8uIFJldHVybmluZyBOVUxMIGlzIHN1ZmZpY2llbnQKPiBmb3IgYSBjYWxsZXIgdG8gZGV0
ZXJtaW5lIHRoZXJlIHdhcyBhbiBlcnJvci4gSG93ZXZlciwgc29tZSB1c2FnZXMgb2YKPiBncnVi
X3h2YXNwcmludGYoKSBjaGVjayBmb3IgYSBOVUxMIHJldHVybiB2YWx1ZSBhbmQgdGhlbiByZXR1
cm4KPiBncnViX2Vycm5vLCB3aGljaCBjb3VsZCByZXR1cm4gc29tZSBwcmV2aW91c2x5IHNldCBl
cnJvciBjb2RlIG9yCj4gcG90ZW50aWFsbHkgZXZlbiBhIHN1Y2Nlc3MgY29kZS4KPgo+IFNpZ25l
ZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+CgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCj4gLS0t
Cj4gIGdydWItY29yZS9rZXJuL21pc2MuYyB8IDEgKwo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNl
cnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNv
cmUva2Vybi9taXNjLmMKPiBpbmRleCBiNTcyNDlhY2I4MWIuLmFmYjQxYmQ2M2E2YSAxMDA2NDQK
PiAtLS0gYS9ncnViLWNvcmUva2Vybi9taXNjLmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9taXNj
LmMKPiBAQCAtMTIzMiw2ICsxMjMyLDcgQEAgZ3J1Yl94dmFzcHJpbnRmIChjb25zdCBjaGFyICpm
bXQsIHZhX2xpc3QgYXApCj4gICAgICAgIGlmICghcmV0KQo+ICAJewo+ICAJICBmcmVlX3ByaW50
Zl9hcmdzICgmYXJncyk7Cj4gKwkgIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlks
ICJncnViX3h2YXNwcmludGYgZmFpbGVkIHRvIGFsbG9jYXRlIG1lbW9yeSBvZiBzaXplICUiIFBS
SXVHUlVCX1NJWkUsIGFzKTsKCk5pdCwgcy9ncnViX3h2YXNwcmludGYvZ3J1Yl94dmFzcHJpbnRm
KCkvLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
