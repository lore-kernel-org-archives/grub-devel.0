Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1943EEE4993
	for <grub-devel@archiver.kernel.org>; Mon, 21 Aug 2023 18:11:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qY9N9-0005uS-Tr; Mon, 21 Aug 2023 14:11:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qY9MD-0005XT-Uf
 for grub-devel@gnu.org; Mon, 21 Aug 2023 14:10:31 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qY9MB-00055Q-4Q
 for grub-devel@gnu.org; Mon, 21 Aug 2023 14:10:29 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id EEA57616FD
 for <grub-devel@gnu.org>; Mon, 21 Aug 2023 18:10:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE1EC433CA
 for <grub-devel@gnu.org>; Mon, 21 Aug 2023 18:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1692641425;
 bh=Sw7UtBTkWnIt8/N4MTeaFa92+q/FC6NALv/wVJGDjYo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=P2sPEm5UCEuzsKBqu38G80marNnSQTRBhNSRDpUebahbCfBj2Wc3+PgiRpPPUPesp
 0MAQ9UDuJovp/CkXTx1DNpZSteTNK1+omh7om9GzYscCn1StBevVEYqs/IcHmyy8Wt
 mDgAOgUhyLG48W2pYXjipxKHuX8zae1XBWWSQ9zuoCPC8pr1eulM7ZFbJBcs163l1F
 kQ3iHs4ad19hKQuK8GiiZByQABcd1kP8kiLGn8p40j5EHjn4dxpi2rTNFYqowBK3o2
 D1JTm9F6BxCvFZ3Guv25Omd6M3thc9q7U+x0LN/f7il/MGaZHA0HgjHIuMJ1MIWHJR
 gImbwtIBdhq7Q==
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-4fe457ec6e7so5341073e87.3
 for <grub-devel@gnu.org>; Mon, 21 Aug 2023 11:10:25 -0700 (PDT)
X-Gm-Message-State: AOJu0Yw7A8lS93Go+lRcxqO4+ulXj422xLahCDtfXbvbvzyj/xwWQv3a
 aphdeGaZnosB7IH+iJ7tjy4d9VLa7WCMiJDHixw=
X-Google-Smtp-Source: AGHT+IHVWOGu67wx/LKFqQdspIQpqXoL9JdKjV3xUv/DNuVS8BYCjaMqNF4xj9+kkVhcaZ+9GLz8Jw/Mb2AuQFmimps=
X-Received: by 2002:a05:6512:318d:b0:4ff:706c:f4dc with SMTP id
 i13-20020a056512318d00b004ff706cf4dcmr6477304lfe.52.1692641423384; Mon, 21
 Aug 2023 11:10:23 -0700 (PDT)
MIME-Version: 1.0
References: <20230803132409.2259897-1-ardb@kernel.org>
In-Reply-To: <20230803132409.2259897-1-ardb@kernel.org>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 21 Aug 2023 20:10:12 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
Message-ID: <CAMj1kXEkRSZvd-txte735EZSaB2ff-_Kh+TyYJSEmik=+kMDNg@mail.gmail.com>
Subject: Re: [PATCH] loader/i386/linux: Prefer entry in long mode when booting
 via EFI
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, 
 Julian Andres Klode <julian.klode@canonical.com>
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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

T24gVGh1LCAzIEF1ZyAyMDIzIGF0IDE1OjI0LCBBcmQgQmllc2hldXZlbCA8YXJkYkBrZXJuZWwu
b3JnPiB3cm90ZToKPgo+IFRoZSB4ODZfNjQgTGludXgga2VybmVsIGNhbiBiZSBib290ZWQgaW4g
MzItYml0IG1vZGUsIGluIHdoaWNoIGNhc2UgdGhlCj4gc3RhcnR1cCBjb2RlIGNyZWF0ZXMgYSBz
ZXQgb2YgcHJlbGltaW5hcnkgcGFnZSB0YWJsZXMgdGhhdCBtYXAgdGhlIGZpcnN0Cj4gMUdpQiBv
ZiBwaHlzaWNhbCBtZW1vcnkgMToxLCBhbmQgZW5hYmxlcyBwYWdpbmcuIFRoaXMgaXMgYSBwcmVy
ZXF1aXNpdGUKPiBmb3IgNjQtYml0IGV4ZWN1dGlvbiwgYW5kIGNhbiB0aGVyZWZvcmUgb25seSBi
ZSBpbXBsZW1lbnRlZCBpbiAzMi1iaXQKPiBjb2RlLgo+Cj4gVGhlIHg4Nl82NCBMaW51eCBrZXJu
ZWwgY2FuIGFsc28gYmUgYm9vdGVkIGluIDY0LWJpdCBtb2RlIGRpcmVjdGx5OiB0aGlzCj4gaW1w
bGllcyB0aGF0IHBhZ2luZyBpcyBhbHJlYWR5IGVuYWJsZWQsIGFuZCBpdCBpcyB0aGUgcmVzcG9u
c2liaWxpdHkgb2YKPiB0aGUgYm9vdGxvYWRlciB0byBlbnN1cmUgdGhhdCB0aGUgdGhlIGFjdGl2
ZSBwYWdlIHRhYmxlcyBjb3ZlciB0aGUKPiBlbnRpcmUgbG9hZGVkIGltYWdlLCBpbmNsdWRpbmcg
aXRzIEJTUyBzcGFjZSwgdGhlIHNpemUgb2Ygd2hpY2ggaXMKPiBkZXNjcmliZWQgaW4gdGhlIGlt
YWdlJ3Mgc2V0dXAgaGVhZGVyLgo+Cj4gR2l2ZW4gdGhhdCB0aGUgRUZJIHNwZWMgbWFuZGF0ZXMg
ZXhlY3V0aW9uIGluIGxvbmcgbW9kZSBmb3IgeDg2XzY0LCBhbmQKPiBzdGlwdWxhdGVzIHRoYXQg
YWxsIHN5c3RlbSBtZW1vcnkgaXMgbWFwcGVkIDE6MSwgdGhlIExpbnV4L3g4Ngo+IHJlcXVpcmVt
ZW50cyBmb3IgNjQtYml0IGVudHJ5IGNhbiBiZSBtZXQgdHJpdmlhbGx5IHdoZW4gYm9vdGluZyBv
bgo+IHg4Nl82NCB2aWEgRUZJLiBTbyBlbnRlciB2aWEgdGhlIDY0LWJpdCBlbnRyeXBvaW50IGlu
IHRoaXMgY2FzZS4KPgo+IFRoaXMgaW52b2x2ZXMgaW5zcGVjdGluZyB0aGUgeGxvYWRmbGFncyBm
aWVsZCBpbiB0aGUgc2V0dXAgaGVhZGVyIHRvCj4gY2hlY2sgd2hldGhlciB0aGUgNjQtYml0IGVu
dHJ5cG9pbnQgaXMgc3VwcG9ydGVkLiBUaGlzIGZpZWxkIHdhcwo+IGludHJvZHVjZWQgaW4gTGlu
dXggdmVyc2lvbiB2My44IChlYXJseSAyMDEzKQo+Cj4gVGhpcyBjaGFuZ2UgZW5zdXJlcyB0aGF0
IGFsbCBFRkkgZmlybXdhcmUgdGFibGVzIGFuZCBvdGhlciBhc3NldHMgcGFzc2VkCj4gYnkgdGhl
IGZpcm13YXJlIG9yIGJvb3Rsb2FkZXIgaW4gbWVtb3J5IHJlbWFpbiBtYXBwZWQgYW5kIGFjY2Vz
c2libGUKPiB0aHJvdWdob3V0IHRoZSBlYXJseSBzdGFydHVwIGNvZGUuIChOb3RlIHRoYXQgTGlu
dXgncyAzMi1iaXQgc3RhcnR1cAo+IGNvZGUgY3JlYXRlcyBtdWx0aXBsZSBzaGFkb3cgbWFwcGlu
Z3Mgb2YgdGhlIGZpcnN0IDFHaUIgb2YgcGh5c2ljYWwKPiBtZW1vcnkgdXAgdG8gdGhlIDQgR2lC
IG1hcmsgc28gYW55dGhpbmcgdGhhdCByZXNpZGVzIHRoZXJlIGJlY29tZXMKPiBpbmFjY2Vzc2li
bGUgdW50aWwgdGhlIDY0LWJpdCBzdGFydHVwIGNvZGUgcmVwbGFjZXMgdGhlIHByZWxpbWluYXJ5
Cj4gbWFwcGluZ3Mgd2l0aCBtb3JlIGFjY3VyYXRlIG9uZXMpCj4KPiBBdm9pZGluZyB0aGUgZHJv
cCBvdXQgb2YgbG9uZyBtb2RlIHdpbGwgYWxzbyBiZSBuZWVkZWQgdG8gc3VwcG9ydAo+IHVwY29t
aW5nIENQVSBkZXNpZ25zIHRoYXQgbm8gbG9uZ2VyIGltcGxlbWVudCAzMi1iaXQgbW9kZSBhdCBh
bGwgKGFzCj4gcmVjZW50bHkgYW5ub3VuY2VkIGJ5IEludGVsIFswXSkKPgo+IFswXSBodHRwczov
L3d3dy5pbnRlbC5jb20vY29udGVudC93d3cvdXMvZW4vZGV2ZWxvcGVyL2FydGljbGVzL3RlY2hu
aWNhbC9lbnZpc2lvbmluZy1mdXR1cmUtc2ltcGxpZmllZC1hcmNoaXRlY3R1cmUuaHRtbAo+Cj4g
Q2M6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gQ2M6IEp1bGlhbiBB
bmRyZXMgS2xvZGUgPGp1bGlhbi5rbG9kZUBjYW5vbmljYWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6
IEFyZCBCaWVzaGV1dmVsIDxhcmRiQGtlcm5lbC5vcmc+CgpQaW5nPwoKPiAtLS0KPiAgZ3J1Yi1j
b3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgfCAxMiArKysrKysrKysrKysKPiAgaW5jbHVkZS9ncnVi
L2kzODYvbGludXguaCAgICAgfCAxNSArKysrKysrKysrKysrLS0KPiAgMiBmaWxlcyBjaGFuZ2Vk
LCAyNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9sb2FkZXIvaTM4Ni9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMK
PiBpbmRleCA5OTc2NDdhMzMzMjZlZWI4Li5hODNjYzUyYTY1NmQ1ODdiIDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51eC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9p
Mzg2L2xpbnV4LmMKPiBAQCAtNjI0LDYgKzYyNCwxOCBAQCBncnViX2xpbnV4X2Jvb3QgKHZvaWQp
Cj4gICAgfQo+ICAjZW5kaWYKPgo+ICsjaWYgZGVmaW5lZCAoR1JVQl9NQUNISU5FX0VGSSkgJiYg
ZGVmaW5lZCAoX194ODZfNjRfXykKPiArICBpZiAoZ3J1Yl9sZV90b19jcHUxNiAoY3R4LnBhcmFt
cy0+dmVyc2lvbikgPj0gMHgwMjBjICYmCj4gKyAgICAgIChsaW51eF9wYXJhbXMueGxvYWRmbGFn
cyAmIExJTlVYX1g4Nl9YTEZfS0VSTkVMXzY0KSAhPSAwKQo+ICsgICAgewo+ICsgICAgICBzdHJ1
Y3QgZ3J1Yl9yZWxvY2F0b3I2NF9lZmlfc3RhdGUgc3RhdGU2NDsKPiArCj4gKyAgICAgIHN0YXRl
NjQucnNpID0gY3R4LnJlYWxfbW9kZV90YXJnZXQ7Cj4gKyAgICAgIHN0YXRlNjQucmlwID0gY3R4
LnBhcmFtcy0+Y29kZTMyX3N0YXJ0ICsgTElOVVhfWDg2X1NUQVJUVVA2NF9PRkZTRVQ7Cj4gKyAg
ICAgIHJldHVybiBncnViX3JlbG9jYXRvcjY0X2VmaV9ib290IChyZWxvY2F0b3IsIHN0YXRlNjQp
Owo+ICsgICAgfQo+ICsjZW5kaWYKPiArCj4gICAgLyogRklYTUUuICAqLwo+ICAgIC8qICBhc20g
dm9sYXRpbGUgKCJsaWR0ICUwIiA6IDogIm0iIChpZHRfZGVzYykpOyAqLwo+ICAgIHN0YXRlLmVi
cCA9IHN0YXRlLmVkaSA9IHN0YXRlLmVieCA9IDA7Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9pMzg2L2xpbnV4LmggYi9pbmNsdWRlL2dydWIvaTM4Ni9saW51eC5oCj4gaW5kZXggMGZkNmUx
MjEyZmQyZmE4Ni4uZDRiNTUwODY5NTM0ZTI1NSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIv
aTM4Ni9saW51eC5oCj4gKysrIGIvaW5jbHVkZS9ncnViL2kzODYvbGludXguaAo+IEBAIC02OSw2
ICs2OSwxNiBAQAo+ICAjZGVmaW5lIEdSVUJfTElOVVhfT0ZXX1NJR05BVFVSRSAgICAgICBcCj4g
ICAgKCcgJyA8PCAyNCB8ICdXJyA8PCAxNiB8ICdGJyA8PCA4IHwgJ08nKQo+Cj4gKyNkZWZpbmUg
TElOVVhfWDg2X1hMRl9LRVJORUxfNjQgICAgICAgICAgICAgICAgICAgICAgICAoMTw8MCkKPiAr
I2RlZmluZSBMSU5VWF9YODZfWExGX0NBTl9CRV9MT0FERURfQUJPVkVfNEcgICAoMTw8MSkKPiAr
I2RlZmluZSBMSU5VWF9YODZfWExGX0VGSV9IQU5ET1ZFUl8zMiAgICAgICAgICAoMTw8MikKPiAr
I2RlZmluZSBMSU5VWF9YODZfWExGX0VGSV9IQU5ET1ZFUl82NCAgICAgICAgICAoMTw8MykKPiAr
I2RlZmluZSBMSU5VWF9YODZfWExGX0VGSV9LRVhFQyAgICAgICAgICAgICAgICAgICAgICAgICgx
PDw0KQo+ICsjZGVmaW5lIExJTlVYX1g4Nl9YTEZfNUxFVkVMICAgICAgICAgICAgICAgICAgICgx
PDw1KQo+ICsjZGVmaW5lIExJTlVYX1g4Nl9YTEZfNUxFVkVMX0VOQUJMRUQgICAgICAgICAgICgx
PDw2KQo+ICsKPiArI2RlZmluZSBMSU5VWF9YODZfU1RBUlRVUDY0X09GRlNFVCAgICAgICAgICAg
ICAweDIwMAo+ICsKPiAgI2lmbmRlZiBBU01fRklMRQo+Cj4gICNkZWZpbmUgR1JVQl9FODIwX1JB
TSAgICAgICAgMQo+IEBAIC0xMzgsNyArMTQ4LDcgQEAgc3RydWN0IGxpbnV4X2kzODZfa2VybmVs
X2hlYWRlcgo+ICAgIGdydWJfdWludDMyX3Qga2VybmVsX2FsaWdubWVudDsKPiAgICBncnViX3Vp
bnQ4X3QgcmVsb2NhdGFibGU7Cj4gICAgZ3J1Yl91aW50OF90IG1pbl9hbGlnbm1lbnQ7Cj4gLSAg
Z3J1Yl91aW50OF90IHBhZFsyXTsKPiArICBncnViX3VpbnQxNl90IHhsb2FkZmxhZ3M7Cj4gICAg
Z3J1Yl91aW50MzJfdCBjbWRsaW5lX3NpemU7Cj4gICAgZ3J1Yl91aW50MzJfdCBoYXJkd2FyZV9z
dWJhcmNoOwo+ICAgIGdydWJfdWludDY0X3QgaGFyZHdhcmVfc3ViYXJjaF9kYXRhOwo+IEBAIC0z
MTUsNyArMzI1LDggQEAgc3RydWN0IGxpbnV4X2tlcm5lbF9wYXJhbXMKPiAgICBncnViX3VpbnQz
Ml90IGluaXRyZF9hZGRyX21heDsgICAgICAgLyogTWF4aW11bSBpbml0cmQgYWRkcmVzcyAqLwo+
ICAgIGdydWJfdWludDMyX3Qga2VybmVsX2FsaWdubWVudDsgICAgICAvKiBBbGlnbm1lbnQgb2Yg
dGhlIGtlcm5lbCAqLwo+ICAgIGdydWJfdWludDhfdCByZWxvY2F0YWJsZV9rZXJuZWw7ICAgICAv
KiBJcyB0aGUga2VybmVsIHJlbG9jYXRhYmxlICovCj4gLSAgZ3J1Yl91aW50OF90IHBhZDFbM107
Cj4gKyAgZ3J1Yl91aW50OF90IG1pbl9hbGlnbm1lbnQ7Cj4gKyAgZ3J1Yl91aW50MTZfdCB4bG9h
ZGZsYWdzOwo+ICAgIGdydWJfdWludDMyX3QgY21kbGluZV9zaXplOyAgICAgICAgICAvKiBTaXpl
IG9mIHRoZSBrZXJuZWwgY29tbWFuZCBsaW5lICovCj4gICAgZ3J1Yl91aW50MzJfdCBoYXJkd2Fy
ZV9zdWJhcmNoOwo+ICAgIGdydWJfdWludDY0X3QgaGFyZHdhcmVfc3ViYXJjaF9kYXRhOwo+IC0t
Cj4gMi4zOS4yCj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
