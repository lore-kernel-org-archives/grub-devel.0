Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63AF7CAC5B9
	for <grub-devel@archiver.kernel.org>; Tue, 30 Sep 2025 02:24:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3Q21-0006qm-6c; Mon, 29 Sep 2025 22:23:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v3Q1z-0006qC-Hc
 for grub-devel@gnu.org; Mon, 29 Sep 2025 22:23:55 -0400
Received: from mail-il1-x12e.google.com ([2607:f8b0:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1v3Q1v-00034V-4r
 for grub-devel@gnu.org; Mon, 29 Sep 2025 22:23:53 -0400
Received: by mail-il1-x12e.google.com with SMTP id
 e9e14a558f8ab-4286b90e3b8so25836975ab.1
 for <grub-devel@gnu.org>; Mon, 29 Sep 2025 19:23:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1759199026; x=1759803826; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fXdC/xj8DXoR0ktP8ZSeBdpdrBqGao+A9nER+MNmTWE=;
 b=SPmpS04dlAjLsYqoguiNZCP2C69naXJUssQ3p6eRo5phdrCFk2vR398ed2OD7zU+Ab
 LX3V65lDwDdYaicJiiSM3JblrzfSstniQJ2pqD0kLz/OfEPWh6gzbD/N8HQ/BiVcV8v2
 qxC/lmFkVCmqjG54M3ZwssWBtzH9s3vQydcrDdmZybDqEN1XvBkIGJP+R2lzFo6UGbJj
 DyrYK73j9JvvE/3jF0uXREZFw+mwPk2oco5iN4+3Ca2n7kWxW5Rsw82xHXEUnQ6BzxyT
 c/KThpNevTWtvTn9knhAmHYcLEqQr+DhIX1iDxnRBM+hqI7WmYOXdv1Nd2h2oFlSmxzY
 fvGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759199026; x=1759803826;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=fXdC/xj8DXoR0ktP8ZSeBdpdrBqGao+A9nER+MNmTWE=;
 b=k9P7H/FD1QZzzYu9YQEG6wkFpWsH7Wyww5hJEdBxVQC0xv818PNBCx6Zpv6DZtBkRy
 MhiI5RJZZdfpP6t8HeNMfcotG1QlzF5q72fEmW+AlhazhcTb/LJKSSkJ/L0maPYgOXEb
 +zXvARvWQEAd4D06jdCJRTo+wttNUv5P7rzH8iZewjVToPnzk901JAS89FFrzmPzy2DT
 M1WNvhA5p5lUn3jjprN0e4q1Y0Z9iimeEsZB2wbZXfJD72/mA67Q3XrHoouSFpGCTs3d
 jW/WmK0phNRVDLVXDg6txlBRhKZCdjjXk0oUdfepo94gE+n5aHxY2zn7aRJV+aa8Xc2R
 /ExQ==
X-Gm-Message-State: AOJu0YxY4vx0ldBrm1vSvrQtrl/1qc1Ms1u8v9XZMyiFD/KSA1DdpGec
 2+XlsiLdH+B0SlGCBLt9b2RydhOvAObwEtHXaBDpRs6ICt5sOvdD803iqy1Xdlqo
X-Gm-Gg: ASbGncv1IxFu7Yq6dPoclDFa9mQIPoeh99vwVfTgykNn3AZUn+rTVJZqHRKB1g/su1z
 ncKeK+EvZ9LepeJHU1fjPCg6MEG7JCY/v9FnsvplFzad99dY7/PxLK7BAcLW6OTPE69WfaeUtM5
 iJZJW5pih3a3uZhiAXqxJZEOD1yKjGExA8/nkNuF/SmpxLc56bQhhJjOxeoMlLEY/mJdUjBAHBd
 Mb4HCMhdksDRtUGrLliMmbm3WkGQ4lM7utPJKnycgcSZNLW0hRfgAIIHBdn4OPX+Y/Pu2jwjtpz
 CvFpPaUG6OSSKhb7AeCqc8TjYjYdNEz71AyOjdnvKBpJskHehbedzW5ZC67GAMFf/SMzUK/aWMk
 AJKYq1xZExWuQMcJKUtMDnyPwHHl6/o9Vt86KG8opinyKRPk7tAS34OINQqzC5FnCnPxHm35Hfk
 DSzVGucWcw9l1UCLTxP8KDq09zYm0g77wCcdIA0gWDzVfFjdpE
X-Google-Smtp-Source: AGHT+IFrr/24DUw9gb8bSyC6dc2K0w+c64laB7egsfiLDlhAwVfyG2So0eQnhXDmqqURFXudviXY0g==
X-Received: by 2002:a05:6e02:1649:b0:408:4492:c9c2 with SMTP id
 e9e14a558f8ab-425955fb754mr335977975ab.10.1759199026443; 
 Mon, 29 Sep 2025 19:23:46 -0700 (PDT)
Received: from aldkeid3.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-56a65ff964esm5426300173.37.2025.09.29.19.23.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 29 Sep 2025 19:23:45 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 1/1] build: Disable building video_bochs/cirrus for EFI x86
Date: Mon, 29 Sep 2025 21:23:40 -0500
Message-ID: <20250930022340.146838-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250930022340.146838-1-adhamilt@gmail.com>
References: <20250930022340.146838-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12e;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RGlzYWJsZSBidWlsZGluZyB2aWRlb19ib2NocyBhbmQgdmlkZW9fY2lycnVzIGZvciBFRkkgeDg2
IHBsYXRmb3JtcyAoaTM4Nl9lZmkKYW5kIHg4Nl82NF9lZmkpLiBGb3IgeDg2IEVGSSBwbGF0Zm9y
bXMgZWZpX2dvcCBvciBlZmlfdWdhIHNob3VsZCBwcm92aWRlIHRoZQp2aWRlbyBzdXBwb3J0LiBD
dXJyZW50bHksIGluIEVGSSBwbGF0Zm9ybXMgdGhlcmUgaXMgYSByaXNrIHRoYXQgYm90aCB0aGUK
bGVnYWN5IGRldmljZSBpcyBwcmVzZW50IGFuZCB0aGUgRUZJIHZpZGVvIGludGVyZmFjZSAtIHdo
aWNoIGNhbiBjYXVzZQp1bmV4cGVjdGVkIHZpZGVvIGNvcnJ1cHRpb24gd2hlbiBhIG1peCBvZiB0
aGUgdHdvIGludGVyZmFjZXMgYXJlIHVzZWQuIFRoaXMKY2FuIGhhcHBlbiB3aGVuIGFsbF92aWRl
byBpcyBsb2FkZWQgZm9yIHNpbXBsaWNpdHkgaW4gYSBHUlVCIGNvbmZpZy4KCkZpeGVzOiBodHRw
czovL3NhdmFubmFoLmdudS5vcmcvYnVncy9pbmRleC5waHA/NjYyMDAKClNpZ25lZC1vZmYtYnk6
IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZiB8IDEyICsrKysrKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDEwIGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxl
LmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCmluZGV4IDBmY2Y2N2Y5ZC4u
ZmFkMTVjYTRlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBAIC0yMTYzLDEzICsyMTYzLDIxIEBAIG1vZHVs
ZSA9IHsKIG1vZHVsZSA9IHsKICAgbmFtZSA9IHZpZGVvX2NpcnJ1czsKICAgeDg2ID0gdmlkZW8v
Y2lycnVzLmM7Ci0gIGVuYWJsZSA9IHg4NjsKKyAgZW5hYmxlID0gaTM4Nl9wYzsKKyAgZW5hYmxl
ID0gaTM4Nl9xZW11OworICBlbmFibGUgPSBpMzg2X2NvcmVib290OworICBlbmFibGUgPSBpMzg2
X211bHRpYm9vdDsKKyAgZW5hYmxlID0gaTM4Nl9pZWVlMTI3NTsKIH07CiAKIG1vZHVsZSA9IHsK
ICAgbmFtZSA9IHZpZGVvX2JvY2hzOwogICB4ODYgPSB2aWRlby9ib2Nocy5jOwotICBlbmFibGUg
PSB4ODY7CisgIGVuYWJsZSA9IGkzODZfcGM7CisgIGVuYWJsZSA9IGkzODZfcWVtdTsKKyAgZW5h
YmxlID0gaTM4Nl9jb3JlYm9vdDsKKyAgZW5hYmxlID0gaTM4Nl9tdWx0aWJvb3Q7CisgIGVuYWJs
ZSA9IGkzODZfaWVlZTEyNzU7CiB9OwogCiBtb2R1bGUgPSB7Ci0tIAoyLjQ3LjMKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
