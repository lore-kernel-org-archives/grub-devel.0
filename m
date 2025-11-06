Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27B11CCFA18
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 02:49:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGq2z-0007BD-OG; Wed, 05 Nov 2025 21:48:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2o-0007A5-IY
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:16 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGq2n-0002bo-5Q
 for grub-devel@gnu.org; Wed, 05 Nov 2025 21:48:14 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-8b22624bcdaso72502085a.3
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 18:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762397292; x=1763002092; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=pIv01JaQSlRqWxDaeCVB4gynIHBOjwbyej5WvZuJoO0=;
 b=CGhSfSYHITBmAj2Tv0vfQ0WO2ZP4HVzaUe7Ta/qY+IjiCYLTU7sfhUQ991Cj/TwZad
 GTI3PnlWWag3V9dnn2BaFF41N19DD7tjxY9B1TslNQbJ+hWeLYehr8tdFjPVfdzIisuP
 MIIAOKpSRVD5PXlfce5miOC/yAHmy+5yZ0b5Q6YpQ/E2RtbH1gJvqDfER2MfwQN0o3Uj
 ZlWIb2KL2bhcYCgtJImco98DdmDRQpAjGtffpWE13EARxOueo0Ul6jLa+nLu7sXKRb1c
 7eQbNhtK/09VPWnD+llLJlH9aNLfmCUQzms26TdnZ+d247CbRUbxtB4zH1AtX0YmOVVd
 ZmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762397292; x=1763002092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=pIv01JaQSlRqWxDaeCVB4gynIHBOjwbyej5WvZuJoO0=;
 b=qGGisvM9vvZASzVmzzPF4mSpJ+hmvV+NRPWz1vUIyZb1px7wkL79hi7/RE6yAUcNaZ
 iwYA2Cq5nAvfcxmZ8/vcKmZVWC+tuGrdDS6ol/3osf81HxX2lJX+YBbD33D9j2oJuKe7
 wXcklSsEzlp+v+91Sa7rZzwGLz190lN9RFccwpYDpH4HXTM4lrNm7TA0wY4Juk8fxamq
 7fyfSberuWUzG97oQTx0JYTqscsacFcP4zuiIIYlE9qGVS95zK/8UwgsrDlBg0/x9+PT
 RUrg6Du4C1pGSMVBJ5GL7B55U87tgCePomluYTvbcDBUvt1AinFpXU0vlXFUg8SocIvX
 yPUg==
X-Gm-Message-State: AOJu0Yy3vB/vBCGnrDamUXALKikq98Vtpk/oHeeErWrweC4Nx+j5eZyA
 xwDyC2/ElJhFcFPt8f4GBkTA739q4dZ62bTaRXoQEdqQfRx4P2qI3pVn9l1pPtnz
X-Gm-Gg: ASbGncvdv394dIi4ToXRqvXzWAr1uaY1J2b/Klez7S7Np/NRRqSmO0Q4FzBc+6qOWm7
 WEt8dhxS3DOPC6AWA4N2Ho2jfjbOBKXXGIAfFdrzScAS35vJXpkJJYYAnHfkPzynST+4pmE/AyJ
 PPIz1PsD9q1F/IBqstUgPFG/F6/1LYxmQCUYArVIHT6870DP0KBFApT5M49vAeO96OidOfMJ7XZ
 aSogJgn/yKmocRldJIjaVs7eklh+dD1pmNq0bcuBiXSNGYapV6grPvHmJjYf/w6NkOjCA7eLpTg
 jROcSvi6rh58THbAj8erQuMP5DwQyt4t237m5oXIWmkCKizaErqnsHglhpGrM5MfAbKihuP1kj5
 nD/Y/sDccEqqUl1R3YNKpucVi0bQX209nO0sSxSvzz/MhK00KrOuPF2VmKO9JxsFY5ExuuG3f+x
 Eu3At+osHnXwigSkngyLJGrUJ6FzqjDsJTJS9oMRkEWBav6YgvjLb3O53S
X-Google-Smtp-Source: AGHT+IGF11cp7bi5GSuxatCvBHq+KeWQ220vWIIdjTw0DBKPju7rNUD44sUxo8EG4AgkoIMlEP8/qg==
X-Received: by 2002:a05:620a:4495:b0:8b1:290f:657d with SMTP id
 af79cd13be357-8b220bb2224mr670428285a.74.1762397291787; 
 Wed, 05 Nov 2025 18:48:11 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ed8133579bsm9419621cf.10.2025.11.05.18.48.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 18:48:11 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, safinaskar@zohomail.com, benh@debian.org,
 bluca@debian.org, kibi@debian.org, Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/3] util/grub-mkconfig: Add new environment variable
Date: Wed,  5 Nov 2025 20:47:55 -0600
Message-ID: <20251106024756.7050-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251106024756.7050-1-adhamilt@gmail.com>
References: <20251106024756.7050-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=adhamilt@gmail.com; helo=mail-qk1-x72d.google.com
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

QWRkIGEgbmV3IGVudmlyb25tZW50IHZhcmlhYmxlIGNhbGxlZCBHUlVCX0ZPUkNFX0VGSV9BTExW
SURFTwp0byBhbGxvdyBmb3JjaW5nIEdSVUIgdG8gbG9hZCBhbGxfdmlkZW8gb24gRUZJIHBsYXRm
b3Jtcy4gVGhpcwppcyBhZGRlZCB0byBzdXBwb3J0IGNhc2VzIHdoZXJlIHNvbWUgRUZJIHBsYXRm
b3JtIG5lZWRzIG9uZSBvZgp0aGUgbGVnYWN5IHZpZGVvIG1vZHVsZXMuCgpTaWduZWQtb2ZmLWJ5
OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KLS0tCiB1dGlsL2dydWItbWtj
b25maWcuaW4gfCAzICsrLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1t
a2NvbmZpZy5pbgppbmRleCAzMmM0ODBkYWUuLmRkYjlmNGRiZiAxMDA2NDQKLS0tIGEvdXRpbC9n
cnViLW1rY29uZmlnLmluCisrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgpAQCAtMjU1LDcgKzI1
NSw4IEBAIGV4cG9ydCBHUlVCX0RFRkFVTFQgXAogICBHUlVCX0VOQUJMRV9DUllQVE9ESVNLIFwK
ICAgR1JVQl9CQURSQU0gXAogICBHUlVCX09TX1BST0JFUl9TS0lQX0xJU1QgXAotICBHUlVCX0RJ
U0FCTEVfU1VCTUVOVQorICBHUlVCX0RJU0FCTEVfU1VCTUVOVSBcCisgIEdSVUJfRk9SQ0VfRUZJ
X0FMTFZJREVPCiAKIGlmIHRlc3QgIngke2dydWJfY2ZnfSIgIT0gIngiOyB0aGVuCiAgIHJtIC1m
ICIke2dydWJfY2ZnfS5uZXciCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
