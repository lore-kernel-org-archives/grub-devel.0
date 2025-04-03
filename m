Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB67FC36014
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 23:08:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0Ted-0005ic-4G; Thu, 03 Apr 2025 19:07:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TeJ-0005Oa-He
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:07:03 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u0TeH-0003DR-UC
 for grub-devel@gnu.org; Thu, 03 Apr 2025 19:07:03 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-54993c68ba0so1515130e87.2
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 16:07:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743721619; x=1744326419; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=L/yqDKSQ7HPvtwLb/+oU5MxTMrqHPNyPrFOIHylmmfilXU/sFLa8mJ/Rj1OH0Tex7r
 HWvjtj14/8CZYGpdeI15yDP1Ax/2mNxoVXXff+mgZc4hvq07YxK6/+5ZpQpnoNPmkch+
 5JLTyk7TIj8wQJNw7NlBClarurrD9sfZmh8HTEL+kmHujJVEKaINgU5qW4svPPNgEN18
 n8ocUt9w+YX44TLdIzxHPy6mEl8FDT0QIiU4YGpg0OHzHE/BUhgckCvayp1NCYEbKb0u
 3gjBrHUikntpyS/aQ5O4DAUsBudF5QlXgAt3L+qrOJQfuuVVsMLAX7pkBCYaxCWZ4eff
 7kRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743721619; x=1744326419;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Xq7ZYiJHeDA93eF2ZUIL+8/z5/2vO9wg0XGu+EhIuqU=;
 b=c+pxG8By5NTRe5OZYW6TMGhOW8R5LqbXZ+VdywHGEq7K87wj/Yb9JP4LOzd1vpzchh
 LlCTLnfFWHfux5Uwmw0kduIBEpE1n76Sf6yl1awY2reXsngPM6A+7G0MtbGmmPJYB/XO
 kkw2OV+e9ScCAUl7LY9j8H7YcYTGtJVh+9FcoLQ9ICv8s0ism0BKufRXPiotGm3MudYc
 l8Sc8HYrieDkbW9FVuI4Q7QpjP/rd1Ixdz8fhG0ezKMAdoJr4KNd2H5GDJGgoaczjc5n
 elgazcZ8y6fX/mpDpTqgLNv3qjpIoZ1vbkPzuhdmS6sULBaLfWowh8jUOX/BqXdki/sy
 8mvw==
X-Gm-Message-State: AOJu0YzbfVzb5QkDVa+FE2C40knQOjCDEl8dZkd8L6OK9931M80DyZ3q
 coNKG299GNuT1PNWLijswf00DCFh2ZyIHQDoo6IL9tnJVfwEsnpRIhJaAYcD
X-Gm-Gg: ASbGncshB/gijRJx5AwtvJsSY+G24LWqjBU7jskIYIvrKhA8vOCp1+0GjJoQ/0hTKnS
 kyE7wHVGHiMG7g0B6qvnQVmSIDTjchUyjPPRFzLxTnAnky6nbIHFPzuVdY4c79tPjDq0Y0PnNHn
 8QBjXtcVPJIAwIXxyX3lCE7nAKCQVF6T6ua7SLsjvpWx/AbdojEC1tkQoA1Ic+uS785mFywUNJN
 TNfrnBM68K1wjQqFWdiXyjayYduWnZQUV+XiysAzk3L1Th6wIL3QPmSgL3g5TeA5SYeObi7KCAz
 j8ljncC4QuBTR34p1ou3Y1aK1KdYQV9O2apy
X-Google-Smtp-Source: AGHT+IGlM9uefVTjoBffur54+JOVy+izc02qUkFFH/96xvPb62u63PqvYWky0m1qmtirKCnZsJWGVg==
X-Received: by 2002:a05:6512:1116:b0:549:74a7:12da with SMTP id
 2adb3069b0e04-54c2280cdf4mr269398e87.51.1743721619013; 
 Thu, 03 Apr 2025 16:06:59 -0700 (PDT)
Received: from localhost ([5.166.23.113]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e5ab614sm280565e87.13.2025.04.03.16.06.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Apr 2025 16:06:58 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v8 8/9] Remove now unneeded gcrypt compilation flag
Date: Fri,  4 Apr 2025 02:05:10 +0300
Message-ID: <20250403230630.3572282-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250403230630.3572282-1-phcoder@gmail.com>
References: <20250403230630.3572282-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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

SEFWRV9TVFJUT1VMIGlzIG5vdyBkZWZpbmVkIGluIHN0ZGxpYi5oLiBJbmNsdWRlIGl0IGluIGcx
MGxpYi5oIHJhdGhlciB0aGFuCmRlZmluaW5nIG9uIGNvbW1hbmQgbGluZQoKU2lnbmVkLW9mZi1i
eTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogY29uZi9NYWtl
ZmlsZS5jb21tb24gfCAyICstCiB1dGlsL2ltcG9ydF9nY3J5LnB5ICB8IDEgKwogMiBmaWxlcyBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9jb25m
L01ha2VmaWxlLmNvbW1vbiBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCmluZGV4IDVjYWRhNDU2OC4u
MGRmNGQ2ZTdhIDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmNvbW1vbgorKysgYi9jb25mL01h
a2VmaWxlLmNvbW1vbgpAQCAtODIsNyArODIsNyBAQCBDRkxBR1NfUE9TSVggPSAtZm5vLWJ1aWx0
aW4KIENQUEZMQUdTX1BPU0lYID0gLUkkKHRvcF9zcmNkaXIpL2dydWItY29yZS9saWIvcG9zaXhf
d3JhcAogCiBDRkxBR1NfR0NSWSA9IC1Xbm8tZXJyb3I9c2lnbi1jb21wYXJlIC1Xbm8tbWlzc2lu
Zy1maWVsZC1pbml0aWFsaXplcnMgLVduby1yZWR1bmRhbnQtZGVjbHMgLVduby11bmRlZiAkKENG
TEFHU19QT1NJWCkKLUNQUEZMQUdTX0dDUlkgPSAtSSQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHRfd3JhcCAkKENQUEZMQUdTX1BPU0lYKSAtRF9HQ1JZUFRfSU5fTElCR0NSWVBU
PTEgLURfR0NSWVBUX0NPTkZJR19IX0lOQ0xVREVEPTEgLURIQVZFX1NUUlRPVUw9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAorQ1BQRkxBR1NfR0NSWSA9IC1JJCh0b3Bfc3Jj
ZGlyKS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdF93cmFwICQoQ1BQRkxBR1NfUE9TSVgpIC1EX0dD
UllQVF9JTl9MSUJHQ1JZUFQ9MSAtRF9HQ1JZUFRfQ09ORklHX0hfSU5DTFVERUQ9MSAtSSQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL2djcnlwdAogCiBDUFBGTEFHU19FRklFTVUgPSAtSSQodG9w
X3NyY2RpcikvZ3J1Yi1jb3JlL2VmaWVtdS9ydW50aW1lCiAKZGlmZiAtLWdpdCBhL3V0aWwvaW1w
b3J0X2djcnkucHkgYi91dGlsL2ltcG9ydF9nY3J5LnB5CmluZGV4IDQ4OTM1NmQzNy4uMWJlMThj
ZjkxIDEwMDY0NAotLS0gYS91dGlsL2ltcG9ydF9nY3J5LnB5CisrKyBiL3V0aWwvaW1wb3J0X2dj
cnkucHkKQEAgLTYxNyw2ICs2MTcsNyBAQCBmb3Igc3JjIGluIHNvcnRlZCAob3MubGlzdGRpciAo
b3MucGF0aC5qb2luIChpbmRpciwgInNyYyIpKSk6CiAgICAgaWYgc3JjID09ICJnMTBsaWIuaCI6
CiAgICAgICAgIGZ3LndyaXRlKCIjaW5jbHVkZSA8Y2lwaGVyX3dyYXAuaD5cbiIpCiAgICAgICAg
IGZ3LndyaXRlKCIjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD5cbiIpCisgICAgICAgIGZ3LndyaXRl
KCIjaW5jbHVkZSA8c3RkbGliLmg+XG4iKQogICAgICAgICBmdy53cml0ZSAoZi5yZWFkICgpLnJl
cGxhY2UgKCIocHJpbnRmLGYsYSkiLCAiKF9fcHJpbnRmX18sZixhKSIpLnJlcGxhY2UgKCIjaW5j
bHVkZSBcIi4uL2NvbXBhdC9saWJjb21wYXQuaFwiIiwgIiIpLnJlcGxhY2UoIiNkZWZpbmUgTl8o
YSkgKGEpIiwgIiIpKQogICAgICAgICBmLmNsb3NlICgpCiAgICAgICAgIGZ3LmNsb3NlICgpCi0t
IAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
