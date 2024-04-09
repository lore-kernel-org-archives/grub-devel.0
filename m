Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09831C67861
	for <grub-devel@archiver.kernel.org>; Tue,  9 Apr 2024 08:32:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ru6tT-0007gt-2w; Tue, 09 Apr 2024 04:31:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6tP-0007dj-2z
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:47 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ru6tK-0003D2-0z
 for grub-devel@gnu.org; Tue, 09 Apr 2024 04:31:44 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d8743ecebdso33485091fa.1
 for <grub-devel@gnu.org>; Tue, 09 Apr 2024 01:31:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712651500; x=1713256300; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y8sy9dA1lulP5tGv4CuUI8xeKhp4Bb/+zbXPkbUr+0U=;
 b=gXvtyG0aldLsM/zXODiu0nfdx3ealHL5f/C16etjx32u2CfWmkOBoKIW/nnVkk3EeH
 dz0BlgWFOjWr3qfbMpSiJ99VeZBrfE62E9qjO8CoQBRNxpVOrOQ46cs5KPsZzXh19V5+
 rr7jUq2u5CKfFK0fZ4sYNl/K2cbIq3A9gt899tHr3x5058uGrY1xLN09k5ljkjjXesbv
 +QHQQnvxUhQCvXEm7zDyozHw9qVZF31paS9DqLWCGeEDn+MUZZlJByNCyG7BDPDwPm7Q
 AwzLGr4hnKCLVqkS+xoY0off+M0K0jsKR86kvX5WboENkr/B8T9/kPUqvN7BZHLuFAo0
 IKzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712651500; x=1713256300;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Y8sy9dA1lulP5tGv4CuUI8xeKhp4Bb/+zbXPkbUr+0U=;
 b=jj64jr0socJy1I8Bus1jXH4S/fB0okMrVgKgCckabJlLnCDI+e5jYVF02ZUZOktv8v
 3spSaAnum4dgoI9WEFDIcrS7SkRMHrIBQpqmiX5vZP0kv/fzJ3juRjAoFJJITRG7K0N8
 icCuxh6n6MsATQbK2rQ+2rQmOZkhTAdjEGF0I7J5stluUCCFYkSm2VUbvOKk4FFS7O2m
 cfwJdfTNV+rFB3QcTvPBf6LrCn1gW9tkmU6jr4mlY90v6a3BhCQd0U3Xqvj+J4NoFx48
 9ghAVrUH68ZyYe+lQdD+6PN70w3I1upzVkuv17SYHnT4ta8Bn8owckDRyRuV3Bp/LdFM
 Xr3Q==
X-Gm-Message-State: AOJu0YxP+W5+eDtweMfQyK/qbhmGa6cNME+ZScEvCQxAFbB9S6TFGq0J
 5bgMc0cVFtc1nmTbH1VPQWlD9xIIx5Ug5Fskn/xvB+fJoqs03yNvdErvWfx3uxfujU7+bBrJeiH
 t
X-Google-Smtp-Source: AGHT+IESQqEi8kk5eWk8LiprFNGtbHR0VS6BNkYq6zA+ed/mGn9/Dc4TNqYheIC+xLjDaGu2aVemFg==
X-Received: by 2002:a2e:8084:0:b0:2d8:5ca5:6eb1 with SMTP id
 i4-20020a2e8084000000b002d85ca56eb1mr7751132ljg.37.1712651500478; 
 Tue, 09 Apr 2024 01:31:40 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 s25-20020a056a00179900b006ecffb316ccsm7609493pfg.202.2024.04.09.01.31.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Apr 2024 01:31:40 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v10 15/20] tpm2: Implement NV index
Date: Tue,  9 Apr 2024 16:30:47 +0800
Message-Id: <20240409083052.27390-16-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240409083052.27390-1-glin@suse.com>
References: <20240409083052.27390-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=glin@suse.com; helo=mail-lj1-x234.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCkN1cnJlbnRseSB3
aXRoIHRoZSBUUE0yIHByb3RlY3Rvciwgb25seSBTUksgbW9kZSBpcyBzdXBwb3J0ZWQgYW5kCk5W
IGluZGV4IHN1cHBvcnQgaXMganVzdCBhIHN0dWIuIEltcGxlbWVudCB0aGUgTlYgaW5kZXggb3B0
aW9uLgoKTm90ZTogVGhpcyBvbmx5IGV4dGVuZHMgc3VwcG9ydCBvbiB0aGUgdW5zZWFsIHBhdGgu
IGdydWIyX3Byb3RlY3QKaGFzIG5vdCBiZWVuIHVwZGF0ZWQuIHRwbTItdG9vbHMgY2FuIGJlIHVz
ZWQgdG8gaW5zZXJ0IGEga2V5IGludG8KdGhlIE5WIGluZGV4LgoKQW4gZXhhbXBsZSBvZiBpbnNl
cnRpbmcgYSBrZXkgdXNpbmcgdHBtMi10b29sczoKCiAgIyBHZXQgcmFuZG9tIGtleS4KICB0cG0y
X2dldHJhbmRvbSAzMiA+IGtleS5kYXQKCiAgIyBDcmVhdGUgcHJpbWFyeSBvYmplY3QuCiAgdHBt
Ml9jcmVhdGVwcmltYXJ5IC1DIG8gLWcgc2hhMjU2IC1HIHJzYSAtYyBwcmltYXJ5LmN0eAoKICAj
IENyZWF0ZSBwb2xpY3kgb2JqZWN0LiBgcGNycy5kYXRgIGNvbnRhaW5zIHRoZSBQQ1IgdmFsdWVz
IHRvIHNlYWwgYWdhaW5zdC4KICB0cG0yX3N0YXJ0YXV0aHNlc3Npb24gLVMgc2Vzc2lvbi5kYXQK
ICB0cG0yX3BvbGljeXBjciAtUyBzZXNzaW9uLmRhdCAtbCBzaGEyNTY6NywxMSAtZiBwY3JzLmRh
dCAtTCBwb2xpY3kuZGF0CiAgdHBtMl9mbHVzaGNvbnRleHQgc2Vzc2lvbi5kYXQKCiAgIyBTZWFs
IGtleSBpbnRvIFRQTS4KICBjYXQga2V5LmRhdCB8IHRwbTJfY3JlYXRlIC1DIHByaW1hcnkuY3R4
IC11IGtleS5wdWIgLXIga2V5LnByaXYgLUwgcG9saWN5LmRhdCAtaS0KICB0cG0yX2xvYWQgLUMg
cHJpbWFyeS5jdHggLXUga2V5LnB1YiAtciBrZXkucHJpdiAtbiBzZWFsaW5nLm5hbWUgLWMgc2Vh
bGluZy5jdHgKICB0cG0yX2V2aWN0Y29udHJvbCAtQyBvIC1jIHNlYWxpbmcuY3R4IDB4ODEwMDAw
MDAKClRoZW4gdG8gdW5zZWFsIHRoZSBrZXkgaW4gZ3J1YiwgYWRkIHRoaXMgdG8gZ3J1Yi5jZmc6
CgogIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9MHg4MTAwMDAw
MCAtLXBjcnM9NywxMQogIGNyeXB0b21vdW50IC11IDxVVUlEPiAtLXByb3RlY3RvciB0cG0yCgpT
aWduZWQtb2ZmLWJ5OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvdHBtMi9t
b2R1bGUuYyB8IDI1ICsrKysrKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAy
MCBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90
cG0yL21vZHVsZS5jIGIvZ3J1Yi1jb3JlL3RwbTIvbW9kdWxlLmMKaW5kZXggMzY5NDNlNTc4Li5h
NjRjMzRmYjkgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS90cG0yL21vZHVsZS5jCisrKyBiL2dydWIt
Y29yZS90cG0yL21vZHVsZS5jCkBAIC0xMDIyLDEyICsxMDIyLDI3IEBAIHN0YXRpYyBncnViX2Vy
cl90CiBncnViX3RwbTJfcHJvdGVjdG9yX252X3JlY292ZXIgKGNvbnN0IHN0cnVjdCBncnViX3Rw
bTJfcHJvdGVjdG9yX2NvbnRleHQgKmN0eCwKIAkJCQlncnViX3VpbnQ4X3QgKiprZXksIGdydWJf
c2l6ZV90ICprZXlfc2l6ZSkKIHsKLSAgKHZvaWQpY3R4OwotICAodm9pZClrZXk7Ci0gICh2b2lk
KWtleV9zaXplOworICBUUE1fSEFORExFIHNlYWxlZF9oYW5kbGUgPSBjdHgtPm52OworICB0cG0y
a2V5X3BvbGljeV90IHBvbGljeV9zZXEgPSBOVUxMOworICBncnViX2Vycl90IGVycjsKKworICAv
KiBDcmVhdGUgYSBiYXNpYyBwb2xpY3kgc2VxdWVuY2UgYmFzZWQgb24gdGhlIGdpdmVuIFBDUiBz
ZWxlY3Rpb24gKi8KKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl9zaW1wbGVfcG9saWN5X3Nl
cSAoY3R4LCAmcG9saWN5X3NlcSk7CisgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICBn
b3RvIGV4aXQ7CisKKyAgZXJyID0gZ3J1Yl90cG0yX3Byb3RlY3Rvcl91bnNlYWwgKHBvbGljeV9z
ZXEsIHNlYWxlZF9oYW5kbGUsIGtleSwga2V5X3NpemUpOworCisgIC8qIFBvcCBlcnJvciBtZXNz
YWdlcyBvbiBzdWNjZXNzICovCisgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSkKKyAgICB3aGls
ZSAoZ3J1Yl9lcnJvcl9wb3AgKCkpOworCitleGl0OgorICBUUE0yX0ZsdXNoQ29udGV4dCAoc2Vh
bGVkX2hhbmRsZSk7CiAKLSAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX05PVF9JTVBMRU1F
TlRFRF9ZRVQsCi0JCSAgICAgTl8oIk5WIEluZGV4IG1vZGUgaXMgbm90IGltcGxlbWVudGVkIHll
dCIpKTsKKyAgZ3J1Yl90cG0ya2V5X2ZyZWVfcG9saWN5X3NlcSAocG9saWN5X3NlcSk7CisKKyAg
cmV0dXJuIGVycjsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLS0gCjIuMzUuMwoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
