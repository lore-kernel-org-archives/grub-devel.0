Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0147CC7EE30
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 06:43:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUJqO-0007QO-EI; Wed, 25 Jun 2025 02:42:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqI-0007Q1-Kl
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:46 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqC-0007OD-0r
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:44 -0400
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6088d856c6eso2383492a12.0
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 23:42:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750833756; x=1751438556; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=otT9LI75vGy/5CBJKkAuwjR9ur2XllfZvqTIUq3fTrg=;
 b=F7cUeLDICKd0bQ1/KzG4UFl38ajQ3Yvnyrm/6VGnJ6mTTbw7H7wa8Td+75ALVKJ+Gw
 tPeclDZk0b0TjAAZu47v9iCloC6P8lL3sURHW924Xc2O+IlqJsfCVamNi7QrvN3q35GR
 P69FSbA/3Bl7ZR0QXn3Zyet1HDLCsKTclx4cs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750833756; x=1751438556;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=otT9LI75vGy/5CBJKkAuwjR9ur2XllfZvqTIUq3fTrg=;
 b=KLVciwrp6gXjoetCfNGxclqThGJh9qR0xgAUk3XawLlC3LkKKM647vqFi4IuZ4IlnJ
 8hndc7ixSIsWk8DBp8FH/Le8v+12CbPazWCQsGLuI1d+YOQibJWRYFthEPSv+uLCSDZE
 xFd0cWOlisXxgO0qDv8WCRuADMJFzMdlTbCDzkqSM1q/9bPpGBlH15Jpj0u7Zb1RoJmV
 d7TwhABuO1XgTtNq9i5RqfHt+JcTOqSCKURYiA+6qEuGQFdcwS8lmKy3LjOavomPX9uW
 WfC/k5oYKJ9vGduSCUhgaW1mVMLZw772e1UzHuziXQ0uAcjiJC9E4i9/4pRLggsqscj3
 /kpQ==
X-Gm-Message-State: AOJu0YxQZ1Xh7NfMjHtbTc/niM/BGBZ5+mvB41kTQGP1A0S1wZh33VCW
 OWmxPUdiNI/mo7AJIsXVhD2/UWqkOz5YkKE8M0FOHglTj2Te5Q9ya8AekM9bTSmmMplb+fNzNfq
 Eh2YgSIA7cQ==
X-Gm-Gg: ASbGncsthRHc72BPOMsJNTyMQrA+rMTnVD1LjwSU4OO6V6TE6yG7x+8VDpTh/+v9icd
 +eAUuFOdySsq1ba8IOSfWLMhoMAPp/holwrBEVnHzyOJWL8O91VZW4C/RlmkomSjJl7bhb5g+Jt
 mS0bxFI0thGFef9Gvu7bmb15O+CT9ptiFisphb4eFanKaz6a+t5o7pVFfQy/08DkW9z62OHGuvZ
 wY4UeZXICoNCGqpMnJGjBt8D1d3Uj9HXYxF7PyVvmtUmqgLy5YBByz0YvRmsdHhKioYKJnd63X0
 qKbWY0YPwP18dDLFNC4V5NSxFOHD3P84uHnQjeqgVTmkJPpY1NlYobSPcV4P86gZmJ6DukdNMNn
 e5ITqnMVom1VvPMTU+jXh9ueAeg==
X-Google-Smtp-Source: AGHT+IEUfwne7s+xbaxfRz4tmT5K5sN5X9KmVqeBgW+y2k0Qu7DoGqEEeEFp59Z2TKojfOBDbuHFtA==
X-Received: by 2002:a17:907:7faa:b0:ae0:c9d0:c0da with SMTP id
 a640c23a62f3a-ae0c9d0c35dmr402466b.59.1750833755927; 
 Tue, 24 Jun 2025 23:42:35 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ae0a1f704ecsm302430666b.97.2025.06.24.23.42.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Jun 2025 23:42:35 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v3 1/6] loader/efi/linux: Remove useless assignment
Date: Wed, 25 Jun 2025 07:42:22 +0100
Message-ID: <20250625064229.17960-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x52c.google.com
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

SWYgdGhlIGZvbGxvd2luZyBhbGxvY2F0aW9uIGZhaWxzIHRoaXMgd291bGQgbGVhdmUgImxvYWRf
b3B0aW9ucyIKTlVMTCB3aGlsZSAibG9hZF9vcHRpb25zX3NpemUiIG5vdCB2YWxpZC4KSWYgdGhl
IGFsbG9jYXRpb24gc3VjY2VlZCAibG9hZF9vcHRpb25zX3NpemUiIGlzIG92ZXJ3cml0dGVuLgoK
U2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29t
PgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAzICstLQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4
IDc4ZWEwN2NhOC4uYmEyNjhlY2NiIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9s
aW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTIyMyw4ICsyMjMs
NyBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsIGdy
dWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfRklSTVdBUkUsICJtaXNzaW5nIGxvYWRlZF9pbWFnZSBwcm90byIpOwogICAgICAgZ290byB1
bmxvYWQ7CiAgICAgfQotICBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9uc19zaXplID0gbGVuID0K
LSAgICAoZ3J1Yl9zdHJsZW4gKGFyZ3MpICsgMSkgKiBzaXplb2YgKGdydWJfZWZpX2NoYXIxNl90
KTsKKyAgbGVuID0gKGdydWJfc3RybGVuIChhcmdzKSArIDEpICogc2l6ZW9mIChncnViX2VmaV9j
aGFyMTZfdCk7CiAgIGxvYWRlZF9pbWFnZS0+bG9hZF9vcHRpb25zID0KICAgICBncnViX2VmaV9h
bGxvY2F0ZV9hbnlfcGFnZXMgKEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4pKTsKICAgaWYg
KCFsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucykKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
