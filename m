Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D9E50CFC267
	for <grub-devel@archiver.kernel.org>; Tue, 15 Oct 2024 05:24:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0a2Y-0000iu-Op; Tue, 15 Oct 2024 01:24:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t0a2U-0000hM-Sv
 for grub-devel@gnu.org; Tue, 15 Oct 2024 01:24:11 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t0a2S-0004G2-NK
 for grub-devel@gnu.org; Tue, 15 Oct 2024 01:24:10 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4311bb9d4beso32664575e9.3
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 22:24:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1728969846; x=1729574646; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=ltLsezWziukbMK/3Wfji1/ZraEK/RIArlaLUmEtXC8w=;
 b=S/BtFeB62ntGXT5Doc9AZdiyzb2Ugjl6fy6xYkiowOxhXxZDxzuRq5lznne39al+c0
 Cf6AaTukM6rbClUITljtWU2giv/ddHgWddB1zjjfkrJP3A9BNFAp4TcJmNqneyGZ7frh
 cG5EKtV2t74WOmsHIeHtULdfXIT9nvKCrXU87XhYIniQYR1p+C3Ivzt/tF+pPWARRrbe
 6ui91ZaU91c4mjEobfzELWK50ZcY58IG87sLtcoKSUMTaFz/+AmX4SvxZw4C2xU6GbNR
 83RUFp8+1RHorXX4BD3Rx1hdqM8uj/iXFmry638dlTUShWRqagyiWqCkZ9tnVTGf7uxH
 +VWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728969846; x=1729574646;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ltLsezWziukbMK/3Wfji1/ZraEK/RIArlaLUmEtXC8w=;
 b=Ueojjt2rFGSKugXpjDp4JAu1skeNtwJrO0/AlJBgSz0PHfV/3ICEbF8TEtAUkMruUb
 pKinPl58KYHf6FDnu5XvlXyMlLppocl364fKy1We0Lu/BuFnV6wwyiekgVV1oCbNeQzW
 tNN5Gig7fvPz8UAUJHfoxxJUuJckwR9QTXXY5I7c3FV1kC2+YLQSqWr6ULOXqIwqOAbB
 AV5YRhUrFBDN6fDMS0MuGD//eMt/IKlXMSQ40+RqAgE3pxaW5KrWYhcRvqWy9h0VcFRi
 8DVIJ5T6aGDDyFrPFK5UhnbawNQWe9Ym2Uga38T3vrpHzNQk0kxV2RuJ1SlpqX4OhpL0
 MWYA==
X-Gm-Message-State: AOJu0YxsVxHjjJJe3yBrzNSo+NApqrA6LQUZtNYbj3paXeLW74sZfptK
 DyUWpYAx5FxTbYyKuQ+PHZkKGcE5tqtOGrYnHzXmSDr9Hu4vHnMaIoUxNs11/SlUhweP/+Yar1M
 t
X-Google-Smtp-Source: AGHT+IEwWQPsD/YB9a/XM9O8aHbNQg0jmyUGm1nQec7WeYdCAjpflL+IQLRZPPEGDSlK933K+62vIQ==
X-Received: by 2002:a05:600c:468b:b0:42f:823d:dddd with SMTP id
 5b1f17b1804b1-431256099e0mr74659505e9.27.1728969845554; 
 Mon, 14 Oct 2024 22:24:05 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-1762-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:1762:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4313f6c5d22sm6515535e9.40.2024.10.14.22.24.03
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Oct 2024 22:24:05 -0700 (PDT)
Date: Tue, 15 Oct 2024 13:23:58 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v3 08/16] normal: Add fw_path variable (revised)
Message-ID: <5f6i6yz3izeai6jeznpe3n35s2tcale2sgg25zrrfctdjb3ndu@p6pbhieyzgby>
References: <20241010214334.1749167-1-lsandova@redhat.com>
 <20241010214334.1749167-9-lsandova@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241010214334.1749167-9-lsandova@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mchang@suse.com; helo=mail-wm1-x332.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMTAsIDIwMjQgYXQgMDM6NDM6MjZQTSBHTVQsIExlbyBTYW5kb3ZhbCB3cm90
ZToKPiBGcm9tOiBQYXVsbyBGbGFiaWFubyBTbW9yaWdvIDxwZnNtb3JpZ29AYnIuaWJtLmNvbT4K
PiAKPiBUaGlzIHBhdGNoIG1ha2VzIGdydWIgbG9vayBmb3IgaXRzIGNvbmZpZyBmaWxlIG9uIGVm
aSB3aGVyZSB0aGUgYXBwIHdhcwo+IGZvdW5kLiBJdCB3YXMgb3JpZ2luYWxseSB3cml0dGVuIGJ5
IE1hdHRoZXcgR2FycmV0dCwgYW5kIGFkYXB0ZWQgdG8gZml4IHRoZQo+ICJObyBtb2R1bGVzIGFy
ZSBsb2FkZWQgb24gZ3J1YjIgbmV0d29yayBib290IiBpc3N1ZToKPiAKPiBodHRwczovL2J1Z3pp
bGxhLnJlZGhhdC5jb20vc2hvd19idWcuY2dpP2lkPTg1NzkzNgo+IAo+IFNpZ25lZC1vZmYtYnk6
IFBhdWxvIEZsYWJpYW5vIFNtb3JpZ28gPHBmc21vcmlnb0Bici5pYm0uY29tPgo+IFNpZ25lZC1v
ZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxyaGFyd29vZEByZWRoYXQuY29tPgo+IC0tLQo+ICBncnVi
LWNvcmUva2Vybi9tYWluLmMgICB8IDEzICsrKysrKy0tLS0tLS0KPiAgZ3J1Yi1jb3JlL25vcm1h
bC9tYWluLmMgfCAyNSArKysrKysrKysrKysrKysrKysrKysrKystCj4gIDIgZmlsZXMgY2hhbmdl
ZCwgMzAgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2tlcm4vbWFpbi5jIGIvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gaW5kZXggNzMxYzA3
YzI5Li40NjNkYWZkYmEgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vbWFpbi5jCj4gQEAgLTEyOCwxNiArMTI4LDE1IEBAIGdydWJfc2V0
X3ByZWZpeF9hbmRfcm9vdCAodm9pZCkKPiAgCj4gICAgZ3J1Yl9tYWNoaW5lX2dldF9ib290bG9j
YXRpb24gKCZmd2RldmljZSwgJmZ3cGF0aCk7Cj4gIAo+IC0gIGlmIChmd2RldmljZSkKPiArICBp
ZiAoZndkZXZpY2UgJiYgZndwYXRoKQo+ICAgICAgewo+IC0gICAgICBjaGFyICpjbWRwYXRoOwo+
ICsgICAgICBjaGFyICpmd19wYXRoOwo+ICAKPiAtICAgICAgY21kcGF0aCA9IGdydWJfeGFzcHJp
bnRmICgiKCVzKSVzIiwgZndkZXZpY2UsIGZ3cGF0aCA/IDogIiIpOwo+IC0gICAgICBpZiAoY21k
cGF0aCkKPiArICAgICAgZndfcGF0aCA9IGdydWJfeGFzcHJpbnRmICgiKCVzKS8lcyIsIGZ3ZGV2
aWNlLCBmd3BhdGgpOwo+ICsgICAgICBpZiAoZndfcGF0aCkKPiAgCXsKPiAtCSAgZ3J1Yl9lbnZf
c2V0ICgiY21kcGF0aCIsIGNtZHBhdGgpOwo+IC0JICBncnViX2Vudl9leHBvcnQgKCJjbWRwYXRo
Iik7Cj4gLQkgIGdydWJfZnJlZSAoY21kcGF0aCk7Cj4gKwkgIGdydWJfZW52X3NldCAoImZ3X3Bh
dGgiLCBmd19wYXRoKTsKPiArCSAgZ3J1Yl9mcmVlIChmd19wYXRoKTsKCgpJIGJlbGlldmUgJGNt
ZHBhdGggaXMgYW4gaW1wb3J0YW50IGFuZCB3ZWxsLWtub3duIHB1YmxpYyB2YXJpYWJsZS4gSXQg
aXMKb2ZmaWNpYWxseSBkb2N1bWVudGVkIFsxXSwgYW5kIHRoZXJlZm9yZSwgaXQgc2hvdWxkbid0
IGJlIHJlbW92ZWQgb3IKcmVuYW1lZCB3aXRob3V0IGZvcm1hbCBub3RpY2UuCgpBIHF1aWNrIGdv
b2dsZSBzZWFyY2ggWzJdIHNob3dzIG1hbnkgcmVmZXJlbmNlcyB0byAkY21kcGF0aCwgYW5kIG1h
bnkKY3VzdG9tIGdydWIgc2NyaXB0cyB3b3VsZCByZWx5IG9uIGl0IHRvIGZ1bmN0aW9uIHByb3Bl
cmx5LgoKSU1ITyByZW1vdmluZyBvciByZW5hbWluZyBpdCB3b3VsZCBpbnRyb2R1Y2UgYSBicmVh
a2luZyBjaGFuZ2UuIEFkZGluZwokZndfcGF0aCB3b3VsZCBiZSBmaW5lLCBidXQgaXQncyB1bmNs
ZWFyIHRvIG1lIHdoeSB0aGF0IHdvdWxkIGJlCm5lY2Vzc2FyeSBlaXRoZXIuCgpbMV0KaHR0cHM6
Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9ncnViL21hbnVhbC9ncnViL2h0bWxfbm9kZS9jbWRwYXRo
Lmh0bWwKClsyXQpodHRwczovL3dpa2kuYXJjaGxpbnV4Lm9yZy90aXRsZS9HUlVCL1RpcHNfYW5k
X3RyaWNrcwpodHRwczovL3N1cGVydXNlci5jb20vcXVlc3Rpb25zLzE3NTc1MjYvZ2V0LWRldmlj
ZS1wYXJ0LW9mLWEtZmlsZS1wYXRoLXdpdGhpbi1ncnViLWNmZwpodHRwczovL2dpdGh1Yi5jb20v
b3BlbmNvbXB1dGVwcm9qZWN0L29uaWUvYmxvYi9tYXN0ZXIvYnVpbGQtY29uZmlnL3NjcmlwdHMv
bWstZ3J1Yi1lZmktaW1hZ2UKaHR0cHM6Ly9zdGFja292ZXJmbG93LmNvbS9xdWVzdGlvbnMvMzUy
Njk5NDMvaG93LWRvZXMtdGhlLWdydWItMi11ZWZpLWxvYWRlci1rbm93LXdoZXJlLXRvLWxvb2st
Zm9yLXRoZS1jb25maWd1cmF0aW9uLWZpbGUtbwoKVGhhbmtzLApNaWNoYWVsCgo+ICAJfQo+ICAg
ICAgfQo+ICAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMgYi9ncnViLWNv
cmUvbm9ybWFsL21haW4uYwo+IGluZGV4IGQzZjUzZDkzZC4uMDhmNDhjNzFkIDEwMDY0NAo+IC0t
LSBhL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCj4gKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9tYWlu
LmMKPiBAQCAtMzM5LDcgKzMzOSwzMCBAQCBncnViX2NtZF9ub3JtYWwgKHN0cnVjdCBncnViX2Nv
bW1hbmQgKmNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gICAgICAgIC8qIEd1ZXNzIHRo
ZSBjb25maWcgZmlsZW5hbWUuIEl0IGlzIG5lY2Vzc2FyeSB0byBtYWtlIENPTkZJRyBzdGF0aWMs
Cj4gIAkgc28gdGhhdCBpdCB3b24ndCBnZXQgYnJva2VuIGJ5IGxvbmdqbXAuICAqLwo+ICAgICAg
ICBjaGFyICpjb25maWc7Cj4gLSAgICAgIGNvbnN0IGNoYXIgKnByZWZpeDsKPiArICAgICAgY29u
c3QgY2hhciAqcHJlZml4LCAqZndfcGF0aDsKPiArCj4gKyAgICAgIGZ3X3BhdGggPSBncnViX2Vu
dl9nZXQgKCJmd19wYXRoIik7Cj4gKyAgICAgIGlmIChmd19wYXRoKQo+ICsJewo+ICsJICBjb25m
aWcgPSBncnViX3hhc3ByaW50ZiAoIiVzL2dydWIuY2ZnIiwgZndfcGF0aCk7Cj4gKwkgIGlmIChj
b25maWcpCj4gKwkgICAgewo+ICsJICAgICAgZ3J1Yl9maWxlX3QgZmlsZTsKPiArCj4gKwkgICAg
ICBmaWxlID0gZ3J1Yl9maWxlX29wZW4gKGNvbmZpZywgR1JVQl9GSUxFX1RZUEVfQ09ORklHKTsK
PiArCSAgICAgIGlmIChmaWxlKQo+ICsJCXsKPiArCQkgIGdydWJfZmlsZV9jbG9zZSAoZmlsZSk7
Cj4gKwkJICBncnViX2VudGVyX25vcm1hbF9tb2RlIChjb25maWcpOwo+ICsJCX0KPiArICAgICAg
ICAgICAgICBlbHNlCj4gKyAgICAgICAgICAgICAgICB7Cj4gKyAgICAgICAgICAgICAgICAgIC8q
ICBJZ25vcmUgYWxsIGVycm9ycy4gICovCj4gKyAgICAgICAgICAgICAgICAgIGdydWJfZXJybm8g
PSAwOwo+ICsgICAgICAgICAgICAgICAgfQo+ICsJICAgICAgZ3J1Yl9mcmVlIChjb25maWcpOwo+
ICsJICAgIH0KPiArCX0KPiAgCj4gICAgICAgIHByZWZpeCA9IGdydWJfZW52X2dldCAoInByZWZp
eCIpOwo+ICAgICAgICBpZiAocHJlZml4KQo+IC0tIAo+IDIuNDYuMgo+IAo+IAo+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
