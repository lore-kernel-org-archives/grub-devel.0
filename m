Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1B214C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 30 May 2024 14:13:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCgWz-0001vq-D1; Thu, 30 May 2024 10:13:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgWy-0001vb-Ap
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:24 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgWw-00022K-Dz
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:24 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 86FFB3F220
 for <grub-devel@gnu.org>; Thu, 30 May 2024 14:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717078400;
 bh=BMTJXFlkDkhCg66zm61Vhr1kGeka+NzdNXWgfkIM8yA=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=iP9pD9w5K3FlbeCqO2j5SGcxWfJg3mX/O8f2nVGe5GIVw+vEwO7UJecUiPaFV98X1
 C5dajAv3D1A8Mf2gukvOu9UuUECvspk72ugTaZlzg3VAy6/yTG5DhQZIRAP88y6tuy
 QKuC94jcTSBzbiMWkLSMnUHwP0iR6lFxtGMFYbV/a/Z95mDwJtvR6q2qZzIe5kUsRO
 sIJaXOopcKklUlFBbXuzGA1h0ubbBG5EmIIl/4RGboCcm7V8GG0s1SKxHOfn3U3ws6
 FBOfQP9L4rr21q99OYkjNkQXBjjpDbxfHBg3P9I00x2TaqhooJeJwrp7aGSzTIgWmy
 QdUVbbm2lamqg==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4212983c8c7so3027495e9.1
 for <grub-devel@gnu.org>; Thu, 30 May 2024 07:13:20 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717078400; x=1717683200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BMTJXFlkDkhCg66zm61Vhr1kGeka+NzdNXWgfkIM8yA=;
 b=BW08YCy0jKmwSnvtJzbuhZQdExAbz6Z90dFTdioCQ4Sz/Nl/fJwInUmLApFY1KZyRH
 UNbK6Fog/NxT3j84xBEckn0d/3csSSoEdTnp42NNlDnNiaJ0SIyH9yIAZMhCzf9YP8dz
 uONgcvlIzCYVO2h7vAXdxh0cvrEs1/5ramoiddzn9m52ccU0wnuP0dgswzovywyGIOHf
 yu1dnSTdAK5o0ZdUVEovNEpqA4xWyQSmKXmJkNhUJv4rclUIYUUdgPZshokde74UpuDM
 lipO2GRgyKmSx8FuIDNKZODB8eXTi0PWmYjOM+TUJms/cQZF72RciMvs6OFzu++lESNU
 ubhg==
X-Gm-Message-State: AOJu0YyphsQolt1VcE55EY0MLeXexrynlvhYTE4ZO5p7HJXH1LP6h6SO
 KvGwMV2V9+hNtp+VqQyuNe/4FK2T6LafseAIAy4xr+VeQLSWkeATvkLMNFcXQCoxWNw5M/DcTS+
 TzjbgxpSuezZROUqQ4jaaPKsA4KvRlmPYk4Di0GxXenxNInRNT/8hJ4cMzUmXaFNi2euPNk0V7v
 4=
X-Received: by 2002:a05:600c:4ed4:b0:41f:dc27:a7c1 with SMTP id
 5b1f17b1804b1-421280e37a7mr18610245e9.5.1717078400285; 
 Thu, 30 May 2024 07:13:20 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFxBDCVM0lxoN9ZL+rjhjeK4QxPl4qkHEuOCcPgEadh9gZ/Qv9gcxEKhH1eYxXZaLECuNM88A==
X-Received: by 2002:a05:600c:4ed4:b0:41f:dc27:a7c1 with SMTP id
 5b1f17b1804b1-421280e37a7mr18609985e9.5.1717078399880; 
 Thu, 30 May 2024 07:13:19 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4212706c46fsm26284395e9.28.2024.05.30.07.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 May 2024 07:13:19 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Thu, 30 May 2024 15:12:34 +0100
Message-Id: <20240530141241.369886-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240530141241.369886-1-mate.kukri@canonical.com>
References: <20240530141241.369886-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.085,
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
