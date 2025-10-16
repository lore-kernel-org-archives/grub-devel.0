Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EFE95CCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:52:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9HqQ-0006DK-KJ; Thu, 16 Oct 2025 02:52:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqN-0006Ci-Jr
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:11 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqL-0007D2-Do
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:11 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3ee13baf2e1so233778f8f.3
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597527; x=1761202327; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=k/0/btmt/3bYZQOGQ3PWMNlTEGk21G3itPcJ32fS0a8=;
 b=RaoAQiviLs9gINrsVxq3bPMS7rLkYazBT8VwINL1XCA8Xaq1YjuKgYhW0RrRfb0QOH
 c40alXSV0DaVGKpZArL5Svp1IajAVWGWM49RBAP/e2xYymHPnhpFr5wIatHbJAB2qMbw
 cYSvbP07t517S0vUGxzhDF3NMTcF6t06aoc9WbLiWC6pSOs/lW551njMccGXT6yVEFso
 7AO9V4jwBEDENIlQQcWM96CKzo3dYL3dZK/MiT3rC8WiN0n7j5VyviH8rVeaWtgPEUcH
 a1JmOTMSg2aB493ODdFvZqNiwYPTMEAO6hgj7JTNUr6QsA6VuGI3AgXqhBXhztb/kNOG
 PLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597527; x=1761202327;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=k/0/btmt/3bYZQOGQ3PWMNlTEGk21G3itPcJ32fS0a8=;
 b=xJE5zOBS+WbmjPXXk6msk6cstwAbeDmfOU5K1DRJXf8FfHakjla5829aJrlzJUQz5q
 0u5bWdH2Slaa3vV66CtJbF+nVATV5ociRJ8VCXdqJjUhzUOlBJRwBXS83jo4zifAOXbC
 YvYdUpnL4ZdJ3uCy21xd+AhF0YkLL6UvMdZEYxp5TBBEsEhW5zU9gC1hhnkM9le0h1H3
 n16pCvO7IcDJdNZZ0e9FOGZOQvZWS/lWCd80YYh1A4aBNRsWfNqs+TRzD9eznDvI4qGL
 5CsIfE373XQHDL0PzFILZQNQc5op3E89ZLE4HTsXA1G/zSLnrXkRAMrn65FcZIYGFAK0
 EviQ==
X-Gm-Message-State: AOJu0Yx8KlTqo9QWxOKOIWxTiuzOUhlkaeAWBuQ+DLWgu2EUKCaMe2xZ
 U9QRVHIe4tWtWeW3Nka2dlSc4Zk/M2PraaO0aP4m7Tu1jxuXSl+EdvkCBIABhjAcbMrVjv2uc+N
 AC1eG
X-Gm-Gg: ASbGncsI2Xf3rFglb6YJd0LGUpknyrKDMIcVrkgz/e9yLkJseypZIYrKiLenfUFIgoi
 b24hvXM5s3BQpXhNVKJG39HAVu+cBYsY6UgJvvfmROMKEaDn44qe1arVPZDs7f801o6w9CYDuD/
 GrYWHx7hZUN96wZ4c2UsGtUVB+zjtaGEpuBGW0dQZOLssXulDOCFYEhXiN553M2nZPpWfvjbSnN
 Mh29yfKvvzAXKwr9pvIxmbnWQ4ud1kqXTBNFz7ZR3U/gATmjv572mcd7QdUmckwnPEBrU8rphbT
 XqlqesRbtz7yHlJO8Mpb7Yi9LJ9xe1CDwM/PJkaR76nGjt2LSGKiCTsse/RWFYVP9G/ePf4v1Is
 no9jT0MMnZeWcZBQpb4UmnMRq2qRbO6ymQC8SOvh++lpIQZstR7imJ8JNoOFvLylF667LCC54Ig
 f8Hj3EwHwK3zKy+csFalTRUgNiXvkfhyvcy4LRNmgRsUAPyQAjc6uKu62AZ2ylxu/ERXn9jO1Kr
 0iLGIQ=
X-Google-Smtp-Source: AGHT+IFZLPATTb/V4W1uwAt05mCUamdFvTaXt+xDrH0BC28bdCGC2+eo4gJnd2sek9NQq8TSKlgSYw==
X-Received: by 2002:a05:6000:4305:b0:3ee:13ba:e138 with SMTP id
 ffacd0b85a97d-42666ab9934mr20812064f8f.26.1760597527166; 
 Wed, 15 Oct 2025 23:52:07 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-33bb66c5cf0sm595608a91.21.2025.10.15.23.52.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:06 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 02/12] tests: add z modifier printf tests
Date: Thu, 16 Oct 2025 14:51:47 +0800
Message-ID: <20251016065157.370313-3-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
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

QWRkIHVuaXQgdGVzdHMgZm9yICV6ZCwgJXp1IGFuZCAlenggdG8gdmVyaWZ5IHNpemVfdCBhbmQg
c3NpemVfdApmb3JtYXR0aW5nIG1hdGNoZXMgc3lzdGVtIHNucHJpbnRmLgoKU2lnbmVkLW9mZi1i
eTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVhbCBHb21w
YSA8bmdvbXBhMTNAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiB0ZXN0cy9wcmludGZfdW5pdF90ZXN0LmMgfCAxMCArKysr
KysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL3Rl
c3RzL3ByaW50Zl91bml0X3Rlc3QuYyBiL3Rlc3RzL3ByaW50Zl91bml0X3Rlc3QuYwppbmRleCAw
OThjMjlmZDkuLmYyZGUxODdiMCAxMDA2NDQKLS0tIGEvdGVzdHMvcHJpbnRmX3VuaXRfdGVzdC5j
CisrKyBiL3Rlc3RzL3ByaW50Zl91bml0X3Rlc3QuYwpAQCAtMjAsNiArMjAsNyBAQAogI2luY2x1
ZGUgPHN0cmluZy5oPgogI2luY2x1ZGUgPGdydWIvdGVzdC5oPgogI2luY2x1ZGUgPGdydWIvbWlz
Yy5oPgorI2luY2x1ZGUgPHN0ZGludC5oPgogCiAjZGVmaW5lIE1TRyAicHJpbnRmIHRlc3QgZmFp
bGVkOiAlcywgJXMiLCByZWFsLCBleHBlY3RlZAogCkBAIC03Myw2ICs3NCwxNSBAQCBwcmludGZf
dGVzdCAodm9pZCkKICAgZ3J1Yl9zbnByaW50ZiAocmVhbCwgc2l6ZW9mIChyZWFsKSwgIiUlMCVk
ZCAiLCAxKTsKICAgc25wcmludGYgKGV4cGVjdGVkLCBzaXplb2YgKGV4cGVjdGVkKSwgIiUlMCVk
ZCAiLCAxKTsKICAgZ3J1Yl90ZXN0X2Fzc2VydCAoc3RyY21wIChyZWFsLCBleHBlY3RlZCkgPT0g
MCwgTVNHKTsKKyAgZ3J1Yl9zbnByaW50ZiAocmVhbCwgc2l6ZW9mIChyZWFsKSwgIiV6ZCAlemQg
JXpkIiwgKHNzaXplX3QpIC0xLCAoc3NpemVfdCkgKFNJWkVfTUFYID4+IDEpLCAoc3NpemVfdCkg
NDIpOworICBzbnByaW50ZiAoZXhwZWN0ZWQsIHNpemVvZiAoZXhwZWN0ZWQpLCAiJXpkICV6ZCAl
emQiLCAoc3NpemVfdCkgLTEsIChzc2l6ZV90KSAoU0laRV9NQVggPj4gMSksIChzc2l6ZV90KSA0
Mik7CisgIGdydWJfdGVzdF9hc3NlcnQgKHN0cmNtcCAocmVhbCwgZXhwZWN0ZWQpID09IDAsIE1T
Ryk7CisgIGdydWJfc25wcmludGYgKHJlYWwsIHNpemVvZiAocmVhbCksICIlenUgJXp1ICV6dSIs
IChzaXplX3QpIDAsIChzaXplX3QpIFNJWkVfTUFYLCAoc2l6ZV90KSA0Mik7CisgIHNucHJpbnRm
IChleHBlY3RlZCwgc2l6ZW9mIChleHBlY3RlZCksICIlenUgJXp1ICV6dSIsIChzaXplX3QpIDAs
IChzaXplX3QpIFNJWkVfTUFYLCAoc2l6ZV90KSA0Mik7CisgIGdydWJfdGVzdF9hc3NlcnQgKHN0
cmNtcCAocmVhbCwgZXhwZWN0ZWQpID09IDAsIE1TRyk7CisgIGdydWJfc25wcmludGYgKHJlYWws
IHNpemVvZiAocmVhbCksICIlenggJXp4ICV6eCIsIChzc2l6ZV90KSAoU0laRV9NQVggPj4gMSks
IChzaXplX3QpIFNJWkVfTUFYLCAoc2l6ZV90KSAweGRlYWRiZWVmVSk7CisgIHNucHJpbnRmIChl
eHBlY3RlZCwgc2l6ZW9mIChleHBlY3RlZCksICIlenggJXp4ICV6eCIsIChzc2l6ZV90KSAoU0la
RV9NQVggPj4gMSksIChzaXplX3QpIFNJWkVfTUFYLCAoc2l6ZV90KSAweGRlYWRiZWVmVSk7Cisg
IGdydWJfdGVzdF9hc3NlcnQgKHN0cmNtcCAocmVhbCwgZXhwZWN0ZWQpID09IDAsIE1TRyk7CiB9
CiAKIEdSVUJfVU5JVF9URVNUICgicHJpbnRmX3VuaXRfdGVzdCIsIHByaW50Zl90ZXN0KTsKLS0g
CjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
