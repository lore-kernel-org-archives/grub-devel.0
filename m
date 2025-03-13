Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D3BEEC282EC
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 14:28:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsjXb-0005b8-1v; Thu, 13 Mar 2025 10:28:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsjXP-0005Xz-KT
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:27:57 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsjXN-00011O-BV
 for grub-devel@gnu.org; Thu, 13 Mar 2025 10:27:54 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57558 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2259034AblCMO1u (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 15:27:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 15:27:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Subject: Re: [PATCH v3 10/10] docs: Update NV index mode of TPM2 key protector
Message-ID: <20250313142747.azh4xmmnyvyzqnmu@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-11-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250113030713.2119-11-glin@suse.com>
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

T24gTW9uLCBKYW4gMTMsIDIwMjUgYXQgMTE6MDc6MTNBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gVGhpcyBjb21taXQgdXBkYXRlcyB0aGUgTlYgaW5kZXggbW9kZSBz
ZWN0aW9uIGFuZCB0aGUgZ3J1Yi1wcm90ZWN0Cj4gc2VjdGlvbiB0byByZWZsZWN0IHRoZSByZWNl
bnQgY2hhbmdlcyBpbiBUUE0yIGtleSBwcm90ZWN0b3IgYW5kCj4gZ3J1Yi1wcm90ZWN0Lgo+Cj4g
U2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1
Yi50ZXhpIHwgMTg5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKyst
LS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDE2NyBpbnNlcnRpb25zKCspLCAyMiBkZWxldGlvbnMo
LSkKPgo+IGRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5k
ZXggYWJhNDNlMzVlLi44YThhMjNlNDQgMTAwNjQ0Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiAr
KysgYi9kb2NzL2dydWIudGV4aQo+IEBAIC05MDQ0LDQ2ICs5MDQ0LDEyMSBAQCBXaGVuL0FmdGVy
IHRoZSBzaGltIG9yIEdSVUIgYXJlIHVwZGF0ZWQsIGl0IG9ubHkgcmVxdWlyZXMgdG8gcnVuIHRo
ZSBsYXN0Cj4gIEBzdWJzZWN0aW9uIE5WIGluZGV4IG1vZGUKPgo+ICBJbnN0ZWFkIG9mIHN0b3Jp
bmcgdGhlIHNlYWxlZCBrZXkgaW4gYSBmaWxlLCBOViBpbmRleCBtb2RlIHVzZXMgdGhlIFRQTQo+
IC1ub24tdm9sYXRpbGUgbWVtb3J5IHRvIHN0b3JlIHRoZSBzZWFsZWQga2V5Lgo+ICtub24tdm9s
YXRpbGUgbWVtb3J5IHRvIHN0b3JlIHRoZSBzZWFsZWQga2V5IGFuZCBjb3VsZCBiZSB1c2VmdWwg
d2hlbiBhY2Nlc3NpbmcKPiArdGhlIGZpbGUgaXMgbm90IHBvc3NpYmxlLgo+Cj4gLVRoZSBmb2xs
b3dpbmcgc2FtcGxlIGNvbW1hbmRzIHVzZSB0cG0yLXRvb2xzIChAdXJse2h0dHBzOi8vZ2l0aHVi
LmNvbS90cG0yLXNvZnR3YXJlL3RwbTItdG9vbHN9KQo+IC1jb21tYW5kcyB0byBzZWFsIEBmaWxl
e2x1a3Mua2V5fSBpbnRvIHRoZSBzcGVjaWZpYyBOViBpbmRleDogQGtiZHsweDgxMDAwMDAwfS4K
PiArSG93ZXZlciwgdGhlIExpbnV4IHJvb3QgdXNlciBtdXN0IGJlIGNhcmVmdWwgd2hvIHNoZS9o
ZSBnaXZlcyBhY2Nlc3MgdG8gdGhlCj4gK1RQTSAodHNzIGdyb3VwKSBzaW5jZSB0aG9zZSB1c2Vy
cyB3aWxsIGFsc28gYmUgYWJsZSB0byBtb2RpZnkgdGhlIE5WIGluZGV4Cj4gK3RoYXQncyBob2xk
aW5nIHRoZSBrZXkuCj4KPiAtRmlyc3QsIHdlIG5lZWQgdG8gY3JlYXRlIHRoZSBvYmplY3QgZmls
ZSBmb3IgdGhlIHByaW1hcnkga2V5LCBpLmUuIHN0b3JhZ2UKPiAtcm9vdCBrZXkgKFNSSykgd2l0
aCB0aGUgZGVmYXVsdCBrZXkgc2V0dGluZ3MgaW4gR1JVQjogU0hBMjU2IGhhc2ggYWxnb3JpdGht
Cj4gLWFuZCBFQ0Mga2V5IGFsZ29yaXRobS4KPiArVGhlcmUgYXJlIHR3byB0eXBlcyBvZiBUUE0g
aGFuZGxlcyBzdXBwb3J0ZWQgYnkgTlYgaW5kZXggbW9kZTogcGVyc2lzdGVudAo+ICtoYW5kbGUg
YW5kIE5WIGluZGV4IGhhbmRsZS4KPiArCj4gK0BzdWJzdWJzZWN0aW9uIFBlcnNpc3RlbnQgaGFu
ZGxlCj4gKwo+ICtUaGUgcmFuZ2Ugb2YgcGVyc2lzdGVudCBoYW5kbGVzIGlzIGZyb20gQGtiZHsw
eDgxMDAwMDAwfSB0byBAa2JkezB4ODFGRkZGRkZ9Lgo+ICtUaGUgcGVyc2lzdGVudCBoYW5kbGUg
aXMgZGVzaWduZWQgdG8gbWFrZSBUUE0gb2JqZWN0cyBwZXJzaXN0ZW50IHRocm91Z2gKPiArcG93
ZXIgY3ljbGVzLCBhbmQgb25seSBUUE0gb2JqZWN0cywgc3VjaCBhcyBSU0Egb3IgRUMga2V5cywg
YXJlIGFjY2VwdGVkLgo+ICtUaHVzLCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCBpcyBub3Qgc3Vw
cG9ydGVkIGJ5IHBlcnNpc3RlbnQgaGFuZGxlcy4gVGhlCj4gK2ZvbGxvd2luZyBzaG93cyB0aGUg
QGNvbW1hbmR7Z3J1Yi1wcm90ZWN0fSBjb21tYW5kIHRvIHNlYWwgdGhlIGRpc2sga2V5Cj4gK0Bm
aWxle2x1a3Mua2V5fSBpbnRvIHRoZSBwZXJzaXN0ZW50IGhhbmRsZSBAa2JkezB4ODEwMDAwMDB9
IHdpdGggdGhlIFBDUnMKPiArQGtiZHswLDIsNCw3fS4KCkFnYWluLCB0aGlzIHBhcmFncmFwaCBz
ZWVtcyB0byBjb250YWluIGNvbnRyYWRpY3Rpbmcgc2VudGVuY2VzLiBJIHRoaW5rCnRoZSBtaXNz
aW5nIHBhcnQgaXMgZXhwbGFuYXRpb24gd2hhdCBraW5kIG9mIGZvcm1hdCBpcyB1c2VkIHRvIHN0
b3JlCmx1a3Mua2V5IGlmIHRoZSAiVFBNIDIuMCBLZXkgRmlsZSBmb3JtYXQgaXMgbm90IHN1cHBv
cnRlZCIuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
