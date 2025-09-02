Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EE872CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 13:05:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utQgl-0003Od-56; Tue, 02 Sep 2025 09:04:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <acazuc@acazuc.fr>) id 1utNfT-0000pf-1m
 for grub-devel@gnu.org; Tue, 02 Sep 2025 05:51:11 -0400
Received: from edna.lautre.net ([80.67.160.88])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <acazuc@acazuc.fr>) id 1utNfO-0003k8-9l
 for grub-devel@gnu.org; Tue, 02 Sep 2025 05:51:10 -0400
Received: from localhost.localdomain (ftth-0-205.aquilenet.fr [46.231.240.205])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by edna.lautre.net (Postfix) with ESMTPSA id 225A611D353;
 Tue,  2 Sep 2025 11:51:00 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=acazuc.fr; s=alternc;
 t=1756806660; bh=Zhfjat2bTDR0idCZX1w20FKUBNhekUE1U4eFjbyVXfs=;
 h=From:To:Cc:Subject:Date;
 b=MSJg1GSMTwMBcdmm/RWvujqmgJmr5j52YaYyUpV2zAq9LLx3LIU/hIG2413z9VBIm
 PeBL6gfpMP2J5LK8YbODWCYCxo+x75xiWRm0unXH00oSgPU3lfwZriONNYGPwznuAK
 cfaD5EkCyXBCJUCtoqEs+tFNTbTR824p+2Dj0FaA=
From: =?UTF-8?q?Ana=C3=ABlle=20Cazuc?= <acazuc@acazuc.fr>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Ana=C3=ABlle=20Cazuc?= <acazuc@acazuc.fr>
Subject: [PATCH] util/grub-image: fix riscv32 relocation offset
Date: Tue,  2 Sep 2025 11:50:51 +0200
Message-Id: <20250902095051.2656269-1-acazuc@acazuc.fr>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=80.67.160.88; envelope-from=acazuc@acazuc.fr;
 helo=edna.lautre.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 02 Sep 2025 09:04:25 -0400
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

V2hlbiB1c2luZyBncnViLW1rcmVzY3VlIGZvciBhIHJpc2N2MzIgdGFyZ2V0LCBhbiBpbnZhbGlk
IGltcGxpY2l0CmNhc3Qgb24gdGhlIG9mZnNldCBjYWxjdWxhdGlvbiBwcm9kdWNlcyBhbiBlcnJv
ciBkdXJpbmcgdGhlIHJlbG9jYXRpb24KcHJvY2VzczogZ3J1Yi1ta3Jlc2N1ZTogZXJyb3I6IHRh
cmdldCBYWFggbm90IHJlYWNoYWJsZSBmcm9tIHBjPWZjLgoKVGhpcyBwYXRjaCBhZGRzIGFuIGV4
cGxpY2l0IGludDY0X3QgY2FzdCB0byBjb21wdXRlIHRoZSBvZmZzZXQgYXMgYQo2NGJpdCBzdWJ0
cmFjdGlvbi4KClNpZ25lZC1vZmYtYnk6IEFuYcOrbGxlIENhenVjIDxhY2F6dWNAYWNhenVjLmZy
PgotLS0KIHV0aWwvZ3J1Yi1ta2ltYWdleHguYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2ltYWdl
eHguYyBiL3V0aWwvZ3J1Yi1ta2ltYWdleHguYwppbmRleCA0NDg4NjJiMmUuLjVmYjdlNjk1YyAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLW1raW1hZ2V4eC5jCisrKyBiL3V0aWwvZ3J1Yi1ta2ltYWdl
eHguYwpAQCAtMTM1NCw3ICsxMzU0LDcgQEAgU1VGRklYIChyZWxvY2F0ZV9hZGRycykgKEVsZl9F
aGRyICplLCBzdHJ1Y3Qgc2VjdGlvbl9tZXRhZGF0YSAqc21kLAogCQkgICovCiAKIAkJIHN5bV9h
ZGRyICs9IGFkZGVuZDsKLQkJIG9mZiA9IHN5bV9hZGRyIC0gdGFyZ2V0X3NlY3Rpb25fYWRkciAt
IG9mZnNldCAtIGltYWdlX3RhcmdldC0+dmFkZHJfb2Zmc2V0OworCQkgb2ZmID0gKGdydWJfaW50
NjRfdClzeW1fYWRkciAtIHRhcmdldF9zZWN0aW9uX2FkZHIgLSBvZmZzZXQgLSBpbWFnZV90YXJn
ZXQtPnZhZGRyX29mZnNldDsKIAogCQkgc3dpdGNoIChFTEZfUl9UWVBFIChpbmZvKSkKIAkJICAg
ewotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
