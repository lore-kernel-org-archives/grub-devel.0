Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 444F8E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 18:42:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tU96G-0001NE-UX; Sat, 04 Jan 2025 13:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tU96D-0001Mk-P7
 for grub-devel@gnu.org; Sat, 04 Jan 2025 13:42:13 -0500
Received: from mail-lj1-x230.google.com ([2a00:1450:4864:20::230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tU96C-0004ou-3R
 for grub-devel@gnu.org; Sat, 04 Jan 2025 13:42:13 -0500
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-2ffd6af012eso180896251fa.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 10:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736016129; x=1736620929; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5N2O/4AQ1a0tGCmj5SYugt3sMRGquyOzOvjrERDnjI8=;
 b=HvNuIYin78YGiKpu8xTkGsG8Xyyd5wxI0uMyzCTC5JSGDuR8DG1fKQjoZXS7A8Ky9V
 d90kBDbqK1076C0XndhjUMZ42/yuS9hscb6OSD4O4qSLi1Yd9fc6htu6kqUhVxAz6G2z
 lS4KjYtyZqcvcA+Ecd9/Nc5ODdi31aWEPpq0zfzUBc3EKmeYdhV8iPQe1F/fq6YnrpBR
 1kH+R+POFJNLS5bTyshPXfDX7sNVtRQXUcM1oY4SWgpM8Q6kbz0u5S0IpgqBkc5Gc3Gz
 BhD2ctIyl/QSh1C4HBSrxmUlbvEFRB+yC6xt+F/4CB45PjtgxWnX0yic5D7EeqgkL4Ed
 axKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736016129; x=1736620929;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=5N2O/4AQ1a0tGCmj5SYugt3sMRGquyOzOvjrERDnjI8=;
 b=tMHCbZwkUR28RSmGmAJcKrQzz+6cs0MQCfnDN64VdP7g+OFdZyf3cC9hQQX1S5/yWz
 C3h8nTYGRRe3Vqwhq2JQ7R6gbK7H+YBWKHTKgZH2QpHFRn12M5k3Ag2fzE/DweRro9Ey
 4NHJXIPi7IvAEvOfRwUKyqadtyJqBLc3SKZBF8qzqlLsnBbMC1Z49XcYPKe5yjhvEhv8
 +n15uoUKVI0OJ4h6yvaMCFx1Wp5GVICOQbgLcSXA07cf0gsfPxk+04wpJAzt7v6BUXzF
 B+VifvY1O+XNHx40lRJ+qYUKaymc4UmtRfU/LD4wQEPiZnqgAMReG+gWuD5nkophn17n
 kH5w==
X-Gm-Message-State: AOJu0YyZzaLH+Txez+cGdiWcYz7r+ey105+w8EGR3FhCdVJwk/2JVYZL
 1kUyQ/JSAbPyIG9GDcDSZ5FHmFdtqJGb/iBMcoyUAv7y0GaicLe5v9oW07/GqcPfrQLFMElyKpk
 XuX/CWIZuoC7i7Q6uBLcp0kDG5mXELIZ4
X-Gm-Gg: ASbGnctdXd/Bsaxv0+UQeusysXKDNE+60X6VGRInNvzzXDhRKJ6OsHCftJHjJym6i5y
 fu39OFJP8NcqrvpmunyzpXPTnQN+TTxJJsd/w1w==
X-Google-Smtp-Source: AGHT+IEtBfQM5vzy5LJjH1HfI+es6gKXlUlaEfUIOOG0oZqIvh0ysMg7YVoV7uFT3m9Julfvl39ujlbsN/BLxuCnxB0=
X-Received: by 2002:a2e:a588:0:b0:304:4e03:f9d9 with SMTP id
 38308e7fff4ca-30468608fb9mr204980951fa.28.1736016129218; Sat, 04 Jan 2025
 10:42:09 -0800 (PST)
MIME-Version: 1.0
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-7-sudhakar@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-7-sudhakar@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 4 Jan 2025 21:41:57 +0300
Message-ID: <CAEaD8JN49AMRsVMMD6CxfTmd2tD8ztE6Uz-mEPVSooYiv1oriA@mail.gmail.com>
Subject: Re: [PATCH v1 06/21] crypto: move storage for grub_crypto_pk_* to
 crypto.c
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com, 
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com, 
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com, 
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::230;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x230.google.com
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

UmV2aWV3ZWQtQnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgoKT24g
V2VkLCBEZWMgMTgsIDIwMjQgYXQgNTo1OeKAr1BNIFN1ZGhha2FyIEt1cHB1c2FteQo8c3VkaGFr
YXJAbGludXguaWJtLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0
ZW5zLm5ldD4KPgo+IFRoZSB3YXkgZ2NyeV9yc2EgYW5kIGZyaWVuZHMgKHRoZSBhc3ltbWV0cmlj
IGNpcGhlcnMpIGFyZSBsb2FkZWQgZm9yIHRoZQo+IHBncCBtb2R1bGUgaXMgYSBiaXQgcXVpcmt5
Lgo+Cj4gaW5jbHVkZS9ncnViL2NyeXB0by5oIGNvbnRhaW5zOgo+ICAgZXh0ZXJuIHN0cnVjdCBn
Y3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKPgo+IGNvbW1hbmRzL3BncC5jIGNvbnRh
aW5zIHRoZSBhY3R1YWwgc3RvcmFnZToKPiAgIHN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5
cHRvX3BrX3JzYTsKPgo+IEFuZCB0aGUgbW9kdWxlIGl0c2VsZiBzYXZlcyB0byB0aGUgc3RvcmFn
ZSBpbiBwZ3AuYzoKPiAgIEdSVUJfTU9EX0lOSVQoZ2NyeV9yc2EpCj4gICB7Cj4gICAgIGdydWJf
Y3J5cHRvX3BrX3JzYSA9ICZfZ2NyeV9wdWJrZXlfc3BlY19yc2E7Cj4gICB9Cj4KPiBUaGlzIGlz
IGFubm95aW5nOiBnY3J5X3JzYSBub3cgaGFzIGEgZGVwZW5kZW5jeSBvbiBwZ3AhCj4KPiBXZSB3
YW50IHRvIGJlIGFibGUgdG8gYnJpbmcgaW4gZ2NyeV9yc2Egd2l0aG91dCBicmluZ2luZyBpbiBQ
R1AsCj4gc28gbW92ZSB0aGUgc3RvcmFnZSB0byBjcnlwdG8uYy4KPgo+IFByZXZpb3VzbHksIGdj
cnlfcnNhIGRlcGVuZGVkIG9uIHBncCBhbmQgbXBpLiBOb3cgaXQgZGVwZW5kcyBvbgo+IGNyeXB0
byBhbmQgbXBpLiBBcyBwZ3AgZGVwZW5kcyBvbiBjcnlwdG8sIHRoaXMgZG9lc24ndCBhZGQgYW55
IG5ldwo+IG1vZHVsZSBkZXBlbmRlbmNpZXMgdXNpbmcgdGhlIFBHUCB2ZXJmaWVyLgo+Cj4gW0ZX
SVcsIHRoZSBzdG9yeSBpcyBkaWZmZXJlbnQgZm9yIHRoZSBzeW1tZXRyaWMgY2lwaGVycy4gY3J5
cHRvZGlzawo+IGFuZCBmcmllbmRzICh6ZnMgZW5jcnlwdGlvbiBldGMpIHVzZSBncnViX2NyeXB0
b19sb29rdXBfY2lwaGVyX2J5X25hbWUoKQo+IHRvIGdldCBhIGNpcGhlciBoYW5kbGUuIFRoYXQg
ZGVwZW5kcyBvbiBncnViX2NpcGhlcnMgYmVpbmcgcG9wdWxhdGVkCj4gYnkgcGVvcGxlIGNhbGxp
bmcgZ3J1Yl9jaXBoZXJfcmVnaXN0ZXIuIGltcG9ydF9nY3J5LnB5IGVuc3VyZXMgdGhhdCB0aGUK
PiBzeW1tZXRyaWMgY2lwaGVycyBjYWxsIGl0Ll0KPgo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBB
eHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL3Bn
cC5jIHwgNCAtLS0tCj4gIGdydWItY29yZS9saWIvY3J5cHRvLmMgICB8IDQgKysrKwo+ICAyIGZp
bGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvcGdwLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvcGdwLmMK
PiBpbmRleCBiMDg0ZGM5YTIuLmE0NWMyMjEzYyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29t
bWFuZHMvcGdwLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvcGdwLmMKPiBAQCAtMTQ3LDEw
ICsxNDcsNiBAQCBjb25zdCBjaGFyICpoYXNoZXNbXSA9IHsKPiAgICBbMHgwYl0gPSAic2hhMjI0
Igo+ICB9Owo+Cj4gLXN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2RzYTsKPiAt
c3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZWNkc2E7Cj4gLXN0cnVjdCBnY3J5
X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKPiAtCj4gIHN0YXRpYyBpbnQKPiAgZHNhX3Bh
ZCAoZ2NyeV9tcGlfdCAqaG1waSwgZ3J1Yl91aW50OF90ICpodmFsLAo+ICAgICAgICAgIGNvbnN0
IGdjcnlfbWRfc3BlY190ICpoYXNoLCBzdHJ1Y3QgZ3J1Yl9wdWJsaWNfc3Via2V5ICpzayk7Cj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvY3J5cHRvLmMgYi9ncnViLWNvcmUvbGliL2NyeXB0
by5jCj4gaW5kZXggMzk2Zjc2NDEwLi5kNTNkZGJlMmMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3Jl
L2xpYi9jcnlwdG8uYwo+ICsrKyBiL2dydWItY29yZS9saWIvY3J5cHRvLmMKPiBAQCAtMTIxLDYg
KzEyMSwxMCBAQCBncnViX21kX3VucmVnaXN0ZXIgKGdjcnlfbWRfc3BlY190ICpjaXBoZXIpCj4g
ICAgICAgIH0KPiAgfQo+Cj4gK3N0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2Rz
YTsKPiArc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZWNkc2E7Cj4gK3N0cnVj
dCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKPiArCj4gIHZvaWQKPiAgZ3J1Yl9j
cnlwdG9faGFzaCAoY29uc3QgZ2NyeV9tZF9zcGVjX3QgKmhhc2gsIHZvaWQgKm91dCwgY29uc3Qg
dm9pZCAqaW4sCj4gICAgICAgICAgICAgICAgICAgZ3J1Yl9zaXplX3QgaW5sZW4pCj4gLS0KPiAy
LjQzLjUKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgoKLS0gClJlZ2Fy
ZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
