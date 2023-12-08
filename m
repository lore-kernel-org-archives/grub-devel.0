Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B322AC4167B
	for <grub-devel@archiver.kernel.org>; Fri,  8 Dec 2023 16:58:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rBeBA-0005Mx-80; Fri, 08 Dec 2023 11:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rBeB7-0005Mo-KJ
 for grub-devel@gnu.org; Fri, 08 Dec 2023 11:58:17 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1rBeB5-0000U9-UZ
 for grub-devel@gnu.org; Fri, 08 Dec 2023 11:58:17 -0500
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6DDE93F4C0
 for <grub-devel@gnu.org>; Fri,  8 Dec 2023 16:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1702054692;
 bh=eumwIF7nIAyaLn+cWS2jSyCEufvPQkflgqnQDPdnHYg=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=uqYbMEiKhWhcogw80UeNxjyaRo+Q52/2mb0Gx19j+/sJUuORsHo2oMm5LUj0PWhnj
 UvclujG1qfCRu7XxJjS4XEnn9hKn8TS9Q0qpw8kqIBNSkGQQPXWG5izXScDVZ108UA
 ZVIJOCiKHM0pOKz87iCdyxgS5nRkVq4sX+H3sMdjMDcrLSq0UnZX7JcxpbASoIPM8p
 fAIq8XTolRML3K7HmCmKdLfbw81p/Q0kXr3ptAq2rd8cw6dEEfwEOyeqMAlvex7r1C
 08IJSP+0AGDIgHOvqqJlFMJI9sJa5nbSKy86z36CU92GcjKGgempqd5D3N48EkJEGX
 GunOjjq61OQaA==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-3334286b720so1966431f8f.1
 for <grub-devel@gnu.org>; Fri, 08 Dec 2023 08:58:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702054692; x=1702659492;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=eumwIF7nIAyaLn+cWS2jSyCEufvPQkflgqnQDPdnHYg=;
 b=bfLeVTfiDSMT2lrDhY6AI/7lMRaQ44n/KuMmBdgevGrtfPOTfYRaWrNHYfd26jH4Nd
 9xS3At5c9pNQ81p3M7G5TyYXIkI5S5dr0jC6QZICy7NHJs1SQNIf9C59qTGHofF1Ctq8
 ZXpU+EL+fI11qVg9iPEliurQIkJ03fn4V5zih7YlS1LRyw840z1rK1YVraLcp25VoziL
 cMdm0uTmaiVfg1W5DRUl7gp3autjMZyDAnGldACZ+8D/2SLJ06yWTKccu5ZaFj5O35Mo
 lXNE5hmLckDruGTS098VcnJaGf2xGfRc1pAP74/5Zb0o5jTeRcLfjwT+zAjMVsQ8+B3b
 CJ4g==
X-Gm-Message-State: AOJu0Yw3G3+pb6sqHBcwzpq6KZS7PJgHa7SFKN1LjS/eZbU3MyOwP2Os
 c+sjHPR7GcZZN0BnbzIk7Ow2uyqZ69dO1vm52Qx5spXS1xOxQK0m5A7qIACzfTk3mFHKM5lKlhU
 ZwZ26wol5P+tR6pF+9r9ianujbfcJKWl2/+V6
X-Received: by 2002:a1c:4c07:0:b0:40b:5e22:2ef with SMTP id
 z7-20020a1c4c07000000b0040b5e2202efmr84065wmf.91.1702054692203; 
 Fri, 08 Dec 2023 08:58:12 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGY3igwFfbYmPYaTToesHPCNPAUb0XGQ2Nqb+Cf+JUlYj1Q4wfUx0qIWYGuhl9Uli4Q7aRGVQ==
X-Received: by 2002:a1c:4c07:0:b0:40b:5e22:2ef with SMTP id
 z7-20020a1c4c07000000b0040b5e2202efmr84061wmf.91.1702054691783; 
 Fri, 08 Dec 2023 08:58:11 -0800 (PST)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::3547])
 by smtp.gmail.com with ESMTPSA id
 iv11-20020a05600c548b00b0040b34409d43sm3413549wmb.11.2023.12.08.08.58.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Dec 2023 08:58:11 -0800 (PST)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH] grub-install: Move platdir path canonicalization after files
 were copied to grubdir
Date: Fri,  8 Dec 2023 16:57:55 +0000
Message-Id: <20231208165754.656797-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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

VGhlIHByZXZpb3VzIGdydWItaW5zdGFsbCBwYXRjaCBkZWxheWluZyB0aGUgY29weWluZyBvZiBm
aWxlcyBjYXVzZWQgYQpyZWdyZXNzaW9uIHdoZW4gaW5zdGFsbGluZyB3aXRob3V0IGFuIGV4aXN0
aW5nIGRpcmVjdG9yeSBzdHJ1Y3R1cmUuCgpUaGlzIHBhdGNoIGVuc3VyZXMgdGhhdCB0aGUgcGxh
dGZvcm0gZGlyZWN0b3J5IGFjdHVhbGx5IGV4aXN0cyBieSB0aGUKdGltZSB0aGUgY29kZSB0cmll
cyB0byBjYW5vbmljYWxpemUgaXRzIGZpbGVuYW1lLgoKU2lnbmVkLW9mZi1ieTogTWF0ZSBLdWty
aSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAy
NCArKysrKysrKysrKystLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25z
KCspLCAxMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItaW5zdGFsbC5jIGIv
dXRpbC9ncnViLWluc3RhbGwuYwppbmRleCA5ZmViNGVhOWUuLjdkYzU2NTdiYiAxMDA2NDQKLS0t
IGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dydWItaW5zdGFsbC5jCkBAIC0xMzY2
LDE4ICsxMzY2LDYgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgICAgIHJlbGF0
aXZlX2dydWJkaXIgPSB4c3RyZHVwICgiLyIpOwogICAgIH0KIAotICBjaGFyICpwbGF0bmFtZSA9
ICBncnViX2luc3RhbGxfZ2V0X3BsYXRmb3JtX25hbWUgKHBsYXRmb3JtKTsKLSAgY2hhciAqcGxh
dGRpcjsKLSAgewotICAgIGNoYXIgKnQgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGdydWJk
aXIsCi0JCQkJICAgcGxhdG5hbWUpOwotICAgIHBsYXRkaXIgPSBncnViX2Nhbm9uaWNhbGl6ZV9m
aWxlX25hbWUgKHQpOwotICAgIGlmICghcGxhdGRpcikKLSAgICAgIGdydWJfdXRpbF9lcnJvciAo
XygiZmFpbGVkIHRvIGdldCBjYW5vbmljYWwgcGF0aCBvZiBgJXMnIiksCi0JCSAgICAgICB0KTsK
LSAgICBmcmVlICh0KTsKLSAgfQotCiAgIGNoYXIgKnByZWZpeF9kcml2ZSA9IE5VTEw7CiAgIGNo
YXIgKmluc3RhbGxfZHJpdmUgPSBOVUxMOwogCkBAIC0xNDA4LDYgKzEzOTYsMTggQEAgbWFpbiAo
aW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgaWYgKCFncnViX3V0aWxfaXNfcmVndWxhciAoZW52
ZmlsZSkpCiAgICAgZ3J1Yl91dGlsX2NyZWF0ZV9lbnZibGtfZmlsZSAoZW52ZmlsZSk7CiAKKyAg
Y2hhciAqcGxhdG5hbWUgPSAgZ3J1Yl9pbnN0YWxsX2dldF9wbGF0Zm9ybV9uYW1lIChwbGF0Zm9y
bSk7CisgIGNoYXIgKnBsYXRkaXI7CisgIHsKKyAgICBjaGFyICp0ID0gZ3J1Yl91dGlsX3BhdGhf
Y29uY2F0ICgyLCBncnViZGlyLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBw
bGF0bmFtZSk7CisgICAgcGxhdGRpciA9IGdydWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAodCk7
CisgICAgaWYgKCFwbGF0ZGlyKQorICAgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJmYWlsZWQgdG8g
Z2V0IGNhbm9uaWNhbCBwYXRoIG9mIGAlcyciKSwKKyAgICAgICAgICAgICAgICAgICAgICAgdCk7
CisgICAgZnJlZSAodCk7CisgIH0KKwogICBsb2FkX2NmZyA9IGdydWJfdXRpbF9wYXRoX2NvbmNh
dCAoMiwgcGxhdGRpciwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAibG9hZC5j
ZmciKTsKIAotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
