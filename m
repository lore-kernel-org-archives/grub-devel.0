Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D2DEC3ABC9
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 16:30:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uFxwv-0006UL-Rm; Fri, 16 May 2025 12:30:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxwt-0006TC-Jr
 for grub-devel@gnu.org; Fri, 16 May 2025 12:30:15 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uFxws-0006tO-5I
 for grub-devel@gnu.org; Fri, 16 May 2025 12:30:15 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54766 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998677AblEPQaM (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 16 May 2025 18:30:12 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 16 May 2025 18:30:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: khaalid cali <khaliidcaliy@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] loader/efi/linux: Fix memory leak
Message-ID: <20250516163010.pqvos47jicatkk6d@tomti.i.net-space.pl>
References: <20250513110325.1586-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250513110325.1586-1-khaliidcaliy@gmail.com>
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

VGhlIHBhdGNoIHNldCBpcyBtaXNzaW5nIGNvdmVyIGxldHRlci4KCk9uIFR1ZSwgTWF5IDEzLCAy
MDI1IGF0IDExOjAzOjI1QU0gKzAwMDAsIGtoYWFsaWQgY2FsaSB3cm90ZToKPiBGcm9tOiBraGFh
bGlkIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgoKQWdhaW4sIHlvdSBjYW4gZHJvcCB0aGlzIGZy
b20gYWxsIHBhdGNoZXMuCgo+IEl0IHdhcyBmb3Jnb3R0ZW4gdG8gZnJlZSBtZW1wYXRoIGVudGly
ZWx5Lgo+Cj4gU2lnbmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNv
bT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDkgKysrKysrKystCj4g
IDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYg
LS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9l
ZmkvbGludXguYwo+IGluZGV4IGI0NWEzY2M2MS4uN2M3ZGIzZTNhIDEwMDY0NAo+IC0tLSBhL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9s
aW51eC5jCj4gQEAgLTIxMiw4ICsyMTIsMTEgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2lt
YWdlIChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQo+ICAJ
CQkgIChncnViX2VmaV9kZXZpY2VfcGF0aF90ICopIG1lbXBhdGgsCj4gIAkJCSAgKHZvaWQgKikg
YWRkciwgc2l6ZSwgJmltYWdlX2hhbmRsZSk7Cj4gICAgaWYgKHN0YXR1cyAhPSBHUlVCX0VGSV9T
VUNDRVNTKQo+ICsgIHsKPiArICAgIGdydWJfZnJlZShtZW1wYXRoKTsKCldyb25nIGNvZGluZyBz
dHlsZSwgbWlzc2luZyBzcGFjZSBiZWZvcmUgIigiLiBQbGVhc2UgZml4IHRoaXMgaW4gYWxsIHBh
dGNoZXMuCgo+ICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNhbm5v
dCBsb2FkIGltYWdlIDB4JWx4Iiwgc3RhdHVzKTsKClRoaXMgbGluZSBzdWdnZXN0cyB0aGUgcGF0
Y2ggYWRkaW5nIHN0YXR1cyBjb2RlIHRvIHRoZSBlcnJvciBtZXNzYWdlCnNob3VsZCBiZSBwYXJ0
IG9mIHRoaXMgc2VyaWVzLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
