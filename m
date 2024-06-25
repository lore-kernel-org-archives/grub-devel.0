Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DCEE0C3064D
	for <grub-devel@archiver.kernel.org>; Tue, 25 Jun 2024 15:01:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sM7f8-0006yw-KW; Tue, 25 Jun 2024 11:00:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sM7f6-0006yh-B0
 for grub-devel@gnu.org; Tue, 25 Jun 2024 11:00:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sM7f4-0004sJ-JW
 for grub-devel@gnu.org; Tue, 25 Jun 2024 11:00:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44128 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S171553AbkFYPAn (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 25 Jun 2024 17:00:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 25 Jun 2024 17:00:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Message-ID: <20240625150040.uerzpiyigjw6epwr@tomti.i.net-space.pl>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240612155713.2195958-1-mate.kukri@canonical.com>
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

T24gV2VkLCBKdW4gMTIsIDIwMjQgYXQgMDQ6NTc6MDNQTSArMDEwMCwgTWF0ZSBLdWtyaSB3cm90
ZToKPiBDdXJyZW50bHkgdGhlIHBhdGNoc2V0IGNvbnNpc3RzIG9mOgo+IC0gUmV3b3JrZWQgRmVk
b3JhIE5YIHBhdGNoZXMgdG8gbWFrZSBHUlVCIGl0c2VsZiB3b3JrIHVuZGVyIE5YLgo+IC0gSnVs
aWFuIEFuZHJlcyBLbG9kZSdzIGxvYWRlciBmcmFtZXdvcmsgcGF0Y2ggKHVzZWQgaW4gRGViaWFu
IGFuZCBVYnVudHUgZm9yCj4gdGhlIGRvd25zdHJlYW0gbG9hZGVyKS4KPiAtIEltcGxlbWVudGVk
IHNoaW0gbG9hZGVyIHByb3RvY29sIHN1cHBvcnQgdXNpbmcgdGhlIGFib3ZlIGxvYWRlciBmcmFt
ZXdvcmsuCj4gLSBBZGRlZCBwYXRjaCB0byBkaXNhbGxvdyB1c2luZyB0aGUgbGVnYWN5IExpbnV4
IGxvYWRlciB3aGVuIE5YIGlzIHJlcXVpcmVkLgoKV2hlbiBJIGFwcGx5IHRoZSBwYXRjaGVzIGdp
dCBjb21wbGFpbnMgaW4gdGhlIGZvbGxvd2luZyB3YXk6CgogIEFwcGx5aW5nOiBtb2R1bGVzOiBt
YWtlIC5tb2R1bGVfbGljZW5zZSByZWFkLW9ubHkKICBBcHBseWluZzogbW9kdWxlczogc3RyaXAg
Lmxsdm1fYWRkcnNpZyBzZWN0aW9ucyBhbmQgc2ltaWxhci4KICBBcHBseWluZzogbW9kdWxlczog
RG9uJ3QgYWxsb2NhdGUgc3BhY2UgZm9yIG5vbi1hbGxvY2FibGUgc2VjdGlvbnMuCiAgQXBwbHlp
bmc6IG1vZHVsZXM6IGxvYWQgbW9kdWxlIHNlY3Rpb25zIGF0IHBhZ2UtYWxpZ25lZCBhZGRyZXNz
ZXMKICBBcHBseWluZzogbng6IGFkZCBtZW1vcnkgYXR0cmlidXRlIGdldC9zZXQgQVBJCiAgQXBw
bHlpbmc6IG54OiBzZXQgcGFnZSBwZXJtaXNzaW9ucyBmb3IgbG9hZGVkIG1vZHVsZXMuCiAgLmdp
dC9yZWJhc2UtYXBwbHkvcGF0Y2g6MTM3OiBzcGFjZSBiZWZvcmUgdGFiIGluIGluZGVudC4KICAg
ICAgICAgICkKICB3YXJuaW5nOiAxIGxpbmUgYWRkcyB3aGl0ZXNwYWNlIGVycm9ycy4KICBBcHBs
eWluZzogbng6IHNldCB0aGUgbnggY29tcGF0aWJsZSBmbGFnIGluIEVGSSBncnViIGltYWdlcwog
IEFwcGx5aW5nOiBlZmk6IFByb3ZpZGUgd3JhcHBlcnMgZm9yIGxvYWRfaW1hZ2UsIHN0YXJ0X2lt
YWdlLCB1bmxvYWRfaW1hZ2UKICAuZ2l0L3JlYmFzZS1hcHBseS9wYXRjaDoxNzQ6IHRyYWlsaW5n
IHdoaXRlc3BhY2UuCiAgZ3J1Yl9lZmlfc3RhdHVzX3QKICB3YXJuaW5nOiAxIGxpbmUgYWRkcyB3
aGl0ZXNwYWNlIGVycm9ycy4KICBBcHBseWluZzogZWZpOiBVc2Ugc2hpbSdzIGxvYWRlciBwcm90
b2NvbCBmb3IgRUZJIGltYWdlIHZlcmlmaWNhdGlvbiBhbmQgbG9hZGluZwogIEFwcGx5aW5nOiBl
Zmk6IERpc2FsbG93IGZhbGxiYWNrIHRvIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBzaGltIHNh
eXMgTlggaXMgcmVxdWlyZWQuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
