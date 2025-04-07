Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC42DC36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 18:31:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1rEz-0006Of-35; Mon, 07 Apr 2025 14:30:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1u1rEv-0006O6-Ft
 for grub-devel@gnu.org; Mon, 07 Apr 2025 14:30:33 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1u1rEt-0003oL-LV
 for grub-devel@gnu.org; Mon, 07 Apr 2025 14:30:33 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id B1DA03F1EE
 for <grub-devel@gnu.org>; Mon,  7 Apr 2025 18:30:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1744050628;
 bh=DX79Nc6RuKr1KvEPZmxiu7h5B1rXwrAyn+KcJ1oHmdQ=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=boy1X6gXNtCd4CpddSy2YuWT4KvTFUpGl/VVDX5m8iS9DUdpOrYy+cvL9W8rIBSe4
 qegIphj1pmvYoHfUPAhe6Y6xXykbONgamXxra8+RX7M4F7MIM/T3Vw0MkegEQ8Gfq3
 hG5IXSlTX70I5qR1hk+y5u43qBTNcoriR83ZXbKCE+lOm61Dm1Zt6qOmmkY7LApbEV
 LvCh9TB171oRL7QtOcRR/LhiVp2EDpR6l6neUiB6bMPDegzaQ5UDZLIYdo7ic5TOxI
 FVTpTMBt6/uG2VAdsxRY6cFPhZFufv5ut1hEKtdvx70juUEOlS8cMYQOtzszqsEq4P
 aZqdP7jOo1Exw==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-3913aaf1e32so2820118f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 11:30:28 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744050628; x=1744655428;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DX79Nc6RuKr1KvEPZmxiu7h5B1rXwrAyn+KcJ1oHmdQ=;
 b=tELsJSBm/au9RA2THmWdCl5Tb+YawHPYlOZxnNwBilcqUbNQMxGi8v/cu6AoI6TSwa
 R2bB7MYDkZl93NdAfOqaJ2xvciG+C/VgvBAiRJzQtXL8iQ7ski9LTyCfW9R9SxGwXJeS
 MO/ZI2pgg/wop7i5qxHKWB4cJ/u/0uCBDbwD6DSAdxJhHWxGvhcSGzH5knBxV7kZSaLx
 ScumHASEgRYAQTldKrGhArTTpLoVZquYA8MYZYuhw82ROXzDqAeKm8s5QSACEs2FjD0S
 bxjXXnSPHkrZSTjFi8TnzQEOJN2/JduQQtr9Ok98qdGrze7vuGjy9YR0s9ueofLDb2yN
 UDWw==
X-Gm-Message-State: AOJu0Yyp4loqVHUV8GDeEM3OuaSIm8JsVIxdKHE9/XAVxjMNOMrA8qk9
 TIIrsmJbvj5y6C79AsJoQUChxj2cjUUukmXaZf8mtIIWMQi2bcJ2kcYTZx9Z8c/VOBr8mXeweyB
 Bw3nYrlcf+9RWhH04DJOb2ZFL9Nr2rSA0xM6d28HLv4LqGJ9XCgdfY2IBP9jiEykwSXE2j8Wh
X-Gm-Gg: ASbGncvPgQy4fRaWKBH8M+vuScJp2/IiRhEP0Ne0ONW5KvT+twt5pKqDCmHT6/626mT
 6mRIMFbw1HLz/DldQwexUf0+glHomOnUCkdRa5dh+9zk2vH+fRyeSdCwfSpukrYwEgmIxck2eIH
 1OI5ZtoZS1UX++mX0Ix+rYaYdLQHvHTuftzNMire10I+JwbSJxFzywyvp25A8s88s9p2+qMgTW5
 i0shZEo6pIv6S5LA1aVce3dqmyvKY6jtOjR6agO20zW9Khxjttqv87QMggBdfP8tP9gbEO5BdCT
 UAND5Wc4IBcBs15DgnP73mjPt7b7Jmrh
X-Received: by 2002:a5d:5983:0:b0:391:2e31:c7e1 with SMTP id
 ffacd0b85a97d-39d0864b971mr10547125f8f.4.1744050628268; 
 Mon, 07 Apr 2025 11:30:28 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGa/QMs7azVSiCbCFFdg5qwUTGiO+yY7tekpON5yRPExUIRmFjmOxjbg6kFLxCLu4Iwk6e0Ag==
X-Received: by 2002:a5d:5983:0:b0:391:2e31:c7e1 with SMTP id
 ffacd0b85a97d-39d0864b971mr10547113f8f.4.1744050627891; 
 Mon, 07 Apr 2025 11:30:27 -0700 (PDT)
Received: from shodan.fritz.box ([2001:a61:2531:3001:c61a:bade:56f:9cbb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43ec1795205sm142245485e9.30.2025.04.07.11.30.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 11:30:27 -0700 (PDT)
From: Tobias Heider <tobias.heider@canonical.com>
To: grub-devel@gnu.org
Cc: Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH] arm64: Limit memory allocations to 4GB boundary
Date: Mon,  7 Apr 2025 20:30:02 +0200
Message-ID: <20250407183002.601690-1-tobias.heider@canonical.com>
X-Mailer: git-send-email 2.48.1
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.32,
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

U29tZSBRdWFsY29tbSBTbmFwZHJhZ29uIFggRWxpdGUgYmFzZWQgbWFjaGluZXMgbGlrZSB0aGUg
TGVub3ZvIFRoaW5rcGFkIFQxNHMKY3Jhc2ggd2hlbiB0cnlpbmcgdG8gdXNlIG1lbW9yeSBhYm92
ZSAweGZmZmZmZmZmLgpFbmZvcmNpbmcgdGhlIHNhbWUgNEdCIGxpbWl0IGFzIHdlIGRvIG9uIHg4
Nl82NCBmaXhlcyB0aGUgaXNzdWUuCgpTaWduZWQtb2ZmLWJ5OiBUb2JpYXMgSGVpZGVyIDx0b2Jp
YXMuaGVpZGVyQGNhbm9uaWNhbC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2FybTY0L2VmaS9tZW1v
cnkuaCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigt
KQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9hcm02NC9lZmkvbWVtb3J5LmggYi9pbmNsdWRl
L2dydWIvYXJtNjQvZWZpL21lbW9yeS5oCmluZGV4IGM2Y2IzMjQxNy4uMmM2NDkxOGUzIDEwMDY0
NAotLS0gYS9pbmNsdWRlL2dydWIvYXJtNjQvZWZpL21lbW9yeS5oCisrKyBiL2luY2x1ZGUvZ3J1
Yi9hcm02NC9lZmkvbWVtb3J5LmgKQEAgLTEsNiArMSw2IEBACiAjaWZuZGVmIEdSVUJfTUVNT1JZ
X0NQVV9IRUFERVIKICNpbmNsdWRlIDxncnViL2VmaS9tZW1vcnkuaD4KIAotI2RlZmluZSBHUlVC
X0VGSV9NQVhfVVNBQkxFX0FERFJFU1MgMHhmZmZmZmZmZmZmZmZVTEwKKyNkZWZpbmUgR1JVQl9F
RklfTUFYX1VTQUJMRV9BRERSRVNTIDB4ZmZmZmZmZmYKIAogI2VuZGlmIC8qICEgR1JVQl9NRU1P
UllfQ1BVX0hFQURFUiAqLwotLSAKMi40OC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
