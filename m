Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1BA7CA0EE5
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 01:38:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umMuA-00050V-CK; Wed, 13 Aug 2025 21:37:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umMu6-0004zl-Kg
 for grub-devel@gnu.org; Wed, 13 Aug 2025 21:37:18 -0400
Received: from mail-io1-xd31.google.com ([2607:f8b0:4864:20::d31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arraybolt3@gmail.com>)
 id 1umMtx-0007B7-PL
 for grub-devel@gnu.org; Wed, 13 Aug 2025 21:37:17 -0400
Received: by mail-io1-xd31.google.com with SMTP id
 ca18e2360f4ac-88432d99d9fso817039f.1
 for <grub-devel@gnu.org>; Wed, 13 Aug 2025 18:37:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755135424; x=1755740224; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=N/SZRhE3SJCIr0OIIkYzLukWKambTVoB6JuSm57Cvgc=;
 b=Tq9SXiJvy40KGLzMNy2GX51r0+B6K9qYEAxh+7wamSrH9wLzVsYa2exVkIcc2Ygzpo
 eiiA1yDOEPOIGungCBB3rZUnScJMGq3FxqiEQc7TccTD5nwdcpjqpm9UKPkxhWqlfTYI
 irHHfIaTdqtoZpmmhwgPCFMmTetq2fkwl7jBSgoxir487Rd5H2QZQsu1Ov5+M1SrQPb/
 Vw1dDF+NEZlYwJb8axv/wQndgiZFUU81tRhhtkbkx6z9+1lO7IbksrVQOkcC1V6+8r59
 4vw7q8KMEUq2b2ajWFPqX6+kzeuISyYyb43LoN9+c9+dUWF8X8YL507ntFOWisfDsI56
 9b9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755135424; x=1755740224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=N/SZRhE3SJCIr0OIIkYzLukWKambTVoB6JuSm57Cvgc=;
 b=LJ/vqkkEeeWLdAZV6r/92YhUA2p4lTKTFQ6+zGaJg31+5xerSdrssA4srmk2DmoVQ8
 Oh2tg8aQ5iw4oIRfXW7LertaCoYflRLTvOp4KIkThuhCwpby0P9JeJS/4gxhnzIVMZt3
 HaKwOoHIH64f1TKYLDCBK8YhQNBEw+ClHV7CEndbIjKr7sB+xwa8tY9T97R7GnWTHS90
 +Fyn88nlrMbmJqYnIYIKhGQ0SUKZSlyWcBXlPhNSa38CpzyK/L9MLgiXWRn1lvzoqCwM
 SP/fSpE4Drlf6DJ3nDyZ4oTZVSpZnWde5RK4sYauAog4JpX2j2rWo0j2lIIDVkS5QRxr
 LfOw==
X-Gm-Message-State: AOJu0YytP/TAq+k3jwly1pT6O618zS4G3pRrT4gzOU2z/FIUipo/x/ps
 cJoUlGx7BGOCeYSFMQfDlodQFgcykAjdg7yZFOgCracRJmv9OBK9ljewDhflW/by
X-Gm-Gg: ASbGncvZd+iojzrChAusRvo1h+iygxriFnHIMyH/PpCXVl/3Ck/Ojwg52cytCxBhnVX
 1uxTfSK7DOsthbaTjheP+oZDanYyHmROQ8FIduK1IHd9SXoxnZ6OC8ssxFyAd7RHC9RfjRGAg/t
 VSFA9XOy76I1URne/WfjzRTQ8wZGxZXV8QjQWFto+lMfriousc40O6zDjQkxMCUc7sczVhbqJoE
 l90rZnTJIadjUGUs96m3NWUDKoWtm+1vbqpGLZfRmaCD3djJr3IGPRqIN712x4+rwXjkn04qfGg
 6OCrpYBfhb686g448A1iWqbKgZanlgoyaNmeuZXKYyc1DAydFv9MoAp8wbIPmcA6kY7p/pB0DyB
 oa5X9Pt0rradHdaE5OH9/Ig==
X-Google-Smtp-Source: AGHT+IFkBFufD9NJLEGIm53oPkL0BcTN2+qjfbO0wMlwwfydkYk1JI7gRnf0MbVB7D9whEElxmF6Kg==
X-Received: by 2002:a05:6602:1584:b0:881:982b:994b with SMTP id
 ca18e2360f4ac-884337e10b5mr76340639f.1.1755135423756; 
 Wed, 13 Aug 2025 18:37:03 -0700 (PDT)
Received: from kf-m2g5.. ([2607:fb91:1183:972:ee53:76c5:e875:9619])
 by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-883f198db02sm467297239f.16.2025.08.13.18.37.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Aug 2025 18:37:03 -0700 (PDT)
From: arraybolt3@gmail.com
To: grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
Cc: Aaron Rainbolt <arraybolt3@gmail.com>
Subject: [PATCH v5 1/3] include/xen: Rename MAX_GUEST_CMDLINE to
 GRUB_XEN_MAX_GUEST_CMDLINE
Date: Wed, 13 Aug 2025 20:36:43 -0500
Message-ID: <20250814013645.2488043-2-arraybolt3@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250814013645.2488043-1-arraybolt3@gmail.com>
References: <20250814013645.2488043-1-arraybolt3@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d31;
 envelope-from=arraybolt3@gmail.com; helo=mail-io1-xd31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogQWFyb24gUmFpbmJvbHQgPGFycmF5Ym9sdDNAZ21haWwuY29tPgoKVGhlIHhlbi5oIGhl
YWRlciB3YXMgdXNpbmcgYW4gb3Zlcmx5IGdlbmVyaWMgbmFtZSB0byByZWZlciB0byB0aGUKbWF4
aW11bSBsZW5ndGggb2YgdGhlIGNvbW1hbmQgbGluZSBwYXNzZWQgZnJvbSBYZW4gdG8gYSBndWVz
dC4gUmVuYW1lIGl0CnRvIGF2b2lkIGNvbmZ1c2lvbiBvciBjb25mbGljdHMgaW4gdGhlIGZ1dHVy
ZS4KClNpZ25lZC1vZmYtYnk6IEFhcm9uIFJhaW5ib2x0IDxhcnJheWJvbHQzQGdtYWlsLmNvbT4K
LS0tCiBpbmNsdWRlL3hlbi94ZW4uaCB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0
aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL3hlbi94ZW4uaCBi
L2luY2x1ZGUveGVuL3hlbi5oCmluZGV4IDY5MmY5N2EuLmZkZjBmYzQgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUveGVuL3hlbi5oCisrKyBiL2luY2x1ZGUveGVuL3hlbi5oCkBAIC04MjMsOCArODIzLDgg
QEAgc3RydWN0IHN0YXJ0X2luZm8gewogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAv
KiAoUEZOIG9mIHByZS1sb2FkZWQgbW9kdWxlIGlmICAgICAgICAgICAqLwogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAvKiAgU0lGX01PRF9TVEFSVF9QRk4gc2V0IGluIGZsYWdzKS4g
ICAgICAqLwogICAgIHVuc2lnbmVkIGxvbmcgbW9kX2xlbjsgICAgICAvKiBTaXplIChieXRlcykg
b2YgcHJlLWxvYWRlZCBtb2R1bGUuICAgICAqLwotI2RlZmluZSBNQVhfR1VFU1RfQ01ETElORSAx
MDI0Ci0gICAgaW50OF90IGNtZF9saW5lW01BWF9HVUVTVF9DTURMSU5FXTsKKyNkZWZpbmUgR1JV
Ql9YRU5fTUFYX0dVRVNUX0NNRExJTkUgMTAyNAorICAgIGludDhfdCBjbWRfbGluZVtHUlVCX1hF
Tl9NQVhfR1VFU1RfQ01ETElORV07CiAgICAgLyogVGhlIHBmbiByYW5nZSBoZXJlIGNvdmVycyBi
b3RoIHBhZ2UgdGFibGUgYW5kIHAtPm0gdGFibGUgZnJhbWVzLiAgICovCiAgICAgdW5zaWduZWQg
bG9uZyBmaXJzdF9wMm1fcGZuOy8qIDFzdCBwZm4gZm9ybWluZyBpbml0aWFsIFAtPk0gdGFibGUu
ICAgICovCiAgICAgdW5zaWduZWQgbG9uZyBucl9wMm1fZnJhbWVzOy8qICMgb2YgcGZucyBmb3Jt
aW5nIGluaXRpYWwgUC0+TSB0YWJsZS4gICovCi0tIAoyLjUwLjEKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
