Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B26EC27C7B
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:14:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQbd-0006vU-Kh; Wed, 12 Jun 2024 12:13:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQbc-0006vL-FX
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:13:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQbb-00033l-1s
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:13:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48558 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2231672AbkFLQNq (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:13:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:13:45 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: Udo Steinberg <udo@hypervisor.org>, grub-devel@gnu.org,
 Benjamin Herrenschmidt <benh@amazon.com>
Subject: Re: [PATCH] term/ns8250-spcr: Add one more 16550 debug type.
Message-ID: <20240612161345.twcpccxfzpgz3dgk@tomti.i.net-space.pl>
References: <20240607235714.6c24b573@x220.hypervisor.org>
 <20240608124221.0aa04441@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240608124221.0aa04441@crass-HP-ZBook-15-G2>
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

T24gU2F0LCBKdW4gMDgsIDIwMjQgYXQgMTI6NDI6MjFQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gT24gRnJpLCA3IEp1biAyMDI0IDIzOjU3OjE0ICswMjAwCj4gVWRvIFN0ZWluYmVy
ZyA8dWRvQGh5cGVydmlzb3Iub3JnPiB3cm90ZToKPgo+ID4gSGkgYWxsLAo+ID4KPiA+IGJlbG93
IGlzIGEgcGF0Y2ggZm9yIHBpY2tpbmcgdXAgdGhlIGNvcnJlY3QgVUFSVCBhZGRyZXNzIGZyb20g
dGhlIEFDUEkgU1BDUgo+ID4gdGFibGUgb24gbW9kZXJuIEFXUyBiYXJlLW1ldGFsIGluc3RhbmNl
cy4KPiA+Cj4gPiBDQzogQmVuamFtaW4gYW5kIEdsZW5uIGZvciByZXZpZXcuCj4gPgo+ID4gQ2hl
ZXJzLAo+ID4gVWRvCj4KPiBMR1RNIGZvciB0aGUgY2hhbmdlcyBpdHNlbGYuIEkgZG9uJ3QgdGhp
bmsgeW91IHVzZWQgZ2l0IHRvIHNlbmQgdGhlCgpZZWFoLCBpdCB3b3VsZCBiZSBwZXJmZWN0IGlm
IHlvdSB1c2UgZ2l0IHRvIHNlbmQgcGF0Y2hlcy4KCj4gcGF0Y2gsIGJ1dCB0aGlzIGlzIHNtYWxs
IGVub3VnaCB0aGF0IHBlcmhhcHMgRGFuaWVsIHdvbid0IGhhdmUgYW4gaXNzdWUKPiBhcHBseWlu
ZyBpdC4KPgo+IFJldmlld2VkLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNp
ZW50ZWsuY29tPgoKVGhvdWdoIHRoaXMgdGltZSBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
