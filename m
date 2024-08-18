Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 36E69C531DF
	for <grub-devel@archiver.kernel.org>; Sun, 18 Aug 2024 01:41:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfUuX-0004cv-7Z; Sat, 17 Aug 2024 21:40:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfUuU-0004cL-Km
 for grub-devel@gnu.org; Sat, 17 Aug 2024 21:40:46 -0400
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfUuS-0005GB-SA
 for grub-devel@gnu.org; Sat, 17 Aug 2024 21:40:46 -0400
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-6b747f2e2b7so1888647b3.3
 for <grub-devel@gnu.org>; Sat, 17 Aug 2024 18:40:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723945244; x=1724550044; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=fmGUJkigLQKTOp7tyXxaiEA6vQF6tDmsDbYbT+/EB1M=;
 b=I5qCimPn5Fps9+1VnExkqF/nnQVW9PAsQBxQvekJHICHJ+BuKGcCaVfQ7Vdt0ZSY7a
 P05v22OmsBuZxFpPUlduWwJwV8c5iJfL6eR4VC9NmSabqO+rxJQDNhC2UNBJaWwyavRd
 ZDpjGnnG7WL/9mobD7GoGsz/mShlzoFP23t4Q62Pqo2TbpNthbqBNZyOSEEeilM0yEQp
 /+F9LiyHH6FZ05MxUkbHp/NVjhGGrpBCibbXeCSyrVSUXt1fFm6Aeg/Ai0dWDrq7+Yn5
 vxU6pjN9OzEQ/RJxv7HbTmgfqdRjwrgobIMQO8ZaJVZ2xFK/hx4bbK1pUTuNZfa0tsl3
 1bIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723945244; x=1724550044;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=fmGUJkigLQKTOp7tyXxaiEA6vQF6tDmsDbYbT+/EB1M=;
 b=ROXkXhIQwuB/YSnvo0hBZv7aIaARzCkOca9C55ivW/Ts2Ks6pqkoFm68PVMwB2tDkG
 oz/+vaPGmLdfAFPRbM5Hb9PQwj4ksLhlPfAkUyg2n+69McED8Fw8rR7s9I0GH7yHyYz/
 fvTic1hFLfcfGj94MohOev2mGOgUKI/q6km/zjwJvQ41SByBY92Ayd+lw+87hk2Md3yR
 p/dK8oAYxrMGYSlv9fpc9G/44FYcvzEz0phZ9RSmke5C6t0dP+7Gc1BiQ+p199kYQhhZ
 5xA5uWyzdMfZOXgreZAUiGsrXba/7i6PyFGcwaDLFySU40y7HieKfRQYLFNMxc6NcDYb
 JeVQ==
X-Gm-Message-State: AOJu0YzhmotWAoD9T8Bs1ynAAE/IW04fvWprWC01jrp5haCtfUKF/sFG
 opkU5TKKGgPOzPN4y1LjQ6eQcw3A8OMUbGi39US+3L2Hol8FUu7ap7r0NNkvOUerShW5EY1TK2r
 /SfngS8374EdQ7YmWfCMrEJy5a75FCA==
X-Google-Smtp-Source: AGHT+IGX6mlGdEdi09SW99xd00DRYhfvJahZMjVWTJYzjnhu0EuMY7YZKmJXet21FCRybxRHxmXwrz75JoSN3MBZIzs=
X-Received: by 2002:a05:690c:4c82:b0:652:e90f:cd15 with SMTP id
 00721157ae682-6b1b92b21b2mr85468847b3.25.1723945243681; Sat, 17 Aug 2024
 18:40:43 -0700 (PDT)
MIME-Version: 1.0
References: <20240817173023.3819-1-phcoder@gmail.com>
 <20240817173023.3819-2-phcoder@gmail.com>
In-Reply-To: <20240817173023.3819-2-phcoder@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 17 Aug 2024 20:40:32 -0500
Message-ID: <CA+04=DZXpVYDyrEgMoQaD4HXaLLvg7Bvro5O_i0mg_SjEM+dxw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] date_unit_test: test dates outside of 32-bit unix
 range
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x1135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhhbmsgeW91IGZvciBkb2luZyB0aGlzLCBpdCB3b3JrZWQgcGVyZmVjdGx5IGZvciBtZSB3aGVu
IEkgdGVzdGVkIGl0Cm9uIHg4Ni02NCBpbiBhIFZNLgoKU2luY2VyZWx5LApBbmRyZXcKCk9uIFNh
dCwgQXVnIDE3LCAyMDI0IGF0IDEyOjMx4oCvUE0gVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5r
byA8cGhjb2RlckBnbWFpbC5jb20+Cj4gLS0tCj4gIHRlc3RzL2RhdGVfdW5pdF90ZXN0LmMgfCAz
NSArKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwg
MjYgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS90ZXN0cy9k
YXRlX3VuaXRfdGVzdC5jIGIvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYwo+IGluZGV4IDk5Nzc0ZjE5
OS4uYTQ4OWZjM2Q4IDEwMDY0NAo+IC0tLSBhL3Rlc3RzL2RhdGVfdW5pdF90ZXN0LmMKPiArKysg
Yi90ZXN0cy9kYXRlX3VuaXRfdGVzdC5jCj4gQEAgLTI1LDEyICsyNSwxMyBAQAo+ICAjaW5jbHVk
ZSA8Z3J1Yi90ZXN0Lmg+Cj4KPiAgc3RhdGljIHZvaWQKPiAtZGF0ZV90ZXN0IChncnViX2ludDMy
X3QgdikKPiArZGF0ZV90ZXN0IChncnViX2ludDY0X3QgdikKPiAgewo+ICAgIHN0cnVjdCBncnVi
X2RhdGV0aW1lIGR0Owo+ICAgIHRpbWVfdCB0ID0gdjsKPiAgICBzdHJ1Y3QgdG0gKmc7Cj4gICAg
aW50IHc7Cj4gKyAgZ3J1Yl9pbnQ2NF90IGJhY2sgPSAwOwo+Cj4gICAgZyA9IGdtdGltZSAoJnQp
Owo+Cj4gQEAgLTM4LDI4ICszOSwzMyBAQCBkYXRlX3Rlc3QgKGdydWJfaW50MzJfdCB2KQo+Cj4g
ICAgdyA9IGdydWJfZ2V0X3dlZWtkYXkgKCZkdCk7Cj4KPiAtICBncnViX3Rlc3RfYXNzZXJ0IChn
LT50bV9zZWMgPT0gZHQuc2Vjb25kLCAidGltZSAlZCBiYWQgc2Vjb25kOiAlZCB2cyAlZCIsIHYs
Cj4gKyAgZ3J1Yl9kYXRldGltZTJ1bml4dGltZSAoJmR0LCAmYmFjayk7Cj4gKwo+ICsgIGdydWJf
dGVzdF9hc3NlcnQgKGctPnRtX3NlYyA9PSBkdC5zZWNvbmQsICJ0aW1lICVsbGQgYmFkIHNlY29u
ZDogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYsCj4gICAgICAgICAgICAgICAgICAgICBnLT50bV9z
ZWMsIGR0LnNlY29uZCk7Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fbWluID09IGR0Lm1p
bnV0ZSwgInRpbWUgJWQgYmFkIG1pbnV0ZTogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9h
c3NlcnQgKGctPnRtX21pbiA9PSBkdC5taW51dGUsICJ0aW1lICVsbGQgYmFkIG1pbnV0ZTogJWQg
dnMgJWQiLCAobG9uZyBsb25nKXYsCj4gICAgICAgICAgICAgICAgICAgICBnLT50bV9taW4sIGR0
Lm1pbnV0ZSk7Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1faG91ciA9PSBkdC5ob3VyLCAi
dGltZSAlZCBiYWQgaG91cjogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9hc3NlcnQgKGct
PnRtX2hvdXIgPT0gZHQuaG91ciwgInRpbWUgJWxsZCBiYWQgaG91cjogJWQgdnMgJWQiLCAobG9u
ZyBsb25nKXYsCj4gICAgICAgICAgICAgICAgICAgICBnLT50bV9ob3VyLCBkdC5ob3VyKTsKPiAt
ICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9tZGF5ID09IGR0LmRheSwgInRpbWUgJWQgYmFkIGRh
eTogJWQgdnMgJWQiLCB2LAo+ICsgIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21kYXkgPT0gZHQu
ZGF5LCAidGltZSAlbGxkIGJhZCBkYXk6ICVkIHZzICVkIiwgKGxvbmcgbG9uZyl2LAo+ICAgICAg
ICAgICAgICAgICAgICAgZy0+dG1fbWRheSwgZHQuZGF5KTsKPiAtICBncnViX3Rlc3RfYXNzZXJ0
IChnLT50bV9tb24gKyAxID09IGR0Lm1vbnRoLCAidGltZSAlZCBiYWQgbW9udGg6ICVkIHZzICVk
IiwgdiwKPiArICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9tb24gKyAxID09IGR0Lm1vbnRoLCAi
dGltZSAlbGxkIGJhZCBtb250aDogJWQgdnMgJWQiLChsb25nIGxvbmcpdiwKPiAgICAgICAgICAg
ICAgICAgICAgIGctPnRtX21vbiArIDEsIGR0Lm1vbnRoKTsKPiAgICBncnViX3Rlc3RfYXNzZXJ0
IChnLT50bV95ZWFyICsgMTkwMCA9PSBkdC55ZWFyLAo+IC0gICAgICAgICAgICAgICAgICAgInRp
bWUgJWQgYmFkIHllYXI6ICVkIHZzICVkIiwgdiwKPiArICAgICAgICAgICAgICAgICAgICJ0aW1l
ICVsbGQgYmFkIHllYXI6ICVkIHZzICVkIiwgKGxvbmcgbG9uZyl2LAo+ICAgICAgICAgICAgICAg
ICAgICAgZy0+dG1feWVhciArIDE5MDAsIGR0LnllYXIpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQg
KGctPnRtX3dkYXkgPT0gdywgInRpbWUgJWQgYmFkIHdlZWsgZGF5OiAlZCB2cyAlZCIsIHYsCj4g
KyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fd2RheSA9PSB3LCAidGltZSAlbGxkIGJhZCB3ZWVr
IGRheTogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYsCj4gICAgICAgICAgICAgICAgICAgICBnLT50
bV93ZGF5LCB3KTsKPiArICBncnViX3Rlc3RfYXNzZXJ0IChiYWNrID09IHYsICJ0aW1lICVsbGQg
YmFkIGJhY2sgdHJhbnNmb3JtOiAlbGxkIiwgKGxvbmcgbG9uZyl2LAo+ICsgICAgICAgICAgICAg
ICAgICAgKGxvbmcgbG9uZyliYWNrKTsKPiAgfQo+Cj4gIHN0YXRpYyB2b2lkCj4gIGRhdGVfdGVz
dF9pdGVyICh2b2lkKQo+ICB7Cj4gLSAgZ3J1Yl9pbnQzMl90IHRlc3RzW10gPSB7IC0xLCAwLCAr
MSwgLTIxMzMxNTYyNTUsIEdSVUJfSU5UMzJfTUlOLAo+ICsgIGdydWJfaW50MzJfdCB0ZXN0c1td
ID0geyAtMSwgMCwgKzEsIDk3ODIyNDU1MiwgLTIxMzMxNTYyNTUsIC0yMTEwMDk0MzIxLCBHUlVC
X0lOVDMyX01JTiwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0lOVDMyX01BWCB9
Owo+ICsgIGdydWJfaW50NjRfdCB0ZXN0czY0W10gPSB7IDU3NzQ5NjUyMDBMTCwgNDEwODcwMDcy
NUxMLCAtNTAyOTE3OTc5MkxMIH07Cj4gICAgdW5zaWduZWQgaTsKPgo+ICAgIGZvciAoaSA9IDA7
IGkgPCBBUlJBWV9TSVpFICh0ZXN0cyk7IGkrKykKPiBAQCAtNzEsNiArNzcsMTcgQEAgZGF0ZV90
ZXN0X2l0ZXIgKHZvaWQpCj4gICAgICAgIGRhdGVfdGVzdCAoeCk7Cj4gICAgICAgIGRhdGVfdGVz
dCAoLXgpOwo+ICAgICAgfQo+ICsgIGlmIChzaXplb2YgKHRpbWVfdCkgPiA0KQo+ICsgICAgewo+
ICsgICAgICBmb3IgKGkgPSAwOyBpIDwgQVJSQVlfU0laRSAodGVzdHM2NCk7IGkrKykKPiArICAg
ICAgICBkYXRlX3Rlc3QgKHRlc3RzNjRbaV0pOwo+ICsgICAgICBmb3IgKGkgPSAwOyBpIDwgMTAw
MDAwMDA7IGkrKykKPiArICAgICAgICB7Cj4gKyAgICAgICAgICAvKiBSYW5nZXMgZnJvbSAwMDY0
IHRvIDY4NjkuICAqLwo+ICsgICAgICAgICAgZ3J1Yl9pbnQ2NF90IHggPSByYW5kICgpICsgKHJh
bmQgKCkgJSAxMDAgLSAyOCkgKiAoZ3J1Yl91aW50NjRfdClHUlVCX0lOVDMyX01BWDsKPiArICAg
ICAgICAgIGRhdGVfdGVzdCAoeCk7Cj4gKyAgICAgICAgfQo+ICsgICAgfQo+ICB9Cj4KPiAgR1JV
Ql9VTklUX1RFU1QgKCJkYXRlX3VuaXRfdGVzdCIsIGRhdGVfdGVzdF9pdGVyKTsKPiAtLQo+IDIu
MzkuMgo+Cj4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Xwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
