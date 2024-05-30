Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EC76C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 30 May 2024 14:13:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCgWw-0001uW-DH; Thu, 30 May 2024 10:13:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgWu-0001uK-WB
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:21 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sCgWt-000228-9D
 for grub-devel@gnu.org; Thu, 30 May 2024 10:13:20 -0400
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 7D9CB3F223
 for <grub-devel@gnu.org>; Thu, 30 May 2024 14:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717078397;
 bh=/Vdbj/8k7dmPcwGIA5hQAE0n8lI+tCs2ogE6Pzm4+RQ=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=WUSI3WLoDW8pWZCR8hA+Wv+lhQQwXBqbyAv5I1tSSntTRhZUjWekztNjcgYuq5Qu2
 BHppe1axStIDfEHBnnhilfCKflsJ9e5kjuRvqMpZVtXeEHA9s/vhk8L2Qzj0/ljaLv
 Xa0ivhJ+axVUpIxHkICeFeKnvpC3N3vG84WJDvWLAUrtgaCUTIqXBiLFKuJcz3sLcK
 ynEZ1Umxdqq4k6ore9RbxDzj60hChIhgaYqZNhFXLz1iG0DRnl0M05mD/oRk4OJplI
 Pg/nN0LFkKz+RQStAGTm8g3wZiy18c5SpoWY43I7oaX6LRL9F83XLUqv9mf0huXZYR
 jIQpQ3Hf4InnQ==
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4212283a4caso7797205e9.1
 for <grub-devel@gnu.org>; Thu, 30 May 2024 07:13:17 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717078396; x=1717683196;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/Vdbj/8k7dmPcwGIA5hQAE0n8lI+tCs2ogE6Pzm4+RQ=;
 b=h7+1d8+1+CWtXDfGzQOe9/Z1oIzvX5ROH72uUpCYXVD+lmJK+VVMYIpZqkEha7swTC
 6WHRFdeAriTa/zCORi+W2MxG2DtzCrgGrPY/RZxCZ5YfG1Z+4sgqEyZhX/0ctCvkyw6w
 CEQoP6a21ofwO9Cfl8qUJPnyGoj2MNKlJqir7bYpchKxC0HEGQDkGRSwHfNMr7PdqEhb
 zWYxIP1HY7tg65Kw4/0KBaOcuYu/rGGOGG+BGVVogd0xFJcc6MsOesH+1d0BZXEn7Cez
 KyN7L2FOo++xnokb8QJC3xg8YPrc0aayLPbVqMKdB5qCpw3rMbFtvmFooUKlLl7CEv33
 7PvA==
X-Gm-Message-State: AOJu0YyK7VIzBWzlxsWOz7U0R145lelSPynnkH8XVuAY3lXBvmTer9y7
 oKaH/VkkkQHZ+zWObNpPR2tE7Go0TkIRHgHVjlMHVt2tTdIIQI9usdCOaTb3goHXtZb24HduBxf
 yAnexjrM79mBEcm6nhEKKOJynNWqWR2XRsJQhDC/RWh9ZwTJF7pvHgMltWZ9RU5gTjyqsEYusD7
 0=
X-Received: by 2002:a05:600c:3555:b0:41c:3e1:9db9 with SMTP id
 5b1f17b1804b1-421279277c2mr21421135e9.27.1717078396770; 
 Thu, 30 May 2024 07:13:16 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHR8Tj8vzoGF2fWE4MyeZXlWtXXMG75DtamPVzpNeigmE5PghsE5zuXWv0cGp+JHw7aWpLHqA==
X-Received: by 2002:a05:600c:3555:b0:41c:3e1:9db9 with SMTP id
 5b1f17b1804b1-421279277c2mr21420965e9.27.1717078396468; 
 Thu, 30 May 2024 07:13:16 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4212706c46fsm26284395e9.28.2024.05.30.07.13.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 May 2024 07:13:16 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 01/10] modules: make .module_license read-only
Date: Thu, 30 May 2024 15:12:33 +0100
Message-Id: <20240530141241.369886-2-mate.kukri@canonical.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IC5tb2R1bGVf
bGljZW5zZSBpcyBzZXQgd3JpdGFibGUgKHRoYXQgaXMsIHRoZSBzZWN0aW9uIGhhcyB0aGUKU0hG
X1dSSVRFIGZsYWcgc2V0KSBpbiB0aGUgbW9kdWxlJ3MgRUxGIGhlYWRlcnMuICBUaGlzIHByb2Jh
Ymx5IG5ldmVyCmFjdHVhbGx5IG1hdHRlcnMsIGJ1dCBpdCBjYW4ndCBwb3NzaWJseSBiZSBjb3Jy
ZWN0LgoKVGhpcyBwYXRjaCBzZXRzIHRoYXQgZGF0YSBhcyAiY29uc3QiLCB3aGljaCBjYXVzZXMg
dGhhdCBmbGFnIG5vdCB0byBiZQpzZXQuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpv
bmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRq
ZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3Jp
QGNhbm9uaWNhbC5jb20+ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvCi0tLQogaW5j
bHVkZS9ncnViL2RsLmggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEg
ZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUvZ3J1
Yi9kbC5oCmluZGV4IGNkMWY0NmM4Yi4uNzUwZmM4ZDNkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dy
dWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMTE5LDcgKzExOSw3IEBAIGdydWJf
bW9kX2ZpbmkgKHZvaWQpCiAjZGVmaW5lIEFUVFJJQlVURV9VU0VEIF9fdW51c2VkX18KICNlbmRp
ZgogI2RlZmluZSBHUlVCX01PRF9MSUNFTlNFKGxpY2Vuc2UpCVwKLSAgc3RhdGljIGNoYXIgZ3J1
Yl9tb2R1bGVfbGljZW5zZVtdIF9fYXR0cmlidXRlX18gKChzZWN0aW9uIChHUlVCX01PRF9TRUNU
SU9OIChtb2R1bGVfbGljZW5zZSkpLCBBVFRSSUJVVEVfVVNFRCkpID0gIkxJQ0VOU0U9IiBsaWNl
bnNlOworICBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9saWNlbnNlW10gX19hdHRyaWJ1
dGVfXyAoKHNlY3Rpb24gKEdSVUJfTU9EX1NFQ1RJT04gKG1vZHVsZV9saWNlbnNlKSksIEFUVFJJ
QlVURV9VU0VEKSkgPSAiTElDRU5TRT0iIGxpY2Vuc2U7CiAjZGVmaW5lIEdSVUJfTU9EX0RFUChu
YW1lKQlcCiBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9kZXBlbmRfIyNuYW1lW10gXAog
IF9fYXR0cmlidXRlX18oKHNlY3Rpb24oR1JVQl9NT0RfU0VDVElPTihtb2RkZXBzKSksIEFUVFJJ
QlVURV9VU0VEKSkgPSAjbmFtZQotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
