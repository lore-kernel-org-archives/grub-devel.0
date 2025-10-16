Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 37A7DCCD19E
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:53:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqe-0006Fb-A2; Thu, 16 Oct 2025 02:52:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqQ-0006De-T2
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:16 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqO-0007DX-I3
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:14 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-42557c5cedcso179858f8f.0
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597530; x=1761202330; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=anua/plE0pLnyh7sgqau2MWmvlBi2ZVksnDUgDY1x+s=;
 b=GBhOhlkDVkk65AaKUczjdTCg07nZjDUDq3KsYv6DgbduaQZ0Db1Efx8FXwmXUMbbEN
 BTF9b8efipsUbMx6Wt9ztB3BH8Z1oMjG/7lrPCl0dh+mJeI5R7aR0Oznt8BoGyfIp7pj
 w+jgKh/O+Q50hDj1oGmfvme7K0C5ubprlm/ngGiYtYFw9l6zde5YTuhA9mr9RXS2EKbq
 XfZ0sTDEuWdZohSlzLgXwCxkl6lqS5mX0nGs29ZfIOLB3TvpiTiX23uYNKxnS73teDmN
 /r2q+xjvVM1jp7GlpycObRHDdjXjydS9jQkg5QWsnXl4/IWoqZLgttq92lzOofhRt09+
 41tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597530; x=1761202330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=anua/plE0pLnyh7sgqau2MWmvlBi2ZVksnDUgDY1x+s=;
 b=oTN4VfwYIzMvBrkx8HfnlhDcM0vJMLddTSxOHnMnCTb7xsNWKHyIIgVcx2X6Fu7gsP
 dZgMOPz0imJ4BdNbM9YLjh/5PZA8XZT2IB4D9h7TogRdJDa2JpSh7rzxmx0neay1gw4Z
 QjtO8IxOb/l+OhdfHNCLtfO1YZpsigvt0idnEiNM57Z15lgMm6e6q2v6RZTJj+ZJc4KR
 yZSK71MlB2M1EHd0jag0daRuz1t0hZVyIAYN7d7P9BB3ZG+dStfva6QTYoy6k1IHk/eI
 jXuk9kE+irqUYbJTV3/TiAfkcIOx2IgXFEuzSb8ijEyMkpoxAiGyHWsKbgTaKZSZ/vQi
 MuYA==
X-Gm-Message-State: AOJu0Yy3YA68qT3Uo1o+weBsMGHtOP4pN0WUjVixJpNNyA8PMU8nzTlD
 vy2UpYH5RAkAy4yxv8h7GVg+X8bSJP4dG+/hE3FKwiqG6u11S3UzyTQesqDe3NSKNEesFum8nj4
 XCRvM
X-Gm-Gg: ASbGnctrAgVQ/sOcf02CQxQ6wpbimzptc3vaK9ucf5s1fREe0lX3c43BRbpPDSnTOBb
 SOZJwQGyPBt+2+RfyKaU8dc6tQraThh4lCTcT7KQkvMvCF6xOei/jZE7Qm9O/78UKH6pwwwDbbE
 BN3Uf4UvHxoneVInwsZfoA3Epzgs8Tzt+FxeKrINpopk+BUZEmzOZJd44pR0TVrGRPXtqJBtQ+m
 T3LSQ8toF8nQVzFfZYin7lZm2iPBU/14+KXffXG1IoiX8kbbS6y6uHfL9n2XZeLL7hCM+V2fKwv
 fMFTS5xplK1L4LYRpsx9z7K9hAMmsSHsdouVOS6GDhnzNPEtkRMsAIgswC9dZ0K7/GUVYPilxzw
 ELgwbt5R7yw1Qhd14Ea4r1aXhUOYoBa8IcznsLiYdCbbizy3Nu7dzcuzPZHtsnM5Nd1rFaAzzbq
 d1t7ohfDOHLB7I69kXy1ADDGD4cVhQUozfeYTKUwQ/Zby5474Pl4cgneLzslKr2IjpDccI/Au7D
 aZHoVBTrnKeuF1JZQ==
X-Google-Smtp-Source: AGHT+IHOG788cQaTpyg2nuibUCnXFyAnWwgf22N+hU2eVPDcctHPX5FqHn+mLAKLoHCVr1zy0WwWow==
X-Received: by 2002:a05:6000:290a:b0:426:d55e:6cd6 with SMTP id
 ffacd0b85a97d-426d55e6e70mr13184438f8f.35.1760597530515; 
 Wed, 15 Oct 2025 23:52:10 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-33bb66234ecsm623752a91.12.2025.10.15.23.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:09 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 03/12] btrfs: add environment block to reserved header area
Date: Thu, 16 Oct 2025 14:51:48 +0800
Message-ID: <20251016065157.370313-4-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCByZXNlcnZlcyBzcGFjZSBmb3IgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sg
aW5zaWRlIHRoZQpCdHJmcyBoZWFkZXIuIFRoZSBibG9jayBpcyBwbGFjZWQgYXQgYW4gb2Zmc2V0
IG9mIEdSVUJfRU5WX0JUUkZTX09GRlNFVAosIDI1NiBLaUIgZnJvbSB0aGUgc3RhcnQgb2YgdGhl
IGRldmljZSwgYW5kIG9jY3VwaWVzIG9uZSBzZWN0b3IuIFRvCnByb3RlY3QgdGhlIHNwYWNlLCBv
dmVyZmxvdyBndWFyZCBzZWN0b3JzIGFyZSBwbGFjZWQgYmVmb3JlIGFuZCBhZnRlcgp0aGUgcmVz
ZXJ2ZWQgYmxvY2suCgpUaGUgQnRyZnMgaGVhZGVyIGFscmVhZHkgZGVmaW5lcyByZWdpb25zIGZv
ciBib290bG9hZGVyIHVzZS4gQnkgYWRkaW5nCnRoaXMgZW50cnksIEdSVUIgZ2FpbnMgYSBmaXhl
ZCBhbmQgc2FmZSBsb2NhdGlvbiB0byBzdG9yZSB0aGUKZW52aXJvbm1lbnQgYmxvY2sgd2l0aG91
dCBjb25mbGljdGluZyB3aXRoIG90aGVyIHN0cnVjdHVyZXMgaW4gdGhlCmhlYWRlci4KCkluIHJl
bGF0aW9uIHRvIHRoaXMsIGZzX2VudmJsa19zcGVjIHRhYmxlIGRlZmluZXMgdGhlIGZpbGUtc3lz
dGVtCnNwZWNpZmljIGxheW91dCBvZiB0aGUgcmVzZXJ2ZWQgcmF3IGJsb2NrcyB1c2VkIGZvciBl
bnZpcm9ubWVudCBzdG9yYWdlLgpJdCBpcyBwcmVwYXJlZCB0byBmYWNpbGl0YXRlIGludGVncmF0
aW9uIHdpdGggZ3J1Yi1lZGl0ZW52LCBwcm92aWRpbmcgYQpjb25zaXN0ZW50IHdheSB0byBsb2Nh
dGUgYW5kIG1hbmFnZSB0aGUgZW52aXJvbm1lbnQgYmxvY2suIEF0IHByZXNlbnQKb25seSBCdHJm
cyBpcyBzdXBwb3J0ZWQsIGJ1dCBvdGhlciBmaWxlIHN5c3RlbXMgbWF5IGJlIGFkZGVkIGlmIHRo
ZXkKcHJvdmlkZSBhIHNpbWlsYXIgZmFjaWxpdHkgYW5kIGF2b2lkIHRoZSBsaW1pdGF0aW9uIG9m
IHdyaXRpbmcgdG8gQ09XLgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1
c2UuY29tPgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgotLS0K
IGdydWItY29yZS9mcy9idHJmcy5jIHwgMTAgKysrKysrKysrLQogaW5jbHVkZS9ncnViL2ZzLmgg
ICAgfCAgMiArKwogdXRpbC9ncnViLWVkaXRlbnYuYyAgfCAyMyArKysrKysrKysrKysrKysrKysr
KysrKwogMyBmaWxlcyBjaGFuZ2VkLCAzNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwpp
bmRleCA3YmY4ZDkyMmYuLmZhNWQ4NjBlYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2ZzL2J0cmZz
LmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKQEAgLTIzMzcsMTEgKzIzMzcsMTYgQEAgc3Ry
dWN0IGVtYmVkX3JlZ2lvbiB7CiAgKiBodHRwczovL2J0cmZzLndpa2kua2VybmVsLm9yZy9pbmRl
eC5waHAvTWFucGFnZS9idHJmcyg1KSNCT09UTE9BREVSX1NVUFBPUlQKICAqIFRoZSBmaXJzdCAx
IE1pQiBvbiBlYWNoIGRldmljZSBpcyB1bnVzZWQgd2l0aCB0aGUgZXhjZXB0aW9uIG9mIHByaW1h
cnkKICAqIHN1cGVyYmxvY2sgdGhhdCBpcyBvbiB0aGUgb2Zmc2V0IDY0IEtpQiBhbmQgc3BhbnMg
NCBLaUIuCisgKgorICogTm90ZTogSWYgdGhpcyB0YWJsZSBpcyBtb2RpZmllZCwgYWxzbyB1cGRh
dGUKKyAqIHV0aWwvZ3J1Yi1lZGl0ZW52LmM6OmZzX2VudmJsa19zcGVjLCB3aGljaCBkZXNjcmli
ZXMgdGhlIGZpbGUtc3lzdGVtCisgKiBzcGVjaWZpYyBsYXlvdXQgb2YgcmVzZXJ2ZWQgcmF3IGJs
b2NrcyB1c2VkIGFzIGVudmlyb25tZW50IGJsb2NrcyBzbyB0aGF0CisgKiBib3RoIHN0YXkgY29u
c2lzdGVudC4KICAqLwogCiBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgc3RydWN0IGVtYmVkX3Jl
Z2lvbiBhdmFpbGFibGU7Ci0gIHN0cnVjdCBlbWJlZF9yZWdpb24gdXNlZFs2XTsKKyAgc3RydWN0
IGVtYmVkX3JlZ2lvbiB1c2VkWzldOwogfSBidHJmc19oZWFkID0gewogICAuYXZhaWxhYmxlID0g
ezAsIEdSVUJfRElTS19LaUJfVE9fU0VDVE9SUyAoMTAyNCl9LCAvKiBUaGUgZmlyc3QgMSBNaUIu
ICovCiAgIC51c2VkID0gewpAQCAtMjM0OSw2ICsyMzU0LDkgQEAgc3RhdGljIGNvbnN0IHN0cnVj
dCB7CiAgICAge0dSVUJfRElTS19LaUJfVE9fU0VDVE9SUyAoNjQpIC0gMSwgMX0sICAgICAgICAg
ICAgICAgICAgICAgICAgLyogT3ZlcmZsb3cgZ3VhcmQuICovCiAgICAge0dSVUJfRElTS19LaUJf
VE9fU0VDVE9SUyAoNjQpLCBHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDQpfSwgLyogNCBLaUIg
c3VwZXJibG9jay4gKi8KICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2OCksIDF9LCAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KKyAgICB7KEdS
VUJfRU5WX0JUUkZTX09GRlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9SX0JJVFMpIC0gMSwgMX0sICAg
ICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KKyAgICB7KEdSVUJfRU5WX0JUUkZTX09GRlNFVCA+PiBH
UlVCX0RJU0tfU0VDVE9SX0JJVFMpLCAxfSwgICAgICAgICAvKiBFbnZpcm9ubWVudCBCbG9jay4g
Ki8KKyAgICB7KEdSVUJfRU5WX0JUUkZTX09GRlNFVCA+PiBHUlVCX0RJU0tfU0VDVE9SX0JJVFMp
ICsgMSwgMX0sICAgICAvKiBPdmVyZmxvdyBndWFyZC4gKi8KICAgICB7R1JVQl9ESVNLX0tpQl9U
T19TRUNUT1JTICgxMDI0KSAtIDEsIDF9LCAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVyZmxv
dyBndWFyZC4gKi8KICAgICB7MCwgMH0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAvKiBBcnJheSB0ZXJtaW5hdG9yLiAqLwogICB9CmRpZmYg
LS1naXQgYS9pbmNsdWRlL2dydWIvZnMuaCBiL2luY2x1ZGUvZ3J1Yi9mcy5oCmluZGV4IGRmNGM5
M2IxNi4uODllNGQyYjliIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZnMuaAorKysgYi9pbmNs
dWRlL2dydWIvZnMuaApAQCAtMTMyLDQgKzEzMiw2IEBAIGdydWJfZnNfdW5yZWdpc3RlciAoZ3J1
Yl9mc190IGZzKQogCiBncnViX2ZzX3QgRVhQT1JUX0ZVTkMoZ3J1Yl9mc19wcm9iZSkgKGdydWJf
ZGV2aWNlX3QgZGV2aWNlKTsKIAorI2RlZmluZSBHUlVCX0VOVl9CVFJGU19PRkZTRVQgKDI1NiAq
IDEwMjQpCisKICNlbmRpZiAvKiAhIEdSVUJfRlNfSEVBREVSICovCmRpZmYgLS1naXQgYS91dGls
L2dydWItZWRpdGVudi5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCBkYjZmMTg3Y2MuLjhm
MzU1ZDhiYiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWIt
ZWRpdGVudi5jCkBAIC0yNSw2ICsyNSw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+CiAjaW5j
bHVkZSA8Z3J1Yi9lbXUvaG9zdGZpbGUuaD4KICNpbmNsdWRlIDxncnViL3V0aWwvaW5zdGFsbC5o
PgorI2luY2x1ZGUgPGdydWIvZnMuaD4KIAogI2luY2x1ZGUgPHN0ZGlvLmg+CiAjaW5jbHVkZSA8
dW5pc3RkLmg+CkBAIC0xMjAsNiArMTIxLDI4IEBAIGJsb2NrLCB1c2UgYHJtICVzJy4iKSwKICAg
TlVMTCwgaGVscF9maWx0ZXIsIE5VTEwKIH07CiAKK3N0cnVjdCBmc19lbnZibGtfc3BlYyB7Cisg
IGNvbnN0IGNoYXIgKmZzX25hbWU7CisgIG9mZl90IG9mZnNldDsKKyAgc2l6ZV90IHNpemU7Cit9
OwordHlwZWRlZiBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgZnNfZW52YmxrX3NwZWNfdDsKKworLyoK
KyAqIGZzX2VudmJsa19zcGVjIGRlc2NyaWJlcyB0aGUgZmlsZS1zeXN0ZW0gc3BlY2lmaWMgbGF5
b3V0IG9mIHJlc2VydmVkIHJhdworICogYmxvY2tzIHVzZWQgYXMgZW52aXJvbm1lbnQgYmxvY2tz
LiBBdCBwcmVzZW50IG9ubHkgQnRyZnMgaXMgc3VwcG9ydGVkLiBPdGhlcgorICogZmlsZS1zeXN0
ZW1zIG1heSBiZSBhZGRlZCBpZiB0aGV5IHByb3ZpZGUgYSBzaW1pbGFyIGZhY2lsaXR5IGFuZCBh
dm9pZCB0aGUKKyAqIGxpbWl0YXRpb24gb2Ygd3JpdGluZyB0byBDT1cuCisgKgorICogTm90ZTog
SWYgdGhpcyB0YWJsZSBpcyBtb2RpZmllZCwgYWxzbyB1cGRhdGUKKyAqIGdydWItY29yZS9mcy9i
dHJmcy5jOjpidHJmc19oZWFkLCB3aGljaCBkZWZpbmVzIHRoZSBsYXlvdXQgaW4gdGhlIEJ0cmZz
CisgKiBoZWFkZXIgYW5kIGV4cG9ydHMgR1JVQl9FTlZfQlRSRlNfT0ZGU0VULCBzbyB0aGF0IGJv
dGggc3RheSBjb25zaXN0ZW50LgorICovCitzdGF0aWMgZnNfZW52YmxrX3NwZWNfdCBmc19lbnZi
bGtfc3BlY1tdIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSA9IHsKKyAgeyAiYnRyZnMiLCBHUlVC
X0VOVl9CVFJGU19PRkZTRVQsIEdSVUJfRElTS19TRUNUT1JfU0laRSB9LAorICB7IE5VTEwsIDAs
IDAgfQorfTsKKwogc3RhdGljIGdydWJfZW52YmxrX3QKIG9wZW5fZW52YmxrX2ZpbGUgKGNvbnN0
IGNoYXIgKm5hbWUpCiB7Ci0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
