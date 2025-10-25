Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A740CCF9E3
	for <grub-devel@archiver.kernel.org>; Sat, 25 Oct 2025 15:54:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCgae-0006gZ-Nt; Sat, 25 Oct 2025 11:54:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgab-0006eP-Ml
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:57 -0400
Received: from mail-qv1-xf36.google.com ([2607:f8b0:4864:20::f36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vCgaZ-00017g-Ve
 for grub-devel@gnu.org; Sat, 25 Oct 2025 11:53:57 -0400
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-7ea50f94045so42414016d6.1
 for <grub-devel@gnu.org>; Sat, 25 Oct 2025 08:53:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1761407634; x=1762012434; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vu4AdGMk9unaEsB3MIkf4DH37/vp1KHYKdW/iSm/8JM=;
 b=Bfec0pAm38p4D+51CSWxl34AW8m4re/A67ItvdUFDfnOMKkQeWWXZeg/Ek3rV72Zru
 6wPX8nLo6taGkSK9eBLr5Ls7YbZ+BVVto2OypoA+HEyE//162gJZ4l9m3CAcfQFcttV9
 qXSrCHyVgrY/YIdFsF5T5XfllcgXobOp/pGwwdHwbf/8SH9A4CLPaJk6quScGhmLbfD0
 9tUbcQLLidIS6uoPS4vSmgn4kzXsziX/RSWXPocGtli8wlnOKRd22pYwNn9JskhSaajK
 wIEFuHtaUpQeQJl3I4uIYx05/KZ6Js85Jzjacq8nTnc1tGr6GY6ah2nX5ch/uvluiOfR
 j88g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761407634; x=1762012434;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vu4AdGMk9unaEsB3MIkf4DH37/vp1KHYKdW/iSm/8JM=;
 b=dmBsxskbrXcJ8x6sPgxMDvQAUQh8qasvVNNOi6YLHfqhxZWp2+YXCEVPEJPmcazYms
 qxAXGPth4uTdhnf0R8YhZ8Z1oetJdTFcGEAAYyq+eSkOavCgUGKw70WpS8q7/PXD3o8Y
 gtdw1CoPXWSMnIBM4YRYesl29bRD5K120iCHdii3kGFODlOZewbNUBrKyl/HrUmHEduN
 BPLPDBNu8CKGHyc7kj2tcSEwjOQLgEhuvqirdExryfkhYIJdIVD9pbe0imiCyw0NjxDV
 QvXZnzr0U42VaSTgSl0Zo3t/T5IwfWclqVZs3SAOfVDyqIaHG3K2rs1wMtIKbhhkVo1v
 a33w==
X-Gm-Message-State: AOJu0YyTxlX1E8BzkTi5bssZVdo7jCG5ck9uwtJXDjWy8P/3tNCVA1Qq
 JMWhevoyfrLSDMN23ucsgXDxViXxgKCQozQtdCHi298nMHYweIbBg8ccGbZlBaxS
X-Gm-Gg: ASbGncuD+/sqU+Q1D0gEyX9THloiviFvyfo4JgKnFQxSbT60MNNoVEdhM9CSzUxGD77
 HVIYCOYleDv3WKFfZxqG+aNBxJl5Wa9ZbvQ51LzLyGiHUD5A+3KeZdQMx5LDKvfxFvacDlTmu6E
 IJA8QwQefax3MU7bpXR1PgEIZtLSVk5ywl1DOgODfu2nAFpQOL1w2nsbL0g+ssJbsbHHTbywTZX
 a/7bm80Mgzjt16xxzS3o3QJhm7MAfuVQt0U7ZzWtB8Cx+sv19R74Wk9+y4bczPUDcPFk+5mwZQw
 zKarjeVeJlq1b7cIVdk+Cxhpe3knzcsMReJ0W+qRJuQ+jOyfBrOxOnEbAnpTMM+jZSnohrwrUCM
 NCCB1S6X8yYjGq2g3Xbfk+zROLHsv6dUvzgSEvB8w7mj/mcDG9AM2C7GzDmnpunLse6X7wn4TZI
 sSCsLu4G0Q/mxZAN9Bl5/jEahGxmi/85riV1L3LuUp4JO8rnV3fyBxLssv+tMjXMU7YjBkE/pMm
 6t8pHvlPvlcV7RA/RVYEEqEThmQACDSJqJJy4Y8sQ==
X-Google-Smtp-Source: AGHT+IHrI7e6qMNgZ10iEu4XUaR1EU0axSlAfwhYFvZDn0OZ1LdX3Ty6b6Kw0ga6uESjd4K4R3NCMw==
X-Received: by 2002:a05:6214:762:b0:78e:2582:fe4 with SMTP id
 6a1803df08f44-87fb41405f1mr84767626d6.30.1761407634349; 
 Sat, 25 Oct 2025 08:53:54 -0700 (PDT)
Received: from andrew-HP-EliteBook-845-G8-Notebook-PC.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-87fc48f7323sm15796926d6.29.2025.10.25.08.53.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Oct 2025 08:53:53 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/4] build: Include new zstd test support files in dist archive
Date: Sat, 25 Oct 2025 10:53:38 -0500
Message-ID: <20251025155340.578883-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251025155340.578883-1-adhamilt@gmail.com>
References: <20251025155340.578883-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f36;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf36.google.com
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

SW5jbHVkZSB0aGUgdHdvIG5ldyB6c3RkIHRlc3Qgc3VwcG9ydCBmaWxlcyBpbiB0aGUgZGlzdCBh
cmNoaXZlCnNvIGVuZCB1c2VycyBjYW4gc3VjY2Vzc2Z1bGx5IHJ1biB0aGlzIHRlc3QuCgpTaWdu
ZWQtb2ZmLWJ5OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBjb25m
L01ha2VmaWxlLmV4dHJhLWRpc3QgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmls
ZS5leHRyYS1kaXN0CmluZGV4IDkzNmQzYmVmNi4uNmIyNzZiMTg3IDEwMDY0NAotLS0gYS9jb25m
L01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC0x
ODMsNiArMTgzLDggQEAgRVhUUkFfRElTVCArPSB0ZXN0cy9maWxlX2ZpbHRlci9maWxlLmx6b3AK
IEVYVFJBX0RJU1QgKz0gdGVzdHMvZmlsZV9maWx0ZXIvZmlsZS5sem9wLnNpZwogRVhUUkFfRElT
VCArPSB0ZXN0cy9maWxlX2ZpbHRlci9maWxlLnh6CiBFWFRSQV9ESVNUICs9IHRlc3RzL2ZpbGVf
ZmlsdGVyL2ZpbGUueHouc2lnCitFWFRSQV9ESVNUICs9IHRlc3RzL2ZpbGVfZmlsdGVyL2ZpbGUu
enN0ZAorRVhUUkFfRElTVCArPSB0ZXN0cy9maWxlX2ZpbHRlci9maWxlLnpzdGQuc2lnCiBFWFRS
QV9ESVNUICs9IHRlc3RzL2ZpbGVfZmlsdGVyL2tleXMKIEVYVFJBX0RJU1QgKz0gdGVzdHMvZmls
ZV9maWx0ZXIva2V5cy5wdWIKIEVYVFJBX0RJU1QgKz0gdGVzdHMvZmlsZV9maWx0ZXIvdGVzdC5j
ZmcKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
