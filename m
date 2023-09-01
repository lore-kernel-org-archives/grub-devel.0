Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D08ECA0FE1
	for <grub-devel@archiver.kernel.org>; Fri,  1 Sep 2023 04:52:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbw86-0000Ts-36; Fri, 01 Sep 2023 00:51:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qbw84-0000Te-Pk
 for grub-devel@gnu.org; Fri, 01 Sep 2023 00:51:33 -0400
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qbw82-00065d-D0
 for grub-devel@gnu.org; Fri, 01 Sep 2023 00:51:32 -0400
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-76f066e4fffso98370085a.2
 for <grub-devel@gnu.org>; Thu, 31 Aug 2023 21:51:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1693543888;
 x=1694148688; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=pA41wjKUytx+psBvnhhsmbd68vq48dLGy1aEU5Tg+pU=;
 b=nrf6GUhSAJgmhsj2VViyOIpSkMwAJ41rOVfJi5jtQC7TnNKcx3pfR0ox9TpGsLy+bi
 UyBu2XC6h13uahL7QX0CAhHt6IcaPdfKhxVnGvJUclcjHSJpeMUBd+UBEaFER5/ieQPd
 ZT0kP6l3H+tOfZ/d33sHF12n3cDKLBlzAeDNFc0Ew/nvALGzMkja9zVIFrTqO6z0aVr0
 eWWTIOXyPGqzPchFrrpr8lIpWNmr/pXHhGKprUsrkPPTMkiAjClNJiS74uPOrwipyIzZ
 8Wlphrv0O4OfgALzasRReT0n88o9KCT4EB9X1iDe7ZNDtS82LoJ9x0bUFfrhBICUZELK
 Tjqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693543888; x=1694148688;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=pA41wjKUytx+psBvnhhsmbd68vq48dLGy1aEU5Tg+pU=;
 b=lWogBL4Xg8I6B6Zj87RQAYJ0720KPft1rHog/p73nVtsjxYk8F/vo2UX3Dh+bi1GfH
 sf8F5B2hQN9xWpzgZf7DziB6/w2tG2gd3F8QnsX8jeHQb/22c//P+IiPkouoQW02JUwf
 5BfnhG7+GWVW+egfz7vNf1DbCRNWFzkcMbPUcLCc25iMXcLnY+GZYtXSPJWP9V9nrl1o
 GI/aAEqAlI0JpXfr8SqTkAisJBBk7s3KuwedRj9bR8JyFNUSvEE4pxypxGUPEKgkIMgR
 9au11clgoObR8DMdkUobDDpYQsISbKBVQCwiEC3ucVA1KjGz+W2VKtfg4v5OGg+0vKBS
 QFYQ==
X-Gm-Message-State: AOJu0YxIiYxWy/0gSs3c08bzl4/adPU2MuHgBTvJ8niBMslcbILMLZAj
 ClCTujO1h3q5jEbNvDfxeDObZ2fcCh9jLJwgOC4=
X-Google-Smtp-Source: AGHT+IHIZF1oHgfVK69DSuz/f4w+MMswJzNJSHO5O9x9YsXhvt0GRWlkmL8fU8obMK8Bp+fkk3vMcQ==
X-Received: by 2002:a05:620a:bd4:b0:76e:f475:f3b2 with SMTP id
 s20-20020a05620a0bd400b0076ef475f3b2mr1485296qki.22.1693543888577; 
 Thu, 31 Aug 2023 21:51:28 -0700 (PDT)
Received: from localhost.localdomain ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 v23-20020ae9e317000000b00767c961eb47sm1136437qkf.43.2023.08.31.21.51.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Aug 2023 21:51:27 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell: Enable RNG device to better test stack
 smashing
Date: Thu, 31 Aug 2023 23:50:56 -0500
Message-Id: <20230901045056.3461179-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

SW4gY2VydGFpbiBmaXJtd2FyZXMsIGVnLiBPVk1GLCB0aGUgUk5HIHByb3RvY29sIGlzIG5vdCBl
bmFibGVkIHVubGVzcwp0aGVyZSBpcyBhbiBSTkcgZGV2aWNlLiBXaGVuIG5vdCBlbmFibGVkLCBH
UlVCIGZhaWxzIHRvIGluaXRpYWxpemUgdGhlCnN0YWNrIGd1YXJkIHdpdGggcmFuZG9tIGJ5dGVz
LiBGb3IgdGVzdGluZywgdGhpcyBpcyBub3QgYSBiaWcgaXNzdWUsIGJ1dAp0aGVyZSBoYXZlIGJl
ZW4gYnVncyBmb3VuZCBpbiB0aGUgaW5pdGlhbGl6YXRpb24uIFNvIHR1cm4gdGhpcyBvbiBmb3Ig
RUZJCnBsYXRmb3JtcyB0byBjYXRjaCBhbnkgcmVncmVzc2lvbnMuCgpTaWduZWQtb2ZmLWJ5OiBH
bGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KVGhpcyBwYXRj
aCB3aWxsIHBvdGVudGlhbGx5IGNhdXNlIGEgbG90IG9mIGZhaWx1cmVzIG9uIEVGSSBwbGF0Zm9y
bXMKYmVjYXVzZSBvZiBhIGJ1ZyBpbiBzdGFjayBzbWFzaGluZyBpbml0aWFsaXphdGlvbiwgd2hp
Y2ggdGhlIGxpc3QgaGFzCmJlZW4gbm90aWZpZWQgb2YuIFRoaXMgcGF0Y2ggaXMgaW4gcGFydCBt
ZWFudCB0byBleGVyY2lzZSB0aGF0IGJ1ZyBhbmQKYWxsb3dzIHN1Y2Nlc3NmdWwgdGVzdCBydW5z
IHdoZW4gdGhhdCBidWcgaXMgZml4ZWQuCgpHbGVubgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1zaGVs
bC5pbiB8IDcgKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQoKZGlmZiAt
LWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5p
bgppbmRleCA3MTVlMWMyZTY3YjMuLjQ5NmUxYmFiMzNjOCAxMDA2NDQKLS0tIGEvdGVzdHMvdXRp
bC9ncnViLXNoZWxsLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbgpAQCAtMjI1LDYg
KzIyNSwxMyBAQCBjYXNlICIke2dydWJfbW9kaW5mb190YXJnZXRfY3B1fS0ke2dydWJfbW9kaW5m
b19wbGF0Zm9ybX0iIGluCiAJY29uc29sZT1jb25zb2xlOzsKIGVzYWMKIAorY2FzZSAiJHtncnVi
X21vZGluZm9fdGFyZ2V0X2NwdX0tJHtncnViX21vZGluZm9fcGxhdGZvcm19IiBpbgorICAgICMg
T25seSBhZGQgdGhlIFJORyBkZXZpY2UgZm9yIEVGSSBwbGF0Zm9ybXMgYmVjYXVzZSB3ZSBjdXJy
ZW50bHkgb25seQorICAgICMgc3VwcG9ydCBTdGFjayBTbWFzaGluZyBwcm90ZWN0aW9uIG9uIEVG
SS4KKyAgICAqLWVmaSkKKwlxZW11b3B0cz0iJHFlbXVvcHRzIC1kZXZpY2UgdmlydGlvLXJuZy1w
Y2kiIDs7Citlc2FjCisKIHRpbWVvdXQ9JHtHUlVCX1NIRUxMX0RFRkFVTFRfVElNRU9VVDotNjB9
CiBta2ltYWdlX2V4dHJhX2FyZz0KIGRlYnVnPSR7R1JVQl9TSEVMTF9ERUZBVUxUX0RFQlVHOi0k
R1JVQl9URVNUX0RFRkFVTFRfREVCVUd9Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
