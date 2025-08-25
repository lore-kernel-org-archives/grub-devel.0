Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0868ECA0FE1
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 02:51:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqNHr-0000cE-IA; Sun, 24 Aug 2025 22:50:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHq-0000c6-Hi
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:22 -0400
Received: from mail-il1-x12c.google.com ([2607:f8b0:4864:20::12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqNHp-000809-1S
 for grub-devel@gnu.org; Sun, 24 Aug 2025 22:50:22 -0400
Received: by mail-il1-x12c.google.com with SMTP id
 e9e14a558f8ab-3ea8b3a64b8so19718905ab.2
 for <grub-devel@gnu.org>; Sun, 24 Aug 2025 19:50:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756090219; x=1756695019; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=NUJpdZtazzrihxbibE6HeRKZ5RM3ncS91r2oZpP6zWc=;
 b=Ow8+PJIWY0biefN4D94X+uQcomw8+wSzMmQQf2CIU732cdl4155LFEI+5OJncf8SL+
 GvoOE9wt/oSnxS9B52R25JVkMMxg85R0/Gk5p98sSxy6OdKHFJppd12rBGUB5/8wBfM6
 2p8gzksraYzSooIkNH3VNwb2hY0TCXP45PElk3iyKdEAC4X9pUQYlsIcmqguDCo8PgSf
 wub1UXZ/BOeQDhtAkjOI5Rsk3ZiiEsCz3yifFP7+GVzxnvPgwofmPrD6iD88/JcSGgI9
 b/vDKClfbgRkTWNCPyD4H1PRNJR5SPeBOyaD42bC9CYt82+lerc/R1hI5EljFSkiY0lA
 PuXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756090219; x=1756695019;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=NUJpdZtazzrihxbibE6HeRKZ5RM3ncS91r2oZpP6zWc=;
 b=Z4thEaVpHxq30WfGCrt5STvxwQtJHQ/IxCwCEi6ZcnkergOY0vk5i68T9aKlmQcFcz
 NLVleB9gioFRbKuGsxVXuK2aulIqPNr/JUDFS57Pn0G0gCx2jAVSpFy0Z+rXEEUsjTu5
 7j7kecnj6UxnXiOfC3DhqO1DdOjceHtCfzM3W+DlRZyuyGvq2y0UV7UjLtlgapjQCAh6
 Oz/qK7ZzgMMFrK0KQUfdimzhe3qF3x76BibNrI1DUn7XggRs45tvTAqD28b1fC7536i4
 onwICcMzIo4Fa/5kGYGqvcyPJ/gdJMziWFJuH6epnW5WSpTwtH1I0A50QQWkPygN5mjA
 xypw==
X-Gm-Message-State: AOJu0YwrRBl5B7RwToTUYlZsJ6KQC7NqxV25bUVpK+E2Yv00ndajUHYN
 FcCrEr52A21gUAD18rKkUJ/NI3nZCSuqTquMSA5x+U4J/31oJpa3csdNOqQFSkD+
X-Gm-Gg: ASbGncs9iPjZB4VqXpvrTJe5fNyAfbaLWKRREKEejyjexK6Y5RpvddrjHsNiU5cca3O
 POOJwddxPIYIxGuf3dKHDr1eElBtW3DKrIF0Ax0XGvCKNTr1Pr++GYjF5XfE9wk1Kpgx/GQT/+d
 C+nWEY/hxJYad7SawxtS9+Vz8nTfI4VT+A1nScUQN0dM44Qyu88UmyWXjGsAxQdIfqpucME1Fj7
 hjUWIn0CSiwZ5DGGtY47FJtYgu0J1irmcs5OD1MGEIWubJl/KJFlyy6gVw/hHMPLyZQI8aQmCcA
 9RUvDPjVrSkeKEDqXrRRTDdIyf7li65ouYyLoAGB7HwrRQVJR4uEF+W4q9QqlSdiXDrxSdRZXAc
 7cmB+4JBr87BG0j7W4pqjMitR2dCJVeJJtTlkCiBKR+xjr9n6pKhdnQ+yrsgqkrKydTlAcUf+Ce
 19XtbEaYq8lrX+sZzxDZ8E
X-Google-Smtp-Source: AGHT+IHafGN6uGMQytcpjPJb1sr4axVbRMfGu2mvlXQWde4kiY31KIUrYaQAkASfU1V8JK+eagkmGQ==
X-Received: by 2002:a05:6e02:1647:b0:3ec:555e:1341 with SMTP id
 e9e14a558f8ab-3ec555e14c1mr37772175ab.20.1756090219363; 
 Sun, 24 Aug 2025 19:50:19 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3ecbc25c924sm10822185ab.10.2025.08.24.19.50.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 24 Aug 2025 19:50:18 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/4] Several GRUB documentation improvements
Date: Sun, 24 Aug 2025 21:50:10 -0500
Message-Id: <20250825025014.128526-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12c;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

MS4gU2V2ZXJhbCBtaW5vciBkb2N1bWVudGF0aW9uIGltcHJvdmVtZW50cy4KMi4gRG9jdW1lbnQg
bmV3IGxpYmdjcnlwdCBtb2R1bGVzLgozLiBDb3JyZWN0IC8gdXBkYXRlIHNldmVyYWwgVVJMcyBp
biB0aGUgZG9jdW1lbnRhdGlvbi4gCgpBbmRyZXcgSGFtaWx0b24gKDQpOgogIGRvY3M6IENsYXJp
ZnkgU2VjdGlvbiBIZWFkaW5nIGFuZCBGaXggV29yZGluZwogIGRvY3M6IERvY3VtZW50IE5ldyBs
aWJncnlwdCBNb2R1bGVzCiAgZG9jczogVXBkYXRlIEZ1dHVyZSBTZWN0aW9uIHRvIFJlZmxlY3Qg
Q3VycmVudCBSZWxlYXNlCiAgZG9jczogQ29ycmVjdCBTb21lIFVSTHMKCiBkb2NzL2dydWIudGV4
aSB8IDkzICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0t
CiAxIGZpbGUgY2hhbmdlZCwgODIgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCgotLSAK
Mi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
