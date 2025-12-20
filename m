Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83113D78797
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 14:02:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWxXO-0002fe-6K; Sat, 20 Dec 2025 09:02:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxWz-0002b5-2t
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:02:05 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vWxWx-0005MF-Ln
 for grub-devel@gnu.org; Sat, 20 Dec 2025 09:02:00 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47792 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998000AblLTOB5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Dec 2025 15:01:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Dec 2025 15:01:56 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: luca.boccassi@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] commands/bli: set UINT32_MAX in LoaderTpm2ActivePcrBanks
 if TPM2 present but no banks protocol
Message-ID: <20251220140156.tnfc63ff3iklyktl@tomti.i.net-space.pl>
References: <20251210235132.399338-1-luca.boccassi@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251210235132.399338-1-luca.boccassi@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gV2VkLCBEZWMgMTAsIDIwMjUgYXQgMTE6NDc6NTNQTSArMDAwMCwgbHVjYS5ib2NjYXNzaUBn
bWFpbC5jb20gd3JvdGU6Cj4gRnJvbTogTHVjYSBCb2NjYXNzaSA8bHVjYS5ib2NjYXNzaUBnbWFp
bC5jb20+Cj4KPiBUaGUgaW1wbGVtZW50YXRpb24gaW4gc2QtYm9vdCB3YXMgY2hhbmdlZCB0byBy
ZXR1cm4gVUlOVDMyX01BWCB3aGVuCj4gdGhlIEVGSSBlbnZpcm9ubWVudCBkZXRlY3RzIGEgd29y
a2luZyBUUE0yLCBidXQgd2l0aCBhbiBvbGRlciBmaXJtd2FyZQo+IHRoYXQgZG9lc24ndCBpbXBs
ZW1lbnQgdGhlIHByb3RvY29sIHRvIGdldCB0aGUgbGlzdCBvZiBhY3RpdmUgYmFua3MuCj4gVGhp
cyBhbGxvd3MgZGlzdGluZ3Vpc2hpbmcgd2l0aCB0aGUgY2FzZSB3aGVyZSB0aGVyZSBpcyBubyB3
b3JraW5nIFRQTTIsCj4gaW4gd2hpY2ggY2FzZSB1c2Vyc3BhY2UganVzdCBnaXZlcyB1cCwgYW5k
IGluc3RlYWQgbGV0cyB1c2Vyc3BhY2UgdHJ5IHRvCj4gZmlndXJlIGl0IG91dCBsYXRlci4KPgo+
IEZpeGVzOiBmMzI2YzVjNDcgKGNvbW1hbmRzL2JsaTogU2V0IExvYWRlclRwbTJBY3RpdmVQY3JC
YW5rcyBydW50aW1lIHZhcmlhYmxlKQo+Cj4gU2lnbmVkLW9mZi1ieTogTHVjYSBCb2NjYXNzaSA8
bHVjYS5ib2NjYXNzaUBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5p
ZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
