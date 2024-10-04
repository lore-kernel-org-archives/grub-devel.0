Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFA19CF8842
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 14:42:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swjV8-00018n-Ux; Fri, 04 Oct 2024 10:41:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV7-00018a-B5
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:49 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1swjV5-0006Lj-QN
 for grub-devel@gnu.org; Fri, 04 Oct 2024 10:41:49 -0400
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id DE26240619
 for <grub-devel@gnu.org>; Fri,  4 Oct 2024 14:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728052903;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=NAMzm7ZHAoK0pfzW8TRaDgu+XYPKSgRmAUBgHbI/eVZiv9SYn3SDj4dM/QddD5pa6
 qDy2lvtj2I8rZzcz3bG7usWwQL1FI1saosJ9JDWE3H7vsdLWh12m9XrpZVt71Nktly
 vil2QvIluMv3rn2EHMO47E9HABPaRflqTWbiDcs4fNeY8bX4Sm7OXjMqDE7TOtJxsr
 PqyGFI0jgbbBCnB8UlH/UNbPcJG0RcX1V9FXbaOPM4n7gzT2Z8yZdqlKrtgJmrGKn4
 aPveA3YcgCRIlfosvS2+cSAcPiP1fYbzvK5+Yetu9Zk/H8iZSmfQwcAT6VdtQhHNvR
 GBDOPnRo2yCrQ==
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-a8a6fee3ab1so197706466b.3
 for <grub-devel@gnu.org>; Fri, 04 Oct 2024 07:41:43 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728052900; x=1728657700;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 b=A9C1mSs6byaVHD0RXZUqwnows/L+/rcmnBLrLGf3N5+/+b+wDIEDs22M1DGM7ur1rP
 Oe8KTt4u3WXWASUCCvMFn4a++QinJKxpQNqsNrPueS/Th9h7mFzZdB9nPOKQaJciyFca
 4k9zNt1gyzrpeKgWT860viTx3AYPD6sk57C9xrAvflZgMBoB6M4I1GJffIQCI+ClU8r/
 yHS7nKYbaSSRVVsBlxTf8rfjABxiHBWULyyrS7L53VqZIcL3f3ulBhbbfuLJsEQMvoAk
 sWp+m2I/KOZEMbcUi8whTh4rFMtKPxVs1SoLXrpy4R3hCZ7N/a+7lbelGEHrJ/8jUPcg
 Jq8w==
X-Gm-Message-State: AOJu0YyYU1C8ocgcyq1BYHToBMQbyBT2rsbtLDmocm7zz7XC+cK3O2y0
 rNlhoLnuh9x2Bd/0rjasL9caz8J6aF7yjNsVI9qpe+c5Fj00Fe42lZ36/TnVlCBZOeIBoto36r1
 wyFFwEmfgx3ItoaR3b5zXxFSM0tPQhYK39cNUnOBDzZoBIW7EbuHTyx/2G7K3tCKOEyqMqQlw
X-Received: by 2002:a17:907:d84d:b0:a86:7199:af37 with SMTP id
 a640c23a62f3a-a991bfec2c6mr263617766b.58.1728052898921; 
 Fri, 04 Oct 2024 07:41:38 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGU569NgXPNx/Ryn1dJbASjOgW8mqn3LOqeTX4qNlMsK24+g8lhid5glaGxq2pJ2yqGkjZHvA==
X-Received: by 2002:a17:907:d84d:b0:a86:7199:af37 with SMTP id
 a640c23a62f3a-a991bfec2c6mr263611466b.58.1728052897044; 
 Fri, 04 Oct 2024 07:41:37 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a992e623dc4sm64666b.46.2024.10.04.07.41.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Oct 2024 07:41:36 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v7 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Fri,  4 Oct 2024 15:41:24 +0100
Message-Id: <20241004144132.193965-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241004144132.193965-1-mate.kukri@canonical.com>
References: <20241004144132.193965-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.146,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
