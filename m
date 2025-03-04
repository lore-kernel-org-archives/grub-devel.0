Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA05EC282D9
	for <grub-devel@archiver.kernel.org>; Tue,  4 Mar 2025 18:48:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tpXIN-0004d2-JP; Tue, 04 Mar 2025 13:47:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tpXIJ-0004bk-G7
 for grub-devel@gnu.org; Tue, 04 Mar 2025 13:47:07 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tpXIB-0006vQ-Ex
 for grub-devel@gnu.org; Tue, 04 Mar 2025 13:47:06 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-43bcc04d4fcso7343905e9.2
 for <grub-devel@gnu.org>; Tue, 04 Mar 2025 10:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1741114015; x=1741718815; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=PNZavBuZfboLg2Xi0CA0mf6iA7la2vG+Sbc4+XERRug=;
 b=Cxm2WQUjcgINAt5ri3OU26/XLE1W38VYHFFxDMo/jYO0NfgyxWPmSUiTXwLWu3sq0T
 Ioi0BFRfwumIzKOVX9FkB2AdSHiKg3kI+fhlxTAIx7rReAqIF9DkBK97QjEzSxeMxrHu
 rxDn8tN7l1ZEuJdbCiBsyYYJqmDJ2dXBHymyr6T5DeivJP1bjaSLKZ5doCprRYLrgD1m
 k9DMnsMrM0nFD/0hw+XDmLWz47tHiZnCiWzCFjUhLHW5ywONeYd7tvU1aF/jCp/dDjOS
 G0PhBh0KnlGfHaxhSxz/jU8O+XZg/iHa3eDPU5x/dP/SszGTmIkcR6Qo4fb3RZnGbypX
 jhpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741114015; x=1741718815;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PNZavBuZfboLg2Xi0CA0mf6iA7la2vG+Sbc4+XERRug=;
 b=qISX8sQCeenbrnjUtFK9tphgA+Pzm8ZcHR2AuL7x1GuatQFIEIRipbZ+w8UGYp5klt
 AjZKXZSWpTS5BDhqMi20WPnl8GS6bhdmGNP9+/khPQsUjccFbAKm5uSF4OEx/MLozFbt
 DeCDPk7DEF6u6PpPsUnQVayk/xD+5o79E3xLsxQMNOxirubObh5rysJj1d+NoF91pjeS
 N3Sz5TRiBmWkxApgGa06fZn12/UCgk6YHgmbB+C62+j99OSWpbceBRJJmzokPoYQz3DQ
 fX6EQ2sprR5AsF+xRP75qV2PKT9ouuWOrrifMzYTtwsCMKanePp0kU4psb1G3L2F5/2J
 s5ug==
X-Gm-Message-State: AOJu0YxgUzOwZK4oilgRjKLY41eBKNBg9e6agA5pK/8wZuV5tZzMRldd
 Rll5rqIPkda7rVfR2LWJsnQrkYpmnE173t5Eh/6W8dUqNuipfsZI1MBqLw==
X-Gm-Gg: ASbGncuJ0wYe1tDhlVWIoKjc5ouR9dXWPlPk0W0fgnYByOcwwqjoV1W0tJU5gMnFPmq
 uKg4OtLVfwpkq1ibvBKhEaIvBZdJjcaQiAWc6bivPX0zt6ZvDoT/BA5EMmc2drbLCj+hal/snW+
 8+KTTq1tqh/SLvY81YC4sE9BHjHfYYjTZByn+LUsPD80m2LPwsNUmFTRlGi64YynTziUd5l6oEw
 GhyL5oNFQe8LYHJS6wW3FBaGJYnc8uW9euH+peLMt0YJubGk5roQ+k/6+ymkTGBDddhO2AeJ+Is
 aHKnYtYmSyT6J9H8nUUimcp2CCDwoGFKS3pYpA==
X-Google-Smtp-Source: AGHT+IGY6LaU16iQpBD4fu9q5UVSbfiX+aHr5GnoaIv+KAgoO7ePRzNz//tmOFuo93Sqw/dtwUDY6w==
X-Received: by 2002:a5d:6c6a:0:b0:391:80f:8051 with SMTP id
 ffacd0b85a97d-391080f8268mr10430903f8f.21.1741114014866; 
 Tue, 04 Mar 2025 10:46:54 -0800 (PST)
Received: from localhost ([5.165.168.146]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43aba5871f4sm242734175e9.39.2025.03.04.10.46.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 04 Mar 2025 10:46:54 -0800 (PST)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2] bsd: Fix type passed for the kernel
Date: Tue,  4 Mar 2025 21:46:30 +0300
Message-ID: <20250304184641.203917-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

RnJlZUJTRCBsb2FkZXIgYWx3YXlzIHBhc3NlcyAiZWxmIGtlcm5lbCIuIFdlIGN1cnJlbnRseSBw
YXNzCiJlbGY2NCBrZXJuZWwiIHdoZW4gbG9hZGluZyA2NC1iaXQga2VybmVsLiAtQ1VSUkVOVCAo
SEVBRCkga2VybmVsCmFjY2VwdHMgb25seSAiZWxmIGtlcm5lbCIsIG9sZGVyIGtlcm5lbCBhY2Nl
cHRzIGVpdGhlci4KClRlc3RlZCB3aXRoIEZyZWVCU0QgYW5kIERyYWdvbkZseUJTRAoKUmVmZXJl
bmNlOiBodHRwczovL2NnaXQuZnJlZWJzZC5vcmcvc3JjL2NvbW1pdC8/aWQ9YjcyYWU5MDBkNDM0
ODExODgyOWZlMDRhYmRjMTFiNjIwOTMwYzMwZgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2Vy
YmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2Jz
ZC5jIHwgNCArLS0tCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDMgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2JzZC5jIGIvZ3J1Yi1jb3Jl
L2xvYWRlci9pMzg2L2JzZC5jCmluZGV4IGRkMTAyNGQ0Yi4uYWM3MGRkZThjIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbG9hZGVyL2kzODYvYnNkLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2
L2JzZC5jCkBAIC0xODc2LDkgKzE4NzYsNyBAQCBncnViX2NtZF9mcmVlYnNkIChncnViX2V4dGNt
ZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkgIGdydWJfZmlsZV90
IGZpbGU7CiAJICBpbnQgbGVuID0gaXNfNjRiaXQgPyA4IDogNDsKIAotCSAgZXJyID0gZ3J1Yl9m
cmVlYnNkX2FkZF9tZXRhX21vZHVsZSAoYXJndlswXSwgaXNfNjRiaXQKLQkJCQkJICAgICAgPyBG
UkVFQlNEX01PRFRZUEVfS0VSTkVMNjQKLQkJCQkJICAgICAgOiBGUkVFQlNEX01PRFRZUEVfS0VS
TkVMLAorCSAgZXJyID0gZ3J1Yl9mcmVlYnNkX2FkZF9tZXRhX21vZHVsZSAoYXJndlswXSwgRlJF
RUJTRF9NT0RUWVBFX0tFUk5FTCwKIAkJCQkJICAgICAgYXJnYyAtIDEsIGFyZ3YgKyAxLAogCQkJ
CQkgICAgICBrZXJuX3N0YXJ0LAogCQkJCQkgICAgICBrZXJuX2VuZCAtIGtlcm5fc3RhcnQpOwot
LSAKMi40OC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
