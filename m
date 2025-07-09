Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C5A4C83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 09:36:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZRD3-0005OK-SV; Wed, 09 Jul 2025 05:35:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZRD1-0005M9-SM
 for grub-devel@gnu.org; Wed, 09 Jul 2025 05:35:23 -0400
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZRCz-0007WM-NQ
 for grub-devel@gnu.org; Wed, 09 Jul 2025 05:35:23 -0400
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-73afbe149afso2814418a34.1
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 02:35:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752053719; x=1752658519; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=VlZAP3SQl1geNBa6Nr9hD2SusERbhCulq9pVAbG1v9k=;
 b=MduEJdT/qjXm+XTV9eQ4hDfK/KfBACsJhB/nzD4NWLQl7JtTyvVC2d7XOT2vTThOzU
 WYmoviH3Rs0UAUuEPPGN3F44gI9F1Ya9S5WzFfyPhz0i2OX4fs5tCHkOAYGBXjf+dlov
 rm7/yf0+0eGpSlOn5TnHq/i8n4V7CQQfyzvpc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752053719; x=1752658519;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=VlZAP3SQl1geNBa6Nr9hD2SusERbhCulq9pVAbG1v9k=;
 b=O1puOAhX3cOncYAagP4QKUo4HJwJ1EfP7fnVZHAFw4RvtJafFFD4GKoYMAZsxJkjEq
 3qYB/mYSGdZVa/9fI/8gG1SIFEQKwOjUlQYweooClXMjHGalpgUFOJUP2wRHNLY80PIn
 PtMrGZKvQdw5DgD0IV7C56oFrZ3Oj5ZTR8iHk4MipCSOlUsB50/PtPBAKWzDKgnzCGaG
 53Fapm0qAS7N8saY8n5eq5NVd6wJVXyIkJ9WBqWXFyCbSkEV+QKxKAJkqlRqHxvm6LWB
 /G9Naxmgd6HlUTlBFusnquF6hTQRlVuBm70wxPESUvklBK95WlS2NZL/CdYhkBu5tA/f
 rFCQ==
X-Gm-Message-State: AOJu0Yyqm0vFlpTRe3V5E/kEQ5/n7A7xafjP4RMHCHIV7mjt768FREQ8
 vyKAql604ulGYnsFW5otjgwiRtY/qnX0Jf/kn/HaAaaDFCX5wsoR7k45+nllqI9u2pHfDlgSucH
 E5elqSeXH2qSkCC1+U8bvwR52VCtCvOYlp6jc8sV+kl9Y91mbQyOVlLJDkA==
X-Gm-Gg: ASbGncvWGktnv8k01CIpbXHRR+Bfj32rIUT5W3kBwkRerEbq6XmnKPTMH8UTD/tBDGH
 1m+s+NJ2Vy7Cg/LloxUmp01TsSn29228zxoZTm3X/UAdkH7kVDRgDXdH8eSb9ojWHUGPa+KSGpi
 qRx9J4qxPPJPKb50Sr0igkGy4RUKbECSm3gzfSXDs57A==
X-Google-Smtp-Source: AGHT+IGGvRNoLOC4kds1iMWM1TeC0s5rbZ4bXfK9btgZCj8VD4Oz8WLXSCWRkStp3jUosPL2r6Sr4uHSioFaLjZoQys=
X-Received: by 2002:a05:6808:1184:b0:408:fef8:9c9e with SMTP id
 5614622812f47-412bc34a144mr1296466b6e.22.1752053719244; Wed, 09 Jul 2025
 02:35:19 -0700 (PDT)
MIME-Version: 1.0
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
 <20250708104340.20020-4-frediano.ziglio@cloud.com>
In-Reply-To: <20250708104340.20020-4-frediano.ziglio@cloud.com>
Date: Wed, 9 Jul 2025 10:35:08 +0100
X-Gm-Features: Ac12FXwN9T6-Xyke4FtcA4juSJ64WjCx7VVhbllrpr5eWtRSW6dKoWfcwho7YSY
Message-ID: <CACHz=ZgHrePMvGy=+CLVDV9YktKyiXFBLoJ_LbUO7SQZsfFLaA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] arm64/xen: Allows to use xen_hypervisor and
 xen_module on x86_64-efi
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::330;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ot1-x330.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKdWwgOCwgMjAyNSBhdCAxMTo0M+KAr0FNIEZyZWRpYW5vIFppZ2xpbwo8ZnJlZGlh
bm8uemlnbGlvQGNsb3VkLmNvbT4gd3JvdGU6Cj4KPiBDb21waWxlIGZvciB4ODZfNjQgRUZJIGFy
Y2hpdGVjdHVyZS4KPiBEbyBub3QgZmlsbCBkZXZpY2UgdHJlZSwgbm90IHByZXNlbnQgZm9yIHRo
aXMgYXJjaGl0ZWN0dXJlLgo+Cj4gU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVk
aWFuby56aWdsaW9AY2xvdWQuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYgICAgICAgfCAgMiArKwo+ICBncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290LmMgfCAx
MyArKysrKysrKysrKysrCj4gIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKQo+Cj4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZgo+IGluZGV4IDI0ZThjODQzNy4uYmIwOTFlNTQ5IDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5j
b3JlLmRlZgo+IEBAIC0xODQ4LDcgKzE4NDgsOSBAQCBtb2R1bGUgPSB7Cj4gIG1vZHVsZSA9IHsK
PiAgICBuYW1lID0geGVuX2Jvb3Q7Cj4gICAgYXJtNjQgPSBsb2FkZXIvYXJtNjQveGVuX2Jvb3Qu
YzsKPiArICB4ODZfNjRfZWZpID0gbG9hZGVyL2FybTY0L3hlbl9ib290LmM7CgpOb3RlIHRoYXQg
aW4gY2FzZSB0aGlzIHNlcmllcyBpcyBhY2NlcHRlZCB0aGUgZmlsZSB3b3VsZCBiZSBiZXR0ZXIK
bW92ZWQgb3V0IG9mICJhcm02NCIgZGlyZWN0b3J5LgoKPiAgICBlbmFibGUgPSBhcm02NDsKPiAr
ICBlbmFibGUgPSB4ODZfNjRfZWZpOwo+ICB9Owo+Cj4gIG1vZHVsZSA9IHsKPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9h
cm02NC94ZW5fYm9vdC5jCj4gaW5kZXggMGQ1M2JjN2ZlLi4yOTc1YTU0NmUgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9hcm02NC94ZW5fYm9vdC5jCj4gQEAgLTQ2LDYgKzQ2LDExIEBAIEdSVUJfTU9EX0xJQ0VO
U0UgKCJHUEx2MysiKTsKPiAgICovCj4gICNkZWZpbmUgRkRUX05PREVfTkFNRV9NQVhfU0laRSAg
KDQ5KQo+Cj4gKyN1bmRlZiBVU0VfREVWSUNFX1RSRUUKPiArI2lmIGRlZmluZWQgKF9fYWFyY2g2
NF9fKSB8fCBkZWZpbmVkIChfX2FybV9fKQo+ICsjZGVmaW5lIFVTRV9ERVZJQ0VfVFJFRSAxCj4g
KyNlbmRpZgo+ICsKPiAgc3RydWN0IGNvbXBhdF9zdHJpbmdfc3RydWN0Cj4gIHsKPiAgICBncnVi
X3NpemVfdCBzaXplOwo+IEBAIC05MCw2ICs5NSw3IEBAIHhlbl9ib290X2FkZHJlc3NfYWxpZ24g
KGdydWJfYWRkcl90IHN0YXJ0LCBncnViX3NpemVfdCBhbGlnbikKPiAgICByZXR1cm4gKGFsaWdu
ID8gKEFMSUdOX1VQIChzdGFydCwgYWxpZ24pKSA6IHN0YXJ0KTsKPiAgfQo+Cj4gKyNpZmRlZiBV
U0VfREVWSUNFX1RSRUUKPiAgc3RhdGljIGdydWJfZXJyX3QKPiAgcHJlcGFyZV94ZW5faHlwZXJ2
aXNvcl9wYXJhbXMgKHZvaWQgKnhlbl9ib290X2ZkdCkKPiAgewo+IEBAIC0xODUsMTAgKzE5MSwx
MiBAQCBwcmVwYXJlX3hlbl9tb2R1bGVfcGFyYW1zIChzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5ICpt
b2R1bGUsIHZvaWQgKnhlbl9ib290X2ZkdCkKPgo+ICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+
ICB9Cj4gKyNlbmRpZgo+Cj4gIHN0YXRpYyBncnViX2Vycl90Cj4gIGZpbmFsaXplX3BhcmFtc194
ZW5fYm9vdCAodm9pZCkKPiAgewo+ICsjaWZkZWYgVVNFX0RFVklDRV9UUkVFCj4gICAgc3RydWN0
IHhlbl9ib290X2JpbmFyeSAqbW9kdWxlOwo+ICAgIHZvaWQgKnhlbl9ib290X2ZkdDsKPiAgICBn
cnViX3NpemVfdCBhZGRpdGlvbmFsX3NpemUgPSAweDEwMDA7Cj4gQEAgLTI0MSw2ICsyNDksOSBA
QCBmYWlsOgo+ICAgIGdydWJfZmR0X3VubG9hZCAoKTsKPgo+ICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9JTywgImZhaWxlZCB0byBpbnN0YWxsL3VwZGF0ZSBGRFQiKTsKPiArI2Vsc2UK
PiArICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiArI2VuZGlmCj4gIH0KPgo+Cj4gQEAgLTMxMCw3
ICszMjEsOSBAQCB4ZW5fdW5sb2FkICh2b2lkKQo+ICB7Cj4gICAgbG9hZGVkID0gZmFsc2U7Cj4g
ICAgYWxsX2JpbmFyaWVzX3VubG9hZCAoKTsKPiArI2lmZGVmIFVTRV9ERVZJQ0VfVFJFRQo+ICAg
IGdydWJfZmR0X3VubG9hZCAoKTsKPiArI2VuZGlmCj4gICAgZ3J1Yl9kbF91bnJlZiAobXlfbW9k
KTsKPgo+ICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwoKRnJlZGlhbm8KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
