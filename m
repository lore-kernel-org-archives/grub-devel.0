Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9AF91C36010
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 16:33:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txqA3-0007Fg-OQ; Thu, 27 Mar 2025 12:32:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txq9s-0007Dr-VB
 for grub-devel@gnu.org; Thu, 27 Mar 2025 12:32:48 -0400
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1txq9n-0005Im-2j
 for grub-devel@gnu.org; Thu, 27 Mar 2025 12:32:43 -0400
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-43cfa7e7f54so8121265e9.1
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 09:32:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743093156; x=1743697956; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Lwy/JHzmu2RjY75qXzUHSD1TsStOjMdaElTL8SiHR/E=;
 b=lq0OYViG/jkNwIsq7pwSQLfW3wILDRID++TSfPmyKd40OUr9bJlmDwLcQ1urL1uJ/4
 7hfdgJ3foLl83SToskhlDHDuZQbFd/BCRiqndWS7j3v/2yZ7cCXyRzuIOjcuorghQXL2
 /ByxyzY1Gj82INgRvNynAKWM9rMDMrUh7TuZb16ENGY68uotqu/EBB2PeQDq0/jgH5oj
 LeUiq2fStjY1v2spTG0VOkB03ZVGQ3b87nZWuZu4b2uAtgFeqYFilEXOuWIDF3j6VUP7
 kuVZLnsWvsLK+2eS4C9pHKw0bEZrCV4QzCTBbmdFyFfX2MkicQ8lljcJZ8I3AsqBn/6W
 iTNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743093156; x=1743697956;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Lwy/JHzmu2RjY75qXzUHSD1TsStOjMdaElTL8SiHR/E=;
 b=kS1RKLbug8q8pB72KJZZQXRduhPvu6jpJZ4AJ2RdF6j2UVKNq3FKm0gCNrwIcQnGOu
 OiE7Jznx8050CI9fcIqJiHpalLM7ONwNFBz1EfrRVajxeQLEZ0SbbH8UM2+jUQRwTRkg
 SQ+hZFoUXomRM6rvpcK1zWxzOJWI96gi8FzI/5ePiZttNMrD5LObMrsNBYIPbSv0wnx2
 7n44x/VPk3NOem5320hzSeoZC6sgt8NfDa42fUTb01Uw8NeiXNPtmwSt9X8cnlfU25BC
 QvJjqIUlXsRbkovi92JQNktPX1AE7zWwySMMRqULPpnw/4nvEyfQCviOylfx4sSi9Fjd
 Ve/w==
X-Gm-Message-State: AOJu0YyqU9tk5v79rsU59g1cl22B4GIWmVZ/EMRlqzyKEiT+yqChWcyf
 VLIqYxML1Q3fKwxwlZz7HyR+apZrdGTuf9fLfmHHo9TR2ph069oLUDk6iQ==
X-Gm-Gg: ASbGncvL6yVXzNJP0zx/uP3YvKXiaGNRxWK+iUe0OeNqJPSY4+y343Laxm8uX/7Aoxn
 5dCmZwkM6MJK5TRBkj0TUrd+tXqVEFyo/dRH9rXicrSQ6j0YeIAVwewWJt0iMEVxqzS1T10zY7e
 uUouzhVaIaV74PYkfjCtR8yTCh5ECryeE7ZTzcYO+A9yXFlCqPbUsbDtxrNhfXFznznDdtO21vC
 7ydK73O7zWlWsl/H+aeKXBaJ/Kzi5SEFYhOFdCYMlDem+VhFUCl23dzHe5e+UyyMjip15OLNYmR
 OsnlbzKF/jGTm6cfVvfd3wkla2mTFapirTa4
X-Google-Smtp-Source: AGHT+IG/Um8X8nJW/0h1lsjoURUDq0ZmO2XRlAyYt6gn3HFdi31g+DIbjG/z0DQMPo+/J7XhtivHRQ==
X-Received: by 2002:a05:600c:3b99:b0:43d:186d:a4bf with SMTP id
 5b1f17b1804b1-43d8f19b62cmr1894105e9.0.1743093155908; 
 Thu, 27 Mar 2025 09:32:35 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-43d82f32573sm42006535e9.32.2025.03.27.09.32.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 27 Mar 2025 09:32:35 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] configure: Add -mno-relax on riscv*
Date: Thu, 27 Mar 2025 19:32:23 +0300
Message-ID: <20250327163232.299424-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x32f.google.com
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

V2l0aG91dCB0aGlzIG9wdGlvbiBjb21waWxlciBzb21ldGltZXMgZW1pdHMgUl9SSVNDVl9BTElH
TiByZWxvY3MuClVubGlrZSBvdGhlciByZWxvY3MgdGhpcyBvbmUgcmVxdWlyZXMgdGhlIGxpbmtl
ciB0byBkbyBOT1AgZGVsZXRpb25zCmFuZCB3ZSBjYW4ndCBpZ25vcmUgdGhlbS4gSnVzdCBpbnN0
cnVjdCBjb21waWxlciBub3QgdG8gZW1pdCB0aGVtCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBT
ZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBjb25maWd1cmUuYWMgfCAyNSArKysr
KysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKQoK
ZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCAzNGY0Zjk0MTUu
LjI4MThhNzNhNiAxMDA2NDQKLS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpA
QCAtOTEzLDYgKzkxMywzMSBAQCBpZiB0ZXN0ICJ4JHRhcmdldF9jcHUiID0geGxvb25nYXJjaDY0
OyB0aGVuCiAgIFRBUkdFVF9DQ0FTRkxBR1M9IiRUQVJHRVRfQ0NBU0ZMQUdTIC1XYSwtbWxhLWds
b2JhbC13aXRoLWFicyIKIGZpCiAKK2lmIHRlc3QgIngkdGFyZ2V0X2NwdSIgPSB4cmlzY3Y2NCB8
fCB0ZXN0ICJ4JHRhcmdldF9jcHUiID0geHJpc2N2MzI7IHRoZW4KKyAgQUNfQ0FDSEVfQ0hFQ0so
W2ZvciBuby1yZWxheCBvcHRpb25zXSwgZ3J1Yl9jdl90YXJnZXRfY2NfbW5vX3JlbGF4LCBbCisg
ICAgZ3J1Yl9jdl90YXJnZXRfY2NfbW5vX3JlbGF4PW5vCisgICAgZm9yIGNhbmQgaW4gIi1tbm8t
cmVsYXgiICItV2EsLW1uby1yZWxheCI7IGRvCisgICAgICBpZiB0ZXN0IHgiJGdydWJfY3ZfdGFy
Z2V0X2NjX21ub19yZWxheCIgIT0geG5vIDsgdGhlbgorICAgICAgICBicmVhaworICAgICAgZmkK
KyAgICAgIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MgJGNhbmQgLVdlcnJvciIKKyAgICAgIEFDX0xJ
TktfSUZFTFNFKFtBQ19MQU5HX1BST0dSQU0oW1sKKwkgICAgYXNtICgiLmdsb2JsIHN0YXJ0OyBz
dGFydDoiKTsKKwkgICAgdm9pZCBfX21haW4gKHZvaWQpOworCSAgICB2b2lkIF9fbWFpbiAodm9p
ZCkge30KKwkgICAgaW50IG1haW4gKHZvaWQpOworCSAgICBdXSwgW1tdXSldLCBbZ3J1Yl9jdl90
YXJnZXRfY2NfbW5vX3JlbGF4PSIkY2FuZCJdLCBbXSkKKyAgICBkb25lCisgIF0pCisKKyAgQ0ZM
QUdTPSIkVEFSR0VUX0NGTEFHUyIKKworICBpZiB0ZXN0IHgiJGdydWJfY3ZfdGFyZ2V0X2NjX21u
b19yZWxheCIgIT0geG5vIDsgdGhlbgorICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdT
ICRncnViX2N2X3RhcmdldF9jY19tbm9fcmVsYXgiCisgICAgVEFSR0VUX0NDQVNGTEFHUz0iJFRB
UkdFVF9DQ0FTRkxBR1MgJGdydWJfY3ZfdGFyZ2V0X2NjX21ub19yZWxheCIKKyAgZmkKK2ZpCisK
ICMgR1JVQiBkb2Vzbid0IHVzZSBmbG9hdCBvciBkb3VibGVzIGF0IGFsbC4gWWV0IHNvbWUgdG9v
bGNoYWlucyBtYXkgZGVjaWRlCiAjIHRoYXQgZmxvYXRzIGFyZSBhIGdvb2QgZml0IHRvIHJ1biBp
bnN0ZWFkIG9mIHdoYXQncyB3cml0dGVuIGluIHRoZSBjb2RlLgogIyBHaXZlbiB0aGF0IGZsb2F0
aW5nIHBvaW50IHVuaXQgaXMgZGlzYWJsZWQgKGlmIHByZXNlbnQgdG8gYmVnaW4gd2l0aCkKLS0g
CjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
