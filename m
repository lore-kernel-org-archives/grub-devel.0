Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6F1BC3DA7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 09:53:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seX9X-0002PD-Nq; Thu, 15 Aug 2024 05:52:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9E-0001Hk-B8
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:52:02 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9B-0000ll-8g
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:52:00 -0400
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 2C3B83F366
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 09:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723715505;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=tzHGVpmDoxW/DFPxaEssXij/VIs8m3T8XySwXhr7zD0knD+bvxkUypPpoL0Fmn31x
 YtvqbWu2qOuoytuL5h2ReOIR35w8VpvXmdeAKCAqjUH7WezUHgN0aYtjxilEHko7jf
 jTe/ojJpfPHee0XGzY0XqgAAq+h2TkW+RF8UE4mKkNg6AmzBXXy6x5GGha/NJp9eaQ
 Z2cWojLfs3EjRL+XtDP8cxjZflzu8zvdSJJPdihcqu8mKgYVceVHgGkvZAo7zwS7db
 lkeFlag0JjTMwtZOybXZghBM27eqjmT0ogUk8oJFyOl8OrQ7ybDIsS+cqf53PK+MHh
 cgAXscbzc2/mA==
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2ef2fd50a2aso6761261fa.1
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 02:51:45 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723715503; x=1724320303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 b=dxKoN+b4T7rv4J+1JgDPbQDfJGr6fioCeuOklMKxQGYuFpJPVbO/76NETxe2eYtyZ/
 cU02FVwAQpZMUKrgro+mAn3jPCDpVOfG89InxiPxMD81IKkc0rLeMkYMr4olf/dRmMR+
 9ni3z7FBAmSIcLDxNTqFWtf9p/Jv5N9L5JrcXRGt3gZ9DfEAD6LpXfuPsosS20KbOI2+
 zDYuWCGl/v0W9JQDc/ydfPF0zWGfNOqPhmbbUUdyIribbRy87JaoQMon0Ai6jGinxQzj
 UHGNqDfqlYZSDmRgsVbyWe1xpP37Lw6qTm6mMBcnRYXk+qsNJ0jgmTUsJB670lxevwzt
 2nrg==
X-Gm-Message-State: AOJu0YzZwre47oNWBSkUifim8OnkvdfS7grWJ/NcNIGj8vYPiHngv3sp
 xQHeRn2LRYGnBC0kT/BgiXbKYFcLXPraVJSZVu21STjlRfgNUC2G79K9TkqyVCEdftv0LbS54Sd
 SqKFgC7ZiiwOMBMee8eZBxZ86PV1VkTJW4qLlrLDGFZzAf+gZSn3orYpzTjmGo9kXeq7LReLe
X-Received: by 2002:a2e:be1c:0:b0:2ef:20ae:d111 with SMTP id
 38308e7fff4ca-2f3aa198688mr43763251fa.6.1723715503540; 
 Thu, 15 Aug 2024 02:51:43 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFytopTl2/g2DBTc4giGwhuCBNsYHVU+uaiFwR4k/JsEn6WKNa7UQqUsDtrB58yVQHVwus8pg==
X-Received: by 2002:a2e:be1c:0:b0:2ef:20ae:d111 with SMTP id
 38308e7fff4ca-2f3aa198688mr43763151fa.6.1723715503123; 
 Thu, 15 Aug 2024 02:51:43 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-429ded71ef0sm43314075e9.36.2024.08.15.02.51.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Aug 2024 02:51:42 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Thu, 15 Aug 2024 10:51:27 +0100
Message-Id: <20240815095135.185868-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240815095135.185868-1-mate.kukri@canonical.com>
References: <20240815095135.185868-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.135,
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
ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1
Yi1jb3JlL2dlbm1vZC5zaC5pbiB8IDUgKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZ2VubW9kLnNoLmlu
IGIvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgppbmRleCBlNTdjNGQ5MjAuLjMzNzc1M2M1NyAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgorKysgYi9ncnViLWNvcmUvZ2VubW9kLnNo
LmluCkBAIC01Nyw4ICs1NywxMSBAQCBpZiB0ZXN0IHhAVEFSR0VUX0FQUExFX0xJTktFUkAgIT0g
eDE7IHRoZW4KIAkgICAgQFRBUkdFVF9TVFJJUEAgLS1zdHJpcC11bm5lZWRlZCBcCiAJCS1LIGdy
dWJfbW9kX2luaXQgLUsgZ3J1Yl9tb2RfZmluaSBcCiAJCS1LIF9ncnViX21vZF9pbml0IC1LIF9n
cnViX21vZF9maW5pIFwKLQkJLVIgLm5vdGUuZ251LmdvbGQtdmVyc2lvbiAtUiAubm90ZS5HTlUt
c3RhY2sgXAorCQktUiAubm90ZS5HTlUtc3RhY2sgXAorCQktUiAubm90ZS5nbnUuZ29sZC12ZXJz
aW9uIFwKKwkJLVIgLm5vdGUuZ251LnByb3BlcnR5IFwKIAkJLVIgLmdudS5idWlsZC5hdHRyaWJ1
dGVzIFwKKwkJLVIgJy5sbHZtKicgXAogCQktUiAucmVsLmdudS5idWlsZC5hdHRyaWJ1dGVzIFwK
IAkJLVIgLnJlbGEuZ251LmJ1aWxkLmF0dHJpYnV0ZXMgXAogCQktUiAuZWhfZnJhbWUgLVIgLnJl
bGEuZWhfZnJhbWUgLVIgLnJlbC5laF9mcmFtZSBcCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
