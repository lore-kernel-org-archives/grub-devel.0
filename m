Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E437C27C79
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 12:57:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJBuf-0005Xl-5W; Mon, 17 Jun 2024 08:56:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJBub-0005XC-Ji
 for grub-devel@gnu.org; Mon, 17 Jun 2024 08:56:41 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJBuZ-00036L-WF
 for grub-devel@gnu.org; Mon, 17 Jun 2024 08:56:41 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-a6f21ff4e6dso593421666b.3
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 05:56:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718628997; x=1719233797; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=cdmi9Ki+2V+fFVEROY1CPBS5CaPphn6hHPMT8G8+898=;
 b=OH0FGg2OWFfkgAjtoyKsdeMy/bucwq1EOxfBoZGH6TYQ7EpHpEvOMI/UYybn14f3L3
 FJwCfX40ATyoV6FPQ6JX1urlO3qWtFFrrPOBSn4nR2abEpxGY+3LoDVN4jxi398p0KTf
 z4T5PwOLV+ywvBwk72wZaJEPRO0qF2P2pRflBk2M/0OVICLeUSVNIdXwICW8c2KWyKjz
 64vrUFfSY3sCKwfIhHvfDBlwK1sTowej8Q7CGjMuB4vcuF9or9JkA6/k/8PWGzsyDDuE
 s9TaEOkEM3Gbf0L8/drpDPrX/euillcyVm+0rrvsRjstEXIydn7f44N+brUplq3EeQsm
 N3rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718628997; x=1719233797;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=cdmi9Ki+2V+fFVEROY1CPBS5CaPphn6hHPMT8G8+898=;
 b=GjrtZ/XhMwqXbm+2oekhBAlaFf0ze37Uw8mTvip7F3xINHMISuwJisvtGk16ZLpDWP
 Ur4FgIGgn7nvbaxCvQ+4Z9zOfcxplO/Q4nK2VuEXluxKUJc+JguO7qdoojkJ9ZV9tlNJ
 /gaXyqnnzokYPhFiKyz5MqVirbGnC7A4Am6XwuVL4GO4hQL2n3PC9kdQNg2gb8Vq2Jkd
 KvLa1PJtE81tO+t4mblC+4LjPOsctvEpoAls9a6Sf5XUmjrkobbFjsU6ee8mecd1TTNE
 6ZfAvIIgCiGAweHXg9OjlbL+CqeOYR7W17ZGCoeOc0GOq0sQQ2qrsFJddDqxG07cS02v
 5uzQ==
X-Gm-Message-State: AOJu0YxxRw69I9e5NxlSUn2TCqx5W3BqwEF0KIGY0cilxJ6wjskdkA/k
 DudacD7HyJTOSela7FXcNW5v2oIwq1GqlQUZRREF2JIVpCy8ptpK339R2VecoAG69g==
X-Google-Smtp-Source: AGHT+IEcEoEPl1b8++7WxZLF4q+Q7lHaH94yWv9nL4xGmF76Gnxr63Y3J+3KS7HTBqXwHqBKWNvbdw==
X-Received: by 2002:a17:907:874e:b0:a6f:8e42:b794 with SMTP id
 a640c23a62f3a-a6f8e42ca00mr77001066b.26.1718628997201; 
 Mon, 17 Jun 2024 05:56:37 -0700 (PDT)
Received: from localhost ([37.252.83.172]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6f56ed34a4sm507156666b.106.2024.06.17.05.56.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 05:56:36 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 1/2] cryptodisk: Fix translatable message
Date: Mon, 17 Jun 2024 15:56:30 +0300
Message-Id: <20240617125631.10861-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

Rml4ZXMgYnVnICM2NDQwOC4KU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIHwgNiArKyst
LS0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5
cHRvZGlzay5jCmluZGV4IGY5OGFjYWRlNi4uNWUxZWIyNzQzIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvZGlzay9jcnlwdG9kaXNrLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCkBA
IC0xMzU5LDkgKzEzNTksOSBAQCBncnViX2NtZF9jcnlwdG9tb3VudCAoZ3J1Yl9leHRjbWRfY29u
dGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoqYXJncykKIAogICAgICAgaWYgKGtleWZpbGVf
b2Zmc2V0ID4ga2V5ZmlsZS0+c2l6ZSkKIAlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VU
X09GX1JBTkdFLAotCQkJICAgTl8oIktleWZpbGUgb2Zmc2V0LCAlbGx1LCBpcyBncmVhdGVyIHRo
YW4iCi0JCQkgICAgICAia2V5ZmlsZSBzaXplLCAlIiBQUkl1R1JVQl9VSU5UNjRfVCksCi0JCQkg
ICBrZXlmaWxlX29mZnNldCwga2V5ZmlsZS0+c2l6ZSk7CisJCQkgICBOXygiS2V5ZmlsZSBvZmZz
ZXQsICVsbHUsIGlzIGdyZWF0ZXIgdGhhbiAiCisJCQkgICAgICAia2V5ZmlsZSBzaXplLCAlbGx1
IiksCisJCQkgICBrZXlmaWxlX29mZnNldCwgKHVuc2lnbmVkIGxvbmcgbG9uZykga2V5ZmlsZS0+
c2l6ZSk7CiAKICAgICAgIGlmIChncnViX2ZpbGVfc2VlayAoa2V5ZmlsZSwgKGdydWJfb2ZmX3Qp
IGtleWZpbGVfb2Zmc2V0KSA9PSAoZ3J1Yl9vZmZfdCkgLTEpCiAJcmV0dXJuIGdydWJfZXJybm87
Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
