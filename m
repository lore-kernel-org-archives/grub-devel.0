Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8E80CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 13:06:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utQgq-0003Tg-M3; Tue, 02 Sep 2025 09:04:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <acazuc@acazuc.fr>) id 1utOE6-00049T-BC
 for grub-devel@gnu.org; Tue, 02 Sep 2025 06:26:58 -0400
Received: from mx.lautre.net ([80.67.160.89] helo=erza.lautre.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <acazuc@acazuc.fr>) id 1utOE4-0000LT-4V
 for grub-devel@gnu.org; Tue, 02 Sep 2025 06:26:58 -0400
Received: from localhost.localdomain (ftth-0-205.aquilenet.fr [46.231.240.205])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by erza.lautre.net (Postfix) with ESMTPSA id CFDFBEDFF7;
 Tue,  2 Sep 2025 12:26:51 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=acazuc.fr; s=alternc;
 t=1756808812; bh=V1jdkhas49+jZ+EoW9S+RMpdmrDK55XjfBuhbh8vVV8=;
 h=From:To:Cc:Subject:Date;
 b=HdEO/UYyDhJXjiOI4sHYJgHNswFVB3yKBdTcR1g4DzWvNDVExBrXr3iA42ewrCDbJ
 TGk5v95rmgCbVrzAVJDPBclCYng1n3DjOcUxLPmFr5BFNH/vGYuVArZfvWbqyG7NGQ
 nSWd/KY9/UpSkewmCu3k/EapnZeQ74HvzsWf4AyI=
From: =?UTF-8?q?Ana=C3=ABlle=20Cazuc?= <acazuc@acazuc.fr>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Ana=C3=ABlle=20Cazuc?= <acazuc@acazuc.fr>
Subject: [PATCH] b64dec: use grub_size_t for function definition
Date: Tue,  2 Sep 2025 12:26:44 +0200
Message-Id: <20250902102644.2735992-1-acazuc@acazuc.fr>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=80.67.160.89; envelope-from=acazuc@acazuc.fr;
 helo=erza.lautre.net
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

T24gc29tZSB0YXJnZXRzLCBzaXplX3QgYW5kIGdydWJfc2l6ZV90IG1heSBub3QgYmUgdGhlIHNh
bWUgdHlwZQoodW5zaWduZWQgbG9uZyAvIHVuc2lnbmVkIGludCkKVGhpcyBicmVha3MgdGhlIGNv
bXBpbGF0aW9uIGJlY2F1c2UgdGhlIGRlZmluaXRpb24gb2YgZ3BncnRfYjY0ZGVjX3Byb2MKZGlm
ZmVycyBmcm9tIGl0cyBkZWNsYXJhdGlvbgpGaXggaXQgYnkgdXNpbmcgZ3J1Yl9zaXplX3QgaW4g
dGhlIGRlZmluaXRpb24gcHJvdG90eXBlCgpTaWduZWQtb2ZmLWJ5OiBBbmHDq2xsZSBDYXp1YyA8
YWNhenVjQGFjYXp1Yy5mcj4KLS0tCiBncnViLWNvcmUvbGliL2I2NGRlYy5jIHwgNCArKy0tCiAx
IGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvYjY0ZGVjLmMgYi9ncnViLWNvcmUvbGliL2I2NGRlYy5jCmluZGV4
IDg2OGQ5ODU2OC4uNzY5Y2FiZGE0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2I2NGRlYy5j
CisrKyBiL2dydWItY29yZS9saWIvYjY0ZGVjLmMKQEAgLTEwMCw4ICsxMDAsOCBAQCBfZ3BncnRf
YjY0ZGVjX3N0YXJ0IChjb25zdCBjaGFyICp0aXRsZSkKIC8qIERvIGluLXBsYWNlIGRlY29kaW5n
IG9mIGJhc2UtNjQgZGF0YSBvZiBMRU5HVEggaW4gQlVGRkVSLiAgU3RvcmVzIHRoZQogICAgbmV3
IGxlbmd0aCBvZiB0aGUgYnVmZmVyIGF0IFJfTkJZVEVTLiAqLwogZ3BnX2Vycl9jb2RlX3QKLV9n
cGdydF9iNjRkZWNfcHJvYyAoZ3BncnRfYjY0c3RhdGVfdCBzdGF0ZSwgdm9pZCAqYnVmZmVyLCBz
aXplX3QgbGVuZ3RoLAotICAgICAgICAgICAgICAgICAgICBzaXplX3QgKnJfbmJ5dGVzKQorX2dw
Z3J0X2I2NGRlY19wcm9jIChncGdydF9iNjRzdGF0ZV90IHN0YXRlLCB2b2lkICpidWZmZXIsIGdy
dWJfc2l6ZV90IGxlbmd0aCwKKyAgICAgICAgICAgICAgICAgICAgZ3J1Yl9zaXplX3QgKnJfbmJ5
dGVzKQogewogICBlbnVtIGRlY29kZXJfc3RhdGVzIGRzID0gc3RhdGUtPmlkeDsKICAgdW5zaWdu
ZWQgY2hhciB2YWwgPSBzdGF0ZS0+cmFkYnVmWzBdOwotLSAKMi4zOS41CgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
