Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61E1DC54E66
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 15:07:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkQBq-0000R7-W5; Wed, 13 Mar 2024 11:06:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBn-0000PQ-RX
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:44 -0400
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rkQBl-0005FF-Qr
 for grub-devel@gnu.org; Wed, 13 Mar 2024 11:06:43 -0400
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-7882e8f99eeso355106385a.0
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 08:06:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1710342400; x=1710947200; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KAyEylEkZ+K2w5SdFVwnvdxOdsHKUOMCQVTI6rsesLI=;
 b=gvWzKKR+646cSuLxjB8sSnwMfMX06V7QzAr6EqDvJYBVBJTQD5pB0D49w0ApkhdmyJ
 zDrB+fldZJyAImuQIR+WmzJFUnOanDrmAsz6WA7/qb7pnlpcfIpB6uEKhWkNyuRlLYYr
 RZN03rGdnHNSJkYmojiK2iPWsP7fDdF3eBOdw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710342400; x=1710947200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KAyEylEkZ+K2w5SdFVwnvdxOdsHKUOMCQVTI6rsesLI=;
 b=v0rEkE6zEdbC+K+VfilQ4ZZVbBOkpMK+pCSVIUrAJDGrqyKGfIZRNlqAE3CCcYMYxf
 uVVWEkHUx8moGZFlss1dCK5+9LG/SRwpldnNZClWxPccc9iJV/X8t/Jt4n3z5H47InAr
 ZF+EpyOJzhLkUCEjsLxtJZFJ8PU2EWjLCo7Tz9tyYAEr8ieCRF93XNOu1DjE+fRb8z9k
 /yeO5b3BpyX9mxDxcGPr9ZaQjBbQ+V4phPaQDojIJ0zOr7uAonyQY/O7oeNe4VyYmVrs
 ASDWh5JTov2TZ8uP50kOaiyl5nnrhrwNpSk3sCpYokgNvB5KrLWTtPcDcDpPaJtFCzKq
 c0lQ==
X-Gm-Message-State: AOJu0Yz9V88/u7mqfahHTsFhsF78LJZ9cffhmxC2lxL7vpDuG2z3Y/8I
 Mbu3U9GZCP5YjkzPaJ8rcp6flfFvOujh76QJKTGluHTVnQjL26uFv+PttYQW2kMbLSDpbPSXCuF
 NmAUv
X-Google-Smtp-Source: AGHT+IHAOg2qe/MwH4SNZCYldAKrSK+zeLn7ifIh3S+CftY7/WCiBtrBu5n7dA3H67+lyXstuf2NLA==
X-Received: by 2002:a0c:d687:0:b0:691:1cde:e19f with SMTP id
 k7-20020a0cd687000000b006911cdee19fmr89340qvi.17.1710342399919; 
 Wed, 13 Mar 2024 08:06:39 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 p10-20020a0ccb8a000000b0068fba49ae81sm4786811qvk.57.2024.03.13.08.06.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Mar 2024 08:06:38 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH 1/7] multiboot2: Add load type header and support for the PE
 binary type
Date: Wed, 13 Mar 2024 15:07:42 +0000
Message-ID: <20240313150748.791236-2-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240313150748.791236-1-ross.lagerwall@citrix.com>
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qk1-x735.google.com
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

Q3VycmVudGx5LCBtdWx0aWJvb3QyLWNvbXBhdGlibGUgYm9vdGxvYWRlcnMgY2FuIGxvYWQgRUxG
IGJpbmFyaWVzIGFuZAphLm91dCBiaW5hcmllcy4gVGhlIHByZXNlbmNlIG9mIHRoZSBhZGRyZXNz
IGhlYWRlciB0YWcgZGV0ZXJtaW5lcwpob3cgdGhlIGJvb3Rsb2FkZXIgdHJpZXMgdG8gaW50ZXJw
cmV0IHRoZSBiaW5hcnkgKGEub3V0IGlmIHRoZSBhZGRyZXNzCnRhZyBpcyBwcmVzZW50IGVsc2Ug
RUxGKS4KCkFkZCBhIG5ldyBsb2FkIHR5cGUgaGVhZGVyIHRhZyB0aGF0IGV4cGxpY2l0bHkgc3Rh
dGVzIHRoZSB0eXBlIG9mIHRoZQpiaW5hcnkuIEJvb3Rsb2FkZXJzIHNob3VsZCB1c2UgdGhlIGJp
bmFyeSB0eXBlIHNwZWNpZmllZCBpbiB0aGUgbG9hZAp0eXBlIHRhZy4gSWYgdGhlIGxvYWQgdHlw
ZSB0YWcgaXMgbm90IHByZXNlbnQsIHRoZSBib290bG9hZGVyIHNob3VsZApmYWxsIGJhY2sgdG8g
dGhlIHByZXZpb3VzIGhldXJpc3RpY3MuCgpJbiBhZGRpdGlvbiB0byB0aGUgZXhpc3RpbmcgYWRk
cmVzcyBhbmQgRUxGIGxvYWQgdHlwZXMsIHNwZWNpZnkgYSBuZXcKb3B0aW9uYWwgUEUgYmluYXJ5
IGxvYWQgdHlwZS4gVGhpcyBuZXcgdHlwZSBpcyBhIHVzZWZ1bCBhZGRpdGlvbiBzaW5jZQpQRSBi
aW5hcmllcyBjYW4gYmUgc2lnbmVkIGFuZCB2ZXJpZmllZCAoaS5lLiB1c2VkIHdpdGggU2VjdXJl
IEJvb3QpLgoKU2lnbmVkLW9mZi1ieTogUm9zcyBMYWdlcndhbGwgPHJvc3MubGFnZXJ3YWxsQGNp
dHJpeC5jb20+Ci0tLQogZG9jL211bHRpYm9vdC50ZXhpIHwgMzkgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tCiBkb2MvbXVsdGlib290Mi5oICAgfCAxMyArKysrKysrKysr
KysrCiAyIGZpbGVzIGNoYW5nZWQsIDQ3IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvZG9jL211bHRpYm9vdC50ZXhpIGIvZG9jL211bHRpYm9vdC50ZXhpCmluZGV4
IGRmOGEwZDA1NmU3Ni4uZDEyNzE5Yzc0NGViIDEwMDY0NAotLS0gYS9kb2MvbXVsdGlib290LnRl
eGkKKysrIGIvZG9jL211bHRpYm9vdC50ZXhpCkBAIC01MTEsMTEgKzUxMSwxMiBAQCBhc3N1bWVz
IHRoYXQgbm8gYnNzIHNlZ21lbnQgaXMgcHJlc2VudC4KIAogTm90ZTogVGhpcyBpbmZvcm1hdGlv
biBkb2VzIG5vdCBuZWVkIHRvIGJlIHByb3ZpZGVkIGlmIHRoZSBrZXJuZWwgaW1hZ2UKIGlzIGlu
IEBzY3tlbGZ9IGZvcm1hdCwgYnV0IGl0IG11c3QgYmUgcHJvdmlkZWQgaWYgdGhlIGltYWdlIGlz
IGluIGEub3V0Ci1mb3JtYXQgb3IgaW4gc29tZSBvdGhlciBmb3JtYXQuIFdoZW4gdGhlIGFkZHJl
c3MgdGFnIGlzIHByZXNlbnQgaXQgbXVzdAotYmUgdXNlZCBpbiBvcmRlciB0byBsb2FkIHRoZSBp
bWFnZSwgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIGFuIEBzY3tlbGZ9Ci1oZWFkZXIgaXMgYWxzbyBw
cmVzZW50LiBDb21wbGlhbnQgYm9vdCBsb2FkZXJzIG11c3QgYmUgYWJsZSB0byBsb2FkCi1pbWFn
ZXMgdGhhdCBhcmUgZWl0aGVyIGluIEBzY3tlbGZ9IGZvcm1hdCBvciBjb250YWluIHRoZSBhZGRy
ZXNzIHRhZwotZW1iZWRkZWQgaW4gdGhlIE11bHRpYm9vdDIgaGVhZGVyLgorZm9ybWF0IG9yIGlu
IHNvbWUgb3RoZXIgZm9ybWF0LiBJZiB0aGUgbG9hZCB0eXBlIHRhZyBpcyBub3Qgc3BlY2lmaWVk
CithbmQgdGhlIGFkZHJlc3MgdGFnIGlzIHByZXNlbnQgaXQgbXVzdCBiZSB1c2VkIGluIG9yZGVy
IHRvIGxvYWQgdGhlCitpbWFnZSwgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIGFuIEBzY3tlbGZ9IGhl
YWRlciBpcyBhbHNvIHByZXNlbnQuCitDb21wbGlhbnQgYm9vdCBsb2FkZXJzIG11c3QgYmUgYWJs
ZSB0byBsb2FkIGltYWdlcyB0aGF0IGFyZSBlaXRoZXIgaW4KK0BzY3tlbGZ9IGZvcm1hdCBvciBj
b250YWluIHRoZSBhZGRyZXNzIHRhZyBlbWJlZGRlZCBpbiB0aGUgTXVsdGlib290MgoraGVhZGVy
LgogCiBAc3Vic2VjdGlvbiBUaGUgZW50cnkgYWRkcmVzcyB0YWcgb2YgTXVsdGlib290MiBoZWFk
ZXIKIApAQCAtNzMyLDYgKzczMywzNCBAQCBhbmQgQHNhbXB7Mn0gbWVhbnMgbG9hZCBpbWFnZSBh
dCBoaWdoZXN0IHBvc3NpYmxlIGFkZHJlc3MgYnV0IG5vdAogaGlnaGVyIHRoYW4gbWF4X2FkZHIu
CiBAZW5kIHRhYmxlCiAKK0Bub2RlIExvYWQgdHlwZSB0YWcKK0BzdWJzZWN0aW9uIExvYWQgdHlw
ZSB0YWcKKworQGV4YW1wbGUKK0Bncm91cAorICAgICAgICArLS0tLS0tLS0tLS0tLS0tLS0tLSsK
K3UxNiAgICAgfCB0eXBlID0gMTEgICAgICAgICB8Cit1MTYgICAgIHwgZmxhZ3MgICAgICAgICAg
ICAgfAordTMyICAgICB8IHNpemUgPSAxMiAgICAgICAgIHwKK3UzMiAgICAgfCBsb2FkX3R5cGUg
ICAgICAgICB8CisgICAgICAgICstLS0tLS0tLS0tLS0tLS0tLS0tKworQGVuZCBncm91cAorQGVu
ZCBleGFtcGxlCisKK1RoaXMgdGFnIGluZGljYXRlcyB0aGUgdHlwZSBvZiB0aGUgcGF5bG9hZCBh
bmQgaG93IHRoZSBib290IGxvYWRlcgorc2hvdWxkIGxvYWQgaXQuCisKK1RoZSBtZWFuaW5nIG9m
IGVhY2ggZmllbGQgaXMgYXMgZm9sbG93czoKKworQHRhYmxlIEBjb2RlCitAaXRlbSBsb2FkX3R5
cGUKK1JlY29nbml6ZWQgbG9hZCB0eXBlcyBhcmUgQHNhbXB7MH0gZm9yIGFkZHJlc3MgKGkuZS4g
bG9hZCBhLm91dCB1c2luZwordGhlIGFkZHJlc3MgdGFnKSwgQHNhbXB7MX0gZm9yIEVMRiwgYW5k
IEBzYW1wezJ9IGZvciBQRS4gQ29tcGxpYW50Citib290bG9hZGVycyBzaG91bGQgaW1wbGVtZW50
IHN1cHBvcnQgZm9yIGEub3V0IGFuZCBFTEYgYXMgYSBtaW5pbXVtLiAgSWYKK3RoaXMgdGFnIGlz
IG5vdCBzcGVjaWZpZWQsIHRoZSBib290IGxvYWRlciBzaG91bGQgYXR0ZW1wdCB0byBsb2FkIHRo
ZQorcGF5bG9hZCB1c2luZyB0aGUgaW5mb3JtYXRpb24gc3BlY2lmaWVkIGluIHRoZSBhZGRyZXNz
IHRhZyBpZiBwcmVzZW50LAorZWxzZSBpdCBzaG91bGQgbG9hZCB0aGUgcGF5bG9hZCBhcyBhbiBF
TEYgYmluYXJ5LiAgQGVuZCB0YWJsZQorCiBAbm9kZSBNYWNoaW5lIHN0YXRlCiBAc2VjdGlvbiBN
SVBTIG1hY2hpbmUgc3RhdGUKIApkaWZmIC0tZ2l0IGEvZG9jL211bHRpYm9vdDIuaCBiL2RvYy9t
dWx0aWJvb3QyLmgKaW5kZXggYjE4MTYwNzA3NWIyLi5kNGNhZTA1NzA2ZTQgMTAwNjQ0Ci0tLSBh
L2RvYy9tdWx0aWJvb3QyLmgKKysrIGIvZG9jL211bHRpYm9vdDIuaApAQCAtNzUsNiArNzUsNyBA
QAogI2RlZmluZSBNVUxUSUJPT1RfSEVBREVSX1RBR19FTlRSWV9BRERSRVNTX0VGSTMyICA4CiAj
ZGVmaW5lIE1VTFRJQk9PVF9IRUFERVJfVEFHX0VOVFJZX0FERFJFU1NfRUZJNjQgIDkKICNkZWZp
bmUgTVVMVElCT09UX0hFQURFUl9UQUdfUkVMT0NBVEFCTEUgIDEwCisjZGVmaW5lIE1VTFRJQk9P
VF9IRUFERVJfVEFHX0xPQURfVFlQRSAgMTEKIAogI2RlZmluZSBNVUxUSUJPT1RfQVJDSElURUNU
VVJFX0kzODYgIDAKICNkZWZpbmUgTVVMVElCT09UX0FSQ0hJVEVDVFVSRV9NSVBTMzIgIDQKQEAg
LTE3OSw2ICsxODAsMTggQEAgc3RydWN0IG11bHRpYm9vdF9oZWFkZXJfdGFnX3JlbG9jYXRhYmxl
CiAgIG11bHRpYm9vdF91aW50MzJfdCBwcmVmZXJlbmNlOwogfTsKIAorc3RydWN0IG11bHRpYm9v
dF9oZWFkZXJfdGFnX2xvYWRfdHlwZQoreworICBtdWx0aWJvb3RfdWludDE2X3QgdHlwZTsKKyAg
bXVsdGlib290X3VpbnQxNl90IGZsYWdzOworICBtdWx0aWJvb3RfdWludDMyX3Qgc2l6ZTsKKyNk
ZWZpbmUgTVVMVElCT09UX0xPQURfVFlQRV9BRERSRVNTICAgICAwCisjZGVmaW5lIE1VTFRJQk9P
VF9MT0FEX1RZUEVfRUxGICAgICAgICAgMQorI2RlZmluZSBNVUxUSUJPT1RfTE9BRF9UWVBFX1BF
ICAgICAgICAgIDIKKyNkZWZpbmUgTVVMVElCT09UX0xPQURfVFlQRV9UT1RBTCAgICAgICAzCisg
IG11bHRpYm9vdF91aW50MzJfdCBsb2FkX3R5cGU7Cit9OworCiBzdHJ1Y3QgbXVsdGlib290X2Nv
bG9yCiB7CiAgIG11bHRpYm9vdF91aW50OF90IHJlZDsKLS0gCjIuNDMuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
