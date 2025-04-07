Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BB238C36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:31:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hsZ-0004mG-Jc; Mon, 07 Apr 2025 04:30:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hs9-0004SO-Oi
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:26 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hs6-0003Hv-6m
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:25 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-39129fc51f8so3207442f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:30:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014620; x=1744619420; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=B6wxfXnuopsc5nfsNwG65ihDqi74jAqGWEz4SgxA/Hs=;
 b=duQkyNaG/3oyQi0uaqo+xW7CZ5VNCc6y3hnH21a6uHYURgcH7nDHqY8vPCgUnK9f8o
 bYLyf+Y7ovU1XgILQh4CF34DJm2K4+3oVmDWdKNssxVb4ab4s0AEUlMzWsIEhqVzmcRW
 CEIWEyvkF/zbcEjCK6Z+yz9e8U4AU3E1ly9vQ6WxzZ+RbfWCi5boJkrjW6xzfI6FPTL1
 NeT4VwVBZk9dehvQT2Cy9ZKPk5QMVP4qzw9NjaMJ+82q6q/zLVjPPM5uBfmxJcH4tYio
 tklsIVmtGV3goWcAmt0JGsVbxuccpj5vtNhSKkXa7EFRYBrQTO0182QIeCheg6amyD4v
 RxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014620; x=1744619420;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=B6wxfXnuopsc5nfsNwG65ihDqi74jAqGWEz4SgxA/Hs=;
 b=ND0Qz8WXkNfL67sT9cKAPtwTrHBSxNAP410b6jWTg38ZDlGjqKhgvbx+q/cxLAFNN1
 WY6RjQLbbek0A1aEh0P/LsiyD32238UTroQmbRkQ2uzYJD6c3XOAG7/DW9M9GapGyfRW
 yMiXO21H+3qp2vAprbP6AqhNuHvEZiM9uC3OQn7+yuytFAZmbOqhX2v843LVLbcGKBdB
 AMM4P2Cz4ZxmoV2PhPJNCK3t47UF32W0WN9JxQ0nKWuwsMw7/trxbopIARQrF+mkYE+R
 s1RxOm3mgzy6CrTO7MJFoDHUaDdKCOxltCdVN5fBvubjteEflXQh7vYWk+Gs+Nu+yq2K
 C5Pw==
X-Gm-Message-State: AOJu0YyIn8G4pmUmWJNmVUGnBuMZURbX+7aTVAyHeq4u5D8S1kNlBEnN
 4FCbxeRW7FOzm5YTo09TyxruZjLeDDV0R+5aN4Gf5DM+TKQgUqT1bvu4t/azdRPlEp/90Yjhcmo
 K
X-Gm-Gg: ASbGncuxQvomrXAb0pK3QBdkUk+M2q95d1Yer0eG0eB5r9EjTYLUl+dhu/IvayaIfQx
 KpnDCqpTB7u7ulNMf4SV93kjEyJ4l62pRTlPBWmfAORDCpur0eC+ZP1mLqeoJAOBRvVgK1ZgrA4
 TJ0Mp7IUQdNd179mkJBCu1KraZfSjXu+5O3oB2dg8PEEYOjr8VtnrD4M29al3E1aIF638MhyMZ2
 PhJvj/AzR5X4JXX6hSSsr+mJTsuQkc7RzT+Y36YaVU7z73aXjQ/tkkR+EgrZa+XN/5X+63en5SS
 QlsfdMQ0GsK81E9+2GPUEomCw39BF7f1Kc282x0S3KezZsj1N2noI6eFnvRIYEHmXhkwhXf3nIi
 pMP/qExX3uA==
X-Google-Smtp-Source: AGHT+IF3FqjjQ9dIySAObgS1uFOWmm3JlSc4EkP14udW4VZhrf8xV5xOJB1fIGnUK9O9m/c6XUk5ZA==
X-Received: by 2002:a05:6000:420f:b0:390:ebae:6c18 with SMTP id
 ffacd0b85a97d-39d090ca571mr8019916f8f.12.1744014619801; 
 Mon, 07 Apr 2025 01:30:19 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-229785bff96sm75477335ad.59.2025.04.07.01.30.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:30:19 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 13/13] docs: Document the long options of
 tpm2_key_protect_init
Date: Mon,  7 Apr 2025 16:29:27 +0800
Message-ID: <20250407082927.13697-14-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHRoZSBsb25nIG9wdGlvbnMgb2YgdHBtMl9rZXlfcHJvdGVjdF9pbml0IGFsb25nIHdpdGgg
dGhlIHNob3J0Cm9wdGlvbnMuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9n
cnViLnRleGkKaW5kZXggY2Y2NGM1NGM4Li4yYjNkNTM2ZDMgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1
Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC04MDU1LDcgKzgwNTUsNyBAQCBlaXRoZXIg
QHZhcntleHByZXNzaW9uMX0gb3IgQHZhcntleHByZXNzaW9uMn0gaXMgdHJ1ZQogQG5vZGUgdHBt
Ml9rZXlfcHJvdGVjdG9yX2luaXQKIEBzdWJzZWN0aW9uIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0
CiAKLUBkZWZmbiBDb21tYW5kIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IFtAb3B0aW9uey1tfSBt
b2RlXSB8IFtAb3B0aW9uey1wfSBwY3JsaXN0XSB8IFtAb3B0aW9uey1ifSBwY3JiYW5rXSB8IFsg
W0BvcHRpb257LVR9IHRwbTJrZXlfZmlsZV0gfCBbQG9wdGlvbnsta30ga2V5ZmlsZV0gXSB8IFtA
b3B0aW9uey1zfSBoYW5kbGVdIHwgW0BvcHRpb257LWF9IHNya190eXBlXSB8IFtAb3B0aW9uey1u
fSBudl9pbmRleF0KK0BkZWZmbiBDb21tYW5kIHRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IFtAb3B0
aW9uey0tbW9kZX0gfCBAb3B0aW9uey1tfSBtb2RlXSB8IFtAb3B0aW9uey0tcGNyc30gfCBAb3B0
aW9uey1wfSBwY3JsaXN0XSB8IFtAb3B0aW9uey0tYmFua30gfCBAb3B0aW9uey1ifSBwY3JiYW5r
XSB8IFsgW0BvcHRpb257LS10cG0ya2V5fSB8IEBvcHRpb257LVR9IHRwbTJrZXlfZmlsZV0gfCBb
QG9wdGlvbnstLWtleWZpbGV9IHwgQG9wdGlvbnsta30ga2V5ZmlsZV0gXSB8IFtAb3B0aW9uey0t
c3JrfSB8IEBvcHRpb257LXN9IGhhbmRsZV0gfCBbQG9wdGlvbnstLWFzeW1tZXRyaWN9IHwgQG9w
dGlvbnstYX0gc3JrX3R5cGVdIHwgW0BvcHRpb257LS1udmluZGV4fSB8IEBvcHRpb257LW59IG52
X2luZGV4XQogSW5pdGlhbGl6ZSB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yIHRvIHVuc2VhbCB0aGUg
a2V5IGZvciB0aGUgQGNvbW1hbmR7Y3J5cHRvbW91bnR9CiAoQHB4cmVme2NyeXB0b21vdW50fSkg
Y29tbWFuZC4gVGhlcmUgYXJlIHR3byBzdXBwb3J0ZWQgbW9kZXMsCiBTUksoQGtiZHtzcmt9KSBh
bmQgTlYgaW5kZXgoQGtiZHtudn0pLCB0byBiZSBzcGVjaWZpZWQgYnkgdGhlIG9wdGlvbgotLSAK
Mi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
