Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57DD3CCD19A
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gLy-0005aX-NL; Fri, 17 Oct 2025 05:02:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLo-0005Yx-FB
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:16 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLW-0007ZG-NU
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:16 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-427015003eeso1020338f8f.0
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:01:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691713; x=1761296513; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=k/0/btmt/3bYZQOGQ3PWMNlTEGk21G3itPcJ32fS0a8=;
 b=O/0djaNw7/blGdw/oSnyBoF7JHXGZbAnH6H09YBQ/Wni0CsL5Mu8SMjzeaxZuzESLo
 Ly0/mP+bXPlZ7JIrnr0v1506ObizVrM/hWOd1ahW0GpFa9W1towSdFx6OQcBRrs253Hj
 FjJ8mg41NVCDQuaCTCOcxY/KYPimkstqvcAvOukXe6w8U9JyIdZSYYZxQPQSmK3KCFpO
 FGb391MX98Q2NgS7J+Uf4be7aNkHmkUOR2jRpdZBbOVgGcrLgNmfPZ22QqbBKfg2QdaD
 +hLVX2D/i2BjtBj6kHPBF6q6t+bLM/iJiFUaRqtaO+IRRN0ePmL5YLwTxFOFfu3m3TQ0
 joXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691713; x=1761296513;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=k/0/btmt/3bYZQOGQ3PWMNlTEGk21G3itPcJ32fS0a8=;
 b=rt5bZYEu0ky6UCVE2UExIZcVCyMMG9YCyW3ZKoDnjEZXj3wTo5ZPSCS0BsUKhjK0Ml
 ORuLkgf6JWvwvTtPiY7qX2OpuO25UddsEvL594w60YuOMZIDVUl/eBEnnP1lBT4jmNed
 RObtt+31RJZm0KmkWgaF1v8s03haV/1Vmk/pq8JcpoKZ6dusU5oGKFd7PaV5KyXMZPry
 iAcUnvp12ppi5FApn8LJXDeL41Qe2vQuZgr+o1sWT7tOicvmOg4hEhT+Y1hni/Gu1xoy
 JUyOQsruvLolpehlrJ4shD/JEnTKfPB9PGyKf8JXt/JrmVxD/013uDNrAbzmmPnpdT8S
 q8hA==
X-Gm-Message-State: AOJu0YzQ8AAJpohda/R4cLAKqi/9QexBq+rT8DWEoZw3GBaP1fbJfwCy
 Z1IvWbjoN9tHTLfCNHoRHjI90S72fHMxLWo5AjT3MBQXxafO+JIEXqY3qXjbUeama6d7BS+E7GR
 /XbeS
X-Gm-Gg: ASbGncsIBMnKoYAd+l6715DziUH8zWjlydYpvfVlRenPP+GrJ8CWCpRXW0L0ML4g+1t
 PSrauxDeONuZq/yUR2jXxwoY1fH3Ceu0QypkSRiphPjpLz2EbVhmO0unKVcGVK9enZhjbgUb4jJ
 bZ1FA7rrgxjJ0WCxHYYFFwjGg/Rx1x0N9Oy60pkHTjD5fb7SUAyH6lg+Vwq8u4LzTSeHZFyja1U
 M5AXt8BbpBPQMEE3SgD1sYXFC5iI/5CKRv5MsloDVWe58Rb+v1RYBYBtB5cJ0761aX/+D+aAhkf
 4Liyyj9Z5uQsvdp5FpDySleY8suoCUa95AUnWxjxFCYbY9/qglRf1Ehg58sLlbOvQWt/a8t4iix
 1XxF6iIfc7/+8Hnyl1mxziiHq8lAZrA7RgRAt8yY2qAKmh3moXJue+QNhw16ObtIJh9fkR8NooD
 6rJrttJ8X77VisXAWX3ngjGLI+mSV8vpGx8JDlRS4dINlToGuI0x1cBT2kvu5VdWFRXPgu
X-Google-Smtp-Source: AGHT+IFPYsSubvYhWpGHSZth7H4Anc4csZqgzq99tYQRni3iVmfi+hbvu+xYxD5mLwIJofJtehYTZA==
X-Received: by 2002:a05:6000:22c2:b0:3e1:2d70:673e with SMTP id
 ffacd0b85a97d-42704daeba1mr2047485f8f.37.1760691713348; 
 Fri, 17 Oct 2025 02:01:53 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2909938759dsm56771645ad.49.2025.10.17.02.01.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:01:52 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 02/12] tests: add z modifier printf tests
Date: Fri, 17 Oct 2025 17:01:33 +0800
Message-ID: <20251017090143.326215-3-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
