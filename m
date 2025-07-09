Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E301FC83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:55:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTO2-0005Tv-Pu; Wed, 09 Jul 2025 07:54:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZTNo-0005PT-Vx
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:54:45 -0400
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZTNl-0007cq-TB
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:54:40 -0400
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-40abe6f8f08so4392138b6e.0
 for <grub-devel@gnu.org>; Wed, 09 Jul 2025 04:54:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752062076; x=1752666876; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ih5cWAQS+N59ujCXauSPdFlVYXa1tQ9ZRYOPSv9Ggjg=;
 b=VwY/xnxVyVdM8CmVGwsH962jyLiQwqSKiW0t4FDaEA202SnN46tfHZhwreEwz80PN8
 358VJC0QzmxYqJLlZDIoq1mDtXLAzqYZWc3blD5z6iBIq8qQe0VMCLoVksNwbX4OMqhg
 dB9kvPUhDQZlH1/IDPaiIMTdoj2HnITYtXZYo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752062076; x=1752666876;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ih5cWAQS+N59ujCXauSPdFlVYXa1tQ9ZRYOPSv9Ggjg=;
 b=a8a58P2L6YA2oknTmyN2anvtMXsosrqokbY5waJ7QzryHxqbYWMGF+cUsWiCZG1AWx
 ExQsR1cYRoKGhL+UBInvpmEtTSKE4pF4MHX30qdKIUmPhU037nEm2Ey+1gRXKH87xpsM
 PI2IN2WDe8ZGzJ2r/6+ByRplCnrJTbD64f/70LwDmJSBov/NjA/a7P85MorIDNOaCSFa
 u4T8xkX787HrdLmVLCg6ALUUPPdZmc/pQppzySezUhhoIaVYpX9EmfLg5aWJVBvpf7Zm
 dM5GamjwD1kNu/cFRvxkMQnRjPiI3AOoLvhnUki051Vr91yK997Cyk1KmHeND2HU1Dt8
 +0CQ==
X-Gm-Message-State: AOJu0YwSqrQFD/ENbXdG4PGn129LmOs5KmxrjZVB95quI71dx5cdyGlz
 WxUINlzL4kaYGt+LMU3gWC/IiMYIs4/E1nF0HJcFKTm1wEdox44tLmc+rzGQfP0B5rydot3oYtZ
 mfAdRD8Yp7ggUjNjnK4MhOj0XRep8rjuex434D9l/vgiEM7E/4DU6/ihMFQ==
X-Gm-Gg: ASbGncs/sm7yu/Ye12V394KXV9MoULblrIII9Nt8Xm9VBXS02raU+rarXEp4Tlp904/
 pVLxk1MCS87V/2GFIOfNeUCua1INlUuEslgppGfetznLPmECWYwvmaRwPSB1BXCxJFnfOB7RX7s
 68Ce40HMlXnZDDEZgFppuxmmW+xDj4wKVgz9EQnWmFKg==
X-Google-Smtp-Source: AGHT+IGl53oHRMKH56p8LQfrTJRC5VXK8aAfhpiQWIuKflJvRp5oHrc4SrVMJ0pUfnChqtVPbk05TRlrZAUatVqxtqU=
X-Received: by 2002:a05:6808:ecb:b0:406:4e0c:9aaa with SMTP id
 5614622812f47-412baec024amr1468184b6e.14.1752062075752; Wed, 09 Jul 2025
 04:54:35 -0700 (PDT)
MIME-Version: 1.0
References: <20250708104340.20020-1-frediano.ziglio@cloud.com>
 <20250708104340.20020-4-frediano.ziglio@cloud.com>
 <CACHz=ZgHrePMvGy=+CLVDV9YktKyiXFBLoJ_LbUO7SQZsfFLaA@mail.gmail.com>
 <CAG7k0Erym4daecELsOzATTTjezB85NNv4Y1kabTNKTGpa3cDDw@mail.gmail.com>
In-Reply-To: <CAG7k0Erym4daecELsOzATTTjezB85NNv4Y1kabTNKTGpa3cDDw@mail.gmail.com>
Date: Wed, 9 Jul 2025 12:54:24 +0100
X-Gm-Features: Ac12FXwH2w6bSLMo15Vlw2VisGke5hXnjR5z1snKb8FmumtX6IevHLhFoDNGdGk
Message-ID: <CACHz=Zjmqf2oUBK66bTi5DV-HDrH9YTvODBkv0nnKzh4dAeJEw@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] arm64/xen: Allows to use xen_hypervisor and
 xen_module on x86_64-efi
To: Ross Lagerwall <ross.lagerwall@citrix.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::229;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oi1-x229.google.com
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
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKdWwgOSwgMjAyNSBhdCAxMDo1NOKAr0FNIFJvc3MgTGFnZXJ3YWxsCjxyb3NzLmxh
Z2Vyd2FsbEBjaXRyaXguY29tPiB3cm90ZToKPgo+IE9uIFdlZCwgSnVsIDksIDIwMjUgYXQgMTA6
MzXigK9BTSBGcmVkaWFubyBaaWdsaW8gdmlhIEdydWItZGV2ZWwKPiA8Z3J1Yi1kZXZlbEBnbnUu
b3JnPiB3cm90ZToKPiA+Cj4gPiBPbiBUdWUsIEp1bCA4LCAyMDI1IGF0IDExOjQz4oCvQU0gRnJl
ZGlhbm8gWmlnbGlvCj4gPiA8ZnJlZGlhbm8uemlnbGlvQGNsb3VkLmNvbT4gd3JvdGU6Cj4gPiA+
Cj4gPiA+IENvbXBpbGUgZm9yIHg4Nl82NCBFRkkgYXJjaGl0ZWN0dXJlLgo+ID4gPiBEbyBub3Qg
ZmlsbCBkZXZpY2UgdHJlZSwgbm90IHByZXNlbnQgZm9yIHRoaXMgYXJjaGl0ZWN0dXJlLgo+ID4g
Pgo+ID4gPiBTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWdsaW8gPGZyZWRpYW5vLnppZ2xpb0Bj
bG91ZC5jb20+Cj4gPiA+IC0tLQo+ID4gPiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAg
ICAgIHwgIDIgKysKPiA+ID4gIGdydWItY29yZS9sb2FkZXIvYXJtNjQveGVuX2Jvb3QuYyB8IDEz
ICsrKysrKysrKysrKysKPiA+ID4gIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKQo+
ID4gPgo+ID4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1
Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gPiA+IGluZGV4IDI0ZThjODQzNy4uYmIwOTFlNTQ5
IDEwMDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKPiA+ID4gKysr
IGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gPiA+IEBAIC0xODQ4LDcgKzE4NDgsOSBA
QCBtb2R1bGUgPSB7Cj4gPiA+ICBtb2R1bGUgPSB7Cj4gPiA+ICAgIG5hbWUgPSB4ZW5fYm9vdDsK
PiA+ID4gICAgYXJtNjQgPSBsb2FkZXIvYXJtNjQveGVuX2Jvb3QuYzsKPiA+ID4gKyAgeDg2XzY0
X2VmaSA9IGxvYWRlci9hcm02NC94ZW5fYm9vdC5jOwo+ID4KPiA+IE5vdGUgdGhhdCBpbiBjYXNl
IHRoaXMgc2VyaWVzIGlzIGFjY2VwdGVkIHRoZSBmaWxlIHdvdWxkIGJlIGJldHRlcgo+ID4gbW92
ZWQgb3V0IG9mICJhcm02NCIgZGlyZWN0b3J5Lgo+ID4KPgo+IEl0IGZlZWxzIGxpa2UgdGhlcmUg
aXMgbm90IHRoYXQgbXVjaCBjb2RlIHNoYXJlZCBiZXR3ZWVuIHRoZSBBUk02NCBhbmQKPiB4ODZf
NjQgaW1wbGVtZW50YXRpb25zIG90aGVyIHRoYW4gdGhlIGhpZ2ggbGV2ZWwgY29tbWFuZCBuYW1l
cwo+ICh4ZW5faHlwZXJ2aXNvciAvIHhlbl9tb2R1bGUpLiBJIHdvbmRlciBpZiBpdCB3b3VsZCBi
ZSBjbGVhbmVyIHRvCj4gaW5zdGVhZCBoYXZlIGEgc2VwYXJhdGUgaW1wbGVtZW50YXRpb24gZm9y
IHg4Nl82NCB3aGlsZSBzdGlsbCB1c2luZyB0aGUKPiBzYW1lIGNvbW1hbmQgbmFtZXM/Cj4KCkxv
b2tpbmcgYXQgdGhlIGVuZCBvZiB0aGlzIHNlcmllcyBpdCBsb29rcyBsaWtlIDcwLTgwJSBvZiB0
aGUgY29kZQp3b3VsZCBiZSBkdXBsaWNhdGVkLgpJTU8gaXQgd291bGQgYmUgYmV0dGVyIHRvIGhh
dmUgY29tbW9uIGNvZGUgY2FsbGluZyBzcGVjaWZpYyBhcmNoaXRlY3R1cmUgcGFydHMuCgo+IFJv
c3MKCkZyZWRpYW5vCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
