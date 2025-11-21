Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D184CFC516
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 00:55:38 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMRsC-000176-AT; Fri, 21 Nov 2025 09:12:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnN-0005v2-Pn
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:13 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnM-0006Rc-49
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:13 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4779cc419b2so19537075e9.3
 for <grub-devel@gnu.org>; Fri, 21 Nov 2025 01:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763718670; x=1764323470; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Wxc1JWFbUqz4uS6CZavYlD7bYM2AGHydk+aBa7CMlzk=;
 b=Ded9CfGLm2798FD3+GopDlzCicXEaFBf3iaESs1j3Anu6fTWDu6+0jEQEXYYABiUnu
 JL79IetCXn/jLze8GdpEtelJQwUbSOlGxt2VkDRE1SB1K34XVMKirjw4W4mjBGHiVxOg
 9fBKaEy+FrM7jOcsPQo98ZlSzNfU2YIoVa2/vBtObE4rRCxK2lvm1VCONjHCGfPnmIP/
 0sOdAiGpVMTr6ZKtY4Jhgk2/7fOzdNME9xBkzmwt2wEDocoh9r9eASID2/7RFR8mIF//
 2IKYl2FUAN+y97HJwo480U8GDwMlSk0xpr25Cs7mKawUasGHviOnezuR5nomveZgYLTY
 Bjsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763718670; x=1764323470;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Wxc1JWFbUqz4uS6CZavYlD7bYM2AGHydk+aBa7CMlzk=;
 b=OsCS8MKMRM6OY0I4opTog+PoDIiCuAIXMkJPU7DZzV1kvoDAdBHlL5YmfmyfVDKKUt
 srS1ILzjZZyiNWqN2S2fGhk0zvcWCo9XdckocODegZSmPluIrfBS9QEQtmBep76RVXNl
 Fh+zbWORjC+kaf/IrC2lszI4Ll3pZ3DkgOIEIRs5AUv/L2562QEJAx7eoaRSVSWUA6Iw
 3LJ7iPEDaIZbyISd35uKPK/xeKmOxfaV/FzCBB2vxWPtVf5NDYp+AJ2m7bEMMXKCGCsM
 Jjajhw5TLHOY+u50yu48mWX94+Nvtw2GYwazXLE2y4NU0qtftNIeJkbPyKjIFqaEVLY1
 GBCA==
X-Gm-Message-State: AOJu0Yx1uI9ekb6kYNTjsOYGCO+00XCEzP9bcdjY528MOSD0q+KnzxKs
 P+W7uRScGdvdqgQexSrWvH/S52Q7c38sBBvaVhnK0B5Z6yOPjzu6HLM9rmc71cywcvI0vbw0YlL
 OVh79
X-Gm-Gg: ASbGncupogxsePFSldczscmRe6Vie9uWfqVLXgC7Nzkn5raKWhfTJqP9zCvDnnCmh83
 X/pwStt+ci+PJ7kmkZukssPQLmpqBLoi4Duo35fe+3askg/3XZfMK3r2jpMZUzAhTVNNHAWN5XS
 dqCAEG97jidBBHCP/78DEnzmgIxXor91UPQnaWIbAdf/pxL51+fYFyF852A37/OhZVs3HhiEsBI
 /CkLdy3AwxS+dBJyKSfmJVBJzW5CUkzLgN3mfDE9+cltHfc93xKtwp7EY+8CaA2XleiVG8cQIbr
 t9wdh5suI/2AD0mKd1kXr8h2eJ61KQZhZLApKaphfCdG08lFgqAbWkxAG0gToAJYlcIy+n3W+t6
 TqmjLs1gJYAmIWOe1uwRswdK4mi4reItJNOhuo0HCldjgJXk14/EcNOunUDkbBxNU3v5N2sy06T
 BuSww9tpSRi1wBuIQMSHTukOWesMYf9g==
X-Google-Smtp-Source: AGHT+IF+352eunprciO2VWMKng9aVwe1cm9hY5UMNOgysjhUT8WX27gR3vAAOashYIiWCQiXAdTy+Q==
X-Received: by 2002:a05:600c:3b96:b0:477:b0b9:312a with SMTP id
 5b1f17b1804b1-477c11030a4mr15252605e9.7.1763718670097; 
 Fri, 21 Nov 2025 01:51:10 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-42cb7fa35c2sm9255536f8f.25.2025.11.21.01.51.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Nov 2025 01:51:09 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 4/5] blsuki: fix default location in commment to
 /loader/entries
Date: Fri, 21 Nov 2025 11:50:51 +0200
Message-ID: <20251121095052.3585756-5-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251121095052.3585756-1-radoslav.kolev@suse.com>
References: <20251121095052.3585756-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 21 Nov 2025 08:56:01 -0500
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCBlOTMwYjcz
MTIuLjBmZDQ0NThlNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTIxMCw3ICsxMjEwLDcgQEAgYmxz
dWtpX2ZpbmRfZW50cnkgKHN0cnVjdCBmaW5kX2VudHJ5X2luZm8gKmluZm8sIGJvb2wgZW5hYmxl
X2ZhbGxiYWNrLCBlbnVtIGJsc3UKIAogICAgICAgLyoKICAgICAgICAqIElmIHdlIGFyZW4ndCBh
YmxlIHRvIGZpbmQgQkxTIGVudHJpZXMgaW4gdGhlIGRpcmVjdG9yeSBnaXZlbiBieSBpbmZvLT5k
aXJuYW1lLAotICAgICAgICogd2UgY2FuIGZhbGxiYWNrIHRvIHRoZSBkZWZhdWx0IGxvY2F0aW9u
ICIvYm9vdC9sb2FkZXIvZW50cmllcy8iIGFuZCBzZWUgaWYgd2UKKyAgICAgICAqIHdlIGNhbiBm
YWxsYmFjayB0byB0aGUgZGVmYXVsdCBsb2NhdGlvbiBvZiAiL2xvYWRlci9lbnRyaWVzLyIgYW5k
IHNlZSBpZiB3ZQogICAgICAgICogY2FuIGZpbmQgdGhlIGZpbGVzIHRoZXJlLiBJZiB3ZSBjYW4n
dCBmaW5kIFVLSSBlbnRyaWVzLCBmYWxsYmFjayB0bwogICAgICAgICogIi9FRkkvTGludXgiIG9u
IHRoZSBFRkkgc3lzdGVtIHBhcnRpdGlvbi4KICAgICAgICAqLwotLSAKMi41MS4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
