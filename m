Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D9C2CF65EA
	for <grub-devel@archiver.kernel.org>; Mon, 26 Jan 2026 12:01:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkLGs-0008L5-2w; Mon, 26 Jan 2026 07:00:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGR-00080Z-8y
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:23 -0500
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vkLGP-0003eq-5y
 for grub-devel@gnu.org; Mon, 26 Jan 2026 07:00:14 -0500
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-88888d80590so77183206d6.3
 for <grub-devel@gnu.org>; Mon, 26 Jan 2026 04:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769428811; x=1770033611; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=PBwOy/MaGzfquFICznetfJNvzHDQsZqYwf/Z4KRkbok=;
 b=KnMnXQTM6BzNguC23RLVONkrR5MfUetV/MXrvoUlzTkTN9zEiI/wFUVA3r2SfiP4j7
 ILs0CJMFvQUdRSa2xFTeV/pNTjGPUfSQLrzO5EFtaWFLmYSMGrz/n1N0ORKuxtrGV8+Q
 gvOAphT5J8RV/XozoxuqYWQnmVIFQPL4C7anayMU4ViPSxJxNdSz9bO6o6SFI3+XAs+0
 Mhpcz4LjjwSxXsKFobV5C+dgcsicunPz6NLzO4NfQUv0d0s/epLikt+tlJP4mSbsSpWG
 m7c/fhlOPAzR7APtpdbSkANRlUQuLjtKUBMM1A2QpbvJ2BEjt6oWxPhoYL6KcyVls4Ov
 UtPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769428811; x=1770033611;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=PBwOy/MaGzfquFICznetfJNvzHDQsZqYwf/Z4KRkbok=;
 b=kjVWc14AdKkj1BkUV5/bsfRd2NVNCVcPPWVgUaOGGFUmn7Q9zf7Tdm7dSP5SNfAALM
 ejso/wb0522eMZFYtPg1tYdWwxBC2w5hjxp8+HxfuwFcx642wNU5gD9oW/Cp71UqUn6+
 P0XlveInTgJLyCkZF2Qt1wJDU5V4twvTzeNmtSn26BOwXpGhKsEWQoCXh14NT3gIbGyW
 4TSaLmeMsTr9hOx3CDQkfhand+86RqjgW3kKTs/4GNXPl+P6Dtjzhvwp10yB7O7Eq0ar
 +/ecNmXcEjAoCoOX6VXih6fFFGWGRn+JRQ8EJLQGN2nujd18F6SwXMhvzDzT2nprVrTn
 KPbQ==
X-Gm-Message-State: AOJu0Yw54E6k5czVziagTko/X006iXi+zFMQ6hJB1INYK1LaxSa4nACt
 ITVW90F67kCOd6TZrwg1t5XAnIHxDygt6RzZgINZFjafFBZCaxDZndX9oP9MRg==
X-Gm-Gg: AZuq6aJqsa3XjuX0NbgyvDfdAA4ReUU4brGDhpyGOWJL+/NVYFlSg8SnptcivlXNnfR
 m1CNT31FM2BX4fTbtqrKbY2eKLcZ7TklLMWkffEJE0qeyysZxz7qzvSn9fWJg+uhpX15Po+T4d9
 128/aRQqlWAOOqQJX/1qjNEeVYGN3QAjg+zEv9NxguIYImvHFzC/OiC9MVv7rCT3c7hyXZyZxTi
 TlhYGkAKEhF7HgbM5JaTt1+CfDn850fQabB5OlI2j9NyOrrBO3EOMkSiD/O7G2gDy8hyZpdIg3E
 meL+5EUjuz5Ixun3cE3AFk2TDkw7oJZhF4/DEASeLkL3DDD9jBxmifNLRJbmmJAhq4LjdVrjj7m
 ZClAubWaI0eP2tkzX9ia6Cn0MQSN0M0iSwqAEicURAD83gFBorOplAhZWecpfLAG8/X32qVoAmW
 rFEzTPF12APQ/E3ozglrFQ+VUmMxrWzmnqFQ==
X-Received: by 2002:ad4:5de2:0:b0:882:3b63:f7f5 with SMTP id
 6a1803df08f44-894b0753220mr55852196d6.41.1769428811341; 
 Mon, 26 Jan 2026 04:00:11 -0800 (PST)
Received: from localhost.localdomain ([2602:47:d950:ab00:9e6b:ff:fe52:2d0a])
 by smtp.googlemail.com with ESMTPSA id
 6a1803df08f44-8949196e497sm92988126d6.55.2026.01.26.04.00.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Jan 2026 04:00:11 -0800 (PST)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Cc: Nicholas Vinson <nvinson234@gmail.com>, floppym@gentoo.org,
 dkiper@net-space.pl
Subject: [PATCH 4/5] Revert "configure: Check linker for --image-base support"
Date: Mon, 26 Jan 2026 06:59:35 -0500
Message-ID: <469e1d445de3f4ae4730288f015bd09e86f31aa0.1769419912.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769419912.git.nvinson234@gmail.com>
References: <cover.1769419912.git.nvinson234@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

VGhpcyByZXZlcnRzIGNvbW1pdCAxYTU0MTdmMzlhMGNjZWZjZGQ1NDQwZjJhNjdmODRkMmQyZTI2
OTYwLgoKU2lnbmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNv
bT4KLS0tCiBhY2luY2x1ZGUubTQgfCAgNSAtLS0tLQogY29uZmlndXJlLmFjIHwgMTQgKystLS0t
LS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxNyBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9hY2luY2x1ZGUubTQgYi9hY2luY2x1ZGUubTQKaW5kZXggNzBjMTkx
MmY4Li5mYTc4NDBmMDkgMTAwNjQ0Ci0tLSBhL2FjaW5jbHVkZS5tNAorKysgYi9hY2luY2x1ZGUu
bTQKQEAgLTc5LDExICs3OSw2IEBAIEFDX0RFRlVOKFtncnViX1BST0dfT0JKQ09QWV9BQlNPTFVU
RV0sCiBbQUNfTVNHX0NIRUNLSU5HKFt3aGV0aGVyICR7VEFSR0VUX09CSkNPUFl9IHdvcmtzIGZv
ciBhYnNvbHV0ZSBhZGRyZXNzZXNdKQogQUNfQ0FDSEVfVkFMKGdydWJfY3ZfcHJvZ19vYmpjb3B5
X2Fic29sdXRlLAogW2NhdCA+IGNvbmZ0ZXN0LmMgPDxcRU9GCi1hc20gKAotICAgICIuZ2xvYmwg
c3RhcnQsIF9zdGFydCwgX19zdGFydFxuIgotICAgICIuaWZkZWYgY21haW47IC5zZXQgc3RhcnQg
PSBfc3RhcnQgPSBfX3N0YXJ0ID0gY21haW5cbi5lbmRpZlxuIgotICAgICIuaWZkZWYgX2NtYWlu
OyAuc2V0IHN0YXJ0ID0gX3N0YXJ0ID0gX19zdGFydCA9IF9jbWFpblxuLmVuZGlmXG4iCi0pOwog
dm9pZCBjbWFpbiAodm9pZCk7CiB2b2lkCiBjbWFpbiAodm9pZCkKZGlmZiAtLWdpdCBhL2NvbmZp
Z3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwppbmRleCA0NWYxOWYxODguLjIwOWMwZmIxMSAxMDA2NDQK
LS0tIGEvY29uZmlndXJlLmFjCisrKyBiL2NvbmZpZ3VyZS5hYwpAQCAtMTQ2MSw2ICsxNDYxLDcg
QEAgZWxpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUg
fHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2MKICAgVEFSR0VUX0lNR19MRFNDUklQVD0nJCh0b3Bf
c3JjZGlyKSciL2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjIgogICBUQVJHRVRfSU1HX0xERkxB
R1M9Ii1XbCwtVCR7VEFSR0VUX0lNR19MRFNDUklQVH0iCiAgIFRBUkdFVF9JTUdfTERGTEFHU19B
Qz0iLVdsLC1UJHtzcmNkaXJ9L2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjIgorICBUQVJHRVRf
SU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRleHQiCiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQogZWxzZQog
ICBUQVJHRVRfQVBQTEVfTElOS0VSPTAKQEAgLTE0NjgsNiArMTQ2OSw3IEBAIGVsc2UKICAgVEFS
R0VUX0lNR19MRFNDUklQVD0KICAgVEFSR0VUX0lNR19MREZMQUdTPSctV2wsLU4nCiAgIFRBUkdF
VF9JTUdfTERGTEFHU19BQz0nLVdsLC1OJworICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwt
VHRleHQiCiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQogZmkKIApAQCAtMTc5MywxOCArMTc5NSw2IEBA
IExJQlM9IiIKIGdydWJfQVNNX1VTQ09SRQogZ3J1Yl9QUk9HX1RBUkdFVF9DQwogaWYgdGVzdCAi
eCRUQVJHRVRfQVBQTEVfTElOS0VSIiAhPSB4MSA7IHRoZW4KLUFYX0NIRUNLX0xJTktfRkxBRyhb
LVdsLC0taW1hZ2UtYmFzZSwweDQwMDAwMF0sCi0gICAgW1RBUkdFVF9JTUdfQkFTRV9MRE9QVD0i
LVdsLC0taW1hZ2UtYmFzZSJdLAotICAgIFtUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRl
eHQiXSwKLSAgICBbXSwKLSAgICBbQUNfTEFOR19TT1VSQ0UoWwotYXNtICgiLmdsb2JsIHN0YXJ0
OyBzdGFydDoiKTsKLWFzbSAoIi5nbG9ibCBfc3RhcnQ7IF9zdGFydDoiKTsKLWFzbSAoIi5nbG9i
bCBfX3N0YXJ0OyBfX3N0YXJ0OiIpOwotdm9pZCBfX21haW4gKHZvaWQpOwotdm9pZCBfX21haW4g
KHZvaWQpIHt9Ci1pbnQgbWFpbiAodm9pZCk7Ci0gICAgXSldKQogZ3J1Yl9QUk9HX09CSkNPUFlf
QUJTT0xVVEUKIGZpCiBncnViX1BST0dfTERfQlVJTERfSURfTk9ORQotLSAKMi41Mi4wCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
