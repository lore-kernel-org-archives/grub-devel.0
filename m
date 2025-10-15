Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A21ACCD194
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:02:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlB-0004pe-Vk; Tue, 14 Oct 2025 23:01:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkz-0004nl-QN
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:53 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkp-0007vK-JK
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:52 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-42557c5cedcso3225913f8f.0
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:00:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497235; x=1761102035; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ui5lrz52VYpGnl5jA6STErE3qyEuH2jI6WTf2amOrfE=;
 b=DRaFK62hzPzG1mHsvFnw5sXgHTZOydPLNiT9/VE1qCIy4EoN6KpR5/pHK503jp1gR0
 1Wut2R1pjYUVBXTH4fAUfKv41Ih9mhjjkK++tTY8O5If9UobKCkowIZqAOUpA9qNgk3t
 IJ25dhVPue7emTTxGmzQiZ+em9Wqu//vChS87fYc4XuGtTyzrY6txOZawCdopRB6DMZa
 rEOtBIiknq3B7g+PSaWq8/RGW0ESdJrh7WWqCd/ukYTyP9yy9xa8SUvcSyMEvqM6Vv+j
 yYqznMbguckDHzzE+MPWYNLMGR8NyjeaSxjdSQOGsg25sK+dfgBG38cTQ4pADtOfOijq
 bRbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497235; x=1761102035;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ui5lrz52VYpGnl5jA6STErE3qyEuH2jI6WTf2amOrfE=;
 b=ai+S+rtKCXfSuAMXtIFkOBoCuJAq0TScYnYeQWHBLeyfakS/htCqiJ8qXRJLb6qhyW
 Vo7thwYhHs3t9QIk+IEHyir4p3lrNwGkdptbWO7y/sECrEe6Q0zVZ16FlWdqh2mc22jC
 6fDxsrQBn0GgIEcgx7zr9SC6HLUhcoMXxUbjvlrBPvGYjU2ql8pNbdaVNTAvejm9mt1T
 VoYcCgy3K1IGmBYZEpzR5xHyC/WjjNIRy5EL1sQBNAH+5U8T5iq6Y12+Nbf+e6loCfYG
 gwlLuY+MuUOX/CoWjjmxtvFXB+EzNesKztbGJ51bOg2gFsC1ePGd2Mv1uLHYOcwU2bIE
 eFRw==
X-Gm-Message-State: AOJu0Yz9u1BIlCQcwSzFjSjDK6wZP6e2zsYPs2Ne6WAkTnfhnW7hWkba
 n9PKchl+7uN9j26288WWYRp9Xpw5TfhifaD1SoIkOlUCgrc101mPPST1eA+Y5SN7kNk+KEnh95s
 0ZNzQ
X-Gm-Gg: ASbGncv/RaHhTT0MJHO4/OF3hshI4x+mJ8TGffEuy59Ldg/8CnkhTiz2/P5FMrj/uTg
 Bl7FrI/P+FjGhtHdINDuxM0z5kHbhycQ8Gkq7m1QsUdTjiDQOJSj95dWBdgyGsiCxrCRBuAl0XS
 VtMZA2ruuOhvnDLdomic4xAgIoakQSfe3P7xnBJduyOoJd32jbH7EWxZ4QrEIqTA/Becx2DjO78
 Rlj7gnVFMMzTBItsEg3t+aKUbOv5lO9irXU9MD7QDJXMDP5puEJDlUpoDZCXg1DAq4PcFuU17hm
 vKb21T5y+As1HO2ivrkTXUM6p7AJcyc0QIWFWmCCULgs624SWJ54vS5mGKW12uHz3/mXVyqHcb+
 oDIhZI++8pZGv6x3vBKd+7hfqQGJiB1WbW/xIl5o+w2uWKISYhRc06KCJqVZM1LKSGjPGAZ7nsz
 xzrSsQXw==
X-Google-Smtp-Source: AGHT+IGkm7xfRKUnYUZaAulP7bhRUAGwET4UYgNWsX6Ni3Xnvn3RfcYMCPh7OV3wuI/Iu1WanWseHg==
X-Received: by 2002:a05:6000:25c4:b0:3f2:41c4:c7d5 with SMTP id
 ffacd0b85a97d-4266e7dff12mr18636619f8f.36.1760497234647; 
 Tue, 14 Oct 2025 20:00:34 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992b06075fsm17121456b3a.17.2025.10.14.20.00.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:00:34 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 01/13] util/import_gcry: Import kdf.c for Argon2
Date: Wed, 15 Oct 2025 11:00:16 +0800
Message-ID: <20251015030028.22451-2-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGltcG9ydF9nY3J5LnB5IHNjcmlwdCBub3cgaW1wb3J0cyBrZGYuYyBmcm9tIGxpYmdjcnlw
dC4gVG8gaXNvbGF0ZQp0aGUgQXJnb24yIGltcGxlbWVudGF0aW9uLCBhbGwgdW5yZWxhdGVkIGZ1
bmN0aW9ucyBoYXZlIGJlZW4gcmVtb3ZlZC4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGlu
QHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KLS0tCiB1dGlsL2ltcG9ydF9nY3J5LnB5IHwgMzEgKysrKysrKysrKysrKysrKysrKysr
KysrKysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDI4IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9pbXBvcnRfZ2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnku
cHkKaW5kZXggMWUyM2VlNzYwLi5iMjEzMTY0M2IgMTAwNjQ0Ci0tLSBhL3V0aWwvaW1wb3J0X2dj
cnkucHkKKysrIGIvdXRpbC9pbXBvcnRfZ2NyeS5weQpAQCAtMTQ1LDggKzE0NSw4IEBAIHdpdGgg
Y29kZWNzLm9wZW4gKG9zLnBhdGguam9pbiAoY2lwaGVyX2Rpcl9vdXQsICJjcnlwdG8ubHN0Iiks
ICJ3IiwgInV0Zi04IikgYXMKICAgICAgICAgaWYgcmUubWF0Y2ggKHIiKE1ha2VmaWxlXC5hbXxw
cmltZWdlblwuY3xjaXBoZXJcLmN8Y2lwaGVyLS4qXC5jfG1hYy0uKlwuY3xtYWNcLmN8cHVia2V5
XC5jKSQiLCBjaXBoZXJfZmlsZSk6CiAgICAgICAgICAgICBjaGxvZyA9ICIlcyVzOiBSZW1vdmVk
XG4iICUgKGNobG9nLCBjaGxvZ25ldykKICAgICAgICAgICAgIGNvbnRpbnVlCi0gICAgICAgICMg
VE9ETzogU3VwcG9ydCBLREYKLSAgICAgICAgaWYgcmUubWF0Y2ggKHIiKGtkZlwuY3xzY3J5cHRc
LmMpJCIsIGNpcGhlcl9maWxlKToKKyAgICAgICAgIyBUT0RPOiBTdXBwb3J0IHNjcnlwdCBLREYK
KyAgICAgICAgaWYgcmUubWF0Y2ggKHIiKHNjcnlwdFwuYykkIiwgY2lwaGVyX2ZpbGUpOgogICAg
ICAgICAgICAgY2hsb2cgPSAiJXMlczogUmVtb3ZlZFxuIiAlIChjaGxvZywgY2hsb2duZXcpCiAg
ICAgICAgICAgICBjb250aW51ZQogICAgICAgICAjIFRPRE86IFN1cHBvcnQgY2hhY2hhMjAgYW5k
IHBvbHkxMzA1CkBAIC0zMTMsNiArMzEzLDE3IEBAIHdpdGggY29kZWNzLm9wZW4gKG9zLnBhdGgu
am9pbiAoY2lwaGVyX2Rpcl9vdXQsICJjcnlwdG8ubHN0IiksICJ3IiwgInV0Zi04IikgYXMKICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY2hsb2duZXcgPSAiJXMgJXMiICUgKGNobG9n
bmV3LCBjaG1zZykKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbmNoID0gVHJ1ZQog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnRpbnVlCisgICAgICAgICAgICAgICAgICAg
ICAgICBlbGlmIHJlLm1hdGNoICgiX2djcnlfa2RmX3NlbGZ0ZXN0fGNoZWNrX29uZXxfZ2NyeV9r
ZGZfcGtkZjJ8X2djcnlfa2RmX2Rlcml2ZXxvcGVucGdwX3Mya3xiYWxsb25fY29udGV4dF9zaXpl
fGJhbGxvb25fKnxwcm5nX2Flc18qfG9uZXN0ZXBfa2RmXyp8aGtkZl8qfHg5NjNfa2RmXyoiLCBs
aW5lKSBpcyBub3QgTm9uZSBhbmQgY2lwaGVyX2ZpbGUgPT0gImtkZi5jIjoKKyAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAjIFRPRE8gU3VwcG9ydCBvdGhlciBLREZzCisgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgc2tpcCA9IDEKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBmbmFt
ZSA9IHJlLm1hdGNoICgiW2EtekEtWjAtOV9dKiIsIGxpbmUpLmdyb3VwICgpCisgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgY2htc2cgPSAiKCVzKTogUmVtb3ZlZC4iICUgZm5hbWUKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBpZiBuY2g6CisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGNobG9nbmV3ID0gIiVzXG4JJXMiICUgKGNobG9nbmV3LCBjaG1zZykKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBlbHNlOgorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBjaGxvZ25ldyA9ICIlcyAlcyIgJSAoY2hsb2duZXcsIGNobXNnKQorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBuY2ggPSBUcnVlCisgICAgICAgICAgICAgICAgICAgICAgICAgICAg
Y29udGludWUKICAgICAgICAgICAgICAgICAgICAgICAgIGVsc2U6CiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZncud3JpdGUgKGhvbGRsaW5lKQogICAgICAgICAgICAgICAgICAgICBtID0g
cmUubWF0Y2ggKCIjICppbmNsdWRlIDwoLiopPiIsIGxpbmUpCkBAIC00MzksNyArNDUwLDcgQEAg
d2l0aCBjb2RlY3Mub3BlbiAob3MucGF0aC5qb2luIChjaXBoZXJfZGlyX291dCwgImNyeXB0by5s
c3QiKSwgInciLCAidXRmLTgiKSBhcwogICAgICAgICAgICAgICAgICAgICAgICAgICAgIG5jaCA9
IFRydWUKICAgICAgICAgICAgICAgICAgICAgICAgIGNvbnRpbnVlCiAKLSAgICAgICAgICAgICAg
ICAgICAgbSA9IHJlLm1hdGNoIChyIigoc3RhdGljICk/Y29uc3QgY2hhciggfClcKnxzdGF0aWMg
Y29uc3QgZ2NyeV9tZF9zcGVjX3QgXCp8KHN0YXRpYyApP2dwZ19lcnJfY29kZV90fGdwZ19lcnJv
cl90fHZvaWR8KHN0YXRpYyApP2ludHwoc3RhdGljICk/dW5zaWduZWQgaW50fChzdGF0aWMgKT9n
Y3J5X2Vycl9jb2RlX3R8c3RhdGljIGdjcnlfbXBpX3R8c3RhdGljIHZvaWR8dm9pZHxzdGF0aWMg
ZWxsaXB0aWNfY3VydmVfdCkgKiQiLCBsaW5lKQorICAgICAgICAgICAgICAgICAgICBtID0gcmUu
bWF0Y2ggKHIiKChzdGF0aWMgKT9jb25zdCBjaGFyKCB8KVwqfHN0YXRpYyBjb25zdCBnY3J5X21k
X3NwZWNfdCBcKnwoc3RhdGljICk/Z3BnX2Vycl9jb2RlX3R8Z3BnX2Vycm9yX3R8dm9pZHwoc3Rh
dGljICk/aW50fChzdGF0aWMgKT91bnNpZ25lZCBpbnR8KHN0YXRpYyApP2djcnlfZXJyX2NvZGVf
dHxzdGF0aWMgZ2NyeV9tcGlfdHxzdGF0aWMgdm9pZHx2b2lkfHN0YXRpYyBlbGxpcHRpY19jdXJ2
ZV90fHN0YXRpYyB1NjR8c3RhdGljIHNpemVfdCkgKiQiLCBsaW5lKQogICAgICAgICAgICAgICAg
ICAgICBpZiBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAgICAgICAgICAgICAgaG9sZCA9IFRy
dWUKICAgICAgICAgICAgICAgICAgICAgICAgIGhvbGRsaW5lID0gbGluZQpAQCAtNTc1LDYgKzU4
NiwyMCBAQCB3aXRoIGNvZGVjcy5vcGVuIChvcy5wYXRoLmpvaW4gKGNpcGhlcl9kaXJfb3V0LCAi
Y3J5cHRvLmxzdCIpLCAidyIsICJ1dGYtOCIpIGFzCiAgICAgICAgICAgICAgICAgICAgIGNvbmYu
d3JpdGUgKCJ9O1xuXG4iKQogICAgICAgICAgICAgICAgICAgICBpZiBuY2g6CiAgICAgICAgICAg
ICAgICAgICAgICAgICBjaGxvZyA9ICIlcyVzXG4iICUgKGNobG9nLCBjaGxvZ25ldykKKyAgICAg
ICAgICAgICAgICBlbGlmIGNpcGhlcl9maWxlID09ICJrZGYuYyI6CisgICAgICAgICAgICAgICAg
ICAgIG1vZGZpbGVzID0gWyJrZGYuYyJdCisgICAgICAgICAgICAgICAgICAgIGlmIG1vZG5hbWUg
aW4gZXh0cmFfZmlsZXM6CisgICAgICAgICAgICAgICAgICAgICAgICBtb2RmaWxlcyArPSBleHRy
YV9maWxlc1ttb2RuYW1lXQorICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgibW9kdWxl
ID0ge1xuIikKKyAgICAgICAgICAgICAgICAgICAgY29uZi53cml0ZSAoIiAgbmFtZSA9ICVzO1xu
IiAlIG1vZG5hbWUpCisgICAgICAgICAgICAgICAgICAgIGZvciBzcmMgaW4gbW9kZmlsZXM6Cisg
ICAgICAgICAgICAgICAgICAgICAgICBjb25mLndyaXRlICgiICBjb21tb24gPSBsaWIvbGliZ2Ny
eXB0LWdydWIvY2lwaGVyLyVzO1xuIiAlIHNyYykKKyAgICAgICAgICAgICAgICAgICAgICAgIGNv
bmZ1dGlsLndyaXRlICgiICBjb21tb24gPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2Np
cGhlci8lcztcbiIgJSBzcmMpCisgICAgICAgICAgICAgICAgICAgIGNvbmYud3JpdGUgKCIgIGNm
bGFncyA9ICckKENGTEFHU19HQ1JZKSc7XG4iKQorICAgICAgICAgICAgICAgICAgICBjb25mLndy
aXRlICgiICBjcHBmbGFncyA9ICckKENQUEZMQUdTX0dDUlkpJztcbiIpCisgICAgICAgICAgICAg
ICAgICAgIGNvbmYud3JpdGUgKCJ9O1xuXG4iKQorICAgICAgICAgICAgICAgICAgICBpZiBuY2g6
CisgICAgICAgICAgICAgICAgICAgICAgICBjaGxvZyA9ICIlcyVzXG4iICUgKGNobG9nLCBjaGxv
Z25ldykKICAgICAgICAgICAgICAgICBlbGlmIGlzYyBhbmQgY2lwaGVyX2ZpbGUgbm90IGluIGV4
dHJhX2ZpbGVzX2xpc3Q6CiAgICAgICAgICAgICAgICAgICAgIHByaW50ICgiV0FSTklORzogQyBm
aWxlIGlzbid0IGEgbW9kdWxlOiAlcyIgJSBjaXBoZXJfZmlsZSkKICAgICAgICAgICAgICAgICAg
ICAgb3MucmVtb3ZlIChvdXRmaWxlKQotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
