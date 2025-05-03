Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A61EC3ABAD
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:12:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7y3-0006Hy-Pl; Sat, 03 May 2025 04:11:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y2-0006Hk-10
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:26 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7y0-0001LK-Cq
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:25 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-30bfd4d4c63so23269691fa.2
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259881; x=1746864681; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/ScDuKZ5up/D0sZvLqh/ttNRdunWBQDBsDrUSrUM9NE=;
 b=ARbLYn8iAVu93eHpNdW+U7z84vkqxATwlPItgwAly0ratZAvU7tfE9N7j0bVP3kZ8o
 tmtOItKBAwwDzQXpVcW0kc3w3xqRDGmZMPlkM5mikLpisVvATl3kDkFIiB2ElGCZ0XYX
 V5Ncr0uklz5qXY2d4PpBpedcy2angqJk237tUAMF9FmVn2aYF+HIXDFS6bDZqZkWxQMz
 5KOyUU2kpkWqsm4tHsiva08lCb5BSB8ih01vhXcfU5RWQJBE4jvu7VR+/cEdUWhJGwMg
 F3Pwnxm7LMCx55q0ND5wYQIxGpXQ/AGnLN0DDYhNFMV7NgIsGNcKEFVc8oYwgfJghr+3
 9cTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259881; x=1746864681;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/ScDuKZ5up/D0sZvLqh/ttNRdunWBQDBsDrUSrUM9NE=;
 b=WrMR01mFMC1t32aZmqOvc2PghTxl6qdx9VnypUJfhfEpfsLZKNYfDsbJxelifMwaNu
 ekhzOzVSFbJFxnkGcMMoHsxfjyDRmmR9GHaYjwYYesWiXGPfOgx1UBd1FuzGg78TfLIS
 k/JhtoRbgr4iPMa1KzOISWKBS6Yhd4HqqwAOQxZTTgSNBJ5IwFvFTtZzGhGMOl/6//2r
 wWVsIYL0YFu0nY3P2T23iaw5A9uGHwnlvGduEWctDhNjXEi56PU9HRgSPoU+ZOqF2jsQ
 DoAglh0EsSLRypQ2Wk8DbIB/5Bjo34iYRM02or25Mq4VL2REb1XyZENppu6UgFSIiqVc
 SE/g==
X-Gm-Message-State: AOJu0YyyNxLAy3dsEDRYpPHSvRacrYitNZuRnuORDi4OQd+hAxF2U3sm
 IPe65EcslJXMmX6N4iX5yeiakJTXUefd2c07cYLjAGdFUuJzMqwRwb2iVw==
X-Gm-Gg: ASbGncsZHwddKj8QsXA32KoEghvFItveICCfjjpCpj9QVRXK/BWGGDEEKF/ogBdS1/8
 xgiKmkLQvEgnLSXwKoCXVulfpilznrToRCcDkuqSRbnE3L/571TNwufKfu0d1XieIbEQS/pm2yU
 3xGTmfdI0fonCPwGKXh4YQy0NfRJpocen+64JKpi8RgHHrQ8rIVcv/tZJ802qrswjeXVc5HLeuB
 zlJDz5Zt+rUYItBFuZR9eDSH7ya5wTy3tqjsaCD+seBAF8j0/nz2wUtak4eRuszEnZ0zngByoVt
 bNZyRZz5PMwwnbcUh/jeTNdUc29BUeD1Ow==
X-Google-Smtp-Source: AGHT+IFsHPyVtb4tgcloX4pyPMaI8e1gtM2c+5CwoacuDGphO6Z8THSi98g2yTORYpFYYB55nYMhsw==
X-Received: by 2002:a2e:a596:0:b0:30b:f775:baf5 with SMTP id
 38308e7fff4ca-320c146ce76mr17316311fa.0.1746259881324; 
 Sat, 03 May 2025 01:11:21 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-32028b38ef2sm6553181fa.23.2025.05.03.01.11.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:21 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 3/9] pe2elf: Set correct flag for relocation sections
Date: Sat,  3 May 2025 08:06:51 +0000
Message-ID: <20250503081104.13555-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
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

V2l0aG91dCB0aGlzIGZsYWcgR1JVQiBpZ25vcmVzIHRoZSByZWxvY2F0aW9uIHNlY3Rpb24gbGVh
ZGluZyB0byBhIGNyYXNoCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNv
ZGVyQGdtYWlsLmNvbT4KLS0tCiB1dGlsL2dydWItcGUyZWxmLmMgfCAxICsKIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1wZTJlbGYuYyBiL3V0
aWwvZ3J1Yi1wZTJlbGYuYwppbmRleCAxMTMzMTI5NGYuLmI2ODZmMGM4MiAxMDA2NDQKLS0tIGEv
dXRpbC9ncnViLXBlMmVsZi5jCisrKyBiL3V0aWwvZ3J1Yi1wZTJlbGYuYwpAQCAtMzQxLDYgKzM0
MSw3IEBAIHdyaXRlX3JlbG9jX3NlY3Rpb24gKEZJTEUqIGZwLCBjb25zdCBjaGFyICpuYW1lLCBj
aGFyICppbWFnZSwKICAgICAgIHNoZHJbaV0uc2hfb2Zmc2V0ID0gb2Zmc2V0OwogICAgICAgc2hk
cltpXS5zaF9saW5rID0gc3ltdGFiX3NlY3Rpb247CiAgICAgICBzaGRyW2ldLnNoX2FkZHJhbGln
biA9IDQ7CisgICAgICBzaGRyW2ldLnNoX2ZsYWdzID0gU0hGX0lORk9fTElOSzsKICAgICAgIHNo
ZHJbaV0uc2hfZW50c2l6ZSA9IHNpemVvZiAoZWxmX3JlbG9jX3QpOwogICAgICAgc2hkcltpXS5z
aF9zaXplID0gbnVtX3JlbHMgKiBzaXplb2YgKGVsZl9yZWxvY190KTsKIAotLSAKMi40OS4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
