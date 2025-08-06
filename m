Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A619C87FD1
	for <grub-devel@archiver.kernel.org>; Wed,  6 Aug 2025 07:19:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ujYOl-0001J4-KT; Wed, 06 Aug 2025 03:17:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOY-00017I-4r
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:17:09 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ujYOU-0001c7-UU
 for grub-devel@gnu.org; Wed, 06 Aug 2025 03:17:05 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3a6cd1a6fecso5339732f8f.3
 for <grub-devel@gnu.org>; Wed, 06 Aug 2025 00:17:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754464618; x=1755069418; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l87y5XGNIhk0gT083tecLQzwIreToanO12IHo5l6km4=;
 b=UdYRV2oZ1pLVc+pLEm0+t8nZfN/dfrry/oq95jtuZ1FMyHEU4LXVzzkJOflLPkD2ES
 aTlGMY8n7dNdMFRiOFfJ+ah+Ni6gSFn14tZFV47K9qut5BMPTm8xPNw8yzcuJdDB3BwH
 8Pro/QL6759Rzu5nUmFm0a1AHaxfCJFkwyLaklZ8Ap75vTSQH1GGGoN0JQLBigkp5NN6
 xeIU+KJ6J6rShVHEmtRuoFvFifEWQA5a8hRpzCCarffj+pFwjBUgb3eoix46fNV/zTlX
 KhWXBCW2Uf96i+69MTJd78wX5TKjTYm8BF0bI/6ED+QSUxg2eSfUQr+diEix+qDyEedI
 eRzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754464618; x=1755069418;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l87y5XGNIhk0gT083tecLQzwIreToanO12IHo5l6km4=;
 b=oyrhjL0OWBYfwPCumyq55IV1nWzn078hLWYatmKsQQhV3gYsHqZKE8aj25CuQ/rWZt
 BxHPjjKCMyNRKWxuSNaLaV6XcNvAYCyUexGamEw6wWR4hX+DwV7AoqP4a3+cvXM21z45
 x/mexatw7Ir6QSlfOL+1tKsyVBp8pKIRX3cZG0ubBL9Vn3sP6pR33HpVN6l1n9up4EtP
 vzo+RptDaOlbP3K6khAYwsYQoSxZ75INOSLwpbOPjPdi7+wExzP3/DVqbG5EVMbNvjHn
 E/LqOcg1S7Tj2pRj/qw9pBQrSxtyOB77Rh470qQAtM9fq3rdMcCgqWofYC+HYubS46EG
 0TSg==
X-Gm-Message-State: AOJu0YxhsPCkyRKKxtdpHGZmRySRWlCCjXqZhpvfi1FhDvW3AK9lnPE/
 htcdNICKx26csu6m3CCd9Fan/uumw8IslmR0ZTL8jAjEgWm44pRxk99NPXpqZu9gWarJ7yf3weJ
 8nLN6
X-Gm-Gg: ASbGncvIomXAQucZ4nI9BgSiqLXAUgNJRF5FgmA0dF1cP6jOZ5KasY3Fwb+w+ZP4JNt
 0xwO2kr8gntb5DMhqRQczh5bEyv10ndLjabI/AOMhibyTyXoOjg5RAm/9X93M/xUCSSdtyb9yJT
 UTqIcyuPvqYD3ONvOZtx4BsyD6Gaxm+6IkAG18nuOHqJMZdTj4p8MPqslcLO8fgRr3++aWI73lG
 qTl0Mbk8NP0k4NleoCpBdxXh+w+43DwpMm2Fo1k4XzGipSqnHaFdz5IEEFjZ1j/Xfi23fo5+KYb
 FzlptT9VeAAmV6zZpPuUUT9VFf+1wyerlufhXUIVd+y2UjcJ0mPFq4BWZtSOX+xNrq1eFIyPyg/
 kFYTb28LDRqQ9L5t7ds5o42ew9Ogg2NrNFS4YV1xys6btqpdF8A==
X-Google-Smtp-Source: AGHT+IE1r1mOMw8ZBMLsCt7+2pG/e6Z3caeT81T602LWcnOEyA1e0gHr8XF9jFSXuIhbulBjpnCRzA==
X-Received: by 2002:a05:6000:1acf:b0:3b7:88d8:efe with SMTP id
 ffacd0b85a97d-3b8f41b66c3mr1343306f8f.41.1754464617787; 
 Wed, 06 Aug 2025 00:16:57 -0700 (PDT)
Received: from localhost (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-32102a5be52sm9062619a91.1.2025.08.06.00.16.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 06 Aug 2025 00:16:57 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 8/9] tests/util/grub-fs-tester: Use Argon2id for LUKS2 test
Date: Wed,  6 Aug 2025 15:16:29 +0800
Message-ID: <20250806071630.23984-9-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250806071630.23984-1-glin@suse.com>
References: <20250806071630.23984-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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

R2l2ZW4gdGhhdCB0aGUgTFVLUzEgdGVzdCBhbHJlYWR5IGNvdmVycyBQQktERjIsIHRoZSBkZWZh
dWx0IEtERiBmb3IgdGhlCkxVS1MyIHRlc3QgaGFzIGJlZW4gc3dpdGNoZWQgdG8gQXJnb24yaWQg
dG8gZW5zdXJlIGJvdGggYWxnb3JpdGhtcyBhcmUKdmFsaWRhdGVkLgoKU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClRlc3RlZC1CeTogV2FsZGVtYXIgQnJvZGtvcmIgPHdi
eEBvcGVuYWRrLm9yZz4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgMTAgKysr
KysrKystLQogMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbgppbmRleCBjYWM1OGRhZmEuLjEyNmYxOWE3ZSAxMDA2NDQKLS0tIGEv
dGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVz
dGVyLmluCkBAIC04NjAsOCArODYwLDE0IEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRN
SU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgTU9VTlRERVZJQ0U9
Ii9kZXYvbWFwcGVyL2dydWJfdGVzdC10ZXN0dm9sIgogCQkgICAgTU9VTlRGUz1leHQyCiAJCSAg
ICAibWtmcy5leHQyIiAtTCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIgIDs7Ci0JCXgi
bHVrcyIqKQotCQkgICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0t
dHlwZSAiJGZzIiAtLXNlY3Rvci1zaXplICRTRUNTSVpFIC0tcGJrZGYgcGJrZGYyIC0tZm9yY2Ut
cGFzc3dvcmQgLS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRQorCQl4bHVrczEpCisJCSAgICBlY2hv
IC1uICIkUEFTUyIgfCBjcnlwdHNldHVwIGx1a3NGb3JtYXQgLS10eXBlIGx1a3MxIC0tc2VjdG9y
LXNpemUgJFNFQ1NJWkUgLS1wYmtkZiBwYmtkZjIgLS1mb3JjZS1wYXNzd29yZCAtLWRpc2FibGUt
bG9ja3MgJExPREVWSUNFCisJCSAgICBlY2hvIC1uICIkUEFTUyIgfCBjcnlwdHNldHVwIG9wZW4g
LS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRSAiJERNTkFNRSIKKwkJICAgIE1PVU5UREVWSUNFPSIv
ZGV2L21hcHBlci8ke0RNTkFNRX0iCisJCSAgICBNT1VOVEZTPWV4dDIKKwkJICAgICJta2ZzLmV4
dDIiIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJQ0V9IiAgOzsKKwkJeGx1a3MyKQorCQkg
ICAgZWNobyAtbiAiJFBBU1MiIHwgY3J5cHRzZXR1cCBsdWtzRm9ybWF0IC0tdHlwZSBsdWtzMiAt
LXNlY3Rvci1zaXplICRTRUNTSVpFIC0tcGJrZGYgYXJnb24yaWQgLS1mb3JjZS1wYXNzd29yZCAt
LWRpc2FibGUtbG9ja3MgJExPREVWSUNFCiAJCSAgICBlY2hvIC1uICIkUEFTUyIgfCBjcnlwdHNl
dHVwIG9wZW4gLS1kaXNhYmxlLWxvY2tzICRMT0RFVklDRSAiJERNTkFNRSIKIAkJICAgIE1PVU5U
REVWSUNFPSIvZGV2L21hcHBlci8ke0RNTkFNRX0iCiAJCSAgICBNT1VOVEZTPWV4dDIKLS0gCjIu
NDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
