Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D656D111B6
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 07:35:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7rbQ-0000np-VL; Mon, 04 Nov 2024 02:34:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rb5-00007r-QW
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:34:03 -0500
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rb3-0006fC-2R
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:33:58 -0500
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-539e690479cso3893758e87.3
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 23:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730705635; x=1731310435; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=u8SGP3HFDORu2i4WZrha2eBvI8X6nGN1JjbyxoiXB4A=;
 b=O4uRwWhSS9jF6aoO0A1P+fgjGliDP1d6SZq/NeV8lfdsJ6mxUfanj67fvHuSRMc2ul
 3os63bu0PJ6awZZhubuVENAe2I3/6lwenHf9QaOjKsxx45pHKtCdO4h94V/EPsV6Ahvy
 MeV5GWzJRS0x9bjNPBoTPtvH7US6xt2EDp2K+WILqWxJptpGOJekFnkitp8aV1WJ3SUN
 8u2F8b8HlKS+JCgTv6OPW3guxMuvJo6+1Lmf1IN8Whx5T3yLsOOfhiUuQor4xcuUswOw
 97PaSg561Yz1ICGjPLK0uY+TLz6C699nmk3d6Qqw/3f7D3y24ll4jibGDFFAX9/mGc4o
 w2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730705635; x=1731310435;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=u8SGP3HFDORu2i4WZrha2eBvI8X6nGN1JjbyxoiXB4A=;
 b=R2WHvz4IlqW/ZFzUyDjxYT05BKWRYR5EfOgfAAUQNmSs1DZD02g9qx6y+CwrMVKtx8
 kf6PuSAsZ+eBJXq0xht62Wt7HOvH75aCanpteUVcKKJj7LeVBjOtJk7Aldoc0AOwDq4O
 X27wyxBm8VlgwAzjHsLlpUPdK8afKQbKAibwInTIN3ZanhcP7gctQDNFIPxm+BEgfcqa
 qIiM64XOiiqi0wy/N9jLWfR757KxhZ5EILWFhEwmF/1RghMK0Vv8WoeGZ8q7j5uwbXrj
 RpV75vrZZCdqFVLb+k8ujyy4tlNW+V7Pq2XKCc/XrVdvIKtMc66R+xisFHSfz28wbIXh
 4Q1Q==
X-Gm-Message-State: AOJu0YzTazEL9KoW1cdcCO7hoAeSoP7qphpkxDEixo4k/1Bqy1Wz9cZr
 M+Y0XW7DJkaX4A1CqBrOD7i/WXE11EQ50T/b3Ra4wVuRM5NtPEwCCOWNzMsUxqTXsjJIViT2oE1
 v
X-Google-Smtp-Source: AGHT+IHj2YX7V8+idd3018H8PsecXHZhpBdM+PNdLhOlMMwjK6wg/SOr+j238go9tZ3eFU32/03JeA==
X-Received: by 2002:a05:6512:3e24:b0:539:918c:5124 with SMTP id
 2adb3069b0e04-53d65df3203mr4769656e87.31.1730705635302; 
 Sun, 03 Nov 2024 23:33:55 -0800 (PST)
Received: from localhost (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-211056f1883sm55992385ad.25.2024.11.03.23.33.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Nov 2024 23:33:54 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v21 29/33] cryptodisk: wipe out the cached keys from protectors
Date: Mon,  4 Nov 2024 15:32:02 +0800
Message-ID: <20241104073208.8692-30-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241104073208.8692-1-glin@suse.com>
References: <20241104073208.8692-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=glin@suse.com; helo=mail-lf1-x12a.google.com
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
