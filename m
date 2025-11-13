Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8BA2CD4F48
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 03:12:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJNkO-0006Sr-8W; Wed, 12 Nov 2025 22:11:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNkD-0006Cf-6V
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:33 -0500
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJNkB-0003Mq-C1
 for grub-devel@gnu.org; Wed, 12 Nov 2025 22:11:32 -0500
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-b7291af7190so38828866b.3
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 19:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763003489;
 x=1763608289; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0AIcV0bn908CJCi25Z19VAzD5MBl2qFUxArTz1x4XDQ=;
 b=loWPquClNEnnJ6+nvRzKdQULMfiIxLvfN4kOcLu+q0f47vDoF7BHFcDizVmpz/HorQ
 Kcs5QVRqdNw0ekuSbDpBvDh5e5A4HUMO4+TS4nssIRhM/8lFgrDqwzfmCKFrEJThveRi
 us7MFdiFxgwEGYI2BJLmfCaCWN3uw+L2NGZXItrb3foRAOrprxuM83/eW8/vThldfpTo
 2ngEbgVKd4PcOCKLwpvvVWIqWgzeLyzVQYyJPYeWdNHacV7v39xDzTpKR2TdeY6NRPxV
 jprvUtcyCDM4J1iq4jo1krm76oT+/AzcMRzTXL1g8B80WjsszVyx4h/1ssoKA4aK/VRr
 M/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763003489; x=1763608289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=0AIcV0bn908CJCi25Z19VAzD5MBl2qFUxArTz1x4XDQ=;
 b=hcX8tNpDDvjoXj9lUf4z4S1uBf0hsDisVR3foyAVr9eDYL29NUOEK/EH5E0KHx/IvD
 rWxuIUBwV6kSjtskhhKWBfYsjWtYuedZvwL2xACOwoOloG9Cw+6srBTl/xq5Mnd/4Syp
 dZ18KHEQMb85rO0bRkP26KWUvuALz+wDYht622/ixgXDFyznIKiSk0WhTpCqWI9Wlq7G
 YX6E6Fxz/lEj3+QAjq/pjDTd4lU5DrsEvQ+vOdLj2MAQkdMUdxgoU3FHl9Y2Q7OmXn/s
 uaUqG4TuxxYkhObxDgV535bgZfZ9HrkjViEPCccFkxSEV1ovUKAOjrGn8WRmzLdh7kty
 gw+w==
X-Gm-Message-State: AOJu0YyxJHAfB+RJKEUyIMA7wWS1M821Pi0yhosORy3Q7joP9X1vh777
 aRTymZVsVrtsid5P2gdiqDLeq6oKDC4ohYQiplwZ93gU/XRKR1+SEaR4UZvKwwqDybtPgePvavN
 vINA=
X-Gm-Gg: ASbGncu5tce3EuHx+qdimnkOgZu0Tx95bSrAciY5lspLo4sXzfe8uSBsRvCNjf16vJB
 bnxA9r/1Wg6GyQK+gbdRl1Ec5x0c+ncYm/XZAVJbe+jk7ju9gIV9ll/MKkPyWv+7FPz5M69C59z
 +8ioS5TgxVkHraCSxRqwKRiKhUKRyEXvKHTnIn6e5HZRTbgKUPN3GQLkHjmTXAyP8GZRMGIAmb2
 BwVuNhNPwMgZx08IBcbDeGtNukMcKlxWD/6+CERTnpRe0+aBlxSO5WBUkj++XaQE19XGIQFK3Et
 uZpivBbZcXJHSfRgAgsp9QLvUrE/0kpyDG1fl+VI6POTFq4aHrdBceBxZX0XNhRtCj2Nx6fcihU
 WR+FhEyn51yRbiaz5M7nie1+duD4ofu1ymOl6Vols05Qm9/z343DHddle7WSvqlM8Fq1Fy0VeJS
 aX6JZUKexUAG9vSHdLSFN5aZOF
X-Google-Smtp-Source: AGHT+IHPAmnHeOfnAucrprPOaTEH5Je19aAuKjjG6TUWUypY/COO/s9yIypnXLtqcZoULp6UVPDvxw==
X-Received: by 2002:a17:907:97d3:b0:b70:acd7:2049 with SMTP id
 a640c23a62f3a-b73319af19fmr577822966b.25.1763003489515; 
 Wed, 12 Nov 2025 19:11:29 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b734fd80a11sm62644166b.39.2025.11.12.19.11.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 19:11:29 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 3/4] tests/erofs_test: Disable filetime check for
 erofs_compact
Date: Wed, 12 Nov 2025 21:10:41 -0600
Message-Id: <afbc5532b661cecb9f433e3ec87af48824a8a38a.1763003164.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1763003164.git.development@efficientek.com>
References: <cover.1763003164.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=development@efficientek.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Q29tcGFjdCBFUk9GUyBpbm9kZXMgZG8gbm90IGFsbG93IGZvciBtb2RpZmljYXRpb24gdGltZXMg
dGhhdCBhcmUKZGlmZmVyZW50IGZyb20gRlMgY3JlYXRpb24gdGltZXMuIFRoZSBmaWxlIG1vZGlm
aWNhdGlvbiB0aW1lIGNoZWNrIGlzCmRvbmUgYmV0d2VlbiB0aGUgRVJPRlMgaW1hZ2UgYW5kIHRo
ZSBmaWxlIHN5c3RlbSB3aGVyZSB0ZXN0IHRlbXBvcmFyeQpmaWxlcyBhcmUgd3JpdHRlbiB0bywg
bm90IHRoZSBmaWxlcyBhcyBzZWVuIGZyb20gdGhlIG1vdW50ZWQgRVJPRlMgaW1hZ2UuClNvIGl0
cyBsaWtlbHkgdGhhdCB0aGUgZmlsZSBtb2RpZmljYXRpb24gdGltZSB3aWxsIGJlIGRpZmZlcmVu
dCwgbW9yZQpzbyB3aGVuIHJ1biBvbiBzbG93ZXIgc3lzdGVtcy4KClNpZ25lZC1vZmYtYnk6IEds
ZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+ClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1
Yi1mcy10ZXN0ZXIuaW4gfCA0ICsrKysKIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykK
CmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9n
cnViLWZzLXRlc3Rlci5pbgppbmRleCBmMjk0MzZkOTI3ZGMuLmVmMGQ3ZTA4NTkzZSAxMDA2NDQK
LS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWIt
ZnMtdGVzdGVyLmluCkBAIC01ODcsNiArNTg3LDEwIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFu
Z2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkjIEZTIExJTUlU
QVRJT046IHJvbWZzIGhhcyBubyB0aW1lc3RhbXBzLgogCQl4InJvbWZzIikKIAkJICAgIE5PRklM
RVRJTUU9eTsgTk9GU1RJTUU9eTs7CisJCSMgRlMgTElNSVRBVElPTjogQ29tcGFjdCBpbm9kZXMg
ZG8gbm90IGFsbG93IGZvciBtb2RpZmljYXRpb24KKwkJIyAgIHRpbWVzIHRoYXQgYXJlIGRpZmZl
cmVudCBmcm9tIEZTIGNyZWF0aW9uIHRpbWVzLgorCQl4ImVyb2ZzX2NvbXBhY3QiKQorCQkgICAg
Tk9GSUxFVElNRT15OzsKIAkgICAgZXNhYwogCiAJICAgIE5PRlNMQUJFTD1uCi0tIAoyLjM0LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
