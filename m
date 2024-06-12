Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92FE8C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 16:38:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQz6-0006Wv-CJ; Wed, 12 Jun 2024 12:38:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQz4-0006WS-7U
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:38:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sHQz2-0000D9-QM
 for grub-devel@gnu.org; Wed, 12 Jun 2024 12:38:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48740 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2231409AbkFLQh7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 12 Jun 2024 18:37:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 12 Jun 2024 18:37:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Switch to requiring exfatprogs from exfat-utils
Message-ID: <20240612163758.gwdslnl4nr2aryq2@tomti.i.net-space.pl>
References: <20240609044243.177487-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240609044243.177487-1-development@efficientek.com>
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

T24gU2F0LCBKdW4gMDgsIDIwMjQgYXQgMTE6NDI6NDNQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gVGhlIGN1cnJlbnQgRGViaWFuIHN0YWJsZSwgbm93IDEyLCBoYXMgZHJvcHBlZCB0
aGUgZXhmYXQtdXRpbHMgcGFja2FnZQo+IHRoYXQgdGhlIGV4ZmF0IGZpbGVzeXN0ZW0gdGVzdCBy
ZXF1aXJlcyB0byBydW4uIFRoZXJlIGlzIGFuIGV4ZmF0cHJvZ3MKPiBwYWNrYWdlIHRoYXQgcmVw
bGFjZXMgZXhmYXQtdXRpbHMsIHRob3VnaCBpdCBpcyBub3QgYSBkcm9wLWluIHJlcGxhY2VtZW50
Cj4gYmVjYXVzZSBta2ZzLmV4ZmF0IGhhcyBkaWZmZXJpbmcgY29tbWFuZCBsaW5lIG9wdGlvbiBu
YW1lcy4gTm90ZSwgdGhhdAo+IHdlJ3JlIG5vdCB5ZXQgc3dpdGNoaW5nIHRvIHVzaW5nIHRoZSBl
eGZhdCBrZXJuZWwgbW9kdWxlIGJlY2F1c2UgdGhpcwo+IGFsbG93cyB0aGUgdGVzdGluZ3Mgb24g
a2VybmVscyB0aGF0IGRvIG5vdCBoYXZlIHRoZSBtb2R1bGUuCj4KPiBVcGRhdGUgbWtmcy5leGZh
dCB1c2FnZSB0byBhZGhlcmUgdG8gdGhlIGRpZmZlcmVudCBleGZhdHByb2dzIHVzYWdlLiBBbHNv
LAo+IHRoZSBleGZhdHByb2dzIG1rZnMuZXhmYXQsIGZvbGxvd2luZyB0aGUgZXhmYXQgc3BlY2lm
aWNhdGlvbiBtb3JlIGNsb3NlbHksCj4gb25seSBhbGxvd3MgYSBtYXhpbXVtIG9mIDIyIGJ5dGVz
IG9mIFVURi0xNiBjaGFyYWN0ZXJzIGluIHRoZSB2b2x1bWUgbGFiZWwKPiBjb21wYXJlZCB0byAz
MCBieXRlcyBmcm9tIGV4ZmF0LXV0aWxzLiBTbyB0aGUgZXhmYXQgbGFiZWwgdGVzdCBpcyB1cGRh
dGVkCj4gYWNjb3JkaW5nbHkuCj4KPiBVcGRhdGUgZG9jdW1lbnRhdGlvbiB0byBub3QgdGhhdCBl
eGZhdHByb2dzIGlzIG5vdyBuZWVkZWQgYW5kIGFsc28KCnMvdG8gbm90L3RvIG5vdGUvPwoKPiBl
eGZhdC1mdXNlLCB3aGljaCBpcyBuZWVkZWQgZG8gdGhlIGZ1c2UgbW91bnQuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKT3Ro
ZXJ3aXNlIFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
Pi4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
