Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4FDAC3ABD8
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 16:03:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFxWB-00087Y-MG; Fri, 16 May 2025 12:02:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxW9-00080U-Iw
 for grub-devel@gnu.org; Fri, 16 May 2025 12:02:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxW7-0003A2-T4
 for grub-devel@gnu.org; Fri, 16 May 2025 12:02:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54730 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998677AblEPQCb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 May 2025 18:02:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 May 2025 18:02:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: khaalid cali <khaliidcaliy@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 0/1] loader/efi/chainloader: Enhance error message of
 chainloader command
Message-ID: <20250516160230.3akml7pcyplm25ba@tomti.i.net-space.pl>
References: <20250512191508.1313-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250512191508.1313-1-khaliidcaliy@gmail.com>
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

T24gTW9uLCBNYXkgMTIsIDIwMjUgYXQgMDc6MTU6MDhQTSArMDAwMCwga2hhYWxpZCBjYWxpIHdy
b3RlOgo+IEZyb206IGtoYWFsaWQgPGtoYWxpaWRjYWxpeUBnbWFpbC5jb20+Cj4KPiBXZWxsLCBp
IHRoaW5rIHRoZSBoZXggb3B0aW9uIGlzIHNpbXBsZXIgaW4gdGVybXMgb2YgY29kZS4gT3IgbWF5
YmUgd2UKPiBuZWVkIHRvIGhhdmUgY2VudHJhbGl6ZWQgZnVuY3Rpb24gZm9yIGFsbCBVRUZJIGVy
cm9yIG1lc3NhZ2VzLCBob3dldmVyCj4gdGhpcyB3aWxsIGNvbXBsaWNhdGUgdGhpbmdzIGEgbGl0
dGxlIGJpdCBhcyBpdCByZXF1aXJlcyBtb2RpZmljYXRpb25zLgo+Cj4gSnVzdCB0aG91Z2h0IG1h
eWJlIHdlIGNhbiBleHRyYWN0IGhpZ2ggYml0IGFuZCB0cmVhdCBsaWtlIGludGVnZXIsIHRodXMK
PiBhbGlnbiBjbG9zZSBhcyB0aGUgd2F5IHNwZWMgZG9jdW1lbnRlZC4KPgo+IFNpZ25lZC1vZmYt
Ynk6IEtoYWxpZCBBbGk8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCk1pc3Npbmcgc3BhY2UgYmVm
b3JlICI8Ii4KCj4gLS0tCj4gIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgfCA4
ICsrLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25z
KC0pCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyBi
L2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKPiBpbmRleCA4NjkzMDdiZjMuLmVj
ZGNlMjM5MyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5j
Cj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwo+IEBAIC05MSw3ICs5
MSw3IEBAIGdydWJfY2hhaW5sb2FkZXJfYm9vdCAodm9pZCAqY29udGV4dCkKPiAgCSAgICB9Cj4g
IAl9Cj4gICAgICAgIGVsc2UKPiAtCWdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgInVua25v
d24gZXJyb3IiKTsKPiArCWdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNhbm5vdCBzdGFy
dCBpbWFnZSAweCVseCIsIHN0YXR1cyk7CgpUaGlzIGlzIG5vdCBwb3J0YWJsZS4gUGxlYXNlIHVz
ZSByZWxldmFudCBQUkkqIG1hY3JvcyBmcm9tIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmguCgo+ICAg
ICAgfQo+Cj4gICAgaWYgKGV4aXRfZGF0YSkKPiBAQCAtMzQ0LDExICszNDQsNyBAQCBncnViX2Nt
ZF9jaGFpbmxvYWRlciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQp
KSwKPiAgCQkJICAmaW1hZ2VfaGFuZGxlKTsKPiAgICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NV
Q0NFU1MpCj4gICAgICB7Cj4gLSAgICAgIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfT1VUX09GX1JF
U09VUkNFUykKPiAtCWdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJvdXQgb2Yg
cmVzb3VyY2VzIik7Cj4gLSAgICAgIGVsc2UKPiAtCWdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9P
UywgImNhbm5vdCBsb2FkIGltYWdlIik7Cj4gLQo+ICsgICAgICBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFnZSAweCVseCIsc3RhdHVzKTsKCkRpdHRvLiBTYW1l
IGZvciBvdGhlciBwYXRjaGVzLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
