Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CDB6D5E140
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:48:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP99-0000ey-CT; Mon, 11 Nov 2024 02:47:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP8J-0006S2-JQ
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:46:47 -0500
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP8H-0006gc-UK
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:46:47 -0500
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-539e63c8678so4809733e87.0
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311204; x=1731916004; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u8SGP3HFDORu2i4WZrha2eBvI8X6nGN1JjbyxoiXB4A=;
 b=WjcCAg5jfb2vmhc2Yoj2w/tUVCuRRaWFSjFD7fAt6mlkvhCwlwEVzjPbFI/T0fE0TL
 y6/jVxO9TIr5n8aeyJlaeeoQ0ptQJqe0XAp8LTmSNsz9iUVHwlNASCpjECEy1yS5A0XA
 3wGbT4rtE74iQ/sa4DmEakJbqLzKlCAM5fI2H27gasF+UBhhlfevO5+iYxk9l5d32cvO
 cVty7VfLrBpZnHvVoaUTHj6t1SqZWe2bSVY/DuEuHi6XkbpVGHQW4w08wGg86x3SXyRK
 ANvxku/3/jPkJZDmztGY/wAcNhFgj9J4omsK0moIWDwxifFtQj3OUiP+Wnq4WkgarfZD
 wG/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311204; x=1731916004;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=u8SGP3HFDORu2i4WZrha2eBvI8X6nGN1JjbyxoiXB4A=;
 b=esEq1QwlO3/1b8p4KawMEy8yYdgfDpfkIaI8/pLIqI5DDeblqpGTzKBhmrz25dm3IV
 jqYfEkv+ESlEtE9KlliCHgULShkqb271nvjJV5LXEKZr9YdxGwps6MuwGMQUetsaFawe
 FKALGqLv3qlhZM0GMqzYw+1vW7TjjPuDmKPJQOW26tuauAb1gMIS/zBoSNUIiw5GVL36
 YYiyCmrpZPWeFFeUsA8TdXLvBHS3+aR9ARNdcCWQ1FEUZwglz77rVot71zFPzJmZnQFo
 Vd970V5QmVsYdm3H47w1n5CLFc2PeyyJUBp//ikhEwiIBO+eOa0siW2wPYMWnTPWmVG4
 CLMw==
X-Gm-Message-State: AOJu0YyrqTE8u6GU71tjMf/u2D1MpMTdceRCgixubhSRtivbBk8MN38M
 6AYQFqfaHKBVXRI82O5j9Q6fTQgnbisbvTWASM8SfA0Eewh+o17tMzQbISut/raQKWC171zaTi3
 l
X-Google-Smtp-Source: AGHT+IHrfUpBHrRua/b3edDiKvJO4YIpybzCqnZbiN2zwxzyZfoEkc7D7ZynGtKQwYHEYlCsGyHiXw==
X-Received: by 2002:ac2:4e13:0:b0:535:82eb:21d1 with SMTP id
 2adb3069b0e04-53d8630341bmr4213858e87.57.1731311204266; 
 Sun, 10 Nov 2024 23:46:44 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e9a5fd17d8sm7985608a91.41.2024.11.10.23.46.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:46:43 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 29/33] cryptodisk: wipe out the cached keys from protectors
Date: Mon, 11 Nov 2024 15:45:03 +0800
Message-ID: <20241111074508.32285-30-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=glin@suse.com; helo=mail-lf1-x135.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIEdSVUIgdG8gbW91bnQgdGhlIGZha2Ugcm9vdC4gRXZlbiB0aG91
Z2ggdGhlIGtleSBmcm9tIHRoZSBrZXkKcHJvdGVjdG9yIGZhaWxzIHRvIHVubG9jayB0aGUgZmFr
ZSByb290LCBpdCdzIG5vdCB3aXBlZCBvdXQgY2xlYW5seSBzbwp0aGUgYXR0YWNrZXIgY291bGQg
ZHVtcCB0aGUgbWVtb3J5IHRvIHJldHJpZXZlIHRoZSBzZWNyZXQga2V5LiBUbyBkZWZlbmQKc3Vj
aCBhdHRhY2ssIHdpcGUgb3V0IHRoZSBjYWNoZWQga2V5IHdoZW4gd2UgZG9uJ3QgbmVlZCBpdC4K
CkNjOiBGYWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51
eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsrKysrLQogMSBmaWxl
IGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpp
bmRleCA0MjE5ZjFmYjYuLjVmYzQxOTc5ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5
cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTQwNSw3ICsx
NDA1LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBncnViX2Ny
eXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3IgKGkgPSAwOyBjYXJn
cy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9jYWNoZVtp
XS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkKKwlncnVi
X21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5rZXlfY2FjaGVbaV0u
a2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5KTsKKyAg
ICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
