Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F056CA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:46:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKmi-0003y1-6H; Tue, 02 Sep 2025 02:46:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmU-0003ri-2t
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:15 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmS-0001Ea-1b
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:13 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-3d1bf79d758so2269663f8f.1
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795568; x=1757400368; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=uvuzenqTDpv/43Ug0L3wZN8cmM7GQj7sjqYaa1j74Ss=;
 b=EZ/g69BBYXEAg/zlXEaIMylxaYZ5zLFw2R+8byYFrLfM/yErsBXvN1Me6uKbRB3Yjn
 +B1OrL7b7cKg++/sDca+Y5nw1IMat4xBWthNlpes+ffdzvtSKGURCvgb/L7gqu2X972H
 V4M7+3Mg1Th4d1//Q7KJeIPdaLhChaGNqrSxXs6TTcoRtwPjf/e8xmnsgpBBRPggXXg+
 wfLdPtkIt5Cfzm5KmjfHDeFrLC1/PfCYBQ/6ceOVgvT3A/jCFspR5QMEkFXTMjXp/ZmD
 KC/R2YQfiacu612KISJ3AyVM+Ce/N4saxUBcPlmJp/y6MrE02sl6NoOqdgTkYt2/Hr0S
 QxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795568; x=1757400368;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uvuzenqTDpv/43Ug0L3wZN8cmM7GQj7sjqYaa1j74Ss=;
 b=wBcLeeaKfQMhBbxQcQgJpGc/U+FzUzAN2xJeXpWk1I+SWQB8F848tNwRtS08V2/8Sp
 lXf6BqG2I+IdkGmYUSYPBc1mkKUW6r5AdE+HZgpY3svfo/IO0c6mgF+wDjKcMsTZAsmg
 VkJfmx5mEpFg3zyP0T23KPWA1TgyrBgKR3A9x+NG4GP3q2V7F6Zj14NvdfmXMD0vx0fq
 544i9VEHy20sLt8gDbmlNLNPiigTst8b737t5+HuaCTlwwQYXdBowW0lJ3TUp7CPJVwr
 rI26orX7T1HQmBUUYnfwJ5T0yjAGyrp+pEqtcHUbtwQu7u+MumLaTutGLioBGC1ezrZy
 pnGA==
X-Gm-Message-State: AOJu0YyDFjnmHGJQPyY30rJnmuZ4SzTT2o1VWg9seRnBc5LmKNnfiR38
 8gqanRkemoCyWK1BholvrX6TRN7OAKsb869nMT7uiXAMZXXY/JBIdboc3UZgpfVyscynIVmg5sH
 hoNhp
X-Gm-Gg: ASbGnctbv27kYDgXdzZzo+g0G/u1JtP/4SX4ud1NZRqlC3KWTFGJCOZo0SQt9jciUNM
 TRnYgikAWrZUXws3BQrZc8ZD3jkCthe92RfEG6x1PNG6U/hctGPDkPGY5kCxeQWCEG9JsxgWxbE
 K/iinVIcwJyCyQJMwRrFpDODk9FbWFcl/z7wjuESGSUA2xq5b77RVvSADaxpVxzCVtptq4jE2rU
 orl0hE5i9oTiaIp4BZfdQx+vYoaJ5GTChhfNm1jLZbJpkdem4W6V2U1uyJxpGrknLihcJBTvcsC
 qmHjSxrl/UlpCyFXnCgfXSt/vrTPrxSYSrS6yFsGPr0J0rNWx9XtNVxQgbE9mVOH6sukdWyT8Nz
 CBbPAlZzYP0ICaUn9XyjutAWohs/U+wGwwmsbSiipYUaYgwMJuH0TgvKXwF05ML9uUxhd4M732g
 a3LvY2r/PgDHbZ//E=
X-Google-Smtp-Source: AGHT+IE7EykZSYCEqFRIYIB3G8p1Ww4oQDRoF86lnv7/BDI4Tt+XkBA1AgXMyj1AFDYMzCKoDr1Q9g==
X-Received: by 2002:a05:6000:220b:b0:3d9:dbe6:e613 with SMTP id
 ffacd0b85a97d-3d9dbe6e72dmr929884f8f.15.1756795568396; 
 Mon, 01 Sep 2025 23:46:08 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-24b09b331cbsm16501625ad.37.2025.09.01.23.46.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:07 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/8] Add support for external environment block on Btrfs
Date: Tue,  2 Sep 2025 14:45:56 +0800
Message-ID: <20250902064605.206895-1-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciBzdG9yaW5nIHRoZSBHUlVCIGVudmly
b25tZW50IGJsb2NrIGluCmEgcmVzZXJ2ZWQgYXJlYSBvZiB0aGUgQnRyZnMgaGVhZGVyLiBPbiBj
b3B5IG9uIHdyaXRlIGZpbGVzeXN0ZW1zIHN1Y2gKYXMgQnRyZnMsIHRoZSBub3JtYWwgZmlsZSBi
YXNlZCBlbnZibGsgY2Fubm90IGJlIHVwZGF0ZWQgc2FmZWx5IGF0CnJ1bnRpbWUgYmVjYXVzZSBi
bG9jayBhZGRyZXNzZXMgYXJlIG5vdCBzdGFibGUuIFRoZSByZXNlcnZlZCBhcmVhCnByb3ZpZGVz
IGEgZml4ZWQgbG9jYXRpb24gdGhhdCBHUlVCIGNhbiB3cml0ZSBkaXJlY3RseSwgYWxsb3dpbmcK
Y29tbWFuZHMgc3VjaCBhcyBncnViLXJlYm9vdCBhbmQgc2F2ZWRlZmF1bHQgdG8gd29yayBvbiBC
dHJmcyB2b2x1bWVzLgoKVGhlIHNlcmllcyBwcm9jZWVkcyBpbiBzbWFsbCBjaHVua3MgdG8ga2Vl
cCBlYWNoIGNoYW5nZSBidWlsZGFibGUgYW5kCmVhc2llciB0byByZXZpZXcuIFRoZSBmaXJzdCBw
YXRjaGVzIGFkZCBuZXcgZGF0YSBzdHJ1Y3R1cmVzIGFuZCBoZWxwZXJzCmZvciBjcmVhdGluZywg
b3BlbmluZywgYW5kIHdyaXRpbmcgYW4gZW52aXJvbm1lbnQgYmxvY2sgaW4gdGhlIHJlc2VydmVk
CmFyZWEuIExhdGVyIHBhdGNoZXMgdXBkYXRlIHNldF92YXJpYWJsZXMsIHVuc2V0X3ZhcmlhYmxl
cywgYW5kCmxpc3RfdmFyaWFibGVzIHNvIHRoZXkgY2FuIHVzZSB0aGUgZXh0ZXJuYWwgYmxvY2sg
d2hlbiBpdCBpcyBwcmVzZW50LiBBbgplbnRyeSBpcyBhZGRlZCB0byB0aGUgQnRyZnMgaGVhZGVy
IHRvIHJlc2VydmUgc3BhY2UgYXQgMjU2IEtpQiBmb3IgdGhlCmVudmlyb25tZW50IGJsb2NrLiBG
aW5hbGx5LCBncnViLmNmZyBpcyBtb2RpZmllZCBzbyB0aGF0IGxvYWRfZW52IGFuZApzYXZlX2Vu
diB1c2UgdGhlIGV4dGVybmFsIGJsb2NrIGF1dG9tYXRpY2FsbHkgd2hlbiBlbnZfYmxvY2sgaXMg
ZGVmaW5lZC4KCk1pY2hhZWwgQ2hhbmcgKDgpOgogIHV0aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgYmFz
aWMgc3RydWN0dXJlcyBhbmQgcHJvYmUgY2FsbCBmb3IgZXh0ZXJuYWwKICAgIGVudmJsawogIHV0
aWwvZ3J1Yi1lZGl0ZW52OiBhZGQgZnNfZW52YmxrIG9wZW4gaGVscGVyCiAgdXRpbC9ncnViLWVk
aXRlbnY6IGFkZCBmc19lbnZibGsgd3JpdGUgaGVscGVyCiAgdXRpbC9ncnViLWVkaXRlbnY6IHdp
cmUgc2V0X3ZhcmlhYmxlcyB0byBvcHRpb25hbCBmc19lbnZibGsKICB1dGlsL2dydWItZWRpdGVu
djogd2lyZSB1bnNldF92YXJpYWJsZXMgdG8gb3B0aW9uYWwgZnNfZW52YmxrCiAgdXRpbC9ncnVi
LWVkaXRlbnY6IHdpcmUgbGlzdF92YXJpYWJsZXMgdG8gb3B0aW9uYWwgZnNfZW52YmxrCiAgYnRy
ZnM6IGFkZCBlbnZpcm9ubWVudCBibG9jayB0byByZXNlcnZlZCBoZWFkZXIgYXJlYQogIDAwX2hl
YWRlci5pbjogd2lyZSBncnViLmNmZyB0byB1c2UgZW52X2Jsb2NrIHdoZW4gcHJlc2VudAoKIGdy
dWItY29yZS9mcy9idHJmcy5jICAgICB8ICAgMyArLQogaW5jbHVkZS9ncnViL2ZzLmggICAgICAg
IHwgICAyICsKIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgICAgICB8IDM5NCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKy0KIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiB8ICAyNiAr
Ky0KIDQgZmlsZXMgY2hhbmdlZCwgNDE4IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgot
LSAKMi41MC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
