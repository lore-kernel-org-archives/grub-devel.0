Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27A0AC369C2
	for <grub-devel@archiver.kernel.org>; Tue, 22 Apr 2025 20:34:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7KJT-0006id-Hu; Tue, 22 Apr 2025 16:33:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paymon@encs.concordia.ca>)
 id 1u7KJR-0006YB-7o
 for grub-devel@gnu.org; Tue, 22 Apr 2025 16:33:49 -0400
Received: from authenticity.encs.concordia.ca ([132.205.96.93])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paymon@encs.concordia.ca>) id 1u7KJP-0004wP-I9
 for grub-devel@gnu.org; Tue, 22 Apr 2025 16:33:48 -0400
X-Scanned-By: MIMEDefang 3.1 on authenticity.encs.concordia.ca at 2025-04-22
 16:33:47 EDT
Received: from frostbite.encs.concordia.ca (frostbite.encs.concordia.ca
 [132.205.47.172] port 59322)
 by authenticity.encs.concordia.ca (envelope-from paymon@encs.concordia.ca)
 (8.17.1/8.17.1) with ESMTP id 53MKXf9G019180; 
 Tue, 22 Apr 2025 16:33:46 -0400
DKIM-Filter: OpenDKIM Filter v2.11.0 authenticity.encs.concordia.ca
 53MKXf9G019180
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=encs.concordia.ca;
 s=authenticity-2024; t=1745354027;
 bh=FVf7GtaqHaVQpXMsTItiRjMlpmN3frDYLOqOCVm/aXc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=ht3mkIaxiLiryhZen/KBXwQayq3pQtRXToantJeh1e7LI8ovSOn3Glu91VpDM7rng
 XTEQuvuuskjnLPNKQoflQYVIzP98xD7Ae5QEILInVUMvZ4mXKjnvZO2Bfphg5CiYvT
 ACBSeFgaSHW3dKTd/YiYxx6Bad6TY9pZVymsEJeU=
From: Paymon MARANDI <paymon@encs.concordia.ca>
To: grub-devel@gnu.org
Cc: Paymon MARANDI <paymon@encs.concordia.ca>
Subject: [PATCH 2/2] kern/efi/mm: ask for more that 4GB if we need it
Date: Tue, 22 Apr 2025 16:33:31 -0400
Message-ID: <20250422203331.947496-2-paymon@encs.concordia.ca>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250422203331.947496-1-paymon@encs.concordia.ca>
References: <20250422203331.947496-1-paymon@encs.concordia.ca>
MIME-Version: 1.0
Received-SPF: pass client-ip=132.205.96.93;
 envelope-from=paymon@encs.concordia.ca; helo=authenticity.encs.concordia.ca
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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

ZWFybGllciB2ZXJzaW9uIG9mIHRoaXMgZGlkbid0IGNvdW50IGZvciBvdGhlciBhcmNocyBhbmQg
YWN0dWFsbHkKbWFwcGluZyB0aGUgdW5tYXBwZWQgbWVtb3J5IGFib3ZlIDRHQi4KCnRoaXMgYnVp
bGRzIG9uIHRvcCBvZiB0aGUgcHJldmlvdXMgcGF0Y2ggKGJ5IHBoY29kZXIpIGluIHRoZSBzZXJp
ZXMgYW5kCmhvcGVmdWxseSB3aWxsIGRvIGFsbCBvZiB0aGUgYWJvdmUuCgpTaWduZWQtb2ZmLWJ5
OiBQYXltb24gTUFSQU5ESSA8cGF5bW9uQGVuY3MuY29uY29yZGlhLmNhPgotLS0KIGdydWItY29y
ZS9rZXJuL2VmaS9tbS5jIHwgMTUgKysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vy
bi9lZmkvbW0uYyBiL2dydWItY29yZS9rZXJuL2VmaS9tbS5jCmluZGV4IDYwYWM3ZWQwMC4uMzQ2
MTU4MjZkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYworKysgYi9ncnViLWNv
cmUva2Vybi9lZmkvbW0uYwpAQCAtMTc4LDkgKzE3OCwxOCBAQCBncnViX2VmaV9hbGxvY2F0ZV9w
YWdlc19yZWFsIChncnViX2VmaV9waHlzaWNhbF9hZGRyZXNzX3QgYWRkcmVzcywKIHZvaWQgKgog
Z3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChncnViX2VmaV91aW50bl90IHBhZ2VzKQogewot
ICByZXR1cm4gZ3J1Yl9lZmlfYWxsb2NhdGVfcGFnZXNfcmVhbCAoR1JVQl9FRklfTUFYX1VTQUJM
RV9BRERSRVNTLAotCQkJCSAgICAgICBwYWdlcywgR1JVQl9FRklfQUxMT0NBVEVfTUFYX0FERFJF
U1MsCi0JCQkJICAgICAgIEdSVUJfRUZJX0xPQURFUl9EQVRBKTsKKyAgdm9pZCAqcmV0OworICBy
ZXQgPSBncnViX2VmaV9hbGxvY2F0ZV9wYWdlc19yZWFsIChHUlVCX0VGSV9NQVhfVVNBQkxFX0FE
RFJFU1MsIHBhZ2VzLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVC
X0VGSV9BTExPQ0FURV9NQVhfQUREUkVTUywKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgR1JVQl9FRklfTE9BREVSX0RBVEEpOworICBpZiAocmV0ID09IE5VTEwpCisgICAg
eworICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CisgICAgICByZXQgPSBncnViX2Vm
aV9hbGxvY2F0ZV9wYWdlc19yZWFsIChHUlVCX0VGSV9NQVhfVVNBQkxFX0FERFJFU1MsCisgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHBhZ2VzLCBHUlVCX0VGSV9BTExP
Q0FURV9BTllfUEFHRVMsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IEdSVUJfRUZJX0xPQURFUl9EQVRBKTsKKyAgICB9CisgIHJldHVybiByZXQ7CiB9CiAKIHZvaWQg
KgotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
