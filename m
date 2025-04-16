Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88640C369C7
	for <grub-devel@archiver.kernel.org>; Wed, 16 Apr 2025 20:31:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u59PC-0005MW-MU; Wed, 16 Apr 2025 16:30:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paymon@encs.concordia.ca>)
 id 1u59P9-0005Lx-L6
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:30:43 -0400
Received: from authenticity.encs.concordia.ca ([132.205.96.93])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <paymon@encs.concordia.ca>) id 1u59P4-0004TX-Qg
 for grub-devel@gnu.org; Wed, 16 Apr 2025 16:30:43 -0400
X-Scanned-By: MIMEDefang 3.1 on authenticity.encs.concordia.ca at 2025-04-16
 15:53:18 EDT
Received: from frostbite.encs.concordia.ca (frostbite.encs.concordia.ca
 [132.205.47.172] port 39794)
 by authenticity.encs.concordia.ca (envelope-from paymon@encs.concordia.ca)
 (8.17.1/8.17.1) with ESMTP id 53GJrI0d032322; 
 Wed, 16 Apr 2025 15:53:18 -0400
DKIM-Filter: OpenDKIM Filter v2.11.0 authenticity.encs.concordia.ca
 53GJrI0d032322
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=encs.concordia.ca;
 s=authenticity-2024; t=1744833198;
 bh=s76p6BGh7N0tqShuHB3ATtNEDkjwlUJbbtP24CfV6cA=;
 h=From:To:Cc:Subject:Date:From;
 b=lJFEFCeBlLUbDWDnw3G8OEcG1/IUwNqVyj9Ce8a5Q8feizCN/l6F1PAhRINfM70CV
 4Da0VzoVK0U0bgEwgSxcEIzlRC9ydnMw0wHDBTyfRf4T0QUSsvhykB/FkubmcAULRj
 +4oHKkKPvB/ejDUeZrCb44Vl2vZKT2NXKSbPSIp8=
From: Paymon MARANDI <paymon@encs.concordia.ca>
To: grub-devel@gnu.org
Cc: Paymon MARANDI <paymon@encs.concordia.ca>
Subject: [PATCH] efi/mm: relax memory type request we're asking for from
 allocate_pages()
Date: Wed, 16 Apr 2025 15:53:17 -0400
Message-ID: <20250416195317.3935851-1-paymon@encs.concordia.ca>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=132.205.96.93;
 envelope-from=paymon@encs.concordia.ca; helo=authenticity.encs.concordia.ca
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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

dGhpcyBiYXNpY2FsbHkgY29tZXMgZG93biB0byB0aGlzIGluIHRoZSBzcGVjczoKCi0gQWxsb2Nh
dGlvbiByZXF1ZXN0cyBvZiBUeXBlIEFsbG9jYXRlTWF4QWRkcmVzcyBhbGxvY2F0ZSBhbnkgYXZh
aWxhYmxlIHJhbmdlCiAgb2YgcGFnZXMgd2hvc2UgdXBwZXJtb3N0IGFkZHJlc3MgaXMgbGVzcyB0
aGFuIG9yIGVxdWFsIHRvIHRoZSBhZGRyZXNzIHBvaW50ZWQKICB0byBieSBNZW1vcnkgb24gaW5w
dXQuICh0aGlzIHJldHVybnMgRUZJX09VVF9PRl9SRVNPVVJDRVNUIG9uIGxvYWRpbmcKICBzbGln
aHRseSBsYXJnZSwgNzEwTUIsIGtlcm5lbCBpbWFnZXMpCgorIEFsbG9jYXRpb24gcmVxdWVzdHMg
b2YgVHlwZSBBbGxvY2F0ZUFueVBhZ2VzIGFsbG9jYXRlIGFueSBhdmFpbGFibGUgcmFuZ2Ugb2YK
ICBwYWdlcyB0aGF0IHNhdGlzZmllcyB0aGUgcmVxdWVzdC4gT24gaW5wdXQsIHRoZSBhZGRyZXNz
IHBvaW50ZWQgdG8gYnkgTWVtb3J5CiAgaXMgaWdub3JlZC4KClNpZ25lZC1vZmYtYnk6IFBheW1v
biBNQVJBTkRJIDxwYXltb25AZW5jcy5jb25jb3JkaWEuY2E+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4v
ZWZpL21tLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYyBiL2dydWItY29yZS9r
ZXJuL2VmaS9tbS5jCmluZGV4IGRmMjM4YjE2NS4uNzgyYjA4MDk5IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9lZmkvbW0uYworKysgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0uYwpAQCAtMTY5
LDcgKzE2OSw3IEBAIHZvaWQgKgogZ3J1Yl9lZmlfYWxsb2NhdGVfYW55X3BhZ2VzIChncnViX2Vm
aV91aW50bl90IHBhZ2VzKQogewogICByZXR1cm4gZ3J1Yl9lZmlfYWxsb2NhdGVfcGFnZXNfcmVh
bCAoR1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNTLAotCQkJCSAgICAgICBwYWdlcywgR1JVQl9F
RklfQUxMT0NBVEVfTUFYX0FERFJFU1MsCisJCQkJICAgICAgIHBhZ2VzLCBHUlVCX0VGSV9BTExP
Q0FURV9BTllfUEFHRVMsCiAJCQkJICAgICAgIEdSVUJfRUZJX0xPQURFUl9EQVRBKTsKIH0KIAot
LSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
