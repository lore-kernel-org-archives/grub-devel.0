Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 054E2CA0EFF
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:51:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqNHv-0000cs-1R; Sun, 24 Aug 2025 22:50:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHs-0000cT-10
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:24 -0400
Received: from mail-il1-x129.google.com ([2607:f8b0:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHq-00080D-9y
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:23 -0400
Received: by mail-il1-x129.google.com with SMTP id
 e9e14a558f8ab-3e668360ec7so24033115ab.1
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:50:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756090220; x=1756695020; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xxX5xU/uwiIoJs90mKxyPXz8yiPYRChVUpwyek0jYoU=;
 b=Islx4ozXI79dipogBqPXvvIIj8pCmIupxq1wRedOhbemK3VzT9b4NUx9uHWOYrWY7V
 ETfsU0ePaKQo8Dwun1MT2my6OtLQw/bLZPXjZujHUNFIgZfls3X3chgKdePIO4+YwzPV
 QbHJXdLxjjCP+jpGb2jM0pbr1ijJYvVYq5SmHNKjPA2GY6oTapHPPgOcJVREUD+3ulp7
 SJL4Xf7a6p051wQdkB8h6QT/O8LR1qmPSisy/eOTvnQA0sth8mGDjUKd7PgzX3LBrij3
 ncifqcL61/k2uJyivgu16ACxhAy446irezzgXbLWPxkbylgCxOec/F8NOpSz02MwO43U
 JW/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756090220; x=1756695020;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xxX5xU/uwiIoJs90mKxyPXz8yiPYRChVUpwyek0jYoU=;
 b=SH/GrrzWKW2hVYIUGTCk5VjRnrWK0IRvRCwSnGu9y2EoejKxmVhk5CM1ushj/j1zx4
 rEiRrVvmfCI1sn5genrCsqkfTRygg9JP4KQclyV+T+3w2gfFeSgO5PqCFxGwOTTK5cnx
 s1HyGRIT6ft1DadO/SNaKyX8lTf6LV4BmflOVCdC9tTt9/DEsY1KseeL0I5lX6eT13UV
 X2BwaKle5/gHR5b78O88fxt7zqqJn9HpUwQrToRE6M/7KAR+gmcZPsY5sQwjaRTn19Ja
 nqrC57FIQJ0g1Ilo5uMc56i6DWjV2j6YATSqh70XtW+8diju5vky3k2CM3DJhFyTfHMh
 6zOA==
X-Gm-Message-State: AOJu0Yzw86IB/si2YQMVpTUJFTt6npPj501s/LkhpB4ULBIvgVpPUKaP
 6TeYb4rresU2NFRoiOM8WMVFo6JwrcMZnG0nx5G0DnRDl2Do/JxigLiPR4lasaQR
X-Gm-Gg: ASbGncsPm0iewu0wP/5REiWS8oAHtetBFpZ7K7JAgp+J8vOJXxJnh1NHc/vdUkzijBY
 hl9cS9Rf/D7/2jHcf4PjjO8kyCnYptQrQQYLuMe7PEkYyEYoOFT1r990Usf3VEctPsuoyvADTUt
 0XGqIOtECE+wsbvMWRJkMFKzU2sYVjMPCXPwjmxuhdMi4pFSKkyMDmIpjXCRMyPU4jnX1lyOb3Y
 c2h0Wi3oe97Oa3vmQAiODmXmj0yhiLTi+4ibLGuVTNPNXyJrgVf6fkh+y3vH0KqkG4kwuEzdnUH
 alfvjuXod58uU4mHUnMSRjNCtJ78ecZmnjDO4b1Hjck4540TnXi13fKzgcgYAGwbbttSBsdszuC
 BLEKTqG9R3XXfyl+IrqC1xM8aUr9TzBSSvQdQJF7R2IkxoNVG1qbXBEZDABTHHOg+IlNc3xzLwy
 AVhlPZQpPihbCLqu5PSorpGZxsOeBMKoY=
X-Google-Smtp-Source: AGHT+IG6xplycaMLM5X1E1+Cj/9VZt5X9J1SExveVgXBPDfW8zN57ZfxaGvmkOxecUXzS78ofxAVJw==
X-Received: by 2002:a05:6e02:1052:b0:3e5:8344:49ed with SMTP id
 e9e14a558f8ab-3e6d5697de7mr152272195ab.1.1756090220368; 
 Sun, 24 Aug 2025 19:50:20 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ecbc25c924sm10822185ab.10.2025.08.24.19.50.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:50:19 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/4] docs: Clarify Section Heading and Fix Wording
Date: Sun, 24 Aug 2025 21:50:11 -0500
Message-Id: <20250825025014.128526-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250825025014.128526-1-adhamilt@gmail.com>
References: <20250825025014.128526-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::129;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x129.google.com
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

VXBkYXRlIGNoYXB0ZXIgbmFtZSBmcm9tICJPdXRsaW5lIiB0byAiUGxhdGZvcm0tc3BlY2lmaWMK
b3BlcmF0aW9ucyIgdG8gaW1wcm92ZSByZWFkYWJpbGl0eS4gQWxzbyBzbGlnaHRseSBpbXByb3Zl
CnNvbWUgd29yZGluZyBpbiB0aGlzIHNlY3Rpb24uCgpTaWduZWQtb2ZmLWJ5OiBBbmRyZXcgSGFt
aWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDYgKysrLS0t
CiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggMzRiMzQ4NGRjLi45
OWI2OTU0YWQgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhp
CkBAIC05NTE5LDEwICs5NTE5LDEwIEBAIHRvIGluc3RhbGwgdG8gaXMgc3BlY2lmaWVkLCBVVUlE
IGlzIHVzZWQgaW5zdGVhZCBhcyB3ZWxsLgogQGVuZCBtdWx0aXRhYmxlCiAKIEBub2RlIFBsYXRm
b3JtLXNwZWNpZmljIG9wZXJhdGlvbnMKLUBjaGFwdGVyIE91dGxpbmUKK0BjaGFwdGVyIFBsYXRm
b3JtLXNwZWNpZmljIG9wZXJhdGlvbnMKIAotU29tZSBwbGF0Zm9ybXMgaGF2ZSBmZWF0dXJlcyB3
aGljaCBhbGxvd3MgdG8gaW1wbGVtZW50Ci1zb21lIGNvbW1hbmRzIHVzZWxlc3Mgb3Igbm90IGlt
cGxlbWVudGFibGUgb24gb3RoZXJzLgorU29tZSBwbGF0Zm9ybXMgaGF2ZSBmZWF0dXJlcyB3aGlj
aCBhbGxvdyBpbXBsZW1lbnRhdGlvbiBvZgorY2VydGFpbiBjb21tYW5kcyB0aGF0IGNhbm5vdCBi
ZSBpbXBsZW1lbnRlZCBvbiBvdGhlcnMuCiAKIFF1aWNrIHN1bW1hcnk6CiAKLS0gCjIuMzkuNQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
