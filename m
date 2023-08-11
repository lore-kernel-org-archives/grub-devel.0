Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EF33C001B0
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 15:54:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUUSb-0002yP-1K; Fri, 11 Aug 2023 11:53:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUSZ-0002yH-Kd
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:53:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qUUSX-0006WW-Vn
 for grub-devel@gnu.org; Fri, 11 Aug 2023 11:53:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44328 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183245AbjHKPxu (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Aug 2023 17:53:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Aug 2023 17:53:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Subject: Re: [PATCH] term/serial: Continue processing SPCR table even if
 revision is < 2
Message-ID: <20230811155349.bxykruj3wbd5qice@tomti.i.net-space.pl>
References: <20230726210236.1393757-1-development@efficientek.com>
 <88f2bd83ab134e95850e66c20062e9a3fc9b8d64.camel@kernel.crashing.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <88f2bd83ab134e95850e66c20062e9a3fc9b8d64.camel@kernel.crashing.org>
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

T24gVGh1LCBKdWwgMjcsIDIwMjMgYXQgMTE6NTU6MzBBTSArMTAwMCwgQmVuamFtaW4gSGVycmVu
c2NobWlkdCB3cm90ZToKPiBPbiBXZWQsIDIwMjMtMDctMjYgYXQgMTY6MDIgLTA1MDAsIEdsZW5u
IFdhc2hidXJuIHdyb3RlOgo+ID4gQWNjb3JkaW5nIHRvIGNvbW1pdCAwMjMxZDAwMDgyICgiQUNQ
STogU1BDUjogTWFrZSBTUENSIGF2YWlsYWJsZSB0bwo+ID4geDg2IikKPiA+IHRvIHRoZSBMaW51
eCBrZXJuZWwsICJPbiB4ODYsIG1hbnkgc3lzdGVtcyBoYXZlIGEgdmFsaWQgU1BDUiB0YWJsZQo+
ID4gYnV0IHRoZQo+ID4gdGFibGUgdmVyc2lvbiBpcyBub3QgMiBzbyB0aGUgdGFibGUgdmVyc2lv
biBjaGVjayBtdXN0IGJlIGEgd2FybmluZy4iCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogR2xlbm4g
V2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KPgo+IFJldmlld2QtYnk6IEJl
bmphbWluIEhlcnJlbnNjaG1pZHQgPGJlbmhAa2VybmVsLmNyYXNoaW5nLm9yZz4KClJldmlld2Vk
LWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKPiBOb3RlOiBXZSBz
aG91bGQgYWxzbyBzdGFydCB1c2luZyB0aGUgbmV3IFVBUlQgY2xvY2sgZmllbGQgd2hlbgo+IGF2
YWlsYWJsZSAocmV2IDMgb3IgbGF0ZXIpIGFuZCBwcmVjaXNlIGJhdWQgcmF0ZSAocmV2IDQpCgpJ
IHRoaW5rIHRoZXNlIHNob3VsZCBub3QgYmUgYmlnIGNoYW5nZXMuIElmIHlvdSBjb3VsZCBtYWtl
IHBhdGNoZXMgc29vbgp0aGVuIEkgd291bGQgYmUgd2lsbGluZyBpbmNsdWRlIHRoZW0gaW4gdGhl
IHVwY29taW5nIEdSVUIgcmVsZWFzZS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
