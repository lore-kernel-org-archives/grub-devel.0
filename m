Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8CE20C3ABD8
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 16:31:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFxy8-0006ln-0W; Fri, 16 May 2025 12:31:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxy6-0006lV-9P
 for grub-devel@gnu.org; Fri, 16 May 2025 12:31:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxy4-0006tO-6p
 for grub-devel@gnu.org; Fri, 16 May 2025 12:31:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54768 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998677AblEPQb1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 May 2025 18:31:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 May 2025 18:31:26 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: khaalid cali <khaliidcaliy@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] disk/efi/efidisk: Fix memory leak
Message-ID: <20250516163126.ggdjsxsk2njfxcdg@tomti.i.net-space.pl>
References: <20250513110431.1605-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250513110431.1605-1-khaliidcaliy@gmail.com>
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

T24gVHVlLCBNYXkgMTMsIDIwMjUgYXQgMTE6MDQ6MzFBTSArMDAwMCwga2hhYWxpZCBjYWxpIHdy
b3RlOgo+IEZyb206IGtoYWFsaWQgPGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+Cj4KPiBPbiB0d28g
cGxhY2VzIGlmIGBncnViX2VmaV9maW5kX2xhc3RfZGV2aWNlX3BhdGhgIGZhaWxzLCB0aGVuIGBk
cGAgaXMKPiBsZWFrZWQuCj4KPiBTaWduZWQtb2ZmLWJ5OiBLaGFsaWQgQWxpIDxraGFsaWlkY2Fs
aXlAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvZGlzay9lZmkvZWZpZGlzay5jIHwgNiAr
KysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBh
L2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMgYi9ncnViLWNvcmUvZGlzay9lZmkvZWZpZGlz
ay5jCj4gaW5kZXggM2I1ZWQ1NjkxLi42YzZmYTM3NGMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2Rpc2svZWZpL2VmaWRpc2suYwo+ICsrKyBiL2dydWItY29yZS9kaXNrL2VmaS9lZmlkaXNrLmMK
PiBAQCAtMTMwLDcgKzEzMCwxMCBAQCBmaW5kX3BhcmVudF9kZXZpY2UgKHN0cnVjdCBncnViX2Vm
aWRpc2tfZGF0YSAqZGV2aWNlcywKPgo+ICAgIGxkcCA9IGdydWJfZWZpX2ZpbmRfbGFzdF9kZXZp
Y2VfcGF0aCAoZHApOwo+ICAgIGlmICghIGxkcCkKPiArICB7Cj4gKyAgICBncnViX2ZyZWUoZHAp
Owo+ICAgICAgcmV0dXJuIDA7Cj4gKyAgfQo+Cj4gICAgbGRwLT50eXBlID0gR1JVQl9FRklfRU5E
X0RFVklDRV9QQVRIX1RZUEU7Cj4gICAgbGRwLT5zdWJ0eXBlID0gR1JVQl9FRklfRU5EX0VOVElS
RV9ERVZJQ0VfUEFUSF9TVUJUWVBFOwo+IEBAIC0xNjMsNyArMTY2LDEwIEBAIGlzX2NoaWxkIChz
dHJ1Y3QgZ3J1Yl9lZmlkaXNrX2RhdGEgKmNoaWxkLAo+Cj4gICAgbGRwID0gZ3J1Yl9lZmlfZmlu
ZF9sYXN0X2RldmljZV9wYXRoIChkcCk7Cj4gICAgaWYgKCEgbGRwKQo+ICsgIHsKPiArICAgIGdy
dWJfZnJlZShkcCk7Cj4gICAgICByZXR1cm4gMDsKPiArICB9CgpNeSBlYXJsaWVyIGNvbW1lbnRz
IGFwcGx5IHRvIHRoaXMgcGF0Y2ggdG9vLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
