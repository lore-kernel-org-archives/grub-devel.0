Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4D3A9D2A52F
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 16:12:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t16cw-00016l-PD; Wed, 16 Oct 2024 12:11:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t16cr-00016K-Pl
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:11:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t16cp-0004k6-Hb
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:11:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49262 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2247113AbkJPQLu (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Oct 2024 18:11:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Oct 2024 18:11:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v19 26/33] tpm2_key_protector: Implement NV index
Message-ID: <20241016161149.rx7vtyt4zp3lnyyc@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-27-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240906091125.11570-27-glin@suse.com>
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

T24gRnJpLCBTZXAgMDYsIDIwMjQgYXQgMDU6MTE6MThQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xl
LmNvbT4KPgo+IEN1cnJlbnRseSB3aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9k
ZSBpcyBzdXBwb3J0ZWQgYW5kCj4gTlYgaW5kZXggc3VwcG9ydCBpcyBqdXN0IGEgc3R1Yi4gSW1w
bGVtZW50IHRoZSBOViBpbmRleCBvcHRpb24uCj4KPiBOb3RlOiBUaGlzIG9ubHkgZXh0ZW5kcyBz
dXBwb3J0IG9uIHRoZSB1bnNlYWwgcGF0aC4gZ3J1YjJfcHJvdGVjdAoKcy9ncnViMl9wcm90ZWN0
L2dydWItcHJvdGVjdC8/Cgo+IGhhcyBub3QgYmVlbiB1cGRhdGVkLiB0cG0yLXRvb2xzIGNhbiBi
ZSB1c2VkIHRvIGluc2VydCBhIGtleSBpbnRvCj4gdGhlIE5WIGluZGV4Lgo+Cj4gQW4gZXhhbXBs
ZSBvZiBpbnNlcnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKPgo+ICAgIyBHZXQgcmFuZG9t
IGtleS4KPiAgIHRwbTJfZ2V0cmFuZG9tIDMyID4ga2V5LmRhdAo+Cj4gICAjIENyZWF0ZSBwcmlt
YXJ5IG9iamVjdC4KPiAgIHRwbTJfY3JlYXRlcHJpbWFyeSAtQyBvIC1nIHNoYTI1NiAtRyBlY2Mg
LWMgcHJpbWFyeS5jdHgKPgo+ICAgIyBDcmVhdGUgcG9saWN5IG9iamVjdC4gYHBjcnMuZGF0YCBj
b250YWlucyB0aGUgUENSIHZhbHVlcyB0byBzZWFsIGFnYWluc3QuCj4gICB0cG0yX3N0YXJ0YXV0
aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQKPiAgIHRwbTJfcG9saWN5cGNyIC1TIHNlc3Npb24uZGF0
IC1sIHNoYTI1Njo3LDExIC1mIHBjcnMuZGF0IC1MIHBvbGljeS5kYXQKPiAgIHRwbTJfZmx1c2hj
b250ZXh0IHNlc3Npb24uZGF0Cj4KPiAgICMgU2VhbCBrZXkgaW50byBUUE0uCj4gICBjYXQga2V5
LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4IC11IGtleS5wdWIgLXIga2V5LnByaXYg
LUwgcG9saWN5LmRhdCAtaS0KPiAgIHRwbTJfbG9hZCAtQyBwcmltYXJ5LmN0eCAtdSBrZXkucHVi
IC1yIGtleS5wcml2IC1uIHNlYWxpbmcubmFtZSAtYyBzZWFsaW5nLmN0eAo+ICAgdHBtMl9ldmlj
dGNvbnRyb2wgLUMgbyAtYyBzZWFsaW5nLmN0eCAweDgxMDAwMDAwCj4KPiBUaGVuIHRvIHVuc2Vh
bCB0aGUga2V5IGluIGdydWIsIGFkZCB0aGlzIHRvIGdydWIuY2ZnOgo+Cj4gICB0cG0yX2tleV9w
cm90ZWN0b3JfaW5pdCAtLW1vZGU9bnYgLS1udmluZGV4PTB4ODEwMDAwMDAgLS1wY3JzPTcsMTEK
PiAgIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCj4KPiBTaWduZWQtb2Zm
LWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgo+IFNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2Vy
IDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpPdGhlcndpc2UgUmV2aWV3ZWQtYnk6IERhbmllbCBL
aXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
