Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E3C2C54E66
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:08:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQBr-0000Rd-Fn; Wed, 13 Mar 2024 11:06:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBp-0000Pm-7N
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:45 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBn-0005Fa-Bu
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:44 -0400
Received: by mail-qv1-xf32.google.com with SMTP id
 6a1803df08f44-690edfcaff6so12679126d6.3
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 08:06:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710342401; x=1710947201; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vzi7gexZvWQMljijVlDNbWhNKDms1QxVcPrC/wEDf/o=;
 b=J399O6y1XzjHSf+DhuA4nC10lXWBVAJZk8FXa980EZhX4iCPHOTAt1QJTcvT1hiJrs
 BKgob2L8dc+wYTCeXr2jMPjnzNvzeCk8CW+ga2x9OINXvytQIi72HXIjJWDbn4qWB6fM
 xXrnf9WLqoKJ6MFcVYbX45vpM0G5PtUWQ1Pto=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710342401; x=1710947201;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=vzi7gexZvWQMljijVlDNbWhNKDms1QxVcPrC/wEDf/o=;
 b=XfJwHF7f1pl5P5L1dwBI7z/7FQ+gabMDLjd558wlzo4uBsIfZT9I581qA4oncdf4SO
 uLEWIcJBW9X6G3unsCGuillZRhWMVabrtdQeQzj7J2bXusY9ojtT8za6VoAG/oykTjrS
 vXRKDfAi4jxhmnnsVXjBAWaVtQV27Op1hvveneQYH3D27uDZGsUd9YZj2YdzR6ZNmskF
 wY9mbuCsZLjh/AWl/GxjODSw6m+XFHZsADs1A2lTjtj0GDOd1HiPb8V6dWUJrMJz2wwB
 T/unNP7pio1d9N35ogv+yalvYg8isRmfBlKOZ4MrinSwexRa0qEvFDAWhcCmQ6Nvt2Wr
 IPag==
X-Gm-Message-State: AOJu0YyMpPBuy/Muf7cJYWltpi3q61vXjryPE45pElVId55kX+A/saXj
 wl8+iR6Kr5QjTzxpELAqJkJqy6hG6hnlElanwzMDHNJIY6AkKbPAZ1DtJ2qS/m/q9QJ9I4PtRbv
 515ac
X-Google-Smtp-Source: AGHT+IH9fmrW3gMuuJAfjFbZjjqE4vpclj5uYDw95WuKdz/9FlbDNxdI+xMFfZNCxETx42Aw/ybjQA==
X-Received: by 2002:a05:6214:9c7:b0:690:c863:f06d with SMTP id
 dp7-20020a05621409c700b00690c863f06dmr68485qvb.40.1710342401639; 
 Wed, 13 Mar 2024 08:06:41 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 p10-20020a0ccb8a000000b0068fba49ae81sm4786811qvk.57.2024.03.13.08.06.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Mar 2024 08:06:40 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH 2/7] multiboot2: Allow 64-bit entry tags
Date: Wed, 13 Mar 2024 15:07:43 +0000
Message-ID: <20240313150748.791236-3-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240313150748.791236-1-ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qv1-xf32.google.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.971,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QmluYXJpZXMgbWF5IGJlIGJ1aWx0IHdpdGggZW50cnkgcG9pbnRzIGFib3ZlIDRHLiBXaGlsZSBi
b290bG9hZGVycyBtYXkKcmVsb2NhdGUgdGhlbSBiZWxvdyA0RywgaXQgc2hvdWxkIGJlIHBvc3Np
YmxlIGZvciB0aGUgYmluYXJ5IHRvIHNwZWNpZnkKdGhvc2UgZW50cnkgcG9pbnRzLiBUaGVyZWZv
cmUsIGV4dGVuZCB0aGUgbXVsdGlib290MiBwcm90b2NvbCBzdWNoIHRoYXQKNjQgYml0IGFkZHJl
c3NlcyBhcmUgYWxsb3dlZCBmb3IgZW50cnkgcG9pbnRzLiBUaGUgZXh0ZW5zaW9uIGlzIGRvbmUg
aW4KYSBiYWNrd2FyZHMtY29tcGF0aWJsZSB3YXkuCgpTaWduZWQtb2ZmLWJ5OiBSb3NzIExhZ2Vy
d2FsbCA8cm9zcy5sYWdlcndhbGxAY2l0cml4LmNvbT4KLS0tCiBkb2MvbXVsdGlib290LnRleGkg
fCAzMiArKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLQogZG9jL211bHRpYm9vdDIuaCAg
IHwgIDYgKysrKystCiAyIGZpbGVzIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDE0IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RvYy9tdWx0aWJvb3QudGV4aSBiL2RvYy9tdWx0aWJvb3Qu
dGV4aQppbmRleCBkMTI3MTljNzQ0ZWIuLjA0OWFmYWI1M2MxZiAxMDA2NDQKLS0tIGEvZG9jL211
bHRpYm9vdC50ZXhpCisrKyBiL2RvYy9tdWx0aWJvb3QudGV4aQpAQCAtNTIyLDEyICs1MjIsMTIg
QEAgaGVhZGVyLgogCiBAZXhhbXBsZQogQGdyb3VwCi0gICAgICAgICstLS0tLS0tLS0tLS0tLS0t
LS0tKwotdTE2ICAgICB8IHR5cGUgPSAzICAgICAgICAgIHwKLXUxNiAgICAgfCBmbGFncyAgICAg
ICAgICAgICB8Ci11MzIgICAgIHwgc2l6ZSAgICAgICAgICAgICAgfAotdTMyICAgICB8IGVudHJ5
X2FkZHIgICAgICAgIHwKLSAgICAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0rCisgICAgICAgICAg
Ky0tLS0tLS0tLS0tLS0tLS0tLS0rCit1MTYgICAgICAgfCB0eXBlID0gMyAgICAgICAgICB8Cit1
MTYgICAgICAgfCBmbGFncyAgICAgICAgICAgICB8Cit1MzIgICAgICAgfCBzaXplICAgICAgICAg
ICAgICB8Cit1MzIgLyB1NjQgfCBlbnRyeV9hZGRyICAgICAgICB8CisgICAgICAgICAgKy0tLS0t
LS0tLS0tLS0tLS0tLS0rCiBAZW5kIGdyb3VwCiBAZW5kIGV4YW1wbGUKIApAQCAtNTM4LDcgKzUz
OCwxMCBAQCBUaGUgbWVhbmluZyBvZiBlYWNoIGlzIGFzIGZvbGxvd3M6CiAKIEBpdGVtIGVudHJ5
X2FkZHIKIFRoZSBwaHlzaWNhbCBhZGRyZXNzIHRvIHdoaWNoIHRoZSBib290IGxvYWRlciBzaG91
bGQganVtcCBpbiBvcmRlciB0bwotc3RhcnQgcnVubmluZyB0aGUgb3BlcmF0aW5nIHN5c3RlbS4K
K3N0YXJ0IHJ1bm5pbmcgdGhlIG9wZXJhdGluZyBzeXN0ZW0uIEBzYW1we2VudHJ5X2FkZHJ9IG1h
eSBiZSBzcGVjaWZpZWQKK2VpdGhlciBhcyBhIEBzYW1we3UzMn0gb3IgQHNhbXB7dTY0fS4gVGhl
IGJvb3Rsb2FkZXIgc2hvdWxkIHVzZSB0aGUKK2hlYWRlciBzaXplIHRvIGRldGVybWluZSB0aGUg
c2l6ZSBvZiBAc2FtcHtlbnRyeV9hZGRyfS4KKwogQGVuZCB0YWJsZQogCiBAc3Vic2VjdGlvbiBF
RkkgaTM4NiBlbnRyeSBhZGRyZXNzIHRhZyBvZiBNdWx0aWJvb3QyIGhlYWRlcgpAQCAtNTczLDEy
ICs1NzYsMTIgQEAgdGFnIG9mIE11bHRpYm9vdDIgaGVhZGVyIGFyZSBpZ25vcmVkLgogCiBAZXhh
bXBsZQogQGdyb3VwCi0gICAgICAgICstLS0tLS0tLS0tLS0tLS0tLS0tKwotdTE2ICAgICB8IHR5
cGUgPSA5ICAgICAgICAgIHwKLXUxNiAgICAgfCBmbGFncyAgICAgICAgICAgICB8Ci11MzIgICAg
IHwgc2l6ZSAgICAgICAgICAgICAgfAotdTMyICAgICB8IGVudHJ5X2FkZHIgICAgICAgIHwKLSAg
ICAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0rCisgICAgICAgICAgKy0tLS0tLS0tLS0tLS0tLS0t
LS0rCit1MTYgICAgICAgfCB0eXBlID0gOSAgICAgICAgICB8Cit1MTYgICAgICAgfCBmbGFncyAg
ICAgICAgICAgICB8Cit1MzIgICAgICAgfCBzaXplICAgICAgICAgICAgICB8Cit1MzIgLyB1NjQg
fCBlbnRyeV9hZGRyICAgICAgICB8CisgICAgICAgICAgKy0tLS0tLS0tLS0tLS0tLS0tLS0rCiBA
ZW5kIGdyb3VwCiBAZW5kIGV4YW1wbGUKIApAQCAtNTk0LDYgKzU5Nyw5IEBAIGlzIGFzIGZvbGxv
d3M6CiBAaXRlbSBlbnRyeV9hZGRyCiBUaGUgcGh5c2ljYWwgYWRkcmVzcyB0byB3aGljaCB0aGUg
Ym9vdCBsb2FkZXIgc2hvdWxkIGp1bXAgaW4gb3JkZXIgdG8KIHN0YXJ0IHJ1bm5pbmcgRUZJIGFt
ZDY0IGNvbXBhdGlibGUgb3BlcmF0aW5nIHN5c3RlbSBjb2RlLgorQHNhbXB7ZW50cnlfYWRkcn0g
bWF5IGJlIHNwZWNpZmllZCBlaXRoZXIgYXMgYSBAc2FtcHt1MzJ9IG9yIEBzYW1we3U2NH0uCitU
aGUgYm9vdGxvYWRlciBzaG91bGQgdXNlIHRoZSBoZWFkZXIgc2l6ZSB0byBkZXRlcm1pbmUgdGhl
IHNpemUgb2YKK0BzYW1we2VudHJ5X2FkZHJ9LgogQGVuZCB0YWJsZQogCiBUaGlzIHRhZyBpcyB0
YWtlbiBpbnRvIGFjY291bnQgb25seSBvbiBFRkkgYW1kNjQgcGxhdGZvcm1zCmRpZmYgLS1naXQg
YS9kb2MvbXVsdGlib290Mi5oIGIvZG9jL211bHRpYm9vdDIuaAppbmRleCBkNGNhZTA1NzA2ZTQu
LmE5OTRhN2IyOGIwMiAxMDA2NDQKLS0tIGEvZG9jL211bHRpYm9vdDIuaAorKysgYi9kb2MvbXVs
dGlib290Mi5oCkBAIC0xNDEsNyArMTQxLDExIEBAIHN0cnVjdCBtdWx0aWJvb3RfaGVhZGVyX3Rh
Z19lbnRyeV9hZGRyZXNzCiAgIG11bHRpYm9vdF91aW50MTZfdCB0eXBlOwogICBtdWx0aWJvb3Rf
dWludDE2X3QgZmxhZ3M7CiAgIG11bHRpYm9vdF91aW50MzJfdCBzaXplOwotICBtdWx0aWJvb3Rf
dWludDMyX3QgZW50cnlfYWRkcjsKKyAgdW5pb24KKyAgeworICAgIG11bHRpYm9vdF91aW50MzJf
dCBlbnRyeV9hZGRyMzI7CisgICAgbXVsdGlib290X3VpbnQ2NF90IGVudHJ5X2FkZHI2NDsKKyAg
fTsKIH07CiAKIHN0cnVjdCBtdWx0aWJvb3RfaGVhZGVyX3RhZ19jb25zb2xlX2ZsYWdzCi0tIAoy
LjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
