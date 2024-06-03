Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7593FC41513
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 09:04:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sE3aD-0001HN-9I; Mon, 03 Jun 2024 05:02:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a9-0001EI-Q6
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:23 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a6-0005No-No
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:21 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1726E41205
 for <grub-devel@gnu.org>; Mon,  3 Jun 2024 09:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717405335;
 bh=BMTJXFlkDkhCg66zm61Vhr1kGeka+NzdNXWgfkIM8yA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=Nef1Wk31UuI4eM+fqaapeCF2VyBCV1QL1Dxl1j26eJujhQU3ltWzLf3CoSND1mBjP
 aIM4XCXJvwcyAEWHiWNKo5zXBA50wEHRsf9FRLg5DdzqNmSTwRBeZTHJ1dcH+k4zYv
 tUD2K88LhjuxsybmdcSbNN7a8lGnJ7rgYnnvgcNlYYYGe8HCz9YzdWnAm01C5czseh
 mv096UaVZxmPpLgrtDgfTCZOY1xVlCe6CReOyx6d5DDe0R2R/NPOcIDpkSXqTVAa+v
 NqE+BLayyuZuvqninGkjgONbbza4yzDLif7F2If3uijV/SkdR2RQuEItxD5ekWSsws
 zbzDtW4hAM3+g==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-35dca4a8f2dso2189609f8f.3
 for <grub-devel@gnu.org>; Mon, 03 Jun 2024 02:02:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717405334; x=1718010134;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BMTJXFlkDkhCg66zm61Vhr1kGeka+NzdNXWgfkIM8yA=;
 b=k8qXEUdltat1r3zvRa3KOjLgaG1KrFc7TK1pgClDPIyvbL7VbSjXGHbVOOopak8kYw
 3XoVFVxszGnkTN6uDvcXazuH7JF9uTCAHKbGGvgrHhcz4wHtPll7b0PIeA2mhaXRHSsx
 WdviGM9HcQPmDN7BbEaSVGoaxszvub666/cko0drdcXaXNyVn1la72R/2bQH8oBe0BWF
 Zff3wF5zhjPihFuMF/nf5Jzf3tOrfKc+WOhEiA0JdvlPkKWe8/pT3A3AgCeyqW5sFvvr
 Uzswo7DWLBjib2Nf6PW1M7O+ZXCVjZ4qLDqn3y/PENrVsO2cDD1ZAgYBKNR7vYUPYygn
 +nnw==
X-Gm-Message-State: AOJu0YwJybhgacOO7MuRq/2ZFfszbNOIbx6DGt3zlDokXZiOkMTIEfYg
 VZsVK4wOC1WbWMPQshJOYUDSbDUWa2H830XAy9defJKpC8bBV4YkZBJY+OsJsUryfh/daToiTms
 v/5gtHJJnMWFll7UW53ZRzNnmEecBfixsZhr6W7YSKaCUVjGP4U2EK7ZWpEnzHM2kBwn4Nh7Fcl
 c=
X-Received: by 2002:adf:e38a:0:b0:356:5ac3:7d07 with SMTP id
 ffacd0b85a97d-35e0f27c65fmr6163122f8f.25.1717405334643; 
 Mon, 03 Jun 2024 02:02:14 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHqIXYqglisHIweGE2X3iSULkdhckRav2E6zrqCQLS2q4zHMTEFLKsjEQEIhkvxHnrEsO3yYw==
X-Received: by 2002:adf:e38a:0:b0:356:5ac3:7d07 with SMTP id
 ffacd0b85a97d-35e0f27c65fmr6163110f8f.25.1717405334227; 
 Mon, 03 Jun 2024 02:02:14 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35dd062eda6sm8200933f8f.86.2024.06.03.02.02.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jun 2024 02:02:13 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Mon,  3 Jun 2024 10:02:00 +0100
Message-Id: <20240603090208.337999-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240603090208.337999-1-mate.kukri@canonical.com>
References: <20240603090208.337999-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUu
Y29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+
ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvCi0tLQogZ3J1Yi1jb3JlL2dlbm1vZC5z
aC5pbiB8IDUgKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZ2VubW9kLnNoLmluIGIvZ3J1Yi1jb3JlL2dl
bm1vZC5zaC5pbgppbmRleCBlNTdjNGQ5MjAuLjMzNzc1M2M1NyAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2dlbm1vZC5zaC5pbgorKysgYi9ncnViLWNvcmUvZ2VubW9kLnNoLmluCkBAIC01Nyw4ICs1
NywxMSBAQCBpZiB0ZXN0IHhAVEFSR0VUX0FQUExFX0xJTktFUkAgIT0geDE7IHRoZW4KIAkgICAg
QFRBUkdFVF9TVFJJUEAgLS1zdHJpcC11bm5lZWRlZCBcCiAJCS1LIGdydWJfbW9kX2luaXQgLUsg
Z3J1Yl9tb2RfZmluaSBcCiAJCS1LIF9ncnViX21vZF9pbml0IC1LIF9ncnViX21vZF9maW5pIFwK
LQkJLVIgLm5vdGUuZ251LmdvbGQtdmVyc2lvbiAtUiAubm90ZS5HTlUtc3RhY2sgXAorCQktUiAu
bm90ZS5HTlUtc3RhY2sgXAorCQktUiAubm90ZS5nbnUuZ29sZC12ZXJzaW9uIFwKKwkJLVIgLm5v
dGUuZ251LnByb3BlcnR5IFwKIAkJLVIgLmdudS5idWlsZC5hdHRyaWJ1dGVzIFwKKwkJLVIgJy5s
bHZtKicgXAogCQktUiAucmVsLmdudS5idWlsZC5hdHRyaWJ1dGVzIFwKIAkJLVIgLnJlbGEuZ251
LmJ1aWxkLmF0dHJpYnV0ZXMgXAogCQktUiAuZWhfZnJhbWUgLVIgLnJlbGEuZWhfZnJhbWUgLVIg
LnJlbC5laF9mcmFtZSBcCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
