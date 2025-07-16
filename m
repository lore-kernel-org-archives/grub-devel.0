Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72A77C83F27
	for <grub-devel@archiver.kernel.org>; Wed, 16 Jul 2025 08:19:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubxLM-0004u1-8W; Wed, 16 Jul 2025 04:18:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ubx9n-0003FO-Li
 for grub-devel@gnu.org; Wed, 16 Jul 2025 04:06:28 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ubx9l-0007zB-IM
 for grub-devel@gnu.org; Wed, 16 Jul 2025 04:06:27 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4560d176f97so38666895e9.0
 for <grub-devel@gnu.org>; Wed, 16 Jul 2025 01:06:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752653183; x=1753257983; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=WPUU2awmu+9XuIPOgYvguFcqviRRO/Ykankvd3+OTbI=;
 b=ht8qH1etI8ldxCLcpqXHczL/V5lbxRDZDxIPLl69LC7TqpIDidVAOTEmbFsNLndVc4
 ARfI+J0Xk09Qu2hnN8CeDMrr4kHPcS1MT+iZHDGaKFyQRrSGCCKV7qAhrOgUxaVltsWk
 8kgvjPJyetpiqKPe2aOgm3moG7rcLqJvKnwg8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752653183; x=1753257983;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=WPUU2awmu+9XuIPOgYvguFcqviRRO/Ykankvd3+OTbI=;
 b=bDqKxcx3QyEWWujXBxCEb23iGjbLWQFs4bP89Bz0xLO6QlBC2SHXE206ZvAyeMdhyN
 0pO69BzaluydxsI1Ed7FmDp349pWBVp2dYVOSvgqZTL9JNWBMwSKUOAJHd58G1VvGvKx
 ety6OgAMlD5YsxnlSobHIyY1JuOzyzd5l3/WURSr3SB3eH9OR/wgV+73p6WPHq7nYNu3
 zt/MRq3htD2uQ/Aan/R0DUAr05ovao9EwK43nngDviZeH287dn4or6jcVgbeaEHVBYSc
 KCP4lUvj5/of3BV3eWkTacLRV8JsRlRBzczafP7q9VUSfXyo4gQhbZRREzlYFTTLaZcD
 5GbQ==
X-Gm-Message-State: AOJu0YyO4clIKyd7kk0ZqUGdmJfJcceasy2Wq6g+JBNv7A4slyHXHBHQ
 tgUq9v1/0a86LtrE0z//veJCmL/YrUdLk2tHUdP0D7FbzxpDpaunadvZBlSEoEm7wD7hB3V80UF
 w6u0F
X-Gm-Gg: ASbGncuHswd1RtpHY2tRtcKorNRfmXSgpHoKizrPyq/vy4d2SQ3dQK2BG2j0qwuIm9C
 s2uXSnfx111apYk0NxsoTL+jvsOVPbI4yfE8XE1fCehiaQcnZdPmKpq1YB0LEGW5AnE/Ne98M5J
 Zxhnv/VNOOmB9Hbq7PxRyO1LXjVHphk7SA3cog+jKBX1rQro/ui8Av01dXHVDe2eQL1PBWOtfhb
 k/XVt7wACDI2ydD8+C4bou5P4DLP5ff0qly/etlsBpbKnyyEmvf/ELR5UzUVegeFQhnck8sG11J
 gdfRLK9YEGbTxntDJ4EA/vdLqqX4yxmIaZ9Ormf8/J4nr0U+Jvcwm42X2PGvA+1tmgjb4mqCDmV
 qDKZyQlYfPfGgGwjSZkFp0FFLhpgox6jfZOJ1JDY1ekNwtfID4JSYYFpid9Zj4XqoM4+TnAKN30
 AL
X-Google-Smtp-Source: AGHT+IGf66dK4KEtvE2MMomky6hTPk09qD/bB7cOKUs8cCqJZ8UlgW1s9CEpLg+u+w4P4LdZ5RKvRg==
X-Received: by 2002:a05:600c:358e:b0:456:e39:ec1a with SMTP id
 5b1f17b1804b1-45630f7054cmr4257675e9.14.1752653182730; 
 Wed, 16 Jul 2025 01:06:22 -0700 (PDT)
Received: from localhost.localdomain (146.225.6.51.dyn.plus.net.
 [51.6.225.146]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b5e8bd180fsm16927233f8f.2.2025.07.16.01.06.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Jul 2025 01:06:22 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v4] loader/efi/linux: Return correct size from LoadFile
Date: Wed, 16 Jul 2025 09:06:09 +0100
Message-ID: <20250716080611.7476-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbSBVRUZJIHNwZWNpZmljYXRpb25zIDIuMTAsIHNlY3Rpb24gMTMuMi4yLAoiRUZJX0xPQURf
RklMRTJfUFJPVE9DT0wuTG9hZEZpbGUiIChzZWUKaHR0cHM6Ly91ZWZpLm9yZy9zcGVjcy9VRUZJ
LzIuMTAvMTNfUHJvdG9jb2xzX01lZGlhX0FjY2Vzcy5odG1sKSwKZm9yIEJ1ZmZlclNpemU6Cgog
ICAgT24gaW5wdXQgdGhlIHNpemUgb2YgQnVmZmVyIGluIGJ5dGVzLiBPbiBvdXRwdXQgd2l0aCBh
IHJldHVybiBjb2RlCiAgICBvZiBFRklfU1VDQ0VTUywgdGhlIGFtb3VudCBvZiBkYXRhIHRyYW5z
ZmVycmVkIHRvIEJ1ZmZlci4gT24gb3V0cHV0CiAgICB3aXRoIGEgcmV0dXJuIGNvZGUgb2YgRUZJ
X0JVRkZFUl9UT09fU01BTEwsIHRoZSBzaXplIG9mIEJ1ZmZlcgogICAgcmVxdWlyZWQgdG8gcmV0
cmlldmUgdGhlIHJlcXVlc3RlZCBmaWxlLgoKc28gc2V0ICpidWZmZXJfc2l6ZSBjb3JyZWN0bHku
CgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5j
b20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYxOgotIGltcHJvdmVkIGNvbW1pdCBtZXNzYWdlCgpDaGFu
Z2VzIHNpbmNlIHYyOgotIHJldHVybiBzaXplIG9ubHkgZm9yIEVGSV9TVUNDRVNTLgoKQ2hhbmdl
cyBzaW5jZSB2MzoKLSB1c2UgZWxzZSBpbnN0ZWFkIG9mIGNoZWNraW5nIGFnYWluIHN0YXR1cy4K
LS0tCiBncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgMiArKwogMSBmaWxlIGNoYW5nZWQs
IDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4
LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDJjN2M4NzRmMi4uNGY1NTg5
ODYyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTM3Miw2ICszNzIsOCBAQCBncnViX2VmaV9pbml0
cmRfbG9hZF9maWxlMiAoZ3J1Yl9lZmlfbG9hZF9maWxlMl90ICp0aGlzLAogCiAgIGlmIChncnVi
X2luaXRyZF9sb2FkICgmaW5pdHJkX2N0eCwgYnVmZmVyKSkKICAgICBzdGF0dXMgPSBHUlVCX0VG
SV9ERVZJQ0VfRVJST1I7CisgIGVsc2UKKyAgICAqYnVmZmVyX3NpemUgPSBpbml0cmRfc2l6ZTsK
IAogICBncnViX2luaXRyZF9jbG9zZSAoJmluaXRyZF9jdHgpOwogICByZXR1cm4gc3RhdHVzOwot
LSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
