Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79BD4CA0ECF
	for <grub-devel@archiver.kernel.org>; Tue, 12 Sep 2023 07:43:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qfy2o-0004tx-8B; Tue, 12 Sep 2023 03:42:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfy2m-0004sg-UX
 for grub-devel@gnu.org; Tue, 12 Sep 2023 03:42:44 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qfy2k-0003sF-9g
 for grub-devel@gnu.org; Tue, 12 Sep 2023 03:42:44 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id E0266240027
 for <grub-devel@gnu.org>; Tue, 12 Sep 2023 09:42:39 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1694504559; bh=cEuni9Dy63/cICAIa9MMnMyyjqT47DbM6Hvcfkq4MCQ=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=OAnwVW5krryFmU/uDnukt7eDsjKv71+Biy/2ocIzAMy/bze7mIaRH3zsou/cr+w6+
 /Upomn0sPQA/zUCqYrlZEmVoM3RN+GR7l6T/brHUp77jkdjt7HcaUZxtWs0Cq/BEWa
 MAImhEAmWHVS5HIA/FG2aYdDxmBhxgJcK0P/xjJV/zVpHQs8q4WY2iWgjlf4KOdBeU
 yde5cwkIucVow5tLd7dab2fIWKe1tt/zUT6FJxxwOyJOG8totLpCGuoXZ1J+3d0aVX
 WABpSUc14013QEvEs6NzF07+3jGZLpHCyyQiwJqNvXUjoe57XSiJiYUmZHh9w+N0i7
 pVCzFFVtuIGkw==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RlFt72QSKz6tvm
 for <grub-devel@gnu.org>; Tue, 12 Sep 2023 09:42:39 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <ZP4xTIANFcFcXWvP@dj3ntoo> <8b5065c5-3b54-5ca0-96ce-38710dd0e18e@posteo.de>
 <ZP_S93dhPlQUs_km@dj3ntoo>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <b00c32e6-7b0d-1f2c-0283-1e63f387ec06@posteo.de>
Date: Tue, 12 Sep 2023 07:42:35 +0000
MIME-Version: 1.0
In-Reply-To: <ZP_S93dhPlQUs_km@dj3ntoo>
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

T24gMTIvMDkvMjMgMDY6NTQsIE9za2FyaSBQaXJob25lbiB3cm90ZToKPiBPbiBNb24sIFNlcCAx
MSwgMjAyMyBhdCAwNjo0ODo1OCArMDAwMCwgZGFya3Blbmd1aW4gd3JvdGU6Cj4+Pj4gVGhlIGRl
Y2lzaW9uIHRvIHJldXNlIEdSVUJfRElTQUJMRV9MSU5VWF9VVUlEIHdhcyBiZWNhdXNlOgo+Pj4+
IDEpIFRoaXMgaXMgbW9yZSBvZiBhbiBhZGRpdGlvbiBvbiB0b3Agb2YgVVVJRCByYXRoZXIgdGhh
biAiZGlzYWJsaW5nIgo+Pj4+IGl0LCBpdCBzdGlsbCB1c2VzIFVVSUQgaW50ZXJuYWxseSwgYW5k
IGl0IGZhbGxzIGJhY2sgdG8gVVVJRAo+Pj4+IDIpIEkgY291bGQgbm90IGNvbWUgdXAgd2l0aCBh
IGJldHRlciB3YXkgdG8gZG8gaXQKPj4+Cj4+PiBJJ20gbm90IGEgZmFuIG9mIG92ZXJsb2FkaW5n
IGEgImRpc2FibGUiIHZhciB0byBtZWFuICJ0cnkgc29tZXRoaW5nCj4+PiBlbHNlIGZpcnN0Ii4g
U29tZXRoaW5nIGxpa2UgR1JVQl9ESVNBQkxFX0xJTlVYX0xBQkVMIHdpdGggdGhlCj4+PiBhcHBy
b3ByaWF0ZSBsb2dpYyB3b3VsZCBtYWtlIG1vcmUgc2Vuc2UgSU1PLgo+Pgo+PiBUaGVuIGhvdyBz
aG91bGQgd2UgZG8gaXQ/IEkgd291bGRuJ3Qgd2FudCB0aGlzIHRvIGJlIHRoZSBkZWZhdWx0Cj4+
IGJlaGF2aW91ciAtIGl0J3Mgb25seSB1c2VmdWwgaW4gc3BlY2lmaWMgY2FzZXMsIHNvIEkgdGhp
bmsKPj4gR1JVQl9ESVNBQkxFX0xJTlVYX0xBQkVMIGlzIGEgYmFkIGlkZWEuIFNvIHRoZW4gd2Ug
aGF2ZQo+PiBHUlVCX0RJU0FCTEVfTElOVVhfVVVJRCBhbmQgR1JVQl9FTkFCTEVfVFJZSU5HX0xB
QkVMX0JFRk9SRV9VVUlELCB3aGljaAo+PiByZXF1aXJlcyBub3QgZGlzYWJsaW5nIFVVSUQuIFRo
aXMgbG9va3MgbXVjaCBtb3JlIGxpa2UgYSBtZXNzLgo+Pgo+IAo+IEdSVUJfRElTQUJMRV9MSU5V
WF9MQUJFTCBjb3VsZCBiZSBkZWZhdWx0LXRydWUgaWYgaXQncyBvbmx5IHVzZWZ1bCBpbgo+IHNw
ZWNpZmljIGNhc2VzIGxpa2UgeW91IHNheS4KPiAKPj4gTXkgcmVhc29uaW5nIHdhczogcHJldmlv
dXNseSwgd2UgaGFkIHR3byBtb2RlcyAtICJ1c2UgVVVJRCIgYW5kICJkb24ndAo+PiB1c2UgVVVJ
RCIuIE5vdyB3ZSBhcmUgaW50cm9kdWNpbmcgYSB0aGlyZCBtb3JlIC0gInRyeSBsYWJlbHMsIHRo
ZW4gdXNlCj4+IFVVSUQiLiBJdCBmZWVscyBsaWtlIHRoZSBtb2RlIHNob3VsZCBiZSBjb250cm9s
bGVkIGJ5IG9uZSB2YXJpYWJsZSB0aGF0Cj4+IGFjY2VwdHMgb25lIG9mIHRocmVlIHBvc3NpYmxl
IHZhbHVlcy4gU2luY2UgcmVuYW1pbmcgdGhlIHZhcmlhYmxlIHRvCj4+IEdSVUJfTElOVVhfTU9E
RSB3b3VsZCBiZSB0b28gbXVjaCBvZiBhIGJyZWFraW5nIGNoYW5nZSwgbWF5YmUgd2Ugc2hvdWxk
Cj4+IGp1c3QgbWFrZSB0aGUgb2xkIG9uZSBhY2NlcHQgb25lIG9mIHRocmVlIHBvc3NpYmxlIHZh
bHVlcz8KPj4gLSB0cnVlIC0gZW5hYmxlIFVVSUQKPj4gLSBMQUJFTCAtIGVuYWJsZSBVVUlELCBi
dXQgdHJ5IGxhYmVscyBvbiB0b3Agb2YgVVVJRCBmaXJzdAo+PiAtIGFueXRoaW5nIGVsc2UgLSBk
b24ndCB1c2UgVVVJRAo+Pgo+PiBNYXliZSBsYXRlciB3ZSBjYW4gZmlndXJlIG91dCB0aGUgYmVz
dCB3YXkgdG8gZG8gdGhpcyBiYXNlZCBvbiBmZWVkYmFjaywKPj4gYnV0IHRvIG1pbmltaXplIGNo
YW5nZSB3aGVuIGludHJvZHVjaW5nIGEgcHJvb2Ytb2YtY29uY2VwdCBmZWF0dXJlLCB0aGlzCj4+
IHNlZW1zIG1vcmUgYXBwcm9wcmlhdGUsIGRvZXNuJ3QgaXQ/Cj4+Cj4gCj4gSXMgdGhlcmUgYSBy
ZWFzb24gdXNpbmcgbGFiZWxzIGNhbid0IGJlIGEgc2VwYXJhdGUgdGhpcmQgb3B0aW9uPwo+IENv
bXBsZXRlbHkgZGlzdGluY3QgYW5kIG5vdCB0aWVkIHRvIFVVSUQncyBhdCBhbGwuIEkgaGF2ZW4n
dCBwbGF5ZWQKPiBhcm91bmQgd2l0aCBpdCwgd2hlcmVhcyB5b3UgcHJvYmFibHkgaGF2ZS4KPiAK
PiBJZiB0aGVyZSBpc24ndCBhIG5lZWQgdG8gaGF2ZSB0aGVtIHRvZ2V0aGVyLCB0aGVuIHRoZSB0
aGlyZCBtb2RlIHdvdWxkCj4gYmUgInVzZSBsYWJlbHMiIChhbmQgcG9zc2libHkgYSBmb3VydGgg
b2YgInVzZSBsYWJlbHMgb3IgVVVJRCdzIikuCj4gCj4gLSBPc2thcmkKCkkgdGhpbmsgInRyeSBs
YWJlbHMsIHRoZW4gZmFsbCBiYWNrIHRvIG5vdGhpbmciIG1ha2VzIG5vIHNlbnNlLiBUaGUgb25s
eQpyZWFzb25hYmxlIGNvbmZpZ3VyYXRpb24gaXMgInRyeSBsYWJlbHMsIHRoZW4gZmFsbCBiYWNr
IHRvIFVVSUQiLgpCZWNhdXNlIHVubGlrZSBVVUlEcywgbGFiZWxzIGNhbiBlYXNpbHkgZmFpbCAo
dGhlcmUgY291bGQgYmUgbm8gbGFiZWwpLApzbyB0aGVyZSBzaG91bGQgYmUgYSB2ZXJ5IHNlbnNp
YmxlIGZhbGxiYWNrLgoKQnV0IGJlc2lkZSB0aGF0LCB3aHkgZG9uJ3Qgd2UganVzdCB1c2Ugd2hh
dGV2ZXIgaXMgc3BlY2lmaWVkIGluIGZzdGFiCmxpa2UgT2xhZiBzdWdnZXN0ZWQ/IERvIHdlIHJl
YWxseSBuZWVkIHRvIGZpbmQgYSBsYWJlbCBzcGVjaWZpZWQgaW4KZnN0YWIsIHRoZW4gZmluZCBp
dHMgY29ycmVzcG9uZGluZyBVVUlEIG9yIGRldmljZSBiYXNlZCBvbiBhIHNlcGFyYXRlCm9wdGlv
biBhbmQgdXNlIHRoYXQgaW5zdGVhZD8gV2VsbCwgbWF5YmUgZG9pbmcgdGhpcyBvcHRpb25hbGx5
IHdvdWxkbid0Cmh1cnQsIGJ1dCBub3QgYnkgZGVmYXVsdC4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
