Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E60FCF3962
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 16:32:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srK4m-0001uw-F9; Thu, 19 Sep 2024 12:32:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4k-0001nx-Eb
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:14 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4i-0000Ja-Ke
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:14 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 889323F2EA
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 16:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1726763529;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=MeEGjAgw8Xf06ByJ4fzZqKnt0wMoYP7y9GFaVhqdKexffCzT8x+PlLGH/0zlPECLf
 RIaXPvQeJEjZ0LM825Gcy4aZv2O6nhEKzoYIUpk9C5RDo8hq39N4PrOsRpbKY+jv0T
 YA3aLYqGtOk8odSr65o0JmMps6DWxN8b3ClsMufNYdZfZF5vmsdG9ZA4auilk2LMMk
 37ZvGdjyezvC4ByfoHmnMcnOaMNWAieMx5Vu9fYIUvmHHPlcPQjwDLSJq20jqUjq/8
 mARoK6akay+kyE9k0OQW1cJEIq+YCAA/+BNzY+X+j70j62GaX/JAx0ndVXGd5oKtJ3
 4Ak09Efhf8cJA==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-42cb6ed7f9dso9489165e9.3
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 09:32:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726763529; x=1727368329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 b=K4poHKuFtXEhmwQq54wReLZFpImPFvwvTVNJWRQyvmyyHm4W5e3ALQW4qBmNR5JljG
 UAp0p8/rTa5WRySHN2NPBzE70xVhICkEnKg4pu9W8KB5ERSqOWCy4bDOzuaUnBV+f1+b
 +pP05iM7TAKd1I0Dg2aGb8bQy+22ik/X6E151JyIDv90sNAR7SMH5yjk4nHR1z7y/hXk
 q2szKdtbuwyHSFJs7Htmn1rp6T5BNFA1Mbh3ss5tQBvS76qMRFE8ATmdgSYBRrEPA2A3
 4mpJccFnlm/K5F/5fxKULq2PzWa1vZieHMly3iMlIRNavEBTs/Fn9YNwaEYkYb7KfkNA
 WOnA==
X-Gm-Message-State: AOJu0YxKNJKmwys5VPKSV1a4fll8h6O7V1zzGowsz3abIrJTUTEJaTer
 8kT7NlZ4O+Zs8nYl7vJbGKEdUIN/z+LHQo5obrfgPOydv1vHoClu21sdkjN57jm/elEhJdk0BSi
 6/1g9ij1+Deykc4afruku8Uia23cjQNf32t9Z78zOu+cP6PNceSTanHe3BLkWVzpaEERbvFpy
X-Received: by 2002:a05:6000:c85:b0:374:c4e7:db69 with SMTP id
 ffacd0b85a97d-378d61e2704mr18254649f8f.15.1726763528672; 
 Thu, 19 Sep 2024 09:32:08 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGH8AiDuY5ppv0KcU1VNSf/IjL16M1NhU9WwkXgdPbvYAHuv0V+b7nglWmpvpZKt8ciYJd/PA==
X-Received: by 2002:a05:6000:c85:b0:374:c4e7:db69 with SMTP id
 ffacd0b85a97d-378d61e2704mr18254631f8f.15.1726763528299; 
 Thu, 19 Sep 2024 09:32:08 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37a4132cb1asm174192f8f.22.2024.09.19.09.32.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 09:32:08 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Thu, 19 Sep 2024 17:31:56 +0100
Message-Id: <20240919163204.210016-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240919163204.210016-1-mate.kukri@canonical.com>
References: <20240919163204.210016-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
