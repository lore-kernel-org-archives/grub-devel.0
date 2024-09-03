Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F06C4CD342F
	for <grub-devel@archiver.kernel.org>; Tue,  3 Sep 2024 08:02:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1slOTw-0007aG-IG; Tue, 03 Sep 2024 04:01:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOTE-000704-J3
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:01:01 -0400
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1slOTB-0004We-7m
 for grub-devel@gnu.org; Tue, 03 Sep 2024 04:00:59 -0400
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-5334c4cc17fso7064202e87.2
 for <grub-devel@gnu.org>; Tue, 03 Sep 2024 01:00:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1725350453; x=1725955253; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Tw0DGSowFv7Ap60diqI9ctjroOcTQuXPiI0k21JSSak=;
 b=lzaPjmiFDcWL2qypW9qrTeKuQrupktEKAQp2e2p8uI6XBgCmIGY1ZC4/ujeSywpBSQ
 29646ag0UCJelh58Pa+uFPJpYGXOZG19opuYxW8//ejgBkT6KkJeXHEyongzvn97KhLz
 iqYe11mm7nRSLUwOJfmu3UzkzLHUGFKM0WOGg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725350453; x=1725955253;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Tw0DGSowFv7Ap60diqI9ctjroOcTQuXPiI0k21JSSak=;
 b=t7fZtuFErUFE2q90L4DlwKw3BQHMmuwBZm522/8yDTA7U78i7WF/RxuXLPLzw1KBxq
 FRKublEooz5v4v/9BNW2JZM7cTxq5SKWzNtJLYatMEgvLBpgcjzJUY6vmUMrE3fSaQkQ
 LzZCHr1uWIlFDO5nBw4quQHLIdp6wy8eJ6kExNiFDziwnM5jDwdYLZS4+AkWZIEIHx+S
 BHlNHGgDgV1SUZh/pLnVaWLbKMgq4hHs1mm2GJ8QHmQ6SUYEAjDc/PUWnB5VmiHHQPLg
 tq5MdYQl3mH0W1mTy5HJHLnU7GnHKfrNAQmyo5NW8QS3kczG08Myjbg+faQIQa0uans5
 OWww==
X-Gm-Message-State: AOJu0YyukIkL8TtvpCEdy5AqRVNX/qFOj6hC980Z1/79E8ydNJAAdoEG
 1faZs1gJKRzSrR1tWPktCcaGmdo3k2pW2Obx4fM34frhmM7xYdduRV1KGara1UthrYzUwSqOKU7
 T
X-Google-Smtp-Source: AGHT+IE/rItLGEHa41YVxvdSagH6jlTC7WRHE2ekB3ALj+uZrE2Cqlute96IIDVQ6yovQMKQssmacw==
X-Received: by 2002:a05:6512:118a:b0:52c:e133:7b2e with SMTP id
 2adb3069b0e04-53546b4b08cmr10454714e87.35.1725350452659; 
 Tue, 03 Sep 2024 01:00:52 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a89891d80fcsm650902966b.181.2024.09.03.01.00.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Sep 2024 01:00:50 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] relocator: Use .quad instead of .long
Date: Tue,  3 Sep 2024 09:00:30 +0100
Message-ID: <20240903080033.2047077-4-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
References: <20240903080033.2047077-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12b;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-lf1-x12b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VXNlZCBhbHNvIGluIG90aGVyIGFzc2VtYmx5IGZpbGVzLgpUaGV5IGFyZSBzaW5nbGUgNjQtYml0
IHZhbHVlcy4KClNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlv
QGNsb3VkLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3g4Nl82NC9yZWxvY2F0b3JfYXNtLlMgfCAx
MiArKysrKystLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDYgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi94ODZfNjQvcmVsb2NhdG9yX2FzbS5T
IGIvZ3J1Yi1jb3JlL2xpYi94ODZfNjQvcmVsb2NhdG9yX2FzbS5TCmluZGV4IGZkOWIyYjQ0ZS4u
MTI3MjhkOGUxIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL3g4Nl82NC9yZWxvY2F0b3JfYXNt
LlMKKysrIGIvZ3J1Yi1jb3JlL2xpYi94ODZfNjQvcmVsb2NhdG9yX2FzbS5TCkBAIC0yNiwyMSAr
MjYsMjEgQEAgVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3JfYmFja3dhcmRfc3RhcnQpCiAJLmJ5dGUJ
MHg0OAogCS5ieXRlCTB4YjgKIFZBUklBQkxFKGdydWJfcmVsb2NhdG9yX2JhY2t3YXJkX2Rlc3Qp
Ci0JLmxvbmcJMCwgMAorCS5xdWFkCTAKIAltb3ZxCSVyYXgsICVyZGkKIAogCS8qIG1vdiBpbW02
NCwgJXJheCAqLwogCS5ieXRlCTB4NDgKIAkuYnl0ZQkweGI4CiBWQVJJQUJMRShncnViX3JlbG9j
YXRvcl9iYWNrd2FyZF9zcmMpCi0JLmxvbmcJMCwgMAorCS5xdWFkCTAKIAltb3ZxCSVyYXgsICVy
c2kKIAogCS8qIG1vdiBpbW02NCwgJXJjeCAqLwogCS5ieXRlCTB4NDgKIAkuYnl0ZQkweGI5CiBW
QVJJQUJMRShncnViX3JlbG9jYXRvcl9iYWNrd2FyZF9jaHVua19zaXplKQotCS5sb25nCTAsIDAK
KwkucXVhZAkwCiAKIAlhZGQJJXJjeCwgJXJzaQogCWFkZAklcmN4LCAlcmRpCkBAIC02MiwyMSAr
NjIsMjEgQEAgVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3JfZm9yd2FyZF9zdGFydCkKIAkuYnl0ZQkw
eDQ4CiAJLmJ5dGUJMHhiOAogVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0b3JfZm9yd2FyZF9kZXN0KQot
CS5sb25nCTAsIDAKKwkucXVhZAkwCiAJbW92cQklcmF4LCAlcmRpCiAKIAkvKiBtb3YgaW1tNjQs
ICVyYXggKi8KIAkuYnl0ZQkweDQ4CiAJLmJ5dGUJMHhiOAogVkFSSUFCTEUoZ3J1Yl9yZWxvY2F0
b3JfZm9yd2FyZF9zcmMpCi0JLmxvbmcJMCwgMAorCS5xdWFkCTAKIAltb3ZxCSVyYXgsICVyc2kK
IAogCS8qIG1vdiBpbW02NCwgJXJjeCAqLwogCS5ieXRlCTB4NDgKIAkuYnl0ZQkweGI5CiBWQVJJ
QUJMRShncnViX3JlbG9jYXRvcl9mb3J3YXJkX2NodW5rX3NpemUpCi0JLmxvbmcJMCwgMAorCS5x
dWFkCTAKIAogCS8qIEZvcndhcmQgY29weS4gICovCiAJY2xkCi0tIAoyLjQ2LjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
