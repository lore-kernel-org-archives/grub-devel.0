Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5992EC27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 15:58:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHQLm-0000ks-5Z; Wed, 12 Jun 2024 11:57:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLj-0000gQ-FL
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:23 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sHQLh-0000Hl-7Z
 for grub-devel@gnu.org; Wed, 12 Jun 2024 11:57:23 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id BE0793F71F
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 15:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718207839;
 bh=BMTJXFlkDkhCg66zm61Vhr1kGeka+NzdNXWgfkIM8yA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=XhrjAHTBfP0OBJSetfIiUaCKXZQujHosarejcdEMHf2PNUG4N+P5E6dasNOT0gqGS
 E/HPAg/xC0LzJIz1RVsmLfqv64cuztg1EMNGsO8EYHhHZhvkRHcNw4O0yeA5BeYqGs
 xn9ivF6NWsHgj43d34y/ctkfqGID+y/gnxEct9uhIJdNoEVRm8pdxhNC1BkgcgEyWe
 4CWE9hV/mSXV76BchSPUKI7qb3U9Fgb06h/gloYh5T+5RGC0FRQY5saRh20+5usPr+
 6cvye/kMBnOJfsBLJx/aJLm1D8+Z8ZYQsNLX/EAX143ZO4HbcabX4R6d9PkUWoLYjT
 kaLbpaLJ74mew==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-35f2c0abd54so19353f8f.1
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 08:57:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718207837; x=1718812637;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BMTJXFlkDkhCg66zm61Vhr1kGeka+NzdNXWgfkIM8yA=;
 b=j3c9MfYj/v9t9ojjEaDM2TH0G0zw+k9IkkvZlSf6ePoqgK30JqDWcfq8lFtt1Is5vi
 RzmmewxNwwWStLAdSA+KFSRNG7dDWuYo+TmBhRMfzTA88fHO6TQpZdN4Kg1kh75YRDtL
 PR3IEb0AeS/v2RTUmSu8jOALnSWOX8RXakpt/vh5CJ8hPn8wrRDDkTXODmY7BkSF6Uf6
 7IVFewvkitbpPlU/kMrxS2LRD+T0zKgpagzXF5zyLLda7JQpLjDHtM4ucaOYYbrpDQlW
 qa5VxnWWb7zJrl5RXc3714TMEkhtI6IrTxRLdzgBLoVZ5+mx+oEsGpdpJ9L9y24pNuJp
 i1vQ==
X-Gm-Message-State: AOJu0Yx27Ys9e+uf3bzeVSHI3R75ssAC2nVfL8TFwQSm4PKyFcDQnpjM
 BVueC3Fh2MTEu4tY9xjYyTIibYAk74QGLTneDjazdIkEt73z+GKghWK3F/yW5B7wkYrFwgKCVC/
 PYW9jA++Xbr+Y1zhWYff3HdO8BnOrtLwGBB/vPY+SWSAk3d0oAhEW5HrXB/cBHoiXgYxoMr10
X-Received: by 2002:adf:e98f:0:b0:360:7145:1c66 with SMTP id
 ffacd0b85a97d-36071451ce2mr175966f8f.26.1718207837174; 
 Wed, 12 Jun 2024 08:57:17 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHAIOrs2xFf9YRe/FVjQMRbiheTlF2pglxvcMXzvpQTCnf8l/dwZrBGa0HJNrVaNSWW6jDbBA==
X-Received: by 2002:adf:e98f:0:b0:360:7145:1c66 with SMTP id
 ffacd0b85a97d-36071451ce2mr175953f8f.26.1718207836949; 
 Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35f116540d5sm12640063f8f.15.2024.06.12.08.57.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 08:57:16 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v4 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Wed, 12 Jun 2024 16:57:05 +0100
Message-Id: <20240612155713.2195958-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240612155713.2195958-1-mate.kukri@canonical.com>
References: <20240612155713.2195958-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.143,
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
