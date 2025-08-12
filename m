Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F3600CA0EC4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 16:11:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulrap-0007MZ-9m; Tue, 12 Aug 2025 12:11:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1ulran-0007MR-NT
 for grub-devel@gnu.org; Tue, 12 Aug 2025 12:11:17 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1ulrah-0000uJ-M2
 for grub-devel@gnu.org; Tue, 12 Aug 2025 12:11:16 -0400
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6185a9bb91eso1100236a12.1
 for <grub-devel@gnu.org>; Tue, 12 Aug 2025 09:11:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755015066; x=1755619866; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DoRFHY8o33Z8IHHU2Q/zf4ZGl9lyMjDDQ6+gNv2Tsew=;
 b=YGZFVLi7SzUHYrTlB2rDP7cvRWVXSW27FqcwUia0ENG0thqD3al1xF+6SFRf33j6We
 571MgIw0HDdnmN4s+HNW1VoEScUPaN9lYhXE1iHdLoKxJONcbtMPkV90SashNSZwRsan
 MEPo72o5tmI+6q5fKLH6+rwRg/hJAxSPM+zyYOMyNDmIMcX+XUPNQ4aRzZU/sg2sngx7
 9kKFHvN4cRnlZCo0DmD7HEvq+/d1UC8h1rSTe5TmsuNN34mW7oGjzgX1FmmoVzlIaOXL
 6WI4Xsli1Nawx9B6IQCk3Obnhc0qGDdkuD3AP1eSyPu72lquLy6FlGjXFO8W4StRQghl
 TJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755015066; x=1755619866;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DoRFHY8o33Z8IHHU2Q/zf4ZGl9lyMjDDQ6+gNv2Tsew=;
 b=QwEdTdxvUxmnbYyWNCiq3i/OXcoTZc9oMnZHoPXpdvXigYKGDhYceUwOFc4HpIhMYT
 p6tPMWaXu8OSezQ1leXkuII+HvzLxWrY6rBBBm/7LWF/sM6qKQ7U5E4/TD1h2oH6GN+x
 kn9hpGj1Bq11Fudit2DilhvyDgidYSHko5mGza6XVrbAPb3Yr2G12cNsVHuABW8Jw0Cf
 zSMMg0fDrHCpN8qee+gSToisDSr9UeWPp4G9wi6v9skAMHDXs/HW+59FHqUWRIEIZBRT
 evMyrfEHTxeb+JuqW05px+uWdPZ7l/G8sjlf/HyOxbRx19AyA/Cw4yxtq9gHp2LMq9lC
 tPkA==
X-Gm-Message-State: AOJu0Yza9Tt2mX3keoJ9cqZk8hg7tWsl4txqHLzuMRcVSFAZsorePabA
 Vh0yenFVA4w3SqfcD3XW7YjbGJseZOXFJXctwtTX1HdE/LG6qJS1ZIywou82DblkcytHAXmZk/l
 BODVtN+ta4ECBfHU/pm3T9VB7i0IYqJCbVGhROs/L0Z7l
X-Gm-Gg: ASbGncsGS/ilUhu67hhfZ/o0y7w2B5sVvpWbPMtV3rYyOYIMhXcTahuwEfytP93J9Al
 ceyIX1+Y/+FuV40ls7ojQ8fXH3XZj7G2oTP3NTzGgDAqLI39s95hrCqyhtdUEkRP9EOgk1hs6UI
 guIuf2nqaOr+rT5I2r4hnukiUronhSkzn/kx8tTNwk8k7eJE6Pgx/UmGqlIpTXqIRKouwxesmPq
 ciQOLRs8w==
X-Google-Smtp-Source: AGHT+IEAAcqGESCT3rS7oEocfAbfVtbMbKHTrkFf8p9sZ+l6WGPVQajJlyoiN2ax0AVvEpnM8A1Pyp//kj2Ve/k0m8U=
X-Received: by 2002:a05:6402:2685:b0:618:363a:2c86 with SMTP id
 4fb4d7f45d1cf-61866fca2a9mr329316a12.7.1755015065389; Tue, 12 Aug 2025
 09:11:05 -0700 (PDT)
MIME-Version: 1.0
References: <20250801143052.251913-1-phcoder@gmail.com>
 <20250801143052.251913-3-phcoder@gmail.com>
 <CAEg-Je8MNyon0Yb2JdfTg9FtK_cg-7RGknhf92DVd=kchfG59g@mail.gmail.com>
 <CAEaD8JMu1PFi=4XkKsfCExFJi3xT6uo_o0MYp+Wc6b-w-7QMFQ@mail.gmail.com>
In-Reply-To: <CAEaD8JMu1PFi=4XkKsfCExFJi3xT6uo_o0MYp+Wc6b-w-7QMFQ@mail.gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Tue, 12 Aug 2025 09:10:28 -0700
X-Gm-Features: Ac12FXyCD3mGx56vKfJXzNYxJI85AhJF7AqLAaH-W53OYCv1Bs5CYj2pRC385I8
Message-ID: <CAEg-Je-ww2wzpbkESpTPJbG-hK2mPU8=Jf6kS_50mqWSGaVvCQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] zfs: Support datto encryption
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=ngompa13@gmail.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gTW9uLCBBdWcgMTEsIDIwMjUgYXQgNzoxM+KAr0FNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPgo+Cj4gTGUgbHVuLiAxMSBhb8O7
dCAyMDI1LCAxNjo0OSwgTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPiBhIMOpY3JpdCA6
Cj4+Cj4+IE9uIEZyaSwgQXVnIDEsIDIwMjUgYXQgNzo0MeKAr0FNIFZsYWRpbWlyIFNlcmJpbmVu
a28gPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKPj4gPgo+PiA+IFNpZ25lZC1vZmYtYnk6IFZs
YWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+PiA+IC0tLQo+PiA+ICBncnVi
LWNvcmUvZnMvemZzL3pmcy5jICAgICAgfCA1MDIgKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKystLS0tCj4+ID4gIGdydWItY29yZS9mcy96ZnMvemZzY3J5cHQuYyB8IDMzNSArKysrKysr
KysrKysrKysrKysrKystLS0KPj4gPiAgaW5jbHVkZS9ncnViL3pmcy96ZnMuaCAgICAgIHwgIDU0
ICsrKy0KPj4gPiAgMyBmaWxlcyBjaGFuZ2VkLCA3OTMgaW5zZXJ0aW9ucygrKSwgOTggZGVsZXRp
b25zKC0pCj4+ID4KPj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYyBiL2dy
dWItY29yZS9mcy96ZnMvemZzLmMKPj4gPiBpbmRleCBiODhhMmIwMzIuLmRhMTY2MTY4MCAxMDA2
NDQKPj4gPiAtLS0gYS9ncnViLWNvcmUvZnMvemZzL3pmcy5jCj4+ID4gKysrIGIvZ3J1Yi1jb3Jl
L2ZzL3pmcy96ZnMuYwo+PiA+IEBAIC0yMjcsNiArMjI3LDEwIEBAIHN0cnVjdCBzdWJ2b2x1bWUK
Pj4gPiAgICAgIGdydWJfdWludDY0X3QgdHhnOwo+PiA+ICAgICAgZ3J1Yl91aW50NjRfdCBhbGdv
Owo+PiA+ICAgIH0gKmtleXJpbmc7Cj4+ID4gKwo+PiA+ICsgIHN0cnVjdCBncnViX3pmc19kYXR0
b19rZXkga2V5X2RhdHRvOwo+PiA+ICsKPj4gPiArICBpbnQgaXNfZGF0dG9fZW5jcnlwdGVkOwo+
PiA+ICB9Owo+Pgo+PiBEbyB3ZSByZWFsbHkgbmVlZCB0byBjYWxsIHRoaXMgImRhdHRvIFpGUyBl
bmNyeXB0aW9uIj8gSXQncyBiZWVuIGEKPj4gd2hpbGUgc2luY2UgSSB3YXMgZW5nYWdlZCBpbiBP
cGVuWkZTIGRldmVsb3BtZW50LCBidXQgSSdtIHByZXR0eSBzdXJlCj4+IGl0J3Mgc3RpbGwgdGhl
IHN0YW5kYXJkIFpGUyBuYXRpdmUgZW5jcnlwdGlvbiBmb3IgT3BlblpGUy4KPgo+IFdlIG5lZWQg
dG8gY2FsbCBpdCBzb21ldGhpbmcuIFRoZXJlIGFyZSAyIHdheXMgb2YgZW5jcnlwdGluZzogT3Jh
Y2xlIGFuZCBEYXR0by4gQW5kIHdlIG5lZWQgdG8gZGlzdGluZ3Vpc2ggdGhlbiBzb21laG93LiBH
aXZlbiB0aGF0ICJkYXR0byIgaXMgcGFydCBvZiBpdHMgZmVhdHVyZSBuYW1lIEkgdGhvdWdodCBp
dCdzIGEgZ29vZCBwb3NzaWJpbGl0eSBmb3IgbmFtaW5nIGl0IGluIHRoaXMgcGF0Y2guCgpZZWFo
LCB0aGlzIGlzIHByb2JhYmx5IGZpbmUsIGJ1dCBpdCBzaG91bGQgYmUgbm90ZWQgc29tZWhvdyB0
aGF0IHRoaXMKaXMgdGhlIE9wZW5aRlMgZW5jcnlwdGlvbiBmZWF0dXJlLgoKCgotLSAK55yf5a6f
44Gv44GE44Gk44KC5LiA44Gk77yBLyBBbHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
