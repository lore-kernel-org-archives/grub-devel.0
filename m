Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3CCF9C87FDB
	for <grub-devel@archiver.kernel.org>; Mon, 11 Aug 2025 14:29:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulTWR-000299-9K; Mon, 11 Aug 2025 10:29:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1ulStj-0008S9-C4
 for grub-devel@gnu.org; Mon, 11 Aug 2025 09:49:11 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1ulStg-00006S-7W
 for grub-devel@gnu.org; Mon, 11 Aug 2025 09:49:11 -0400
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-615c29fc31eso8325256a12.0
 for <grub-devel@gnu.org>; Mon, 11 Aug 2025 06:49:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754920145; x=1755524945; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Kj0PMGdaCpgBBkOkX2Ub7E4ct4zx1KFZ5FW3Hgek1Ms=;
 b=TzaPLKoOTuFvR710h5nfi2rniocSwTxdM6No0Os5RCnIL3JbNRZAccFlta4oOOylf9
 VvUwXT7Ivt0zg1u1upl+ZatH/q/wvjM0Megkl9gI5F2YdOodAPz9ls3GlRDg9N2iyllE
 Hi/fkK8YKvDciCXuFzdWJkbB4D/N+6JSS6e9GM/Rr3OAQAYgJaQ/01uZbDsYE8IUmm0P
 h9ndDatXcqr+vZUd5R0saOoEkB/SHUkGvel6vH3KOiWlobBapnYeIPlduYxmuAMLaSE+
 Hl6+Du2MZ4QlJFK8Viu0zrxE/uTlvpaBNTRFmp29crvx9xgfxRq0W3XNqs/b4jwJ9GTU
 4spQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754920145; x=1755524945;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Kj0PMGdaCpgBBkOkX2Ub7E4ct4zx1KFZ5FW3Hgek1Ms=;
 b=kc3JgUKpTbm5h8c/BWT71wK/HdXE/4FO9nMGMkKPvpybbSVXpkTTb5YuP5b+ElmIaR
 jZ1S05my9nlQn8hnC/W/dbpnyrnRn3US5RXh8K5OkTIBXJSAgT/JXXuF/Yus624icL2P
 3ilW7PosqFNnYNMyaViSN99z2+42qVM72nKQ5IPyFCh6bQQTTmUNGEOnZv7Rz51p2lj3
 epjalYIWojvzw41rDp/PWpnAQ2CEIr+FrK9rlrWhc+NXZyezCk8JqGO481n759SABtbb
 aNqsxxsg92jtiiqt8TySH/yzge8/+HhdoBvUU+uEq8m/HL+DFeoDPhfoEGeLuCb8fytM
 tfZg==
X-Gm-Message-State: AOJu0YwtMJcH3WkofxsxwZbswvziJ8M7DRIbyhqyfYTmXoFiUpJOKyoy
 slIz1EypBuGIOOvqbiPD1KU1xMg61ZOPbWjOPAy5v/lzp/PLzjWaaQlURqvw+xU+I/iCn0aWVDW
 n58p+jxvBiEQoLWVhtqZsdsoogHBVX/IoohGGg+AZO0+j
X-Gm-Gg: ASbGncvHCm1nODtFZEcvdWTVRLCu7dqLGfMox7mzv+APxNlZKs/LW/oldN3dSLcshyq
 y+o2evrZxnz/KOd1BAH3gBLnYNeRVcRAef1KVSocjZ/PJX1iLgsyuXPC9auCq4Iwfz9TFknbI9M
 W0/Q4uD/I9YQU/zx1+uYw1RiYref3M3Lkt5jzhKa/0klovDW9ubh8rRf+zczPPBNUEHYsVakUpG
 r5UIuvoVg==
X-Google-Smtp-Source: AGHT+IEzR4Q3lAy+V7pSr7XTutVjubJe/Le7HIBznwQJuZ6hXy/QjMn5u03dweT1I0dfHWcDfwpiqPn0KYEzAvjWv7k=
X-Received: by 2002:a05:6402:27d0:b0:618:1554:1146 with SMTP id
 4fb4d7f45d1cf-618155414cemr5852680a12.7.1754920144641; Mon, 11 Aug 2025
 06:49:04 -0700 (PDT)
MIME-Version: 1.0
References: <20250801143052.251913-1-phcoder@gmail.com>
 <20250801143052.251913-3-phcoder@gmail.com>
In-Reply-To: <20250801143052.251913-3-phcoder@gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Mon, 11 Aug 2025 06:48:28 -0700
X-Gm-Features: Ac12FXz-9R9eot94YdYmYC8o8bi4ry9EwDiO0RJLIOVwNYO5OF2_qpnr3jhjME0
Message-ID: <CAEg-Je8MNyon0Yb2JdfTg9FtK_cg-7RGknhf92DVd=kchfG59g@mail.gmail.com>
Subject: Re: [PATCH 2/2] zfs: Support datto encryption
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x530.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 11 Aug 2025 10:29:06 -0400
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

T24gRnJpLCBBdWcgMSwgMjAyNSBhdCA3OjQx4oCvQU0gVmxhZGltaXIgU2VyYmluZW5rbyA8cGhj
b2RlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmlu
ZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9mcy96ZnMvemZzLmMg
ICAgICB8IDUwMiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0KPiAgZ3J1Yi1j
b3JlL2ZzL3pmcy96ZnNjcnlwdC5jIHwgMzM1ICsrKysrKysrKysrKysrKysrKysrKy0tLQo+ICBp
bmNsdWRlL2dydWIvemZzL3pmcy5oICAgICAgfCAgNTQgKysrLQo+ICAzIGZpbGVzIGNoYW5nZWQs
IDc5MyBpbnNlcnRpb25zKCspLCA5OCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvZnMvemZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwo+IGluZGV4IGI4OGEy
YjAzMi4uZGExNjYxNjgwIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzLmMKPiAr
KysgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5jCj4gQEAgLTIyNyw2ICsyMjcsMTAgQEAgc3RydWN0
IHN1YnZvbHVtZQo+ICAgICAgZ3J1Yl91aW50NjRfdCB0eGc7Cj4gICAgICBncnViX3VpbnQ2NF90
IGFsZ287Cj4gICAgfSAqa2V5cmluZzsKPiArCj4gKyAgc3RydWN0IGdydWJfemZzX2RhdHRvX2tl
eSBrZXlfZGF0dG87Cj4gKwo+ICsgIGludCBpc19kYXR0b19lbmNyeXB0ZWQ7Cj4gIH07CgpEbyB3
ZSByZWFsbHkgbmVlZCB0byBjYWxsIHRoaXMgImRhdHRvIFpGUyBlbmNyeXB0aW9uIj8gSXQncyBi
ZWVuIGEKd2hpbGUgc2luY2UgSSB3YXMgZW5nYWdlZCBpbiBPcGVuWkZTIGRldmVsb3BtZW50LCBi
dXQgSSdtIHByZXR0eSBzdXJlCml0J3Mgc3RpbGwgdGhlIHN0YW5kYXJkIFpGUyBuYXRpdmUgZW5j
cnlwdGlvbiBmb3IgT3BlblpGUy4KCgotLSAK55yf5a6f44Gv44GE44Gk44KC5LiA44Gk77yBLyBB
bHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
