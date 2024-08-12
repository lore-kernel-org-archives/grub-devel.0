Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F474C3DA7F
	for <grub-devel@archiver.kernel.org>; Mon, 12 Aug 2024 14:14:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sdVnp-0007Gh-Jo; Mon, 12 Aug 2024 10:13:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1sdVnn-0007GI-Nr
 for grub-devel@gnu.org; Mon, 12 Aug 2024 10:13:40 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1sdVnl-0005YH-9V
 for grub-devel@gnu.org; Mon, 12 Aug 2024 10:13:39 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 51ACA3F6A6
 for <grub-devel@gnu.org>; Mon, 12 Aug 2024 14:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723472014;
 bh=3MvaJG8XrCWJ7kvM6JiNZnArQ0woSNRW/7F4vDKBiF8=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=EY8kM2kTU/hJRqBel/5FJRpYYYBI2ypj30z0RVl2C0dVGqmcYOHjfmGiGSsyR1Yqf
 dHH9Dwrcq10PZW4AGBii+4GDeUFhJ6hmpGtJCxqkqeYe67ssYXbMdAbtxTwkGGkD24
 MNIr95VK3AhFBHJ7K9NK3c6wFKPMP1Eno0LrUqVIw2Qm97qdVrYI4VVhPSNmiDyqtf
 1wxD28jY6LiIxQoJv+zChyyEc1LUeSkvHGta8XoAP0MXXoN9SqfJtYXwMgUbEmeKhn
 ToposuNMLoHMDj31+2xtA9A1yuG7nvlqp/u1ZLz7D8KNSKxeyV+6ZNRzHE7uemFZT1
 Gh0H+ogTqonZA==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-3685bbd6dfbso2570750f8f.0
 for <grub-devel@gnu.org>; Mon, 12 Aug 2024 07:13:34 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723472013; x=1724076813;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=3MvaJG8XrCWJ7kvM6JiNZnArQ0woSNRW/7F4vDKBiF8=;
 b=Z6B9WTxRjL0xmO3lsFlVZYGdOkDL8KX0bBxZX4b/uDevz4yNPm7/giCIz07sCGsR++
 p9vofxqyNSIvdrgUa5I1ZDnzBjdwhkBqolPpcOc9H3Mf0pAF8KYFMhvenZqUJh8c49Rc
 ZrYmeeTaeqQfpiK+L/K4WxoWcYawozAHkOTOe/KtQl37pMsd3YkYpgaUMz7DPPYFXtCo
 TUppQZOMhbyx3Nmc40xfbdaTRbiiugd5IG3QgPBgPiddvDv2cjZphH17j8JQ+T517QSk
 c407/TEfbe10X4l4AxlUacobPyGFGpwLh/TnfxJDaIMXRGA7cRrE9CXh8kcePLUFuMZU
 pLpA==
X-Gm-Message-State: AOJu0Yzxd1Asv2D6Jgthj7876CZDiTyaUPCI2KOueRqrHYJgQuq+FJFg
 qruWkG2F2ATV4ajGPc994BAAEQJ0qum1CYgG8HucfxOpzK3Kp/b4jYiU9Q+I/tZsU60oHDZDgwN
 HQylEiHcSnd8LAs0VdLlPn3LL/+PhpigoGuWpPQFOgNCSyGUhL95/cqPj/6SB27y9
X-Received: by 2002:adf:eac5:0:b0:368:7564:5a1d with SMTP id
 ffacd0b85a97d-3716cd01dc7mr306660f8f.35.1723472013017; 
 Mon, 12 Aug 2024 07:13:33 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFMFzLJyjbsOA8+CSqv5kCrmfk+z2VQTMuzOjHZDlDRlXaMMx+zzfuArpIGNTPajZwCW58alA==
X-Received: by 2002:adf:eac5:0:b0:368:7564:5a1d with SMTP id
 ffacd0b85a97d-3716cd01dc7mr306638f8f.35.1723472012521; 
 Mon, 12 Aug 2024 07:13:32 -0700 (PDT)
Received: from localhost.localdomain
 (ip-178-202-041-098.um47.pools.vodafone-ip.de. [178.202.41.98])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-36e4c36be6dsm7646723f8f.20.2024.08.12.07.13.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 12 Aug 2024 07:13:31 -0700 (PDT)
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: GRUB development <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] riscv: use time register in grub_efi_get_time_ms()
Date: Mon, 12 Aug 2024 16:13:18 +0200
Message-ID: <20240812141318.276757-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.126,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

VGhlIGN5Y2xlIHJlZ2lzdGVyIGlzIG5vdCBndWFyYW50ZWVkIHRvIGNvdW50IGF0IGNvbnN0YW50
IGZyZXF1ZW5jeS4KSWYgaXQgaXMgY291bnRpbmcgYXQgYWxsIGRlcGVuZHMgb24gdGhlIHN0YXRl
IHRoZSBwZXJmb3JtYW5jZSBtb25pdG9yaW5nCnVuaXQuCgpVc2UgdGhlIHRpbWUgcmVnaXN0ZXIg
dG8gbWVhc3VyZSB0aW1lLgoKU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNoYXJkdCA8aGVp
bnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9rZXJuL3Jpc2N2
L2VmaS9pbml0LmMgfCAxNSArKysrKysrLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2Vy
dGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vcmlz
Y3YvZWZpL2luaXQuYyBiL2dydWItY29yZS9rZXJuL3Jpc2N2L2VmaS9pbml0LmMKaW5kZXggMzg3
OTVmZTY3Li41MTllNDYyNWEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL3Jpc2N2L2VmaS9p
bml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvZWZpL2luaXQuYwpAQCAtMzMsMTYgKzMz
LDE1IEBAIGdydWJfZWZpX2dldF90aW1lX21zICh2b2lkKQogICBncnViX3VpbnQ2NF90IHRtcjsK
IAogI2lmIF9fcmlzY3ZfeGxlbiA9PSA2NAotICBhc20gdm9sYXRpbGUgKCJyZGN5Y2xlICUwIiA6
ICI9ciIgKHRtcikpOworICBhc20gdm9sYXRpbGUgKCJyZHRpbWUgJTAiIDogIj1yIih0bXIpKTsK
ICNlbHNlCiAgIGdydWJfdWludDMyX3QgbG8sIGhpLCB0bXA7Ci0gIGFzbSB2b2xhdGlsZSAoCi0g
ICAgIjE6XG4iCi0gICAgInJkY3ljbGVoICUwXG4iCi0gICAgInJkY3ljbGUgJTFcbiIKLSAgICAi
cmRjeWNsZWggJTJcbiIKLSAgICAiYm5lICUwLCAlMiwgMWIiCi0gICAgOiAiPSZyIiAoaGkpLCAi
PSZyIiAobG8pLCAiPSZyIiAodG1wKSk7CisgIGFzbSB2b2xhdGlsZSAoIjE6XG4iCisgICAgICAg
ICAgICAgICAgInJkdGltZWggJTBcbiIKKyAgICAgICAgICAgICAgICAicmR0aW1lICUxXG4iCisg
ICAgICAgICAgICAgICAgInJkdGltZWggJTJcbiIKKyAgICAgICAgICAgICAgICAiYm5lICUwLCAl
MiwgMWIiCisgICAgICAgICAgICAgICAgOiAiPSZyIihoaSksICI9JnIiKGxvKSwgIj0mciIodG1w
KSk7CiAgIHRtciA9ICgoZ3J1Yl91aW50NjRfdCloaSA8PCAzMikgfCBsbzsKICNlbmRpZgogCi0t
IAoyLjQ1LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
