Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79CB4CF58E5
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 20:27:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLol7-0008Dp-CT; Wed, 19 Nov 2025 15:26:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLol5-0008DV-Ia
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:26:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vLol2-0005qg-A9
 for grub-devel@gnu.org; Wed, 19 Nov 2025 15:26:30 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38494 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2279522AblKSU00 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 19 Nov 2025 21:26:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 19 Nov 2025 21:26:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <20251119202624.xiqlncjua2uuwrni@tomti.i.net-space.pl>
References: <20251118080448.545999-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251118080448.545999-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gVHVlLCBOb3YgMTgsIDIwMjUgYXQgMDQ6MDQ6NDhQTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBUaGUgZ3J1Yl9zdHJ0b2woKSBjYWxsIGluIGJsc3VraV9p
c19kZWZhdWx0X2VudHJ5KCkgY2FuIHNldCBncnViX2Vycm5vCj4gdG8gZWl0aGVyIEdSVUJfRVJS
X0JBRF9OVU1CRVIgb3IgR1JVQl9FUlJfT1VUX09GX1JBTkdFIGlmIHRoZSBpbnB1dAo+IHN0cmlu
ZyBpcyBpbnZhbGlkIG9yIG91dCBvZiByYW5nZS4KPgo+IFRoaXMgZXJybm8gdmFsdWUgaXMgY3Vy
cmVudGx5IGxlZnQgdW5jbGVhcmVkLCB3aGljaCBjYW4gbGVhZCB0bwo+IHVuZXhwZWN0ZWQgYmVo
YXZpb3IgaW4gc3Vic2VxdWVudCBmdW5jdGlvbnMgdGhhdCByZWx5IG9uIGNoZWNraW5nCj4gY3Vy
cmVudCBzdGF0ZSBvZiBncnViX2Vycm5vLgo+Cj4gQ2xlYXIgZ3J1Yl9lcnJubyBhbmQgcmV0dXJu
IGZhbHNlIHdoZW4gZ3J1Yl9zdHJ0b2woKSByZXBvcnRzIGVycm9yLiBUaGlzCj4gZW5zdXJlcyB0
aGF0IHRoZSBlcnJvciBpcyBoYW5kbGVkIGFuZCBubyBncnViX2Vycm5vIGxlYWthZ2UuCj4KPiBT
aWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gUmV2aWV3ZWQt
Ynk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdl
ZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5
OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2Jsc3VraS5jIHwgNiArKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0
aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dy
dWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+IGluZGV4IDIxZDc2N2YwNS4uOWFiYjM5YTc0IDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwo+ICsrKyBiL2dydWItY29y
ZS9jb21tYW5kcy9ibHN1a2kuYwo+IEBAIC0xNTEwLDYgKzE1MTAsMTIgQEAgYmxzdWtpX2lzX2Rl
ZmF1bHRfZW50cnkgKGNvbnN0IGNoYXIgKmRlZl9lbnRyeSwgZ3J1Yl9ibHN1a2lfZW50cnlfdCAq
ZW50cnksIGludAo+ICAgICAgcmV0dXJuIHRydWU7Cj4KPiAgICBkZWZfaWR4ID0gZ3J1Yl9zdHJ0
b2wgKGRlZl9lbnRyeSwgJmRlZl9lbnRyeV9lbmQsIDApOwo+ICsgIGlmIChncnViX2Vycm5vICE9
IEdSVUJfRVJSX05PTkUpCgpUaGlzICJpZiIgaXMgbm90IHJlYWxseSBuZWVkLiBQbGVhc2UgZHJv
cCBpdC4gRXZlcnl0aGluZyB3aWxsIGJlIGNhdWdodApieSB0aGUgImlmIiBiZWxvdy4KCj4gKyAg
ICB7Cj4gKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ICsgICAgICByZXR1cm4g
ZmFsc2U7Cj4gKyAgICB9Cj4gKwo+ICAgIGlmICgqZGVmX2VudHJ5X2VuZCAhPSAnXDAnIHx8IGRl
Zl9pZHggPCAwIHx8IGRlZl9pZHggPiBHUlVCX0lOVF9NQVgpCj4gICAgICByZXR1cm4gZmFsc2U7
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
