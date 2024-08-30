Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87BE7CA1008
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 16:03:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk45r-0006td-Na; Fri, 30 Aug 2024 12:03:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk45q-0006rv-Gw
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:03:22 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sk45o-0002tg-MR
 for grub-devel@gnu.org; Fri, 30 Aug 2024 12:03:22 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41950 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1112789AbkH3QDS (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 30 Aug 2024 18:03:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 30 Aug 2024 18:03:16 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 20/25] tpm2_key_protector: Implement NV index
Message-ID: <20240830160316.eamn2yyjbs6326jf@tomti.i.net-space.pl>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-21-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240628081908.32502-21-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDQ6MTk6MDNQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xl
LmNvbT4KPgo+IEN1cnJlbnRseSB3aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9k
ZSBpcyBzdXBwb3J0ZWQgYW5kCj4gTlYgaW5kZXggc3VwcG9ydCBpcyBqdXN0IGEgc3R1Yi4gSW1w
bGVtZW50IHRoZSBOViBpbmRleCBvcHRpb24uCj4KPiBOb3RlOiBUaGlzIG9ubHkgZXh0ZW5kcyBz
dXBwb3J0IG9uIHRoZSB1bnNlYWwgcGF0aC4gZ3J1YjJfcHJvdGVjdAo+IGhhcyBub3QgYmVlbiB1
cGRhdGVkLiB0cG0yLXRvb2xzIGNhbiBiZSB1c2VkIHRvIGluc2VydCBhIGtleSBpbnRvCj4gdGhl
IE5WIGluZGV4Lgo+Cj4gQW4gZXhhbXBsZSBvZiBpbnNlcnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10
b29sczoKPgo+ICAgIyBHZXQgcmFuZG9tIGtleS4KPiAgIHRwbTJfZ2V0cmFuZG9tIDMyID4ga2V5
LmRhdAo+Cj4gICAjIENyZWF0ZSBwcmltYXJ5IG9iamVjdC4KPiAgIHRwbTJfY3JlYXRlcHJpbWFy
eSAtQyBvIC1nIHNoYTI1NiAtRyBlY2MgLWMgcHJpbWFyeS5jdHgKPgo+ICAgIyBDcmVhdGUgcG9s
aWN5IG9iamVjdC4gYHBjcnMuZGF0YCBjb250YWlucyB0aGUgUENSIHZhbHVlcyB0byBzZWFsIGFn
YWluc3QuCj4gICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQKPiAgIHRwbTJf
cG9saWN5cGNyIC1TIHNlc3Npb24uZGF0IC1sIHNoYTI1Njo3LDExIC1mIHBjcnMuZGF0IC1MIHBv
bGljeS5kYXQKPiAgIHRwbTJfZmx1c2hjb250ZXh0IHNlc3Npb24uZGF0Cj4KPiAgICMgU2VhbCBr
ZXkgaW50byBUUE0uCj4gICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KPiAgIHRwbTJfbG9hZCAt
QyBwcmltYXJ5LmN0eCAtdSBrZXkucHViIC1yIGtleS5wcml2IC1uIHNlYWxpbmcubmFtZSAtYyBz
ZWFsaW5nLmN0eAo+ICAgdHBtMl9ldmljdGNvbnRyb2wgLUMgbyAtYyBzZWFsaW5nLmN0eCAweDgx
MDAwMDAwCj4KPiBUaGVuIHRvIHVuc2VhbCB0aGUga2V5IGluIGdydWIsIGFkZCB0aGlzIHRvIGdy
dWIuY2ZnOgo+Cj4gICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLW1vZGU9bnYgLS1udmluZGV4
PTB4ODEwMDAwMDAgLS1wY3JzPTcsMTEKPiAgIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3Rl
Y3RvciB0cG0yCgpQbGVhc2UgYWRkIHRoaXMgdG8gdGhlIEdSVUIgZG9jdW1lbnRhdGlvbi4KCj4g
U2lnbmVkLW9mZi1ieTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KPiBT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICAuLi4vY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jICAgICAgfCAyNyArKysrKysrKysrKysrKysrLS0t
Cj4gIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+Cj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxl
LmMgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jCj4gaW5k
ZXggYTk4MTA5YzQzLi5hZTQxMmU2ZjQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy90
cG0yX2tleV9wcm90ZWN0b3IvbW9kdWxlLmMKPiBAQCAtOTgxLDExICs5ODEsMzAgQEAgZ3J1Yl90
cG0yX3Byb3RlY3Rvcl9zcmtfcmVjb3ZlciAoY29uc3Qgc3RydWN0IGdydWJfdHBtMl9wcm90ZWN0
b3JfY29udGV4dCAqY3R4LAo+ICB9Cj4KPiAgc3RhdGljIGdydWJfZXJyX3QKPiAtZ3J1Yl90cG0y
X3Byb3RlY3Rvcl9udl9yZWNvdmVyIChjb25zdCBzdHJ1Y3QgZ3J1Yl90cG0yX3Byb3RlY3Rvcl9j
b250ZXh0ICpjdHggX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+IC0JCQkJZ3J1Yl91aW50OF90
ICoqa2V5IF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKPiAtCQkJCWdydWJfc2l6ZV90ICprZXlf
c2l6ZSBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCj4gK2dydWJfdHBtMl9wcm90ZWN0b3JfbnZf
cmVjb3ZlciAoY29uc3Qgc3RydWN0IGdydWJfdHBtMl9wcm90ZWN0b3JfY29udGV4dCAqY3R4LAo+
ICsJCQkJZ3J1Yl91aW50OF90ICoqa2V5LCBncnViX3NpemVfdCAqa2V5X3NpemUpCj4gIHsKPiAt
ICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfTk9UX0lNUExFTUVOVEVEX1lFVCwgTl8oIk5W
IEluZGV4IG1vZGUgaXMgbm90IGltcGxlbWVudGVkIHlldCIpKTsKPiArICBUUE1fSEFORExFIHNl
YWxlZF9oYW5kbGUgPSBjdHgtPm52Owo+ICsgIHRwbTJrZXlfcG9saWN5X3QgcG9saWN5X3NlcSA9
IE5VTEw7Cj4gKyAgZ3J1Yl9lcnJfdCBlcnI7Cj4gKwo+ICsgIC8qIENyZWF0ZSBhIGJhc2ljIHBv
bGljeSBzZXF1ZW5jZSBiYXNlZCBvbiB0aGUgZ2l2ZW4gUENSIHNlbGVjdGlvbiAqLwo+ICsgIGVy
ciA9IGdydWJfdHBtMl9wcm90ZWN0b3Jfc2ltcGxlX3BvbGljeV9zZXEgKGN0eCwgJnBvbGljeV9z
ZXEpOwo+ICsgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKPiArICAgIGdvdG8gZXhpdDsKPiAr
Cj4gKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl91bnNlYWwgKHBvbGljeV9zZXEsIHNlYWxl
ZF9oYW5kbGUsIGtleSwga2V5X3NpemUpOwo+ICsKPiArICAvKiBQb3AgZXJyb3IgbWVzc2FnZXMg
b24gc3VjY2VzcyAqLwo+ICsgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSkKPiArICAgIHdoaWxl
IChncnViX2Vycm9yX3BvcCAoKSk7CgpIbW1tLi4uIFdoeSBkb2VzIHVuc2VhbCBzdWNjZXNzIGNs
ZWFyIHdob2xlIGVycm9yIHN0YWNrPwpJZiBpdCBpcyBjb3JyZWN0IGl0IGJlZ3MgZm9yIGNvbW1l
bnQgaGVyZS4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
