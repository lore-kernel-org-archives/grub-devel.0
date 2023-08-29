Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E245C71153
	for <grub-devel@archiver.kernel.org>; Tue, 29 Aug 2023 15:17:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qb0T4-0003Gm-36; Tue, 29 Aug 2023 11:17:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qb0T1-0003GL-3Q
 for grub-devel@gnu.org; Tue, 29 Aug 2023 11:17:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qb0Sw-0001FB-OL
 for grub-devel@gnu.org; Tue, 29 Aug 2023 11:17:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43936 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195147AbjH2O7B (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 29 Aug 2023 16:59:01 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 29 Aug 2023 16:59:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Olaf Hering <olaf@aepfle.de>
Subject: Re: [PATCH] disk/cryptodisk: Fix missing change when updating to use
 grub_uuidcasecmp
Message-ID: <20230829145900.p4exafzm27pqfjnr@tomti.i.net-space.pl>
References: <20230818172722.2698000-1-development@efficientek.com>
 <ZOs822picaQIaojg@ncase>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZOs822picaQIaojg@ncase>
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

T24gU3VuLCBBdWcgMjcsIDIwMjMgYXQgMDI6MDk6MDhQTSArMDIwMCwgUGF0cmljayBTdGVpbmhh
cmR0IHdyb3RlOgo+IE9uIEZyaSwgQXVnIDE4LCAyMDIzIGF0IDEyOjI3OjIyUE0gLTA1MDAsIEds
ZW5uIFdhc2hidXJuIHdyb3RlOgo+ID4gVGhpcyB3YXMgY2F1c2luZyB0aGUgY3J5cHRvbW91bnQg
Y29tbWFuZCB0byByZXR1cm4gZmFpbHVyZSBldmVuIHRob3VnaAo+ID4gdGhlIGNyeXB0byBkZXZp
Y2Ugd2FzIHN1Y2Nlc3NmdWxseSBhZGRlZC4gT2YgY291cnNlLCB0aGlzIG1lYW50IHRoYXQgYW55
Cj4gPiBzY3JpcHQgdXNpbmcgdGhlIHJldHVybiBjb2RlIHdvdWxkIGJlaGF2ZSB1bmV4cGVjdGVk
bHkuCj4gPgo+ID4gRml4ZXM6IDNjZjJlODQ4YmMwMyAoZGlzay9jcnlwdG9kaXNrOiBBbGxvd3Mg
VVVJRHMgdG8gYmUgY29tcGFyZWQgaW4gYSBkYXNoLWluc2Vuc2l0aXZlIG1hbm5lcikKPiA+Cj4g
PiBTdWdnZXN0ZWQtYnk6IE9sYWYgSGVyaW5nIDxvbGFmQGFlcGZsZS5kZT4KPiA+IFNpZ25lZC1v
ZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Cj4KPiBU
aGlzIGNoYW5nZSBsb29rcyBnb29kIHRvIG1lLCB0aGFua3MhCj4KPiBSZXZpZXdlZC1ieTogUGF0
cmljaCBTdGVpbmhhcmR0IDxwc0Bwa3MuaW0+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxk
YW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
