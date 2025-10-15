Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B8B4CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:03:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlW-000507-4o; Tue, 14 Oct 2025 23:01:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlI-0004wC-VT
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:13 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlE-00082n-F3
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:12 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4257aafab98so5042877f8f.3
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:01:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497264; x=1761102064; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=obConezCaK5xG0lgvFIOn8M7gbb+/kEBgzq7yMIMwe8=;
 b=faUovwjq1IVV3P1ShJWtiSIoKQS/dH1mZTHpOTvsWIwQrEcROYNvIo0AsbyG6w7a4i
 6ETB9U7StzNrJJid3tQ+Ty2rFfXLvUkrfb2HpbK1CaHtRw+05AF+dme1e08VSf/YMv2q
 jCFcwSDsntSzfK1XrJgMVR5T7b+Wts81iOQJxP2n5kUlQzKGpwJchAKowHu7icyFkbos
 zRZNicKsXVQ0in5wHYae4QDIHzozhPOHz2yGfXcSAuS+meurwQ7eISitYVQuwykSfOqy
 uZtRNVnG7nXOrG44BXrvOewz3yWNZ9pkaHGlP7+VoVNrTlHPGzesffkY2PvTOEAjXaJL
 krsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497264; x=1761102064;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=obConezCaK5xG0lgvFIOn8M7gbb+/kEBgzq7yMIMwe8=;
 b=i6xqSNg56T45cn8/TY+S4HU60HWOyt4ldfwPp5qbo2vFec25TwXNyyfeDHzodcmca2
 ICIFz7If5gjH8IRzw2GozQlUeWJvf0cPhRjSSKzzMHbRQX16kT8oY23CaVv96pUYAFKJ
 wwHkDLeZm4ZsHxqajaaSL7SIqjC0VdGSpR9Khdk9TB0JuePCftgrLy4/PFytBodrz/Ux
 Z5OZCk3gWo3M8kTWlhOTuUIhu1stxDBPP3VKkvlaYzkGCOxiOQeCcSMP8w/UANPj9UPi
 hkfJ5I8EU8m5c6pbkT+Q8tS0ADXO2PYukjZBuBTWzBC0OFPQQpDU6XZbLAA/vd0uW7vz
 QBog==
X-Gm-Message-State: AOJu0YxYOQDVh47a/0zDi7LVhQgh9aeSWxe1BsNsuSkDGN48RARXJg0f
 Q6Hr2XMlot6yyLGRCfrWc/Icg2QyyYVR3hq0qrT4JGVM3me4SN7f5qc5Ev4RaedIX1rgAD4bO7Q
 186tI
X-Gm-Gg: ASbGncsG9Oj9BDH0uTqPeMsyeg6bbChJ8MuVURuFj2nKvGs/dlMIBUbStPV3dHF2N5q
 8COIiGwUfaSQ39NKa/lDru92BANky0VcrqIy77pYD6Uwg95nj0ZVk5sxZH7t/f3fghecqZ/EX3P
 8p3jjnoYMhLmhQj59ps/WexOWm43Boit4xl8qSOEoLpsCZGI9cwKmurM+vxYjF2/TyaEKJzbSLL
 pdWjUuWcuLHClQTEYiCTy3RDg+7IumsCjOCmoYvEQT18sriYRyySvFpNxTNSJ2vsXE2hPRLLtW2
 OfZPJ9hv79DmR/fH7eKgEMlUYjfzndRnftj+qgfhqpMMKydZl9v6O9si33MIBo0bbzgXRX1cb6U
 t+jx9ZmzR9TiEOlaktOo9aUu0TYVkiQt2qdeKGMxDYyXGvReTVM2GPWpUZtccL2pVvy51iOm4NX
 epZj0FQQ==
X-Google-Smtp-Source: AGHT+IEksROUaAplGL8ZuZwHxjV9F1gXRn+4B2dzfEv+h4rH1LdJGwFA/sBwDDXRJBW1X8UsLs5NdQ==
X-Received: by 2002:a05:6000:4023:b0:3ec:e277:288c with SMTP id
 ffacd0b85a97d-4266e7d90e2mr17454916f8f.31.1760497264345; 
 Tue, 14 Oct 2025 20:01:04 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034f08e2dsm178037865ad.74.2025.10.14.20.01.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:01:03 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 11/13] tests/util/grub-fs-tester: Use Argon2id for LUKS2
 test
Date: Wed, 15 Oct 2025 11:00:26 +0800
Message-ID: <20251015030028.22451-12-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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

R2l2ZW4gdGhhdCB0aGUgTFVLUzEgdGVzdCBhbHJlYWR5IGNvdmVycyBQQktERjIsIHRoZSBkZWZh
dWx0IEtERiBmb3IgdGhlCkxVS1MyIHRlc3QgaGFzIGJlZW4gc3dpdGNoZWQgdG8gQXJnb24yaWQg
dG8gZW5zdXJlIGJvdGggYWxnb3JpdGhtcyBhcmUKdmFsaWRhdGVkLgoKU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdi
eEBvcGVuYWRrLm9yZz4KUmV2aWV3ZWQtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJA
Z21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgMTAgKysrKysrKystLQog
MSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgppbmRleCBjYWM1OGRhZmEuLjEyNmYxOWE3ZSAxMDA2NDQKLS0tIGEvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBA
IC04NjAsOCArODYwLDE0IEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNT
SVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgTU9VTlRERVZJQ0U9Ii9kZXYvbWFw
cGVyL2dydWJfdGVzdC10ZXN0dm9sIgogCQkgICAgTU9VTlRGUz1leHQyCiAJCSAgICAibWtmcy5l
eHQyIiAtTCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIgIDs7Ci0JCXgibHVrcyIqKQot
CQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0tdHlwZSAiJGZz
IiAtLXNlY3Rvci1zaXplICRTRUNTSVpFIC0tcGJrZGYgcGJrZGYyIC0tZm9yY2UtcGFzc3dvcmQg
LS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRQorCQl4bHVrczEpCisJCSAgICBlY2hvIC1uICIkUEFT
UyIgfCBjcnlwdHNldHVwIGx1a3NGb3JtYXQgLS10eXBlIGx1a3MxIC0tc2VjdG9yLXNpemUgJFNF
Q1NJWkUgLS1wYmtkZiBwYmtkZjIgLS1mb3JjZS1wYXNzd29yZCAtLWRpc2FibGUtbG9ja3MgJExP
REVWSUNFCisJCSAgICBlY2hvIC1uICIkUEFTUyIgfCBjcnlwdHNldHVwIG9wZW4gLS1kaXNhYmxl
LWxvY2tzICRMT0RFVklDRSAiJERNTkFNRSIKKwkJICAgIE1PVU5UREVWSUNFPSIvZGV2L21hcHBl
ci8ke0RNTkFNRX0iCisJCSAgICBNT1VOVEZTPWV4dDIKKwkJICAgICJta2ZzLmV4dDIiIC1MICIk
RlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJQ0V9IiAgOzsKKwkJeGx1a3MyKQorCQkgICAgZWNobyAt
biAiJFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0tdHlwZSBsdWtzMiAtLXNlY3Rvci1z
aXplICRTRUNTSVpFIC0tcGJrZGYgYXJnb24yaWQgLS1mb3JjZS1wYXNzd29yZCAtLWRpc2FibGUt
bG9ja3MgJExPREVWSUNFCiAJCSAgICBlY2hvIC1uICIkUEFTUyIgfCBjcnlwdHNldHVwIG9wZW4g
LS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRSAiJERNTkFNRSIKIAkJICAgIE1PVU5UREVWSUNFPSIv
ZGV2L21hcHBlci8ke0RNTkFNRX0iCiAJCSAgICBNT1VOVEZTPWV4dDIKLS0gCjIuNTEuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
