Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4517CC001E0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 06:04:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVQgN-0001Mh-0k; Mon, 14 Aug 2023 02:04:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQgJ-0001ME-Uj
 for grub-devel@gnu.org; Mon, 14 Aug 2023 02:04:00 -0400
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVQgH-0003RJ-7E
 for grub-devel@gnu.org; Mon, 14 Aug 2023 02:03:58 -0400
Received: by mail-vk1-xa2c.google.com with SMTP id
 71dfb90a1353d-48719fc6b18so1379154e0c.1
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 23:03:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691993034;
 x=1692597834; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=fHjyMfcJqRArB0q8GIktK9Ud4Rkat3ApaInKxYMi9so=;
 b=JsSGFI4Z1EPJb57o+/6UpkbNFePgIS8U1/S4MUt0vYn73WWigwM1Wa54EKabu0sr6n
 34H7r9T56wqcrMhueOfGzfnODDsy+03JcE4sosltC8RUYjCAz5QwGqOXZRhRsSP8QsND
 BmYMO5HzupY0WzBCX5lTW8Q0bQ/aWs/0QGZ9TbVd9WjEfISRv/Qq5Jj6KLpCzRl3/acC
 W9S3L2LbI5pzfxbhESmfpftJaUWukmO7hxX4uxRZlGpVSX2uxzASiKgch1EwdATHnCwS
 at75CQDrByj9e+1Ou1w7sYgN24Eo5Wkew89Lih/AUiIpdBweJK88+pdHjSKtjj7hWa+n
 c3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691993034; x=1692597834;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=fHjyMfcJqRArB0q8GIktK9Ud4Rkat3ApaInKxYMi9so=;
 b=fLPKrOhBGfikjF46/uxW1t3rTrmYN8zpksBM3IEwdUybjHatf3QsCkzVyrO7y14wnC
 hMcsBA6V1W9AT1zTChFueSG5CWG2rpBqZ+mjSMV79d86Mtl+ak2nnucap4UKZ2QrEbP+
 lIyyEUsucS5vgDGVbnqgxIngtI6qgXDORX8BXR2rx2ccwGlmL/yTvocGFpqEENIOmnuT
 oe8wXQeel464qMOlbhx8F8nJgl40fIryW9sOk7ElMujr2NbYkx5b9dLkpn+RvLr0izfg
 +DPjQR7+6HdQ0W+MoK61toizFm5wpRcdZfbJMNuw2jvcRve4M8nY+DXM6tLOfnfJxE3v
 ltuw==
X-Gm-Message-State: AOJu0YwurgYP5F0ulvyi8ujioO5WR89rOYKSZUQYa8td3+qIdcy0UtPk
 Ph0xdRT42Xl12OTr5z129D6qHwSIKyL7lQwtVQs=
X-Google-Smtp-Source: AGHT+IGucJ++xqt4G+kVXPwXOmO79nHSCODMqL6MRC+4ugUJwXSWsx4u+wSckFW+UMhgekNIqYRSpA==
X-Received: by 2002:a67:f692:0:b0:447:7d9d:7b67 with SMTP id
 n18-20020a67f692000000b004477d9d7b67mr7888699vso.33.1691993034618; 
 Sun, 13 Aug 2023 23:03:54 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m4-20020a67d584000000b004497b8d01f3sm479242vsj.28.2023.08.13.23.03.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Aug 2023 23:03:53 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] archelp: If path given to grub_archelp_dir is not a directory
 return error
Date: Mon, 14 Aug 2023 01:03:41 -0500
Message-Id: <20230814060341.1858840-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2c;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

U3BlY2lmaWNhbGx5LCByZXR1cm4gR1JVQl9FUlJfQkFEX0ZJTEVfVFlQRSBiZWNhdXNlIHRoaXMg
aXMgd2hhdCBpcwpleHBlY3RlZCBieSB0aGUgbHMgY29tbWFuZCB3aGVuIGl0IGlzIGdpdmVuIGEg
cGF0aCB0byBhIG5vbi1kaXJlY3RvcnkuClRoaXMgZml4ZXMgYSBidWcgd2hlcmUgY2FsbGluZyBs
cyB3aXRoIGEgbGlzdCBvZiBub24tZGlyZWN0b3J5IHBhdGhzCm91dHB1dHMgYSBibGFuayBsaW5l
IGZvciBlYWNoIHN1Y2ggYXJndW1lbnQuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9mcy9hcmNoZWxwLmMg
fCA4ICsrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2ZzL2FyY2hlbHAuYyBiL2dydWItY29yZS9mcy9hcmNoZWxwLmMKaW5kZXgg
OTk4ZGU4OGI4NjVjLi5jMWRjYzYyODU4YTkgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9hcmNo
ZWxwLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2FyY2hlbHAuYwpAQCAtMTgwLDYgKzE4MCwxNCBAQCBn
cnViX2FyY2hlbHBfZGlyIChzdHJ1Y3QgZ3J1Yl9hcmNoZWxwX2RhdGEgKmRhdGEsCiAJICBpZiAo
cCkKIAkgICAgKnAgPSAwOwogCisJICBpZiAoKCpuID09IDApICYmICgobW9kZSAmIEdSVUJfQVJD
SEVMUF9BVFRSX1RZUEUpCisJCQkgICAgIT0gR1JVQl9BUkNIRUxQX0FUVFJfRElSKSkKKwkgICAg
eworCSAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsIE5fKCJub3QgYSBk
aXJlY3RvcnkiKSk7CisJICAgICAgZ3J1Yl9mcmVlIChuYW1lKTsKKwkgICAgICBnb3RvIGZhaWw7
CisJICAgIH0KKwogCSAgaWYgKCgoIXByZXYpIHx8IChncnViX3N0cmNtcCAocHJldiwgbmFtZSkg
IT0gMCkpICYmICpuICE9IDApCiAJICAgIHsKIAkgICAgICBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2lu
Zm8gaW5mbzsKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
