Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5A373D3ABEA
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 18:34:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAZE5-0005W2-LI; Mon, 11 Nov 2024 13:33:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZE0-0005KT-TY
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:21 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tAZDz-0007y8-4E
 for grub-devel@gnu.org; Mon, 11 Nov 2024 13:33:20 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-37d41894a32so2789334f8f.1
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 10:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1731349997; x=1731954797; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=o5iBfXgWwFzVB0RDne5QEjjq5z/cl1ViOP3po7Lb7eQ=;
 b=TDZLtpl9a2IDwCAn4kcTSI/45Fy0e5X20xM8LfcPaz8SWdlDvHdXpCYherww29qDeK
 CTSmKk3S0zwop7d54GtHDYXz/XPXTI2un+uTFaI0Bs49Oi2Tx5PX4Dj37PiAHecRRsJp
 VaDwIwG5LO1MQRY2x/Di7tHnto0qiYF5Vy8NcmcEWjgNdb9y056K1vyvtKMk7cjQMd4B
 3pP/sNMfh2VkdaP00k4UH9NmtIJdAJW6TxF7sq0BSCCtrXJw6KbVDa62xgsZA3PskqFK
 hvRienUstPYM1IfX6Ls25DRAW7eN/Hm7yns/PK396aZK9kKsMu4Hs0qFQlBg5IzlI0ll
 eBeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731349997; x=1731954797;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=o5iBfXgWwFzVB0RDne5QEjjq5z/cl1ViOP3po7Lb7eQ=;
 b=jMzQFtiP2OaWX+T2ZpRiiYfpdrDajCx55aQW9Me+bvNTj3CRRMboNSJJvlw/SMpTZ1
 nVklaNlIGdvku5yof0dkXPW69D091xFz1FnpCQBSSKORnPlKibPKZBQuaI90LMFiv5Dd
 YIXY9XOK9AtSd0FED3lXCCECsLKOC3PNjxEprBJx/BWAPgeSpb8YlZsLfoEHR++wsACO
 sOmE+uteI0lV/Q/KVNFEbMu1AVQuIx+jjqbtOJHbtyTh9Ga44SsWW94PabmnqYZHw0Gm
 gY7Z51HJguSAgznJ1ARrhz/7oyWfpoEM1xSx4brdSAHKXNp+DDdXt6WaklHsnjgY3DcN
 pzwg==
X-Gm-Message-State: AOJu0YwneDhpeDD1KIELUPN3Z/nVZljAsOZv0AfsbbZXYeOlCFFEiwFm
 Fn1cTqGF9OTPLt0GO9y1eayVx7NY4n7nXDCkpc3A8HcYXFc63boqMXveodfXIT2o1TLVx7LHW04
 1BUl4WWrZxqkgjhGNjN8p5nSI7njyfRGq
X-Google-Smtp-Source: AGHT+IGNsWjPU3AMDCfCcq4a5TvWNh0uiJAGRVMBpWEbw45PzMofiwDlxXjNAhSuvGGLI3ezDAltvriiV5YPNLnzN7I=
X-Received: by 2002:a05:6000:1546:b0:37d:47eb:b586 with SMTP id
 ffacd0b85a97d-381f0f40e84mr10608279f8f.4.1731349996688; Mon, 11 Nov 2024
 10:33:16 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Mon, 11 Nov 2024 13:33:05 -0500
Message-ID: <CAOCpoWdBjcJVw5WnhqqiwYqeyFZhAns2P4h03Cqf-mrSbLmtKA@mail.gmail.com>
Subject: [PATCH 4/4 v11] lvm: Add support for cachevol lv
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, 
 Scottie Shore <scottie.shore@gmail.com>
Content-Type: multipart/mixed; boundary="0000000000008902440626a755d6"
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=simonpatp@gmail.com; helo=mail-wr1-x434.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000008902440626a755d6
Content-Type: text/plain; charset="UTF-8"

Mark cachevol lv's as ignored features, which is true
only if they are configured as "writethrough". This patch
does not let grub boot from "writeback" cache-enabled lv's

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/lvm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index abb5b12ae..02e359827 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -811,6 +811,8 @@ grub_lvm_detect (grub_disk_t disk,
            */
           else if (grub_strncmp (p, "cache\"",
                    sizeof ("cache\"") - 1) == 0
+                   || grub_strncmp (p, "cache+CACHE_USES_CACHEVOL\"",
+                   sizeof ("cache+CACHE_USES_CACHEVOL\"") - 1) == 0
                    || grub_strncmp (p, "integrity\"",
                    sizeof ("integrity\"") - 1) == 0)
             {
-- 
2.39.5

--0000000000008902440626a755d6
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0004-lvm-Add-support-for-cachevol-lv.patch"
Content-Disposition: attachment; 
	filename="0004-lvm-Add-support-for-cachevol-lv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m3dctk7i0>
X-Attachment-Id: f_m3dctk7i0

RnJvbSAwYjI0YzkxZGRkYzNhOGVmMDM5ZmQyN2VhZTdmYmVhNTZjMDVhZWU1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IE1vbiwgMTEgTm92IDIwMjQgMTM6MTg6MzkgLTA1MDAKU3ViamVjdDogW1BBVENI
IDQvNF0gbHZtOiBBZGQgc3VwcG9ydCBmb3IgY2FjaGV2b2wgbHYKCk1hcmsgY2FjaGV2b2wgbHYn
cyBhcyBpZ25vcmVkIGZlYXR1cmVzLCB3aGljaCBpcyB0cnVlCm9ubHkgaWYgdGhleSBhcmUgY29u
ZmlndXJlZCBhcyAid3JpdGV0aHJvdWdoIi4gVGhpcyBwYXRjaApkb2VzIG5vdCBsZXQgZ3J1YiBi
b290IGZyb20gIndyaXRlYmFjayIgY2FjaGUtZW5hYmxlZCBsdidzCgpTaWduZWQtb2ZmLWJ5OiBQ
YXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rp
c2svbHZtLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgYi9ncnViLWNvcmUvZGlzay9sdm0uYwppbmRleCBh
YmI1YjEyYWUuLjAyZTM1OTgyNyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKKysr
IGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKQEAgLTgxMSw2ICs4MTEsOCBAQCBncnViX2x2bV9kZXRl
Y3QgKGdydWJfZGlza190IGRpc2ssCiAJCSAgICovCiAJCSAgZWxzZSBpZiAoZ3J1Yl9zdHJuY21w
IChwLCAiY2FjaGVcIiIsCiAJCQkJICAgc2l6ZW9mICgiY2FjaGVcIiIpIC0gMSkgPT0gMAorCQkJ
CSAgIHx8IGdydWJfc3RybmNtcCAocCwgImNhY2hlK0NBQ0hFX1VTRVNfQ0FDSEVWT0xcIiIsCisJ
CQkJICAgc2l6ZW9mICgiY2FjaGUrQ0FDSEVfVVNFU19DQUNIRVZPTFwiIikgLSAxKSA9PSAwCiAJ
CQkJICAgfHwgZ3J1Yl9zdHJuY21wIChwLCAiaW50ZWdyaXR5XCIiLAogCQkJCSAgIHNpemVvZiAo
ImludGVncml0eVwiIikgLSAxKSA9PSAwKQogCQkgICAgewotLSAKMi4zOS41Cgo=
--0000000000008902440626a755d6
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000008902440626a755d6--

