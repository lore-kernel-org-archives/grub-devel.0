Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8AE26CE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 06:41:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKsuu-0008IU-Hj; Mon, 17 Nov 2025 01:40:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKsul-0008HF-Fu
 for grub-devel@gnu.org; Mon, 17 Nov 2025 01:40:40 -0500
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKsui-0005qW-W7
 for grub-devel@gnu.org; Mon, 17 Nov 2025 01:40:38 -0500
Received: by mail-qt1-x82b.google.com with SMTP id
 d75a77b69052e-4ee257e56aaso3652281cf.0
 for <grub-devel@gnu.org>; Sun, 16 Nov 2025 22:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763361635;
 x=1763966435; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=GMr+hBEMGI2r0YApyC0j2I7ktVzk7EjCJdTiDlg6cIk=;
 b=WtJ6a4xkm2d0ZZOr7DEqYH5iGPLDTpu0MMu+Mzpdm6AN/eRf2hCDDfiNRIN7hBIkc6
 pBccsMYAyBD5462/vhfmC9ePdVYPHzb4v7KUCp9K4KQxgmS5K6bXLex2x+bLRDL4VNkU
 wfS77i2490mIPtk2ufoG+q0SXd4yp8gE2sfyx4mr1e2pTtjRIwikZZeUtmaTjE2YHSrW
 NYoBndTidQozK8LDxVHuDVqCW98jVgw6HNe/gSlz3a5wWvYaWSwJvLvfWAHwjCns8Mh3
 R0lNyNScd8eKaVEmqWetfZDTE7Ijb5HyTaFoAc6Jh/RMuFgAX4m+91b/7HQduZhaGG3i
 DaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763361635; x=1763966435;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GMr+hBEMGI2r0YApyC0j2I7ktVzk7EjCJdTiDlg6cIk=;
 b=JTHjmO5WH5WUDuN90WKbOreyAAt4YrFIXYr5nb5lFftcHSe9yZVqUICzUKNpZ/mqHT
 77CTxQM1x2OY9y6RychZBFyOCu2fv1gICabrq51I791NQLxLNl/0xaSEgFSkqXOXH+Zn
 HvS2HJDXM5ruYviV2AZrl9s05vrEFI5fImRG4n9gvGhDFKtx4kgMfFZN+DzbKqoey5w0
 rDrFRUqT5JUo/fNNbd7rLILi0qUJJSUgeVQMmxS+sxYWQcxE7XCcoazKzspUsnhiSTIS
 FklxLI3FyU4+hjwkrh14ykWASXpR+/plKKC2o+v1wkgSXF16fu4sntwx9NPQjTRLwSSV
 4vvQ==
X-Gm-Message-State: AOJu0Yy1LvWYYe11hlW2vf2jXBWm+B7W/+npCMJ3jqllaar03y7zlPz5
 H0EZ/Qo9e6OA+WjNPXo1UZsswjVr7p0AgMkNsapTFi1WYYRuycudcFmR7csZ03qBvZDsEjECRS6
 4CWc=
X-Gm-Gg: ASbGncsiQTlo/xgR9wCkgfGfio7O3ztMmVX3h608saw1gTm8dusXdtEJkj8QlvZ1hDq
 uQ1WY0Z4gEqWyyGp/zOa/YHhP5p76A57Vi8e7E56zU8YT58pq0X1qy86fT+QS9YA524abeZMpZx
 ZiOz68IcJL7Ud6E7nXy/NJ02MsjyEnubOAuImqNbQtnuGVEWqJycvhRBBlZz4GTUPH/KG5TMrOG
 2ZDhXYk5s8WE8XIkghm545MatrUnmlqNOhWBNWRWjI7Q1eoqKH+AzmnejZrCUcQjo0js1/kGxX3
 Tgc6nFdMKvK53HkXSPiVdx/nUv/28ID9XZhHT6kNVPdrTz8hTORFGBsgfDE/NMylkY8m/aWCqZ7
 ++ymouzX7OPIS4m0ym4xM4nIw0eJt8N54vFILiwxn0yF5aQ3yC5pXlxUjCSVajaATGQKYpnTcH5
 LWzQdje5mTObodzQaVnSYb5j3HsOZ3HT89Z2s=
X-Google-Smtp-Source: AGHT+IHU/yrrNe9FJ7yS7Hc8RSDSZ6JByQ09IDNN4ZdFhumQEE39h9HV/VjpYIKp1RNSPsz+55e5IQ==
X-Received: by 2002:a05:622a:15c3:b0:4ee:1cd7:b53a with SMTP id
 d75a77b69052e-4ee1cd7bdc2mr40814871cf.0.1763361635399; 
 Sun, 16 Nov 2025 22:40:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ee08bb770esm41271531cf.11.2025.11.16.22.40.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Nov 2025 22:40:34 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Expect success for argon2 cryptomount test
Date: Mon, 17 Nov 2025 00:40:24 -0600
Message-Id: <cover.1763360459.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

UGF0Y2ggIzEgZml4ZXMgYSBmaWFsaW5nIHRlc3QgY2F1c2VkIGJ5IGFyZ29uMiBpbnRlZ3JhdGlv
biAod2hpY2ggaXMKZXhwZWN0ZWQgYmVjYXVzZSBpdCB3YXMgd3JpdHRlbiB0byB2ZXJpZnkgdGhh
dCBHUlVCIGNvdWxkIG5vdCBvcGVuCkxVS1MyIHZvbHVtZXMgdXNpbmcgYW4gQXJnb24yIGtleXNs
b3QpLgoKVGhlIHNlY29uZCBwYXRjaCwgZml4ZXMgcG90ZW50aWFsIGlzc3VlcyB3aXRoIGhhdmlu
ZyBzcGFjZXMgaW4gdGhlCmJ1aWxkZGlyIHBhdGggYW5kIHB1dHMgdGhlIGJ1aWxkZGlyIGF1dG9j
b25mIG1hY3JvIGludG8gYSB2YXJpYWJsZQpzbyBpdCBvbmx5IGdldHMgZXhwYW5kZWQgb25jZS4K
CkdsZW5uCgpHbGVubiBXYXNoYnVybiAoMik6CiAgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQ6
IEV4cGVjdCB0ZXN0IHN1Y2Nlc3MsIG5vdyB0aGF0IEdSVUIKICAgIHN1cHBvcnRzIEFyZ29uMgog
IHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50OiBVc2UgYnVpbGRkaXIgc2hlbGwgdmFyaWFibGUg
YW5kIHF1b3RlCgogdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4gfCA1MCArKysrKysrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI1IGluc2VydGlvbnMo
KyksIDI1IGRlbGV0aW9ucygtKQoKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
