Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CFA5C83F1B
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 16:50:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZuT0-0006TM-JG; Thu, 10 Jul 2025 12:49:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uZu9a-0002uo-DJ
 for grub-devel@gnu.org; Thu, 10 Jul 2025 12:29:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uZu9Y-0003t5-B0
 for grub-devel@gnu.org; Thu, 10 Jul 2025 12:29:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48862 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1943245AblGJQ3k (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 10 Jul 2025 18:29:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 10 Jul 2025 18:29:39 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] loader/efi/linux: Return correct size from LoadFile
Message-ID: <20250710162939.edl36lhqkt3lai2x@tomti.i.net-space.pl>
References: <20250710140106.67583-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250710140106.67583-1-frediano.ziglio@cloud.com>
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

T24gVGh1LCBKdWwgMTAsIDIwMjUgYXQgMDM6MDE6MDRQTSArMDEwMCwgRnJlZGlhbm8gWmlnbGlv
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEFjY29yZGluZyB0byBzcGVjaWZpY2F0aW9ucywgZm9y
IEJ1ZmZlclNpemU6CgpXaGljaCBzcGVjaWZpY2F0aW9uPyBVRUZJPyBGb3Igd2hhdD8gRUZJX0xP
QURfRklMRTJfUFJPVE9DT0wuTG9hZEZpbGUoKT8KUGxlYXNlIGJlIHByZWNpc2UuLi4KCj4gICAg
IE9uIG91dHB1dCB3aXRoIGEgcmV0dXJuIGNvZGUgb2YgRUZJX1NVQ0NFU1MsIHRoZSBhbW91bnQg
b2YgZGF0YQo+ICAgICB0cmFuc2ZlcnJlZCB0byBCdWZmZXIuCj4KPiBzbyBzZXQgKmJ1ZmZlcl9z
aXplIGNvcnJlY3RseS4KPgo+IFNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlh
bm8uemlnbGlvQGNsb3VkLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXgu
YyB8IDEgKwo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGlu
dXguYwo+IGluZGV4IDM2ZGVhMjkzMS4uY2FlZWJlMWVjIDEwMDY0NAo+IC0tLSBhL2dydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5j
Cj4gQEAgLTM2Myw2ICszNjMsNyBAQCBncnViX2VmaV9pbml0cmRfbG9hZF9maWxlMiAoZ3J1Yl9l
ZmlfbG9hZF9maWxlMl90ICp0aGlzLAo+Cj4gICAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAiUHJv
dmlkaW5nIGluaXRyZCB2aWEgRUZJX0xPQURfRklMRTJfUFJPVE9DT0xcbiIpOwo+Cj4gKyAgKmJ1
ZmZlcl9zaXplID0gaW5pdHJkX3NpemU7Cj4gICAgaWYgKGdydWJfaW5pdHJkX2xvYWQgKCZpbml0
cmRfY3R4LCBidWZmZXIpKQo+ICAgICAgc3RhdHVzID0gR1JVQl9FRklfREVWSUNFX0VSUk9SOwoK
VGhlIGNvZGUgZG9lcyBub3QgYWxpZ24gd2l0aCB0aGUgY29tbWl0IG1lc3NhZ2UgYW5kIHNwZWMu
Li4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
