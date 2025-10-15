Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EF390CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:02:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlW-00050F-UH; Tue, 14 Oct 2025 23:01:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlN-0004yu-Re
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:19 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rlI-00083I-Dv
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:01:16 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3ece0e4c5faso5608732f8f.1
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:01:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497268; x=1761102068; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DTD3tALpmbAqOhwlCardtFVAE+E0pkwxREDTB0nDhYg=;
 b=YPwXBTMLLQZKVsrg7FP4VSjouOkl8+A8rTGVRrvPsYhJqDYrYP1+UlauDzIACAu8qK
 UkUYKFJsTWM/mumKSbqbbwbYJbc64fnhaM+qstl+MYhjWZWiQ+aYJq/p1m+3MWYnCj7f
 adv2/NTKdS84uyFaJer1jhXuVqmIjRJJxoNUvFYZXzMAPQJTwl1OW4mhJly6vVqtK1Oc
 joUfLVq/1kdWh3XT2iQUxebMpDegqCO73BI7n/ZcB2USePNQ9C3yLwnp/OuPzYRPIBwT
 WISAirAHIXjNQR8ZPKY94f7rP+NkVrwxu3o+m6zAmtsCVoQUkQ8I7pdrqre9kRmb+vlc
 l5bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497268; x=1761102068;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DTD3tALpmbAqOhwlCardtFVAE+E0pkwxREDTB0nDhYg=;
 b=OLnO9gW6NuFPfI/3o9U2r044Sr7DD5BUwyC578E5hzTOn4XKdytfAzYmQKdqv1A6jF
 usr97sbUd+usFwL4EtG/y/pkuwZHC9wxI1jX+M9+10z1o8VUB/4o2h6jVF43BdU8wzso
 7RksFpryFZNt65/T3JzsWL/WWMYvnj6dk79p7IBQ/fXj0r3FTUTBRctjV2x12WEiQM2+
 VFj91y9dZIImcOKg680u92sC4nIaXujJ2yb08oJ5KfnWdCWZGLUNRw8pYDsfLtVSQWP/
 7JM5Lz/DtCFmK9XVmKMu7wzBFpOZkJhOjaH5COGtQtPsPWkyclQYwAL3OASPMX0vLabp
 6RNw==
X-Gm-Message-State: AOJu0YzNXf3UJrLxTN8XsJIyUjWsGKSvBs9cXwOGP1HUIn71WnVQlV9O
 OYxxqxY0avdRZ0cv7TW8AycuLxVUWAOsQ8b9jd8EpSq35v3C+LSolNPh+yFkllUIC4+7f07Lrys
 3Ntyf
X-Gm-Gg: ASbGncsrTSGGf/IkHbnra/MdmjQAL03J4JvNSkX/NAkseadRQQ127eZyKHOPhR4OU7u
 vJ7kv2uH04c+7jecKyO8qfuBNrSV1z/zByUc13RTBQgoxyk21IAsOIxxm0GzQD4xzfuY6/xyUks
 G5vBJ1/FEzAklu8C79+tgqh89xkSBcfueWkGQ9j+yMvl0coyLUm+YX81HGwgDHdQhZoODux7ysG
 de04yv9UWKJ+7TzJqR8sBJ4TblFNa8gvdFTWj6JugziLXPtY9vFWSyIbibUv6zquYJwKXFrRq4n
 aYLEubcey0I/Z2/elTN57hLlM65ftvgSvSni6uqygXdn4ylKhxvMB6bR5XkVgCmjq8g3A/qizlU
 1S4u1w9W7kZWLhcqzFgNpJNafM2LtNRX6XrHLKAWc87BjixAkv7b3GtMdNni+ks2ZUko9FFA=
X-Google-Smtp-Source: AGHT+IGlyJPYNDlsjVtwgWYD0VGR0Z5VwzRBAvsR5WWiEGViISbvXu94X4aJ+tGRFaZ2oeUHyrk4wQ==
X-Received: by 2002:a05:6000:186a:b0:425:72cd:835e with SMTP id
 ffacd0b85a97d-4266e7e140amr15348196f8f.37.1760497268228; 
 Tue, 14 Oct 2025 20:01:08 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034f08998sm177242135ad.80.2025.10.14.20.01.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:01:07 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 12/13] docs: Document argon2 and argon2_test
Date: Wed, 15 Oct 2025 11:00:27 +0800
Message-ID: <20251015030028.22451-13-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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

RG9jdW1lbnQgdGhlIGFyZ29uMiBhbmQgYXJnb24yX3Rlc3QgbW9kdWxlcy4KClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpUZXN0ZWQtQnk6IFdhbGRlbWFyIEJyb2Rrb3Ji
IDx3YnhAb3BlbmFkay5vcmc+ClJldmlld2VkLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNv
ZGVyQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxMSArKysrKysrKysrKwogMSBmaWxlIGNo
YW5nZWQsIDExIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2Rv
Y3MvZ3J1Yi50ZXhpCmluZGV4IDI1ZTYwMmE1Ni4uNTJhOThhOTdkIDEwMDY0NAotLS0gYS9kb2Nz
L2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzk3Niw2ICszOTc2LDggQEAgTW9k
dWxlcyBjYW4gYmUgbG9hZGVkIHZpYSB0aGUgQGNvbW1hbmR7aW5zbW9kfSAoQHB4cmVme2luc21v
ZH0pIGNvbW1hbmQuCiAqIGFvdXRfbW9kdWxlOjoKICogYXBwbGVsZHJfbW9kdWxlOjoKICogYXJj
aGVscF9tb2R1bGU6OgorKiBhcmdvbjJfbW9kdWxlOjoKKyogYXJnb24yX3Rlc3RfbW9kdWxlOjoK
ICogYXRfa2V5Ym9hcmRfbW9kdWxlOjoKICogYXRhX21vZHVsZTo6CiAqIGJhY2t0cmFjZV9tb2R1
bGU6OgpAQCAtNDM0Myw2ICs0MzQ1LDE1IEBAIGNvbXB1dGVyIChJbnRlbCBiYXNlZCBNYWNzKS4K
IFRoaXMgbW9kdWxlIHByb3ZpZGVzIEFyY2hpdmUgSGVscGVyIGZ1bmN0aW9ucyBmb3IgYXJjaGl2
ZSBiYXNlZCBmaWxlIHN5c3RlbXMKIHN1Y2ggYXMgVEFSIGFuZCBDUElPIGFyY2hpdmVzLgogCitA
bm9kZSBhcmdvbjJfbW9kdWxlCitAc2VjdGlvbiBhcmdvbjIKK1RoaXMgbW9kdWxlIHByb3ZpZGVz
IHN1cHBvcnQgZm9yIHRoZSBBcmdvbjIga2V5IGRlcml2YXRpb24gZnVuY3Rpb24uCisKK0Bub2Rl
IGFyZ29uMl90ZXN0X21vZHVsZQorQHNlY3Rpb24gYXJnb24yX3Rlc3QKK1RoaXMgbW9kdWxlIGlz
IGludGVuZGVkIGZvciBwZXJmb3JtaW5nIGEgZnVuY3Rpb25hbCB0ZXN0IG9mIHRoZSBBcmdvbjIK
K29wZXJhdGlvbiBpbiBHUlVCLgorCiBAbm9kZSBhdF9rZXlib2FyZF9tb2R1bGUKIEBzZWN0aW9u
IGF0X2tleWJvYXJkCiBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciB0aGUgQVQga2V5
Ym9hcmQgaW5wdXQgZm9yIHRoZSBHUlVCIHRlcm1pbmFsLgotLSAKMi41MS4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
