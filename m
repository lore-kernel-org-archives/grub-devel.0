Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA41AC3DA7F
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 09:52:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seX9b-0002Qc-OU; Thu, 15 Aug 2024 05:52:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9E-0001JD-OE
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:52:02 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1seX9B-0000lK-8R
 for grub-devel@gnu.org; Thu, 15 Aug 2024 05:52:00 -0400
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C4C133F1F4
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 09:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723715503;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=V9rrTEPl2trvBpecKZ78nuSY4GiluenOpdI5ZaYeUYNI4GXTTZTGfZTcpHUrgMh3Y
 j1gbEYTDxmPqDjVypoKUu4rIQ5bEtD6yOOY377vqVORhuTvO3nZD3P91nXuLCqjXK7
 BfcpaSnmEOyKeYf8qNIfmGyDnFNuZcNOweSPEdgpxGPMfWK71IZda7R63wY8fwIupN
 pYDlScO5OGDnb+fxrZ22ekFmQK5CThyznwsFUGQk71mGdKn2z+RTeNPVgBYPQrYUUl
 gTlKPZSmM5v+hIBaQHK/g7f1Mv3FUlXXaweWCHDUlP/YO5oEnZhANOuZQCIpDD8/tV
 m3SL3UMiN9TLA==
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-52f00bde210so899616e87.1
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 02:51:43 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723715503; x=1724320303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=12Q8b8Ojr47yOoUhyreQodnCQ/xgJvNOPEMqHfm3HRM=;
 b=CiaFW0vBdwrSd3sg7hgxInvxNXAfX/MLBy+kMAL/5ZtvVeeRPt083UB9AW/D9Hgge7
 p1WHAKDFhKWh1rDTqQcqKe0GWkXfWNnxNAdKuvW1mvH7qnQxeWER1pzzxONZRcE8DjyQ
 eHptGQ9GplWz7Dy0EU0XzPVIVlJJ7bUVvhMbKNgR2/hPxPTxBKIhM7aXeKLgZnPx+w8a
 Rv3Yi5ooolmKP8s/P9kDVaVl8m1HBJAeuz2mZlqPmPP0xrc5VqO7uRKujnsjb+R1oLF1
 2+qy6GJLRRvkcD51BfrmQnpoB0cy5T64TDC3o/wdybPL7LGp7IzHGSznneI/Ll3NkgbC
 uPZg==
X-Gm-Message-State: AOJu0Yw79FA9HZc7iuI0HVmvRmGUTAZRv7Rg6n2x7BJOXEqicMEswqHy
 gHIwlvSUrNCghG30r6qmgwNWk2Y7YR/RuaZFbeQEbraVD5asDFYHmI8H5DSnqbPxGfW6VHM8lZQ
 VzNw1wgLCtb/KNVc5lRhNDAQFjrcSb+V/X9xKMz3MF4le/Ruk+S9GIOSoYLeSM7ZVcR3ZY8jK
X-Received: by 2002:a05:6512:3b26:b0:52f:79f8:a42e with SMTP id
 2adb3069b0e04-532eda66f7fmr3398240e87.4.1723715502839; 
 Thu, 15 Aug 2024 02:51:42 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH7m7vfc//Gd2aA4DA4RA7aEOWNFwu/K5eMjcMsNzGCP9gxH6Jb3gLJRb2zrevqq0MZTMzwRw==
X-Received: by 2002:a05:6512:3b26:b0:52f:79f8:a42e with SMTP id
 2adb3069b0e04-532eda66f7fmr3398224e87.4.1723715502319; 
 Thu, 15 Aug 2024 02:51:42 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-429ded71ef0sm43314075e9.36.2024.08.15.02.51.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Aug 2024 02:51:42 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v5 01/10] modules: make .module_license read-only
Date: Thu, 15 Aug 2024 10:51:26 +0100
Message-Id: <20240815095135.185868-2-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240815095135.185868-1-mate.kukri@canonical.com>
References: <20240815095135.185868-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.135,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IC5tb2R1bGVf
bGljZW5zZSBpcyBzZXQgd3JpdGFibGUgKHRoYXQgaXMsIHRoZSBzZWN0aW9uIGhhcyB0aGUKU0hG
X1dSSVRFIGZsYWcgc2V0KSBpbiB0aGUgbW9kdWxlJ3MgRUxGIGhlYWRlcnMuICBUaGlzIHByb2Jh
Ymx5IG5ldmVyCmFjdHVhbGx5IG1hdHRlcnMsIGJ1dCBpdCBjYW4ndCBwb3NzaWJseSBiZSBjb3Jy
ZWN0LgoKVGhpcyBwYXRjaCBzZXRzIHRoYXQgZGF0YSBhcyAiY29uc3QiLCB3aGljaCBjYXVzZXMg
dGhhdCBmbGFnIG5vdCB0byBiZQpzZXQuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpv
bmVzQHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRq
ZWVpbGVyc0BvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3Jp
QGNhbm9uaWNhbC5jb20+ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNs
ZS5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2RsLmggfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwu
aCBiL2luY2x1ZGUvZ3J1Yi9kbC5oCmluZGV4IGNkMWY0NmM4Yi4uNzUwZmM4ZDNkIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvZGwuaAorKysgYi9pbmNsdWRlL2dydWIvZGwuaApAQCAtMTE5LDcg
KzExOSw3IEBAIGdydWJfbW9kX2ZpbmkgKHZvaWQpCiAjZGVmaW5lIEFUVFJJQlVURV9VU0VEIF9f
dW51c2VkX18KICNlbmRpZgogI2RlZmluZSBHUlVCX01PRF9MSUNFTlNFKGxpY2Vuc2UpCVwKLSAg
c3RhdGljIGNoYXIgZ3J1Yl9tb2R1bGVfbGljZW5zZVtdIF9fYXR0cmlidXRlX18gKChzZWN0aW9u
IChHUlVCX01PRF9TRUNUSU9OIChtb2R1bGVfbGljZW5zZSkpLCBBVFRSSUJVVEVfVVNFRCkpID0g
IkxJQ0VOU0U9IiBsaWNlbnNlOworICBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9saWNl
bnNlW10gX19hdHRyaWJ1dGVfXyAoKHNlY3Rpb24gKEdSVUJfTU9EX1NFQ1RJT04gKG1vZHVsZV9s
aWNlbnNlKSksIEFUVFJJQlVURV9VU0VEKSkgPSAiTElDRU5TRT0iIGxpY2Vuc2U7CiAjZGVmaW5l
IEdSVUJfTU9EX0RFUChuYW1lKQlcCiBzdGF0aWMgY29uc3QgY2hhciBncnViX21vZHVsZV9kZXBl
bmRfIyNuYW1lW10gXAogIF9fYXR0cmlidXRlX18oKHNlY3Rpb24oR1JVQl9NT0RfU0VDVElPTiht
b2RkZXBzKSksIEFUVFJJQlVURV9VU0VEKSkgPSAjbmFtZQotLSAKMi4zOS4yCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
