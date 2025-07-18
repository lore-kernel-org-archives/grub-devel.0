Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC26EC83F1A
	for <grub-devel@archiver.kernel.org>; Fri, 18 Jul 2025 08:39:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ucgcH-0006c4-EJ; Fri, 18 Jul 2025 04:38:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcD-0006Xv-9I
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:50 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ucgcA-0000o1-Tc
 for grub-devel@gnu.org; Fri, 18 Jul 2025 04:38:48 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3b49ffbb31bso1096159f8f.3
 for <grub-devel@gnu.org>; Fri, 18 Jul 2025 01:38:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752827924; x=1753432724; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=IWTHZDRUxWR+Rvkxvvy5odKUP5O4F2HjryzhJC6X2WY=;
 b=ZT+HA8JRY+wSM7wql5cE0tncORbncGJX4L+A4ttcB1BTSllCzCH1ioo9mKYllGBSo1
 J5QDMnfgOzNIoRrdOmnbXkcxwN7iIYRkMCV6Yo3AgIAm4ZZMXVzPCYFP1GveZFPHpZ0w
 BXUXVBisbiHach2UYmy2KPgueaZY/fTCboXCD+J0HZE3snoozIkt1E7uLFklOH0ls6TS
 CPYGivY9B7szFow9A6WMsV6dhHB030NFaR68ga4fhyKdZqkgMNlro7xrb3Nr2hsRgQvC
 xssdvYQC1jb1GvdH4Ag8x2jQEbLWf7EACiNJt1toYk7oIKkwpVezbgBXiWTZ6FOkk+ns
 ahpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752827924; x=1753432724;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=IWTHZDRUxWR+Rvkxvvy5odKUP5O4F2HjryzhJC6X2WY=;
 b=a4vwW8Xa5LY3KhCmlRbTBPr+GXEIvBtbOoFtrwPuE27lkr5VaPfMyNeCcbG41Y8Lok
 0lKPoJEHKCi2QNMJb2pqVrrVWT9T+di7Fsg4mkReG0AFwB3PSwDbvCtAnOY3nOnPj1Yi
 sAMEJxa5j6744nwx5LWCy8wcI+DP2dNSkYY1V/HG2n9dJAcxCr4ivGp1SRYdXa/YR8X7
 AWzEW4Mw9/+ypxvA3CRsm7zdrOK+xYAeH9l8n6SqkxCvAHS5eM2C0Li6N3oQ+ExIrx9h
 Cq9kWHcYVLMLXk1Wvvlo48WuB2iM5dtH5WLAMNurduAzLkUn9HvpguRwW9R1hnwJTO47
 8KYg==
X-Gm-Message-State: AOJu0YzZh4Fl7ACtY/BfFGky5xmCT00Z80NnmyxGO3KxmKJ0YuyZG/j6
 V7NY4r6tF0+tWR8vdsHuHRixtnarJps8w12lu0kgjs4CQiSZ/7pmYSTAzPifY5Uqj/byLFOud17
 lV1BQ
X-Gm-Gg: ASbGnctUZ6XwYvqWg4LHmvb9eY7/LsAScMS8MHTBJ2fAkSBDL79U8TS/OufloXoY5ye
 V91yQNxVMcL9PtxTVruZo1SXaUdwg6C5pZdTI4myR4D637mNsmUlxUTB6QuZcUsIMiAHUtQK9VJ
 dsGVdpWWkhXgVXRkDivgU1H95BVQrSgQtUtRtFgpdojtXvnGR4LevIsaURS0nESfpIyeslT8CL3
 CCz0Vpn5/rO+yrElEVU+BUqw8+1znYQskCFySQtH0xcX1FgGNv4bOrZy3rVL2vxWlTWOJoIokfz
 dSDZii8lO0L8AJ/vWt2z/hZ/9XDTT9rShRAYh/Tbjk/dyK3K2n//3mc1tA660ycM6I40k3EB9K5
 kp3uZ9ERBGW2dj6zz8QjezLUBdFNpFCs/AXeRRBQ+QcZnG7kw6IYxuc/6O+A/
X-Google-Smtp-Source: AGHT+IHek7JPR4W727TpgjiggylMw5jpDzb1XIv50Di398ePE3T0sWoa1rdyZYPQhimd99h5v+V6+w==
X-Received: by 2002:a05:6000:2313:b0:3a4:e844:745d with SMTP id
 ffacd0b85a97d-3b613eab435mr4673010f8f.56.1752827923821; 
 Fri, 18 Jul 2025 01:38:43 -0700 (PDT)
Received: from localhost (111-240-134-99.dynamic-ip.hinet.net.
 [111.240.134.99]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-23e3b6b4a04sm8707875ad.91.2025.07.18.01.38.42
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Jul 2025 01:38:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [RFC PATCH 0/6] Enable libgcrypt HW Acceleration
Date: Fri, 18 Jul 2025 16:38:35 +0800
Message-ID: <20250718083841.9275-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
Cc: Gary Lin <glin@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R2l0IHJlcG86Cmh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvdHJlZS9saWJnY3J5cHQtMS4x
MS4wLWFyZ29uMi1ody1hY2NlbC11cHN0cmVhbQoKVGhpcyBwYXRjaHNldCBpcyBiYXNlZCBvbiBW
bGFkaW1pcidzIGxpYmdjcnlwdCAxLjExLjAgcGF0Y2hlcy4KCldpdGggdGhlIG5ld2VyIGxpYmdj
cnlwdCBjb2RlLCBpdCdzIHBvc3NpYmxlIHRvIGRyb3AgdGhlIGhhcmR3YXJlCmFjY2VsZXJhdGlv
biBjb2RlIGludG8gbGliZ2NyeXB0LWdydWIuIEkgbWFuYWdlZCB0byBidWlsZCB0aGUgc2hhMjU2
IGFuZApibGFrZTIgbW9kdWxlcyB3aXRoIHRoZSBhdmFpbGFibGUgb3B0aW1pemF0aW9uIGNvZGUg
Zm9yIGdydWItZW11LCBhbmQKdGhlIHJlc3VsdCBsb29rcyBwcm9taXNpbmcuIEZvciBhIDIwTUIg
TFVLUzIgYmxvY2sgd2l0aCBwYmtkZjIgKHNoYTI1NiksCnRoZSBvcmlnaW5hbCBkZWNyeXB0aW9u
IHRpbWUgaXMgMTB+MTEgc2Vjb25kcy4gV2l0aCBpbnRlbCBzaGFleHQsIGl0CmJlY29tZXMgM340
IHNlY29uZHMuCgpJIGFsc28gaGF2ZSBhIHRlbnRhdGl2ZSBpbXBsZW1lbnRhdGlvbiBmb3IgQXJn
b24yLiBXaXRoIEFWWDIgc3VwcG9ydCwKdGhlIGRlY3J5cHRpb24gdGltZSBpcyBkb3duIGZyb20g
MjYgc2Vjb25kcyB0byAyMCBzZWNvbmRzLgoKT2YgY291cnNlLCB0aGlzIHBhdGNoc2V0IGlzIG5v
dCBmb3IgYW55IHByb2R1Y3Rpb24gdXNlIHlldCwgYnV0IEknZCBsaWtlCnRvIGRlbW9zdHJhdGUg
dGhlIGJlbmVmaXQgdG8gdXBncmFkZSBsaWJnY3J5dCEKCkdhcnkgTGluICg2KToKICB0d2VhayBh
dXRvY29uZi9hdXRvbWFrZSBmaWxlcyB0byBkZXRlY3QgeDg2XzY0IGZlYXR1cmVzCiAgQ29weSB0
aGUgeDg2XzY0IG9wdGltaXphdGlvbiBmaWxlcwogIGxpYmdjcnlwdC1ncnViOiBpbXBsZW1lbnQg
X2djcnlfZ2V0X2h3X2ZlYXR1cmVzKCkKICBCdWlsZCBibGFrZTIgYW5kIHNoYTI1NiB3aXRoIHg4
Nl82NCBvcHRpbWl6YXRpb24gYXNzZW1ibHkgY29kZQogIGxpYmdjcnlwdC1ncnViOiBmaXggYSB0
eXBvIGluIGJsYWtlMi5jCiAgbGliZ2NyeXB0LWdydWI6IGZpeCBtaXNzaW5nLXByb3RvdHlwZXMg
ZXJyb3IgaW4gc2hhMjU2LWludGVsLXNoYWV4dC5jCgogYXV0b2dlbi5zaCAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHwgICA3ICsKIGNvbmYvTWFrZWZpbGUuY29tbW9uICAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAgMiArCiBjb25maWd1cmUuYWMgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgfCAyNTQgKysrKysrKysrKysrKysrKysrCiAuLi4vbGliZ2NyeXB0
LXBhdGNoZXMvMDhfYWRkX2h3ZmVhdHVyZXMucGF0Y2ggfCAgNTEgKysrKwogLi4uLzA5X2J1aWxk
X3g4Nl82NF9vcHRfY29kZS5wYXRjaCAgICAgICAgICAgIHwgIDgwICsrKysrKwogLi4uLzEwX2Zp
eF9ibGFrZTJfdHlwby5wYXRjaCAgICAgICAgICAgICAgICAgIHwgIDI4ICsrCiAuLi4vMTFfZml4
X2J1aWxkX3NoYWV4dC5wYXRjaCAgICAgICAgICAgICAgICAgfCAgMzAgKysrCiBpbmNsdWRlL2dy
dWIvY3J5cHRvLmggICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDQgKwogOCBmaWxlcyBjaGFu
Z2VkLCA0NTYgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIv
bGliZ2NyeXB0LXBhdGNoZXMvMDhfYWRkX2h3ZmVhdHVyZXMucGF0Y2gKIGNyZWF0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5X2J1aWxkX3g4Nl82NF9vcHRf
Y29kZS5wYXRjaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBh
dGNoZXMvMTBfZml4X2JsYWtlMl90eXBvLnBhdGNoCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMV9maXhfYnVpbGRfc2hhZXh0LnBhdGNoCgotLSAK
Mi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
