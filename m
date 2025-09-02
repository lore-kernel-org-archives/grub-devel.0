Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02001CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 07:20:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utLHa-0001Vn-OV; Tue, 02 Sep 2025 03:18:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHY-0001UT-I5
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:20 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1utLHW-0005Od-Fm
 for grub-devel@gnu.org; Tue, 02 Sep 2025 03:18:20 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-3da9ad0c1f4so138519f8f.3
 for <grub-devel@gnu.org>; Tue, 02 Sep 2025 00:18:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756797497; x=1757402297; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PKqjdiKSmUFJYwPfB3qqL/2LMOajWyf3NNAoljMk5Qo=;
 b=fbP/1k3uOcKWVtzULPKObbiLyEmrwzZAn6NXzIzWF5AudM8I1uwgEjJIGqJvUrNWsU
 +W2Cu26n1CexiYYCISLTqWcvHyXFVbukysmuRFq5t91oZfsNWkkF69IeA1sv2TCRB4eu
 LqVGwNf2jJoEbCFMlqYasuo16RLDBNVRyrPELFK1Xj+UpNc/hMO3NTY1vXY8TwcY6zdm
 li/I6vosiTBeR3NWM5LXa/4KUh+Vl7zsEaxWnswaCNZXvCIsg2mVSWa0YwJ9d+/VBSvh
 T3ER2ZPFHmePjVcPjVq/zUAYLjPFp2ywenEfCF12xhlYj2DPl0Oqcxb1hbiZtCHGSJxh
 8UFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756797497; x=1757402297;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=PKqjdiKSmUFJYwPfB3qqL/2LMOajWyf3NNAoljMk5Qo=;
 b=nbdocfsA7CTKw3kYRipidJQkT2QmkS9KXVBgLrl9mzxrGrTBkJcNsySuzhZlrDqtc2
 mG62Dz3BGSJBNucMYvKPqJHNgNw5AZ+tUC5eFsvik9nQgKx1B5UTE1S9Nz5Hsvzlo4Wd
 nDVZ5vbxNVDn6fO6jebelKOMIhdwhyXzo8HOGV5/w0BxtEOpidQL8d7jXMkUtENxGdIl
 X2nmsYvQ2lpzo0FyMq2Kw4+Q2RwVYkUMNbPaZ5BmoPZDnnpnHXViYGsQsKMXJu/CJtKT
 Ld/91O756fq5s+W5XPh9xoRUIvgMF46PSXfTM7XPe6bm9bP8tM3wY4gs/18Eh9WM1Yf+
 9xZA==
X-Gm-Message-State: AOJu0YwVRtcmavR1CJu8HA8sJ14NkgSpXR/DqvxEwtiWRLVKaOH3RESl
 Z7bEO+aNFeFQdUk/rY1gVisY7HlBnkIGYsEv7hAUyx8/EwwneOAh4lf/2J3+V6EFwg4PbDruzGT
 /snnT
X-Gm-Gg: ASbGncszLuDRs19HucdyVRNu8+L03/Ojf4ZXXI9NDY0Y43w7JtBIj+No6Ne0RABzsTC
 KV4EZv5nFRCsJPP1wnZ7Q/N83vMVhtpFvaI/eYS0lFvf47hdsPgTxgGr0uimAX7PMxRO2k9bJuB
 rrNIJ8K478pi/Y4sR0omnL2yK9ulqbf56y/GL0Ax9Emd2Sc5mhp8j2Zwapl/HQwF3+vhLXYSs8G
 l6krCFGJekBRkZCxNJ3TXDcx88Ab1Mktob+QDCDkeeQWYql50v+Ie/hDoA0z3KJ1n0JAybz96/9
 QyMxDWAZOyAKuJ+A4816Vpm5pEElTijXpCyIFfV7m9OFAtwIqAn1IH+Lia5OPTl3vIv30j9KABQ
 AgpL/EomXUztdUQxyBM1tyak+H+f1EaFQpmKtXHmVaaGJY6r5OlHkpHKx2Fy3pb0=
X-Google-Smtp-Source: AGHT+IEfKRT33svvTT0KGrxl1nSSQ2ijtevz3uyGsemMFNWRPJwqB52eY7acnTedXtbnkfbdfw8Pew==
X-Received: by 2002:a5d:5d82:0:b0:3d0:fef3:f3e8 with SMTP id
 ffacd0b85a97d-3d1dd81d181mr6750635f8f.1.1756797496878; 
 Tue, 02 Sep 2025 00:18:16 -0700 (PDT)
Received: from localhost (111-240-149-209.dynamic-ip.hinet.net.
 [111.240.149.209]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24906390b6bsm123297315ad.99.2025.09.02.00.18.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Sep 2025 00:18:16 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 03/13] libgcrypt/kdf: Implement blake2b_512.hash_buffers()
Date: Tue,  2 Sep 2025 15:17:55 +0800
Message-ID: <20250902071805.2584-4-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250902071805.2584-1-glin@suse.com>
References: <20250902071805.2584-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=glin@suse.com; helo=mail-wr1-x435.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIGFyZ29uMl9ibGFrZTJiXzUxMl9oYXNoX2J1ZmZlcnMoKSBhcyB0aGUgcmVwbGFjZW1lbnQg
b2YKX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyYl81MTIuaGFzaF9idWZmZXJzKCkuCgpTaWduZWQt
b2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJh
LWRpc3QgICAgICAgICAgICAgICAgICAgICAgfCAgMSArCiAuLi4vMDktYmxha2UyYi1oYXNoLWJ1
ZmZlcnMucGF0Y2ggICAgICAgICAgICAgfCA2MyArKysrKysrKysrKysrKysrKysrCiAyIGZpbGVz
IGNoYW5nZWQsIDY0IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5LWJsYWtlMmItaGFzaC1idWZmZXJzLnBhdGNoCgpkaWZm
IC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1k
aXN0CmluZGV4IDQ5YmNhNTU3Ny4uOWRlZjYxNzIyIDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxl
LmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC00Myw2ICs0Myw3
IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wNV9kaXNh
YmxlX3JzYV9zaGFrZS5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzA2X2JsYWtlLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMDdfZGlzYWJsZV82NGRpdi5wYXRjaAogRVhUUkFfRElTVCArPSBncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA4X3NleHBfbGVhay5wYXRjaAorRVhUUkFfRElT
VCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5LWJsYWtlMmItaGFzaC1idWZm
ZXJzLnBhdGNoCiAKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVz
LzAwMDEtbGlidGFzbjEtZGlzYWJsZS1jb2RlLW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaAogRVhU
UkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1y
ZXBsYWNlLXN0cmNhdC13aXRoLXN0cmNweS1pbi1fYXNuMV9zdHJfY2F0LnBhdGNoCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5LWJsYWtlMmItaGFzaC1idWZm
ZXJzLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOS1ibGFrZTJiLWhh
c2gtYnVmZmVycy5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmZk
NGJhZTU3MQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNo
ZXMvMDktYmxha2UyYi1oYXNoLWJ1ZmZlcnMucGF0Y2gKQEAgLTAsMCArMSw2MyBAQAorRnJvbSA0
MmU5OTc1MTcxNDM5ZTJlOTcxM2UxMjJjYjBlNzQxNzRmMDU3ZTk4IE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQorRnJvbTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitEYXRlOiBNb24sIDI1IEF1
ZyAyMDI1IDE1OjU0OjI0ICswODAwCitTdWJqZWN0OiBbUEFUQ0ggMS80XSBsaWJnY3J5cHQva2Rm
OiBJbXBsZW1lbnQgYmxha2UyYl81MTIuaGFzaF9idWZmZXJzKCkKKworQWRkIGFyZ29uMl9ibGFr
ZTJiXzUxMl9oYXNoX2J1ZmZlcnMoKSBhcyB0aGUgcmVwbGFjZW1lbnQgb2YKK19nY3J5X2RpZ2Vz
dF9zcGVjX2JsYWtlMmJfNTEyLmhhc2hfYnVmZmVycygpLgorCitTaWduZWQtb2ZmLWJ5OiBHYXJ5
IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
Y2lwaGVyL2tkZi5jIHwgMjUgKysrKysrKysrKysrKysrKysrKysrKy0KKyAxIGZpbGUgY2hhbmdl
ZCwgMjQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMgYi9ncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci9rZGYuYworaW5kZXggMDY4OWY4OGIxLi4wOGUzZWY2NTggMTAwNjQ0
CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworKysrIGIv
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMKK0BAIC0xMjksMTAgKzEy
OSwzMSBAQCBiZXN3YXA2NF9ibG9jayAodTY0ICpkc3QpCisgI2VuZGlmCisgfQorIAorKy8qIElt
cGxlbWVudGF0aW9uIG9mIF9nY3J5X2JsYWtlMmJfNTEyX2hhc2hfYnVmZmVycyAqLworK3N0YXRp
YyBnY3J5X2Vycl9jb2RlX3QKKythcmdvbjJfYmxha2UyYl81MTJfaGFzaF9idWZmZXJzICh2b2lk
ICpvdXRidWYsIGNvbnN0IGdjcnlfYnVmZmVyX3QgKmlvdiwgaW50IGlvdmNudCkKKyt7CisrICB2
b2lkICpoZDsKKysKKysgIGhkID0geHRyeW1hbGxvYyAoX2djcnlfZGlnZXN0X3NwZWNfYmxha2Uy
Yl81MTIuY29udGV4dHNpemUpOworKyAgaWYgKCFoZCkKKysgICAgcmV0dXJuIEdQR19FUlJfT1VU
X09GX01FTU9SWTsKKysKKysgIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyLmluaXQgKGhk
LCAwKTsKKysgIGZvciAoO2lvdmNudCA+IDA7IGlvdisrLCBpb3ZjbnQtLSkKKysgICAgX2djcnlf
ZGlnZXN0X3NwZWNfYmxha2UyYl81MTIud3JpdGUgKGhkLCAoY29uc3QgY2hhciopaW92WzBdLmRh
dGEgKyBpb3ZbMF0ub2ZmLCBpb3ZbMF0ubGVuKTsKKysgIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtl
MmJfNTEyLmZpbmFsIChoZCk7CisrICBncnViX21lbWNweSAob3V0YnVmLCBfZ2NyeV9kaWdlc3Rf
c3BlY19ibGFrZTJiXzUxMi5yZWFkIChoZCksIDUxMiAvIDgpOworKworKyAgeGZyZWUgKGhkKTsK
KysKKysgIHJldHVybiBHUEdfRVJSX05PX0VSUk9SOworK30KKyAKKyBzdGF0aWMgZ3BnX2Vycl9j
b2RlX3QKKyBhcmdvbjJfZmlsbF9maXJzdF9ibG9ja3MgKGFyZ29uMl9jdHhfdCBhKQorIHsKKysg
IGdwZ19lcnJfY29kZV90IGVycjsKKyAgIHVuc2lnbmVkIGNoYXIgaDBfMDFfaVs3Ml07CisgICB1
bnNpZ25lZCBjaGFyIGJ1ZlsxMF1bNF07CisgICBnY3J5X2J1ZmZlcl90IGlvdls4XTsKK0BAIC0x
OTUsNyArMjE2LDkgQEAgYXJnb24yX2ZpbGxfZmlyc3RfYmxvY2tzIChhcmdvbjJfY3R4X3QgYSkK
KyAgICAgICBpb3ZfY291bnQrKzsKKyAgICAgfQorIAorLSAgX2djcnlfZGlnZXN0X3NwZWNfYmxh
a2UyYl81MTIuaGFzaF9idWZmZXJzIChoMF8wMV9pLCA2NCwgaW92LCBpb3ZfY291bnQpOworKyAg
ZXJyID0gYXJnb24yX2JsYWtlMmJfNTEyX2hhc2hfYnVmZmVycyAoaDBfMDFfaSwgaW92LCBpb3Zf
Y291bnQpOworKyAgaWYgKGVyciAhPSBHUEdfRVJSX05PX0VSUk9SKQorKyAgICByZXR1cm4gZXJy
OworIAorICAgZm9yIChpID0gMDsgaSA8IGEtPmxhbmVzOyBpKyspCisgICAgIHsKKy0tIAorMi41
MS4wCisKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
