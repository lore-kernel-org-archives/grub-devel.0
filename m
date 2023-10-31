Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7EB2C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 15:21:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxqXu-0000G4-Fh; Tue, 31 Oct 2023 11:20:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxqXs-0000Bk-Cb
 for grub-devel@gnu.org; Tue, 31 Oct 2023 11:20:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qxqXq-0000Dd-SU
 for grub-devel@gnu.org; Tue, 31 Oct 2023 11:20:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50616 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2195207AbjJaPUj (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 31 Oct 2023 16:20:39 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 31 Oct 2023 16:20:38 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/8] ppc64: Restrict memory allocations for kernel and
 initrd
Message-ID: <20231031152038.u253fgauvd4h2h2o@tomti.i.net-space.pl>
References: <20231027141411.822827-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231027141411.822827-1-stefanb@linux.ibm.com>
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

T24gRnJpLCBPY3QgMjcsIDIwMjMgYXQgMTA6MTQ6MDNBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBtZW1vcnkgYWxsb2Nh
dG9yIGZvciBrZXJuZWwgYW5kIGluaXRyZAo+IHRvIHVzZSB0aGUgcHBjNjQgcmVnaW9uc19jbGFp
bSBtZW1vcnkgYWxsb2NhdG9yIHRoYXQgdGFrZXMgaW50byBhY2NvdW50Cj4gbWVtb3J5IHJlZ2lv
bnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwgc3VjaCBhcyB0aGUgZ2FwIGJldHdl
ZW4KPiA2NDBNQiBhbmQgNzY4TUIgYXMgd2VsbCBhcyBtZW1vcnkgcmVnaW9ucyBiZXlvbmQgYW4g
dXBwZXIgYWRkcmVzcyBpbiBjYXNlCj4gYW4gZmFkdW1wIGlzIHByZXNlbnQuIE90aGVyd2lzZSB0
aG9zZSB0d28gY291bGQgYmUgbG9hZGVkIGludG8gdGhvc2UKPiBmb3JiaWRkZW4gbWVtb3J5IHJl
Z2lvbnMgYW5kIGVpdGhlciBjYXVzZSBhIGNyYXNoIG9yIGNvcnJ1cHRpb24gb2YgdGhlCj4gZmFk
dW1wLgo+Cj4gSSBhZGp1c3RlZCB0aGUga2VybmVsIGFuZCBpbml0cmQgbG9hZCBpbiBsb2FkZXIv
cG93ZXJwYy9pZWVlMTI3NSB0byB1c2UgdGhlCj4gbmV3IG1lbW9yeSBhbGxvY2F0b3IuIEkgYW0g
bm90IGF3YXJlIG9mIHdoaWNoIG90aGVyIHBsYXRmb3JtcyBiZXNpZGVzCj4gUG93ZXJWTSBhbmQg
UG93ZXJLVk0sIGlmIGFueSwgbWF5IGJlIHVzaW5nIHRoaXMgY29kZSBhbmQgc28gSSBkaWQgbm90
Cj4gdG91Y2ggdGhlIGZ1bmN0aW9ucyBsb2FkaW5nIDMyIGJpdCBrZXJuZWxzLCB3aGljaCB0aGUg
dGFyZ2V0ZWQgcGxhdGZvcm0gZG9lcwo+IG5vdCB0eXBpY2FsbHkgdXNlLgo+Cj4gVGhlIGxhc3Qg
cGF0Y2ggaXMgZm9yIHZpZXdpbmcgd2hlcmUgdGhlIG1lbW9yeSBhbGxvY2F0aW9ucyBhcmUgZ29p
bmcgYW5kCj4gaXMgbm90IHRvIGJlIGFwcGxpZWQsIG9mIGNvdXJzZS4KCkkgYW0gbm90IGVudGly
ZWx5IGNvbnZpbmNlZCB3ZSBuZWVkIHRoaXMgZm9yIHRoZSB1cGNvbWluZyByZWxlYXNlLiBNeQpj
b25jZXJuIGlzIHRoYXQgdGhpcyBwYXRjaCBzZXQgbWFrZXMgYSBsb3Qgb2YgY2hhbmdlcy4gT0ss
IHRoZXkgYXJlCm1vc3RseSBsaW1pdGVkIHRvIHRoZSBJRUVFIDEyNzUgc3R1ZmYgYnV0Li4uCgpB
bnl3YXksIHF1aWNrIGdsYW5jZSB0aHJvdWdoIHRoZSBwYXRjaGVzIHJldmVhbGVkIHRoYXQgbW9z
dCBvZiB0aGVtCm1pc3NpbmcgZXhwbGFuYXRpb24gd2h5IHRoZXkgYXJlIHJlYWxseSBuZWVkZWQu
IEF0IGxlYXN0Li4uIFBsZWFzZQpmaXggdGhlc2UgdGhpbmdzLi4uCgpEYW5pZWwKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
