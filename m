Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3CAED6D25C
	for <grub-devel@archiver.kernel.org>; Fri, 29 Nov 2024 06:50:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGuon-0003Eq-AN; Fri, 29 Nov 2024 01:49:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tGuol-0003Ed-9V
 for grub-devel@gnu.org; Fri, 29 Nov 2024 01:49:31 -0500
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tGuoi-0006W4-TH
 for grub-devel@gnu.org; Fri, 29 Nov 2024 01:49:30 -0500
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-53df1d1b6f8so1745923e87.3
 for <grub-devel@gnu.org>; Thu, 28 Nov 2024 22:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1732862966; x=1733467766; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=8xWLMpaRnbuu4ZAVaQgQVDgQUx18O5B86bVCqaF2T6Q=;
 b=RCMFxHV0wCJofIuPQnhuhkHwvjoVvwcWI6vl7oeTy2EkDflCRgxGxD9ttHhJ+56YTT
 6mppxgpNUY2DMC1VwvLZ4naqXWJTbFmTvRrz/jxPyoBg8AMkq2N85ebsDCtgi5QDvvYR
 pbq90MZO62q+z1/wDgrPRcKWzIncyOJ/iofI25B8aBomEfz/JlVrlDi7KN7f7hlwP8Ju
 fpR+SF32MNAXpHa0bfqSH4mXnRRaqVaMrF47/JEFwAQLPFFYBdzv3GFBYlyoJlHAnTae
 EuVJ2LizzAj3EjG0aPqW3+Fur8q4t6SHGgT/65V19IhMvGFVAgTepaEeLTQaMT2ki2O9
 kGmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1732862966; x=1733467766;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8xWLMpaRnbuu4ZAVaQgQVDgQUx18O5B86bVCqaF2T6Q=;
 b=as3u1UjR4OtDbAPsjIln+Oie0mzk1kCEckSad/jIQQoa5AUEXGxxf/kFVuFB1bhfki
 K7LSubpxHuvRIsSdZvyWcs5ItuHblCuOJk4nAnYb6Vclvrfb2MUp3zDTd91zGFlPF/eV
 wakBYkkL52mI2ZnBQP/a1poz9ARIUt2UiZn26gkh0zWdo4jlGZ9oAQx5blRkBMFpRRj6
 YbZ/c7ZfCmFmyuTOGqmdP3mxjmdIay/wbgFc/HQTFDgLXb8stVDJ1ux/S3Ytnbqof03p
 VWUR67cysbg7X/UanLcpwZLY1KC/bpNQCZRTTyRfAZWIuyl/cc4mM+rCG3Gb5faz24n1
 rGKg==
X-Gm-Message-State: AOJu0YwkOANiZakKKdBUT1XHLJiVNhUhAZJdJF6IgFcuzbm9BQlpEUqn
 sqSKZb7y3jQ/TKtth/Jig45EuGvBWq38b8FuJzjbEUyCt8xSOfrr4PrZfLXOk1g=
X-Gm-Gg: ASbGncvGIABhNUO2My7GavZQ9Z6Xp5CYF8cJEBcSFd0QnCBirWHp5c1TGjIZOJxjpj3
 eB8yM5qaYr02e1ZFst6XkPi+tvMeAAVQPBlSJfXH5E69TnX1VZqUyedWGl1xTDV2V0pYYATX1XN
 /bWvEtnpPkhj9O7NtPM1ppbK8CQLqgbeY/79nHDgue2kqoUmjNRrJYQhfysBlefxHpdKwjlqHkn
 yYdzb8fWgCf836T7wLAWy+RfCDsFgq6Zq5/JSMNJtM6zq2RRXBalSpZ5FNf+jdkuKCxvq/rX+wC
 avw+ww==
X-Google-Smtp-Source: AGHT+IFWAeZlm6rUHe/K5/FI74igSU7OwWajTasmgzGy+al+nZ5sERt5N+mkZn6eQUiFH0DH8KFNCA==
X-Received: by 2002:a05:6512:b98:b0:53d:a2e2:5877 with SMTP id
 2adb3069b0e04-53df00aa157mr6013751e87.5.1732862966140; 
 Thu, 28 Nov 2024 22:49:26 -0800 (PST)
Received: from GaryLaptop (111-240-153-151.dynamic-ip.hinet.net.
 [111.240.153.151]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7254177d4e4sm2715343b3a.86.2024.11.28.22.49.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Nov 2024 22:49:25 -0800 (PST)
Date: Fri, 29 Nov 2024 14:49:21 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v3 0/7] Enable Automatic Disk Unlock with TPM2 on ieee1275
Message-ID: <i63o45vcvjxnhe6njl3ikmagmskso5yvxptwchkte3hpordocq@hkenc4byg34g>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=glin@suse.com; helo=mail-lf1-x12d.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, dkiper@net-space.pl,
 avnish@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBOb3YgMjYsIDIwMjQgYXQgMDM6Mzk6MzlQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGVuYWJsZXMgdGhlICdBdXRvbWF0aWMgRGlz
ayBVbmxvY2sgd2l0aCBUUE0yJwo+IHN1cHBvcnQgZm9yIGllZWUxMjc1IFBvd2VyUEMgcGxhdGZv
cm1zLiBJdCBhZGRzIGEgVENHMiBkcml2ZXIgZm9yIHRoaXMKPiBwbGF0Zm9ybSwgd2hpY2ggaGFz
IHRoZSBzYW1lIEFQSSBhcyB0aGUgb25lIGZvciBFRkkuIEZ1cnRoZXIsIGl0IGFkanVzdHMKPiB0
aGUgZGVmaW5pdGlvbiBvZiBUUE0gMiByZWxhdGVkIGJpdCBmaWVsZHMgZm9yIGJpZyBlbmRpYW4g
dGFyZ2V0cy4KPiAKVGhhbmtzIGZvciBleHRlbmRpbmcgVFBNMiBzdXBwb3J0IHRvIHBwYzY0IQpS
ZXZpZXdlZC1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+IGZvciB0aGlzIHBhdGNoIHNldC4K
Cj4gUmVnYXJkcywKPiAgICBTdGVmYW4KPiAKPiB2MzoKPiAgLSBBcHBsaWVkIERhbmllbCdzIFIt
YiB0YWdzCj4gIC0gQWRkZWQgcGF0Y2hlcyAyICYgMy83IGZvciBjbGVhbmluZyB1cCBvZiBJRUVF
MTI3NV9JSEFORExFX0lOVkFMSUQKPiAgLSBVc2luZyBib29scyBpbnN0ZWFkIG9mIGludHMKPiAg
LSBGaXhlZCBjb21taXQgbWVzc2FnZXMKPiAKPiB2MjoKPiAgLSBBcHBsaWVkIEdhcnkncyBSLWIg
dGFnIHRvIDEvNQo+ICAtIFNwbGl0IHYxIDIvMiBpbnRvIDQgcGF0Y2hlcwo+ICAtIFJlZmFjdG9y
aW5nIG9mIGdydWJfaWVlZTEyNzVfdHBtX2luaXQgCj4gCj4gCj4gU3RlZmFuIEJlcmdlciAoNyk6
Cj4gICB0c3MyOiBBZGp1c3QgYml0IGZpZWxkcyBmb3IgYmlnIGVuZGlhbiB0YXJnZXRzCj4gICBp
ZWVlMTI3NS9zZXJpYWw6IENhc3QgMCB0byBwcm9wZXIgdHlwZQo+ICAgaWVlZTEyNzU6IENvbnNv
bGlkYXRlIHJlcGVhdGVkIGRlZmluaXRpb25zIG9mIElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRAo+
ICAgaWVlZTEyNzUvaWJtdnBtOiBNb3ZlIFRQTSBpbml0aWFsaXphdG9uIGZ1bmN0aW9ucyB0byBv
d24gZmlsZQo+ICAgaWVlZTEyNzUvdGNnMjogUmVmYWN0b3IgZ3J1Yl9pZWVlMTI3NV90cG1faW5p
dAo+ICAgaWVlZTEyNzUvdGNnMjogQWRkIFRDRzIgZHJpdmVyIGZvciBpZWVlMTI3NSBQb3dlclBD
IGZpcm13YXJlCj4gICB0cG0yX2tleV9wcm90ZWN0b3I6IEVuYWJsZSBidWlsZCBmb3IgcG93ZXJw
Y19pZWVlMTI3NQo+IAo+ICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAgICAgIHwg
ICAzICsKPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYyB8ICA0NiArLS0t
LS0tLQo+ICBncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYyAgICAgICAgIHwgMTU5ICsrKysr
KysrKysrKysrKysrKysrKysrKysrCj4gIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMu
aCAgICAgfCAgMzggKysrKysrCj4gIGdydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jICAg
ICAgfCAgIDggKy0KPiAgaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggICAgICB8ICAg
MSArCj4gIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0uaCAgICAgICAgICAgfCAgMzAgKysrKysK
PiAgNyBmaWxlcyBjaGFuZ2VkLCAyMzggaW5zZXJ0aW9ucygrKSwgNDcgZGVsZXRpb25zKC0pCj4g
IGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYwo+ICBjcmVh
dGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5oCj4gCj4gLS0gCj4gMi4y
NS4xCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
