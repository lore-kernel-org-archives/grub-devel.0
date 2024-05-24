Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8063FC25B79
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:06:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASkY-0005D5-6e; Fri, 24 May 2024 07:06:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjQ-0003Eu-8o
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:05 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASiq-0001gX-92
 for grub-devel@gnu.org; Fri, 24 May 2024 07:04:39 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 82F78424C9
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548652;
 bh=PeBXCm5bblQ2TxXIqwrQcY0hqL/lleivpHKL7hOIwv8=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=pAOo/27cxJ/AioY+YxHcGzudd1hsKGwWkCQlGI3DCtIoinPaD0qhf3BTlzniujLp4
 iTXVFEwpPMVFQ86p4mkTnsa0hOOOCS/CUWlZxxj7uaiEYwafnnc/lkvTNzI5UiZ30e
 pvws4dX9MewI20GcNDJirhxuMhJ7oJe+Onq/wuBG3hSxXKTurY8tkOsyZKjrYFe4nD
 ZGWGEcrY3H90VhpYnlnKzI9CaGJxThwVS2ydMCRvlTBb0AsrYUwzC2Yq4TNyQT0I/s
 aieL3n1DWVuxf/gwP49FRetHxYmoQSsYpKC5cvssacYS8gf1bm3zplxDCe7qZ4SegF
 RBSpA7lB7eCdg==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-354ddb92ad8so95130f8f.3
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:12 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548646; x=1717153446;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=PeBXCm5bblQ2TxXIqwrQcY0hqL/lleivpHKL7hOIwv8=;
 b=oPnZBDJSbzSH5rV0AigOBiXWLbpassX6xl5CLvikLlrAx22Y/k8jxFqoS90YuOhYSv
 5WxeMxGGjQ4it7PO3lbqxHuw7alGxCFOgWTC+LVGQ/KBdO+EHrG7tZZgyVrer3L3SEUl
 620f+RPy+Tim5eLUEOGHs/a/o3A9lV5CDDg9KGJNPTV0tNnD99SIpEcxYGlPxuhqwa8o
 woN1Sp09KhmTb5v157sE8S7RND2+InJh3NobOTIOFYMnJTIu7vHppeqLvXr2EREjOC7V
 9jgfkg1Vqc2KQB4BU6yj0GFDhFxaYDkwQxjHXzwqs6XEFA5fpLH2e7Gkz9ZU/Mj3SMpm
 O1YA==
X-Gm-Message-State: AOJu0YxE5IxvDd8qhO931k+KsydovKMVhb9TbKKaK9AayHaqRXFB2pPM
 BNpRK3+IPI+ywfzVE8AzXc+Jhop9vjAccx07/B8UFkQOyfIjl83HwttpJjDHzx2tv0UnVG898Z2
 V+jGdRmHQ7OlGr3o6EmDVHl8QPSJ6P5Fy7Vcz2lC39OHD3dkY55zu7srSgNiA/rz64DmF2syp2b
 I=
X-Received: by 2002:a7b:c302:0:b0:41c:7bd:5a84 with SMTP id
 5b1f17b1804b1-421089d92cdmr16536625e9.17.1716548645908; 
 Fri, 24 May 2024 04:04:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH/8JSoei9eDZJRWoybAgBooKA6Et4J4BEfB1swrcMM9s7z7WxxiDoeJKHQ6dQeCpzB164Z8Q==
X-Received: by 2002:a7b:c302:0:b0:41c:7bd:5a84 with SMTP id
 5b1f17b1804b1-421089d92cdmr16536485e9.17.1716548645624; 
 Fri, 24 May 2024 04:04:05 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:05 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 02/15] modules: strip .llvm_addrsig sections and similar.
Date: Fri, 24 May 2024 12:03:49 +0100
Message-Id: <20240524110402.203880-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
References: <20240524110402.203880-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IGdydWIgbW9k
dWxlcyBidWlsdCB3aXRoIGNsYW5nIG9yIGdjYyBoYXZlIHNldmVyYWwgc2VjdGlvbnMKd2hpY2gg
d2UgZG9uJ3QgYWN0dWFsbHkgbmVlZCBvciBzdXBwb3J0LgoKV2UgYWxyZWFkeSBoYXZlIGEgbGlz
dCBvZiBzZWN0aW9uIHRvIHNraXAgaW4gZ2VubW9kLnNoLCBhbmQgdGhpcyBwYXRjaAphZGRzIHRo
ZSBmb2xsb3dpbmcgc2VjdGlvbnMgdG8gdGhhdCBsaXN0IChhcyB3ZWxsIGFzIGEgZmV3IG5ld2xp
bmVzKToKCi5ub3RlLmdudS5wcm9wZXJ0eQoubGx2bSoKCk5vdGUgdGhhdCB0aGUgZ2xvYiB0aGVy
ZSB3b24ndCB3b3JrIHdpdGhvdXQgYSBuZXcgZW5vdWdoIGxpbmtlciwgYnV0IHRoZQpmYWlsdXJl
IGlzIGp1c3QgcmV2ZXJzaW9uIHRvIHRoZSBzdGF0dXMgcXVvLCBzbyB0aGF0J3Mgbm90IGEgYmln
IHByb2JsZW0uCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+
CihjaGVycnkgcGlja2VkIGZyb20gY29tbWl0IDBmNjY1MjRlOTRkM2M0ZjRkNjY5ZDc1YzIxMjJi
MGYxMDM2Nzc2ZWEpClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVp
bGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNh
bm9uaWNhbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbiB8IDUgKysrKy0KIDEgZmls
ZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvZ2VubW9kLnNoLmluIGIvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgppbmRleCBlNTdj
NGQ5MjAuLjMzNzc1M2M1NyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgorKysg
Yi9ncnViLWNvcmUvZ2VubW9kLnNoLmluCkBAIC01Nyw4ICs1NywxMSBAQCBpZiB0ZXN0IHhAVEFS
R0VUX0FQUExFX0xJTktFUkAgIT0geDE7IHRoZW4KIAkgICAgQFRBUkdFVF9TVFJJUEAgLS1zdHJp
cC11bm5lZWRlZCBcCiAJCS1LIGdydWJfbW9kX2luaXQgLUsgZ3J1Yl9tb2RfZmluaSBcCiAJCS1L
IF9ncnViX21vZF9pbml0IC1LIF9ncnViX21vZF9maW5pIFwKLQkJLVIgLm5vdGUuZ251LmdvbGQt
dmVyc2lvbiAtUiAubm90ZS5HTlUtc3RhY2sgXAorCQktUiAubm90ZS5HTlUtc3RhY2sgXAorCQkt
UiAubm90ZS5nbnUuZ29sZC12ZXJzaW9uIFwKKwkJLVIgLm5vdGUuZ251LnByb3BlcnR5IFwKIAkJ
LVIgLmdudS5idWlsZC5hdHRyaWJ1dGVzIFwKKwkJLVIgJy5sbHZtKicgXAogCQktUiAucmVsLmdu
dS5idWlsZC5hdHRyaWJ1dGVzIFwKIAkJLVIgLnJlbGEuZ251LmJ1aWxkLmF0dHJpYnV0ZXMgXAog
CQktUiAuZWhfZnJhbWUgLVIgLnJlbGEuZWhfZnJhbWUgLVIgLnJlbC5laF9mcmFtZSBcCi0tIAoy
LjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
