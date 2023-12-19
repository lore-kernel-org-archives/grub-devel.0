Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AEF74C46CD4
	for <grub-devel@archiver.kernel.org>; Tue, 19 Dec 2023 06:01:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rFT9x-0004a6-Gy; Tue, 19 Dec 2023 01:00:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFT9u-0004ZK-Ex
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:00:50 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFT9h-0005n0-L1
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:00:47 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3363aa1b7d2so3925183f8f.0
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 22:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702965633;
 x=1703570433; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kI51m2cYPWT5vbKi6awuN17Wjv7fBGftoDM8fbWIfLc=;
 b=E1ml6yjTHl1n05CWCSUsPc1PQOUXE/yEdMCCbsEI770FPhsd0xqJA69bfpqGX+iRhY
 YLNAql5iNRs/E+igVI4U08aDjV+MkkVkH72qlU1bI57zOccDd6gK1eVOO3zU0Sz2Gmuf
 +/b854ImqcC5luBrzSsIj0fmDjKi6sc8OBeOIe07f7dvO4K18ff+i2Q/miT/tcKt7ZYx
 ZgNavLCRHxT+ZyAAdWdFBJufNOtoFG4xXVibA1crPc09ke6ItX9iFzS1eVOYwyJ55Gy4
 mYUFpSOiFhADbHgU/QM093TV3vvhWV7BFi2lFt84BJfYD4VT7feY6MIAQ6ew4+i9V3J9
 zUkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702965633; x=1703570433;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kI51m2cYPWT5vbKi6awuN17Wjv7fBGftoDM8fbWIfLc=;
 b=fQQcl3hEn00+AOK8qr68qs2XubiAjicvGxERrAlSChLWKD9X51LEq7f18sI/HO7Lrv
 dICLvTCUnw5GoQuii/fseuFjvrqOa8raSBcyxuxmwNCmsSPohWVFRza/LDR5gD/CKS3k
 MUyW4zq804SAF1ZXHbuYFCEtPf4uDQDWYhRHHx/FVaubxfCQNz8YrJXJSnbM8oPY7sA4
 XP3N9puElcT90+a1N8ToAknIXePADSS/KpO1N/N/bHWTWzh+7qwuPNTh4kAqRrPagOp4
 nCAc3/pHLQYP1iImtlccVYqi1cT/fLz2H276Dd6/gGTU5WSeqnwcWfKAZqEnlepa2xop
 I2gA==
X-Gm-Message-State: AOJu0Yw0nyA/TGdL2ktTsFh3xlzhh8zQ/+cgaPVCEhMVR5Jsc9WvLefZ
 /CxFlEM4yHf2R/HtDKn/E4ezb6XdnhhFBYYmVqE=
X-Google-Smtp-Source: AGHT+IGyJmw/dtqkkSs44GdTwdsic2Uac1q5Xv9LBbSHgRwhyQn5X5JUS5hqjbIXQxR6zIHDcgtAbg==
X-Received: by 2002:a5d:664b:0:b0:336:62f7:720b with SMTP id
 f11-20020a5d664b000000b0033662f7720bmr1508659wrw.175.1702965633123; 
 Mon, 18 Dec 2023 22:00:33 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 f10-20020adffcca000000b003364bb3e989sm12712967wrs.110.2023.12.18.22.00.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 18 Dec 2023 22:00:32 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 3/3] efi: Add support for reproducible builds
Date: Tue, 19 Dec 2023 00:00:01 -0600
Message-Id: <5989c010215464284b805c816cf9309f46324b49.1702965318.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1702965318.git.development@efficientek.com>
References: <cover.1702965318.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=development@efficientek.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SGF2aW5nIHJhbmRvbWx5IGdlbmVyYXRlZCBieXRlcyBpbiB0aGUgYmluYXJ5IG91dHB1dCBicmVh
a3MgcmVwcm9kdWNpYmxlCmJ1aWxkcy4gU2luY2UgYnVpbGQgdGltZXN0YW1wcyBhcmUgdXN1YWxs
eSB0aGUgc291cmNlIG9mIGlycmVwcm9kdWNpYmlsaXR5CnRoZXJlIGlzIGEgc3RhbmRhcmQgd2hp
Y2ggZGVmaW5lcyBhbiBlbnZpcm9ubWVudCB2YXJpYWJsZSBTT1VSQ0VfREFURV9FUE9DSAp0byBi
ZSB1c2VkIHdoZW4gc2V0IGZvciBidWlsZCB0aW1lc3RhbXBzLiBBY2NvcmRpbmcgdG8gdGhlIHN0
YW5kYXJkWzFdLCB0aGUKdmFsdWUgb2YgU09VUkNFX0RBVEVfRVBPQ0ggaXMgYSBiYXNlLTEwIGlu
dGVnZXIgb2YgdGhlIG51bWJlciBvZiBzZWNvbmRzCnNpbmNlIHRoZSBVTklYIGVwb2NoLiBDdXJy
ZW50bHksIHRoaXMgaXMgYSAxMCBkaWdpdCBudW1iZXIgdGhhdCBmaXRzIGludG8KMzItYml0cywg
YnV0IHdpbGwgbm90IHNob3J0bHkgYWZ0ZXIgdGhlIHllYXIgMjEwMC4gU28gdG8gYmUgZnV0dXJl
LXByb29mCm9ubHkgdXNlIHRoZSBsZWFzdCBzaWduaWZpY2FudCAzMi1iaXRzLiBPbiA2NC1iaXQg
YXJjaGl0ZWN0dXJlcywgd2hlcmUgdGhlCmNhbmFyeSBpcyBhbHNvIDY0LWJpdHMsIHRoZXJlIGlz
IGFuIGV4dHJhIDMyLWJpdHMgdGhhdCBjYW4gYmUgZmlsbGVkIHRvCnByb3ZpZGUgbW9yZSBlbnRy
b3B5LiBUaGUgZmlyc3QgYnl0ZSBpcyBudWxsIHRvIGZpbHRlciBvdXQgc3RyaW5nIGJ1ZmZlcgpv
dmVyZmxvdyBhdHRhY2tzIGFuZCB0aGUgcmVtYWluaW5nIDI0LWJpdHMgYXJlIHNldCB0byBzdGF0
aWMgcmFuZG9tIGJ5dGVzLgoKWzFdIGh0dHBzOi8vcmVwcm9kdWNpYmxlLWJ1aWxkcy5vcmcvc3Bl
Y3Mvc291cmNlLWRhdGUtZXBvY2gKClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZl
bG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogY29uZmlndXJlLmFjIHwgNCArKystCiAxIGZp
bGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEv
Y29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCmluZGV4IGYxNWQzMWVjNGMwZS4uMGJhMWNkNzFk
YjAwIDEwMDY0NAotLS0gYS9jb25maWd1cmUuYWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNDM5
LDcgKzE0MzksOSBAQCBlbHNlCiAgIGZpCiAgIFRBUkdFVF9DUFBGTEFHUz0iJFRBUkdFVF9DUFBG
TEFHUyAtREdSVUJfU1RBQ0tfUFJPVEVDVE9SPTEiCiAKLSAgaWYgdGVzdCAtciAvZGV2L3VyYW5k
b207IHRoZW4KKyAgaWYgdGVzdCAtbiAiJFNPVVJDRV9EQVRFX0VQT0NIIjsgdGhlbgorICAgICBH
UlVCX1NUQUNLX1BST1RFQ1RPUl9JTklUPSIweDAwZjJiN2UyJChwcmludGYgIiV4IiAiJFNPVVJD
RV9EQVRFX0VQT0NIIiB8IHNlZCAncy8uKlwoLi4uLi4uLi5cKSQvXDEvJykiCisgIGVsaWYgdGVz
dCAtciAvZGV2L3VyYW5kb207IHRoZW4KICAgICAgIyBHZW5lcmF0ZSB0aGUgOCBieXRlIHN0YWNr
IHByb3RlY3RvciBjYW5hcnkgYXQgYnVpbGQgdGltZSBpZiAvZGV2L3VyYW5kb20KICAgICAgIyBp
cyBhYmxlIHRvIGJlIHJlYWQuIFRoZSBmaXJzdCBieXRlIHNob3VsZCBiZSBOVUwgdG8gZmlsdGVy
IG91dCBzdHJpbmcKICAgICAgIyBidWZmZXIgb3ZlcmZsb3cgYXR0YWNrcy4KLS0gCjIuMzQuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
