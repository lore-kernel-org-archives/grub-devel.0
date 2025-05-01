Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EB31C369DC
	for <grub-devel@archiver.kernel.org>; Thu,  1 May 2025 20:36:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAadD-0000gc-9c; Thu, 01 May 2025 16:35:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAadB-0000fY-PS
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:41 -0400
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAadA-00014P-AG
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:41 -0400
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-5499c5d9691so1513908e87.2
 for <grub-devel@gnu.org>; Thu, 01 May 2025 13:35:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746131738; x=1746736538; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/ScDuKZ5up/D0sZvLqh/ttNRdunWBQDBsDrUSrUM9NE=;
 b=Ov+IwcB0sxKo2jKCb4LMbm3zrl6CPimR7qePod6e4XVViFdt7jhq+DagXKcQRUI3gE
 RpQqU9YuYVE59Wqc7V0oK593dRusqPXYxSeq8Zwp/42wAhVVTLqowUN4xpNlahNUaPg5
 XXWSMyC8Bqzig6CR5TzhBvVorZBbgIRvDcc+OztNFOlVLiYu9k729/NTsn6w4rnNoPGd
 p0GeLWxxL3t07HA6E8e4W65Rm00OHDARXQGoDFYjbKz0khNRX+RIJFVIo3aQzdFCewnM
 6kLRt6uK0Ytkw6YpM7vglM5kKHWxzKAYlZPoPwK6Tpt3dd/YN7fMIDHK1zvrJTEyJ/09
 NB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746131738; x=1746736538;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/ScDuKZ5up/D0sZvLqh/ttNRdunWBQDBsDrUSrUM9NE=;
 b=SjM0IQ5kbmsASjMLEg79RA8WxYKKlFFHtmwL3LRO1L29ZZrM4lg+nMIcqd0Seh3X0T
 /hnUT5FkX4xVeceFddWUOypEtTWc249hRYRz5r26TKxBdaT4apLOMVYZKZAsu9lBqQgO
 eSmRWeViFJqP+ysR6q+9iOqI885Xgn+r9BnJeFROAs2eB/WlYwPGWy13p1whNvpWIU9h
 OS7F5c7Jp7DZxZceQdFUBit9TUUPF8vOFV5+o+q7fyECxZDHPIAkgCgGtTIg711edJM/
 ASq176GP27OGY1hAfBjwX3Z8QRxX2/yORlC723Xf3UFsrWdGd35HXVNlMYBgvcZM1mXg
 tlwQ==
X-Gm-Message-State: AOJu0Ywr7Rz9gO95/Ue+JYSpTDM3olVtGoUtoQQfKriJ/Q0UqXycpaJY
 OyerOtKJsu8kJD6qyKRH5Lw5BGSBDEu8n2i7lkoqJFR+TzHP3pBZIlu5Iw==
X-Gm-Gg: ASbGncvVEXBUnSuRk9o/dop6+0faRh2jcauAjmC1ACCW5doGOBR4jDvDWaQ1ACwfYxf
 K/MB8gN4WxCoNl5rowWnmOja0NU0WyLhk1GRt3K9QKmak6daKSrLggCyz+iBRPrQyYGSkzTy9Dy
 pcNcSz3iLqO44sRQYJu/Xdd2QxSu2olmOhfIMrFb9f714RJ9zufWNXLR7icJ6cbeUVzjpl6KIAk
 2rKu/PRtwXGMt/M+sAhuUFqv220QpXGgTR9JH53c+pjQ3GdhZ2W2VuHI1RWcn2SqfJgpUfmTWAg
 UKUvRBcB7z/JOhqhoJXuhWGurDI3SZYT/hZ7
X-Google-Smtp-Source: AGHT+IHcNhVfNcQkgwc6gKJT2+6sOz5CH3b7AaCYcCBrbPCiewS6rUPPWU7ygxzQMljLWo/hQhEMzg==
X-Received: by 2002:ac2:4e08:0:b0:545:ee3:f3be with SMTP id
 2adb3069b0e04-54eac1ed9e4mr75723e87.10.1746131737531; 
 Thu, 01 May 2025 13:35:37 -0700 (PDT)
Received: from localhost ([178.176.231.137]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94f15ddsm184741e87.159.2025.05.01.13.35.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 May 2025 13:35:36 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 3/3] pe2elf: Set correct flag for relocation sections
Date: Thu,  1 May 2025 20:34:21 +0000
Message-ID: <20250501203527.725790-4-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250501203527.725790-1-phcoder@gmail.com>
References: <20250501203527.725790-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x135.google.com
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
