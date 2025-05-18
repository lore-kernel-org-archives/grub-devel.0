Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 10C14C3ABC9
	for <grub-devel@archiver.kernel.org>; Sun, 18 May 2025 19:48:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uGjz1-0000x7-PC; Sun, 18 May 2025 15:47:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uGjyz-0000wn-SV
 for grub-devel@gnu.org; Sun, 18 May 2025 15:47:37 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uGjyy-0008Ma-DV
 for grub-devel@gnu.org; Sun, 18 May 2025 15:47:37 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3a1d8c09674so2449242f8f.1
 for <grub-devel@gnu.org>; Sun, 18 May 2025 12:47:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747597654; x=1748202454; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=MuUTwvBw7Qqub4/3rhJGL3kufDzSE9yl1lD1pm9lWVM=;
 b=MCtkoln4PSatKrRyf7wo4ruw4lZIepZBZjm61ExSky+vr7DJ5ZH3FXTCXGno5J/oQD
 N2L4d0xjNoWVYMY58h6/YA8pah9qCJFjzNkc3zeD71lbsL+ejL6gRRzkg9fnvlHsEc9q
 YBuR1f/i5Cm9S80I5PxjFmiFkYay6Oe4FCiscFyFVHOQHFKUslP7clR+x34KrFZK19Qr
 Pz+jXgQbzB57srWcn/2KTTfSs/aD8z/YcyB5wqCltsVp2lKj6XrjRnddKXHfiX/SLKXR
 5XQ46h3ZB8HNNslPSX0gYVtLQHu6JSqfS1ZJ2QtlwS0aKeSwSIslMXOpr/72RGBhDkmx
 e8pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747597654; x=1748202454;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=MuUTwvBw7Qqub4/3rhJGL3kufDzSE9yl1lD1pm9lWVM=;
 b=OBI0piJXUSu2FdNEabANkfvPPsBQt0i3FsCQkySTkowVnrD5+Utv0WWTwOvujVLEqs
 eZZtiX0Nxtgc3JRSVb2IPOZlmLz9waPadgj2CkixFxNF4f6ET1cQxJKbxM9qeB1Ge3pd
 rbPZk2ex2CjOvQccBBbKwuUmEjQCmVQ9LehEuDxopqgIbH6qrzL5phfob5cBYw0TgvpO
 Jic34tzmsOJUV6FXbJ6/a+qF73BeDv/6ysqK/+mWEpNjqLsczgctZ6h8Y1muDlp5ijT/
 Jvhgx5pXhJfDSV+vWC7/AVH+BiFxwb0Hdf9TdamX0yYVp3Nzu5GvNNKKNqtOFC+wO+lp
 s1ZQ==
X-Gm-Message-State: AOJu0YyqxVOp6IeryZjBiFbfELrEznSct+Al39qSFCFIXJBAXT0qukBd
 6M1Z1JODKOugMvd5vD6TbQE3yf77jmDWMdxiUiTF44ioUuoaG9rYDpAyWlXhng==
X-Gm-Gg: ASbGncsP5PeE70i3vpT3qgmicnCOuJcJ387Zv/uA1j2Z+nGk4nVYoI5XvFtny0QY9Wk
 qYv9JqnlEvBsTTJQXucQthE17VCr03lDnChH/u9qQVJrMkcNy9Grw6Ur8aD9GOPQQxcWYPM6GNg
 e1h1ztx65wfH2k80EHzn0Lv/dc0NAR84aKHs8I8znMi7JnQWyFHTgbVpkxK10c7nRwOJwNXdQkN
 Gdrth0EA+PjuEp76ILQTw16+OvAReGEl0+vYIl1s4Gv1ZoxkcuxyfoVk+jaXGdnpGHQK97vtbVr
 pQg1Wc4LlYTjbB83sZpWDymZLRZSUH6ZGYED92YwqeLkbeWpOpydVbK6P7iatlwh8w==
X-Google-Smtp-Source: AGHT+IHh742h1L61cWngWFZqiopTiburviMbAEbXKgNUxEyq/xKFp3NQvH508uUd+JMTYuhqcqtwZA==
X-Received: by 2002:a05:6000:2911:b0:3a3:6bc1:f1e7 with SMTP id
 ffacd0b85a97d-3a36bc1f466mr2091459f8f.52.1747597654108; 
 Sun, 18 May 2025 12:47:34 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a35ca4d1dfsm10438962f8f.18.2025.05.18.12.47.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 May 2025 12:47:33 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH 1/2] include/efi/api: Complete UEFI status codes
Date: Sun, 18 May 2025 19:46:55 +0000
Message-ID: <20250518194706.1520-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x432.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkFzIHRoZSB0aGUgY3VycmVu
dCBzcGVjIFVFRkkgMi4xMSBhZGQgcmVtYWluaW5nIHN0YXR1cyBjb2Rlcy4gVGhlIGZpcnN0CnBh
dGNoIHNldCBvZiB0aGlzIHNlcmllcyBhY2NvdW50cyBmb3IuCgpTaWduZWQtb2ZmLWJ5OiBLaGFs
aWQgQWxpIDxraGFsaWlkY2FsaXlAZ21haWwuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9lZmkvYXBp
LmggfCA2ICsrKysrKwogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCmluZGV4
IGI2ODZlOGFmZS4uNWY0YzI4NThkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpL2FwaS5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKQEAgLTYzMiw2ICs2MzIsMTIgQEAgdHlwZWRl
ZiBncnViX2VmaV91aW50bl90IGdydWJfZWZpX3N0YXR1c190OwogI2RlZmluZSBHUlVCX0VGSV9J
TkNPTVBBVElCTEVfVkVSU0lPTglHUlVCX0VGSV9FUlJPUl9DT0RFICgyNSkKICNkZWZpbmUgR1JV
Ql9FRklfU0VDVVJJVFlfVklPTEFUSU9OCUdSVUJfRUZJX0VSUk9SX0NPREUgKDI2KQogI2RlZmlu
ZSBHUlVCX0VGSV9DUkNfRVJST1IJCUdSVUJfRUZJX0VSUk9SX0NPREUgKDI3KQorI2RlZmluZSBH
UlVCX0VGSV9FTkRfT0ZfTUVESUEgR1JVQl9FRklfRVJST1JfQ09ERSgyOCkKKyNkZWZpbmUgR1JV
Ql9FRklfRU5EX09GX0ZJTEUgR1JVQl9FRklfRVJST1JfQ09ERSgzMSkKKyNkZWZpbmUgR1JVQl9F
RklfSU5WQUxJRF9MQU5HVUFHRSBHUlVCX0VGSV9FUlJPUl9DT0RFKDMyKQorI2RlZmluZSBHUlVC
X0VGSV9DT01QUk9NSVNFRF9EQVRBIEdSVUJfRUZJX0VSUk9SX0NPREUoMzMpCisjZGVmaW5lIEdS
VUJfRUZJX0lQX0FERFJFU1NfQ09ORkxJQ1QgR1JVQl9FRklfRVJST1JfQ09ERSgzNCkKKyNkZWZp
bmUgR1JVQl9FRklfSFRUUF9FUlJPUiBHUlVCX0VGSV9FUlJPUl9DT0RFKDM1KQogCiAjZGVmaW5l
IEdSVUJfRUZJX1dBUk5fVU5LTk9XTl9HTFlQSAlHUlVCX0VGSV9XQVJOSU5HX0NPREUgKDEpCiAj
ZGVmaW5lIEdSVUJfRUZJX1dBUk5fREVMRVRFX0ZBSUxVUkUJR1JVQl9FRklfV0FSTklOR19DT0RF
ICgyKQotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
