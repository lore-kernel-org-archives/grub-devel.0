Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6ABF6C001DE
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 03:15:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVO2K-0001lr-3e; Sun, 13 Aug 2023 23:14:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <benh@kernel.crashing.org>)
 id 1qVO2I-0001lX-Po
 for grub-devel@gnu.org; Sun, 13 Aug 2023 23:14:30 -0400
Received: from gate.crashing.org ([63.228.1.57])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <benh@kernel.crashing.org>) id 1qVO2H-0004cM-6h
 for grub-devel@gnu.org; Sun, 13 Aug 2023 23:14:30 -0400
Received: from [IPv6:::1] (localhost.localdomain [127.0.0.1])
 by gate.crashing.org (8.14.1/8.14.1) with ESMTP id 37E3CKiG000579;
 Sun, 13 Aug 2023 22:12:21 -0500
Message-ID: <49fc96966f5e47ca9ac50feb1d0c77d973e5c661.camel@kernel.crashing.org>
Subject: Re: [PATCH] term/serial: Continue processing SPCR table even if
 revision is < 2
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Date: Mon, 14 Aug 2023 13:12:19 +1000
In-Reply-To: <20230811155349.bxykruj3wbd5qice@tomti.i.net-space.pl>
References: <20230726210236.1393757-1-development@efficientek.com>
 <88f2bd83ab134e95850e66c20062e9a3fc9b8d64.camel@kernel.crashing.org>
 <20230811155349.bxykruj3wbd5qice@tomti.i.net-space.pl>
User-Agent: Evolution 3.44.4-0ubuntu2 
MIME-Version: 1.0
Received-SPF: pass client-ip=63.228.1.57;
 envelope-from=benh@kernel.crashing.org; helo=gate.crashing.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

T24gRnJpLCAyMDIzLTA4LTExIGF0IDE3OjUzICswMjAwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4g
T24gVGh1LCBKdWwgMjcsIDIwMjMgYXQgMTE6NTU6MzBBTSArMTAwMCwgQmVuamFtaW4gSGVycmVu
c2NobWlkdCB3cm90ZToKPiA+IE9uIFdlZCwgMjAyMy0wNy0yNiBhdCAxNjowMiAtMDUwMCwgR2xl
bm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiA+IEFjY29yZGluZyB0byBjb21taXQgMDIzMWQwMDA4MiAo
IkFDUEk6IFNQQ1I6IE1ha2UgU1BDUiBhdmFpbGFibGUgdG8KPiA+ID4geDg2IikKPiA+ID4gdG8g
dGhlIExpbnV4IGtlcm5lbCwgIk9uIHg4NiwgbWFueSBzeXN0ZW1zIGhhdmUgYSB2YWxpZCBTUENS
IHRhYmxlCj4gPiA+IGJ1dCB0aGUKPiA+ID4gdGFibGUgdmVyc2lvbiBpcyBub3QgMiBzbyB0aGUg
dGFibGUgdmVyc2lvbiBjaGVjayBtdXN0IGJlIGEgd2FybmluZy4iCj4gPiA+IAo+ID4gPiBTaWdu
ZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+
ID4gCj4gPiBSZXZpZXdkLWJ5OiBCZW5qYW1pbiBIZXJyZW5zY2htaWR0IDxiZW5oQGtlcm5lbC5j
cmFzaGluZy5vcmc+Cj4gCj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Cj4gCj4gPiBOb3RlOiBXZSBzaG91bGQgYWxzbyBzdGFydCB1c2luZyB0aGUg
bmV3IFVBUlQgY2xvY2sgZmllbGQgd2hlbgo+ID4gYXZhaWxhYmxlIChyZXYgMyBvciBsYXRlcikg
YW5kIHByZWNpc2UgYmF1ZCByYXRlIChyZXYgNCkKPiAKPiBJIHRoaW5rIHRoZXNlIHNob3VsZCBu
b3QgYmUgYmlnIGNoYW5nZXMuIElmIHlvdSBjb3VsZCBtYWtlIHBhdGNoZXMgc29vbgo+IHRoZW4g
SSB3b3VsZCBiZSB3aWxsaW5nIGluY2x1ZGUgdGhlbSBpbiB0aGUgdXBjb21pbmcgR1JVQiByZWxl
YXNlLgoKSSB3b3VsZCBiZSBidXQgSSBsYWNrIGEgZmlybXdhcmUgcHJvdmlkaW5nIHRoYXQgaW5m
b3JtYXRpb24gdG8gdGVzdCB3aXRoLi4uCgpBbnlib2R5IGhhcyB0aGF0ID8KCkNoZWVycywKQmVu
LgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
