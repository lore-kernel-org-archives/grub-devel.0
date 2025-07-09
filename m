Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA34AC83F03
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 13:18:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZUgZ-0004o4-AH; Wed, 09 Jul 2025 09:18:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uZUYY-0006M5-9B
 for grub-devel@gnu.org; Wed, 09 Jul 2025 09:09:53 -0400
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1uZUYV-0007zd-VP
 for grub-devel@gnu.org; Wed, 09 Jul 2025 09:09:50 -0400
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-2e95f0b6cb7so1813276fac.3
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 06:09:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1752066586; x=1752671386; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=k+iXWqo5htzIlob4//qU+SvPpy/GlEQn4j1HOZnol2I=;
 b=MnbR1NKAEXatd0ObV+h/LRoPjMNsqpkVvAWg5cOHsneyt3KFH5b7dUuM/t8qg2FR9o
 XY76Y79LJV15lCWCS4VXOHbDCZI+1xcIH0Ayl9nRAvIMiR12mcIAzsus0rHn0VNNVIeS
 Db0mhufJzpmeVytJ+2NEiSr0+eLlqf9s+oDSY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752066586; x=1752671386;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=k+iXWqo5htzIlob4//qU+SvPpy/GlEQn4j1HOZnol2I=;
 b=uw2n8e6hpKhJsgZWdWr60/KTTELDk3I/aENJU90ZVM3ft8TkTyEAiUJpCWdJ2OXpGM
 P5KoWh7QBIOmjjg1wjfS62WN5sQgiMUshqtSHPKVbVJeHAEe6FCGwrX0CvW1liRMp4mL
 PeMv/m/xPfud/uAqsvOKr2poSM5jwNgzXu2mUrWX6K/mMfBYT/UQ1dK+/0s0ZaTsUF9X
 PtvZoWwv5DON0AD7UZ7FShUJLe8VkHTxYgDwVG2xvPCofR+8xJpwEs5lMF02aaIQf9FQ
 hrrvoMGJcrSqf02OzEPZ5uwjkkypWrHSBwMo3FoFRDWUn2SBia2B9I0xvO9o2lFMe2dc
 iqEQ==
X-Gm-Message-State: AOJu0YyVcVNBYJLykdH8m9yV0aA1BfacitOr7ZVgBqwIUwLxC3QTzdho
 mksdqmy1LAX30hVawJ6szNSzZESUZckD8OuF9JKhW6t7Se3xKbtbsgOBlmORhQx9eKO50Tm9NHx
 rMtXbDBTGJazVm8SBwPEnDTYS8c+HxxFagk8fwgVQhtZivGtnDqbCtw==
X-Gm-Gg: ASbGncuxqeh+JsTjTwcGhq7OetQyfXsu/hlUnbHcYf2eQ0y5AjZQ+93J+Gv54ZKc2id
 NprYU+JjT2Yjrbl1BItwwW3OAauX0RyAmK6cHu5X7Zi+Bh9WgUcpKQrRZOE3n7SF9zDreQbGRBh
 qHh4jtL/GIwdi8Tdx4iGT06bEXnZSipW9ffxwLWLDgdA==
X-Google-Smtp-Source: AGHT+IEQRzxF7ao+Lba2nwLyKvmIWXD0xHXCEIG1ewP19l8KCO8JKyrEOzngJ79pGYSesIedUbDqXb52qrVAMXQpLsU=
X-Received: by 2002:a05:6870:82aa:b0:2e4:c018:e5d7 with SMTP id
 586e51a60fabf-2fef8475eb2mr1796634fac.3.1752066585673; Wed, 09 Jul 2025
 06:09:45 -0700 (PDT)
MIME-Version: 1.0
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
 <20250708104340.20020-4-frediano.ziglio@cloud.com>
 <CACHz=ZgHrePMvGy=+CLVDV9YktKyiXFBLoJ_LbUO7SQZsfFLaA@mail.gmail.com>
 <CAG7k0Erym4daecELsOzATTTjezB85NNv4Y1kabTNKTGpa3cDDw@mail.gmail.com>
 <CACHz=Zjmqf2oUBK66bTi5DV-HDrH9YTvODBkv0nnKzh4dAeJEw@mail.gmail.com>
In-Reply-To: <CACHz=Zjmqf2oUBK66bTi5DV-HDrH9YTvODBkv0nnKzh4dAeJEw@mail.gmail.com>
Date: Wed, 9 Jul 2025 14:09:34 +0100
X-Gm-Features: Ac12FXxVYeFesOqZ2A6zuXHQr-CLS7i3RVx2UaVETh98-hTLHZGo_LcrEJQaTcg
Message-ID: <CAG7k0EpmKvW7W5XSOT6xmEsBRd68AW-eMPQednkj0WFkX_ZdAQ@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] arm64/xen: Allows to use xen_hypervisor and
 xen_module on x86_64-efi
To: Frediano Ziglio <frediano.ziglio@cloud.com>
Received-SPF: pass client-ip=2001:4860:4864:20::2e;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-oa1-x2e.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.039, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdWwgOSwgMjAyNSBhdCAxMjo1NOKAr1BNIEZyZWRpYW5vIFppZ2xpbwo8ZnJlZGlh
bm8uemlnbGlvQGNsb3VkLmNvbT4gd3JvdGU6Cj4KPiBPbiBXZWQsIEp1bCA5LCAyMDI1IGF0IDEw
OjU04oCvQU0gUm9zcyBMYWdlcndhbGwKPiA8cm9zcy5sYWdlcndhbGxAY2l0cml4LmNvbT4gd3Jv
dGU6Cj4gPgo+ID4gT24gV2VkLCBKdWwgOSwgMjAyNSBhdCAxMDozNeKAr0FNIEZyZWRpYW5vIFpp
Z2xpbyB2aWEgR3J1Yi1kZXZlbAo+ID4gPGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gPiA+
Cj4gPiA+IE9uIFR1ZSwgSnVsIDgsIDIwMjUgYXQgMTE6NDPigK9BTSBGcmVkaWFubyBaaWdsaW8K
PiA+ID4gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+IHdyb3RlOgo+ID4gPiA+Cj4gPiA+ID4g
Q29tcGlsZSBmb3IgeDg2XzY0IEVGSSBhcmNoaXRlY3R1cmUuCj4gPiA+ID4gRG8gbm90IGZpbGwg
ZGV2aWNlIHRyZWUsIG5vdCBwcmVzZW50IGZvciB0aGlzIGFyY2hpdGVjdHVyZS4KPiA+ID4gPgo+
ID4gPiA+IFNpZ25lZC1vZmYtYnk6IEZyZWRpYW5vIFppZ2xpbyA8ZnJlZGlhbm8uemlnbGlvQGNs
b3VkLmNvbT4KPiA+ID4gPiAtLS0KPiA+ID4gPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
ICAgICAgIHwgIDIgKysKPiA+ID4gPiAgZ3J1Yi1jb3JlL2xvYWRlci9hcm02NC94ZW5fYm9vdC5j
IHwgMTMgKysrKysrKysrKysrKwo+ID4gPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlv
bnMoKykKPiA+ID4gPgo+ID4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29y
ZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+ID4gPiBpbmRleCAyNGU4Yzg0
MzcuLmJiMDkxZTU0OSAxMDA2NDQKPiA+ID4gPiAtLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29y
ZS5kZWYKPiA+ID4gPiArKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+ID4gPiBA
QCAtMTg0OCw3ICsxODQ4LDkgQEAgbW9kdWxlID0gewo+ID4gPiA+ICBtb2R1bGUgPSB7Cj4gPiA+
ID4gICAgbmFtZSA9IHhlbl9ib290Owo+ID4gPiA+ICAgIGFybTY0ID0gbG9hZGVyL2FybTY0L3hl
bl9ib290LmM7Cj4gPiA+ID4gKyAgeDg2XzY0X2VmaSA9IGxvYWRlci9hcm02NC94ZW5fYm9vdC5j
Owo+ID4gPgo+ID4gPiBOb3RlIHRoYXQgaW4gY2FzZSB0aGlzIHNlcmllcyBpcyBhY2NlcHRlZCB0
aGUgZmlsZSB3b3VsZCBiZSBiZXR0ZXIKPiA+ID4gbW92ZWQgb3V0IG9mICJhcm02NCIgZGlyZWN0
b3J5Lgo+ID4gPgo+ID4KPiA+IEl0IGZlZWxzIGxpa2UgdGhlcmUgaXMgbm90IHRoYXQgbXVjaCBj
b2RlIHNoYXJlZCBiZXR3ZWVuIHRoZSBBUk02NCBhbmQKPiA+IHg4Nl82NCBpbXBsZW1lbnRhdGlv
bnMgb3RoZXIgdGhhbiB0aGUgaGlnaCBsZXZlbCBjb21tYW5kIG5hbWVzCj4gPiAoeGVuX2h5cGVy
dmlzb3IgLyB4ZW5fbW9kdWxlKS4gSSB3b25kZXIgaWYgaXQgd291bGQgYmUgY2xlYW5lciB0bwo+
ID4gaW5zdGVhZCBoYXZlIGEgc2VwYXJhdGUgaW1wbGVtZW50YXRpb24gZm9yIHg4Nl82NCB3aGls
ZSBzdGlsbCB1c2luZyB0aGUKPiA+IHNhbWUgY29tbWFuZCBuYW1lcz8KPiA+Cj4KPiBMb29raW5n
IGF0IHRoZSBlbmQgb2YgdGhpcyBzZXJpZXMgaXQgbG9va3MgbGlrZSA3MC04MCUgb2YgdGhlIGNv
ZGUKPiB3b3VsZCBiZSBkdXBsaWNhdGVkLgo+IElNTyBpdCB3b3VsZCBiZSBiZXR0ZXIgdG8gaGF2
ZSBjb21tb24gY29kZSBjYWxsaW5nIHNwZWNpZmljIGFyY2hpdGVjdHVyZSBwYXJ0cy4KPgoKSW4g
dGhhdCBjYXNlLCBJIGFncmVlIHdpdGggY29tbW9uIGNvZGUgY2FsbGluZyBhcmNoLXNwZWNpZmlj
IGJpdHMuCgpSb3NzCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
