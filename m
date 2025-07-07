Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51478C83F07
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 08:48:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYhW3-0006gg-NT; Mon, 07 Jul 2025 04:47:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uYhW1-0006fe-Nt
 for grub-devel@gnu.org; Mon, 07 Jul 2025 04:47:57 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uYhVz-0004ur-Rg
 for grub-devel@gnu.org; Mon, 07 Jul 2025 04:47:57 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-451d7b50815so22393225e9.2
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 01:47:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1751878073; x=1752482873; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=1+zu5SWh5UsMqLznbN+fT9WS0eKWveG/DWjHHCLvwHI=;
 b=llGymiRgmY1RC5HnQeuPL0pHplJpcuIP5ln5wwmEyJfu/0gEHg9VnK5yWZkhng5zld
 48GU0r189eyA3p/pjhcUds7LhNOyIuZqG4zcVNrKEQPYtUgKVzoE+LavAm3xBkxplIJM
 p0XregMQXi7DNbzhD8/EFc78n9eFG1UdmOhu4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751878073; x=1752482873;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=1+zu5SWh5UsMqLznbN+fT9WS0eKWveG/DWjHHCLvwHI=;
 b=SS+MalSL3lN3L/bIU1zo7txLiDCksej+MLxz1ZfKKqoXjtUYQ7RCsUFh3HjNPOVaXj
 G6i6RjScv7tavWjvxXeQNjuQJ9SMmwZUZr/xWy8PAM0LsaiFxWE422800EVeXkWSUPAv
 mNXxrjxb5Giy/ZAXjKZ0jWF5VUOFgCVboizzJusgqDEuX/t+72f7ZivNfmd4EIWpC6h2
 +74zFrYGYRN3HoNGDgvb/f6eildD0HjzXJSVmfcchU02AxuwVklndXlfxt7AkeyIsuEH
 ADWdf8DRsgCeMCFgEB2JIizasRZcs73YwL37aKdajlraMARD+EYqCR4oi6d5X642jEQI
 El2A==
X-Gm-Message-State: AOJu0Yxlvila65Cm/RyGfXiYtqGdbNDYJwRCp6T7qSs+p4wPtXVx+VKQ
 6rxDhG/T5oeqjfpWefaGQORLCAqxLFF3mRPVfgo9Olre+sSLLIspTrkc6xoUA+R9pQHn+WKhifg
 ETqztBYg=
X-Gm-Gg: ASbGncvmnURd/bDSCHZt2NvcYi4JU5bv3MzDEw0GtjjaCbu8PFMBItSYU9eTi2FhOKC
 IUBHVYGp1a5Bij+E+oQ65NnvCnxsnPvanlKue0p6TuLOeqX84pVyl0CndvlYfN7EG6c7sOzF9f4
 F3NwOk/7mh1uthrO1Jo2sArQp6koIzkWUW37h83Fl8UWoE8u0BcEjN+bgFr6v8FFDR7pgQqXqQb
 0LIJA0zI0+qYRRIslrca96QZ8SljKVoxlMkN7wi1I2nfNFT7gasKkccKFz/nx5dLEcv6HQUoQG1
 RJdrasB0lzN+TWOEQuepZ/xBECWGfZZI57MWSqHwtZnVvQWPQm6ba6Tv/EBVIMqZzYWrdNMvWi6
 RFnJR7vsbPwqgR6aswd9UNgg+LwY7LQ==
X-Google-Smtp-Source: AGHT+IH3KIAzmk01jpKxih0cfKF6NxT1VwupqQTUghxDpyAoIWvhxQ1twO83hENNwvRABwGMitfo8w==
X-Received: by 2002:a05:600c:4452:b0:450:d012:df85 with SMTP id
 5b1f17b1804b1-454b5d08af0mr113174515e9.18.1751878073355; 
 Mon, 07 Jul 2025 01:47:53 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454a9bcececsm134316195e9.23.2025.07.07.01.47.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 01:47:52 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2] arm64/xen: Consider alignment calling
 grub_arch_efi_linux_boot_image
Date: Mon,  7 Jul 2025 09:47:40 +0100
Message-ID: <20250707084742.60178-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wm1-x331.google.com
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
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIFhlbiBpbWFnZSBpcyBsb2FkZWQgYWxpZ25tZW50LCBub3QgYWx3YXlzIGF0ICJzdGFydCIu
CgpTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5j
b20+Ci0tLQpDaGFuZ2VzIHNpbmNlIHYxOgotIGluZGVudGF0aW9uIGNoYW5nZXMKLS0tCiBncnVi
LWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgfCA4ICsrKysrLS0tCiAxIGZpbGUgY2hhbmdl
ZCwgNSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jv
b3QuYwppbmRleCA4ZGIxZDlkYjAuLjBkNTNiYzdmZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xv
YWRlci9hcm02NC94ZW5fYm9vdC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jv
b3QuYwpAQCAtMjQ3LDEzICsyNDcsMTUgQEAgZmFpbDoKIHN0YXRpYyBncnViX2Vycl90CiB4ZW5f
Ym9vdCAodm9pZCkKIHsKKyAgZ3J1Yl9hZGRyX3Qgc3RhcnQ7CisKICAgZ3J1Yl9lcnJfdCBlcnIg
PSBmaW5hbGl6ZV9wYXJhbXNfeGVuX2Jvb3QgKCk7CiAgIGlmIChlcnIpCiAgICAgcmV0dXJuIGVy
cjsKIAotICByZXR1cm4gZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlICh4ZW5faHlwZXJ2
aXNvci0+c3RhcnQsCi0JCQkJCSAgeGVuX2h5cGVydmlzb3ItPnNpemUsCi0JCQkJCSAgeGVuX2h5
cGVydmlzb3ItPmNtZGxpbmUpOworICBzdGFydCA9IHhlbl9ib290X2FkZHJlc3NfYWxpZ24gKHhl
bl9oeXBlcnZpc29yLT5zdGFydCwgeGVuX2h5cGVydmlzb3ItPmFsaWduKTsKKyAgcmV0dXJuIGdy
dWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoc3RhcnQsIHhlbl9oeXBlcnZpc29yLT5zaXpl
LAorCQkJCQkgeGVuX2h5cGVydmlzb3ItPmNtZGxpbmUpOwogfQogCiBzdGF0aWMgdm9pZAotLSAK
Mi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
