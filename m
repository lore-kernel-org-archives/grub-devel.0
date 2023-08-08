Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C2FBC001DB
	for <grub-devel@archiver.kernel.org>; Tue,  8 Aug 2023 15:34:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qTOj5-0002m9-Sd; Tue, 08 Aug 2023 11:34:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qTOj4-0002lq-Gp
 for grub-devel@gnu.org; Tue, 08 Aug 2023 11:34:26 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1qTOj2-0006a0-Nl
 for grub-devel@gnu.org; Tue, 08 Aug 2023 11:34:26 -0400
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BC8EE3F36D
 for <grub-devel@gnu.org>; Tue,  8 Aug 2023 15:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1691508862;
 bh=EUps8pcsm2JYPP/SPm63GcpPG5x5gcYO75W3G5yjX3Q=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=oLNCezbvlM5YY1Fy/CO1aWRcZaG5s85CBIGkLsPkKubN62hJl8vSyuiNZeborgg6d
 MCtlm+RglxDbJ6Lcku8dh10TV26YMmXP/njWoXBUU9grMB4UOdhcxK/OiE5JB06vda
 gUrjoCAagEVrwLFJ/UKI75qiQXDEDz21gMufuyxR/LQnDxH0r53rwbVuBV5UAFNK6P
 h9iYzYq7L/oxq8FVbEGrQ3TS1oSZNHIxup1yzODDhN4wMmwE3VaB4fe/oZ+FTLj55b
 BNX3bHpxoPFiNOaUnlGmh1h7PiFXOhaqB/p5kZdFP7SXe3XdxXsppGiKyw7iMOz8nn
 2hDuAlACBEAZw==
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-317b30fedb0so2862521f8f.2
 for <grub-devel@gnu.org>; Tue, 08 Aug 2023 08:34:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691508862; x=1692113662;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=EUps8pcsm2JYPP/SPm63GcpPG5x5gcYO75W3G5yjX3Q=;
 b=M75y3nvDcw4Jk6S7nsB+5YTosI9HjxBRJOgZHkscj3jfcQRQuCtCjjNiO8egeBER7h
 ANfNq4rsHKk/zZPMMP9FFezhEZjHoyxc7SAxMVBgbD/ypD1BrwV103Jl/dwXO8+bxfW5
 FbaEPfUaTOdGdY/yJ7ACfDZGvPOnup7Vpq3gKfwijGCZM+ggxOLDTfRyoyUPN82nwMEu
 0sFbAn+4PhFtj0CF1G0+zyvkHeS4H5C5umrpXeup0gJ0DW/QKiJK6wFXHg8t2XDSH/+l
 2UM/N+5U1ckzV4YzZfUvTfD+6vL3Ya8DUprGeg1mfasTpx+ugVi3cyQ1sWz8Tv0Fq/uc
 IvIQ==
X-Gm-Message-State: AOJu0Yy0LWN6pu1xYWTU679cpo2qTtU6aCnvzXe3HE4ruU7Z9qLxQzM4
 SjxkCJ5dx4Oa4NYMWDAa4+cKTPs6GS+yIFTh1x9PYfOe8XUdKQNmL46kFE6zWOWkDlOI5mBoBqX
 qBJ/a2GH/akGMff3UKw3QGiPE3mC8aBegSG/PfeMuFVOt+xP/Zywm
X-Received: by 2002:a5d:6887:0:b0:313:ee5b:d4bc with SMTP id
 h7-20020a5d6887000000b00313ee5bd4bcmr7744627wru.5.1691508862080; 
 Tue, 08 Aug 2023 08:34:22 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH+oLkspdcHl5ze8tIhTwMMwEFjZbJCkmWOFpAlVJ2lvGsAZFVAEVN0pYMQTSUPXUcI85ElyK8CUORjxECGO6c=
X-Received: by 2002:a5d:6887:0:b0:313:ee5b:d4bc with SMTP id
 h7-20020a5d6887000000b00313ee5bd4bcmr7744613wru.5.1691508861782; Tue, 08 Aug
 2023 08:34:21 -0700 (PDT)
MIME-Version: 1.0
References: <20230807122151.216937-1-ardb@kernel.org>
In-Reply-To: <20230807122151.216937-1-ardb@kernel.org>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Tue, 8 Aug 2023 16:33:45 +0100
Message-ID: <CADWks+bah8cpiXao6vvPLKSh5rirBE==aVoPr+CqwCG3urzubg@mail.gmail.com>
Subject: Re: [PATCH] loader/efi/linux: Implement x86 mixed mode using legacy
 boot
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>, 
 Steve McIntyre <steve@einval.com>,
 Julian Andres Klode <julian.klode@canonical.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gTW9uLCA3IEF1ZyAyMDIzLCAxMzoyMyBBcmQgQmllc2hldXZlbCwgPGFyZGJAa2VybmVsLm9y
Zz4gd3JvdGU6Cj4KPiBSZWNlbnQgbWl4ZWQtbW9kZSBMaW51eCBrZXJuZWxzIChpLmUuLCB2NC4w
IG9yIG5ld2VyKSBjYW4gYWNjZXNzIEVGSQo+IHJ1bnRpbWUgc2VydmljZXMgYXQgT1MgcnVudGlt
ZSBldmVuIHdoZW4gdGhlIE9TIHdhcyBub3QgZW50ZXJlZCB2aWEgdGhlCj4gRUZJIHN0dWIuIFRo
aXMgaXMgYmVjYXVzZSwgaW5zdGVhZCBvZiByZXZlcnRpbmcgYmFjayB0byB0aGUgZmlybXdhcmUn
cwo+IHNlZ21lbnQgc2VsZWN0b3JzLCBHRFRzIGFuZCBJRFRzLCB0aGUgNjQtYml0IGtlcm5lbCBz
aW1wbHkgY2FsbHMgMzItYml0Cj4gcnVudGltZSBzZXJ2aWNlcyB1c2luZyBjb21wYXRpbGliaXR5
IG1vZGUgKGkuZS4sIHRoZSBzYW1lIG1vZGUgdXNlZCBmb3IKPiAzMi1iaXQgdXNlciBzcGFjZSkg
d2l0aG91dCB0YWtpbmcgZG93biBhbGwgaW50ZXJydXB0IGhhbmRsaW5nLCBleGNlcHRpb24KPiBo
YW5kbGluZyBldGMuCj4KPiBUaGlzIG1lYW5zIHRoYXQgR1JVQidzIGxlZ2FjeSB4ODYgYm9vdCBt
b2RlIGlzIHN1ZmZpY2llbnQgdG8gbWFrZSB1c2Ugb2YKPiB0aGlzOiAzMi1iaXQgaTY4NiBidWls
ZHMgb2YgR1JVQiBjYW4gYWxyZWFkeSBib290IDY0LWJpdCBrZXJuZWxzIGluIEVGSQo+IGVubGln
aHRlbmVkIG1vZGUgKGJ1dCB3aXRob3V0IGdvaW5nIHZpYSB0aGUgRUZJIHN0dWIpLCBhbmQgcHJv
dmlkZSBhbGwKPiB0aGUgbWV0YWRhdGEgdGhhdCB0aGUgT1MgbmVlZHMgdG8gbWFwIHRoZSBFRkkg
cnVudGltZSByZWdpb25zIGFuZCBjYWxsCj4gRUZJIHJ1bnRpbWUgc2VydmljZXMgc3VjY2Vzc2Z1
bGx5LgoKSSdtIG5vdCBzdXJlIEkgdW5kZXJzdGFuZCB0aGUgdGFyZ2V0IGNvbWJpbmF0aW9uIGhl
cmUsIGFuZCBJJ20gbm90CnN1cmUgd2Ugd2FudCB0byBzdXBwb3J0IGl0LgoKRm9yIG5vdywgd2Ug
a2VlcCBzaGlwcGluZyBib3RoIDMyYml0IGFuZCA2NGJpdCB4ODYgcmV2b2NhdGlvbnMKdG9nZXRo
ZXIuIEhvd2V2ZXIsIHRoZSB0aW1lIHdpbGwgY29tZSB0aGF0IHdlIHdpbGwgd2FudCBvciBuZWVk
IHRvCmRyb3AgdGhlIDMyYml0IHJldm9jYXRpb25zLiBVYnVudHUgaGFzIG5ldmVyIHNpZ25lZCBh
IDMyYml0IGJ1aWxkIG9mCmdydWIgZm9yIHNlY3VyZWJvb3QsIG5vciBoYXZlIHdlIGV2ZXIgc2ln
bmVkIDMyYml0IGtlcm5lbHMgdG8gYm9vdAplaXRoZXIuIE1vc3QgZGlzdHJpYnV0aW9ucyBoYXZl
IGFsc28gc3RvcHBlZCAzMmJpdCB4ODYgYnVpbGRzLCBhbmQvb3IKZG9uJ3Qgc3VwcG9ydCB0aGVt
IHRvIHRoZSBzYW1lIGZlYXR1cmUgbGV2ZWwgKHRoZXJlIGFyZSBzb21lIHRoYXQKZW5hYmxlIGxv
dHMgb2YgY29tYmluYXRpb25zLCBpLmUuIGRlYmlhbiwgYnV0IGV2ZW4gdGhlcmUgaSBhbSBub3Qg
c3VyZQpzdWNoIGhhcmR3YXJlIGV4aXN0cykuCgpJIHNlZSB0aGlzIGFzIGEgYnVnIHRoYXQgMzIt
Yml0IGk2ODYgYnVpbGQgb2YgR3J1YiBjYW4gbGF1bmNoIDY0LWJpdAprZXJuZWxzIC0gcG90ZW50
aWFsbHkgd2l0aG91dCB1c2luZyBzaGltIC8gc2hpbS1sb2NrIC8gc2JhdAp2ZXJpZmljYXRpb24u
CgpJIHdvdWxkIGZlZWwgbXVjaCBiZXR0ZXIgaWYgdW5kZXIgc2hpbS1sb2NrL3NlY3VyZWJvb3Qg
b25seSBtYXRjaGluZwpiaXRuZXNzIHdhcyBhbGxvd2VkIHRvIGJlIGJvb3RlZCBhbmQgc3VwcG9y
dGVkLiBNZWFuaW5nIG5vIG1peGluZyAmCm1hdGNoaW5nIGk2ODYgZ3J1YiBidWlsZHMgbGF1bmNo
aW5nIHg4Nl82NCBrZXJuZWxzLCBvciB2aWNlIHZlcnNhLCBhbmQKZGl0b28gb24gYW55IG90aGVy
IGFyY2hlcyB0b28gKGkuZS4gbm8gbWl4aW5nIGJldHdlZW4KcmlzY3YzMi9yaXNjdjY0L3Jpc2N2
MTI4LCBub3IgYXJtaGYvYXJtNjQpLgoKSSBhbSBpbXByZXNzZWQgaXQgaXMgdGVjaG5vbG9naWNh
bGx5IHBvc3NpYmxlLCBidXQgZG8gd2UgcmVhbGx5IHdhbnQKdG8gaW1wbGVtZW50L2Rlc2lnbi9z
dXBwb3J0L2VuY291cmFnZSB0aGF0PwoKSSdtIG5vdCBldmVuIHN1cmUgaWYgMzItYml0IHg4NiBF
RkkgZ3J1YiBwbGF0Zm9ybSBldmVuIG1ha2VzIHNlbnNlCmFueW1vcmUsIGFuZCBtYXliZSBpdCBz
aG91bGQgYmUgcmlwcGVkIG91dCBhbHRvZ2V0aGVyPyBhbmQgbGVhdmUgaTY4Ngpib290IHRvIHBj
LWJpb3Mgb25seS4gaTY4NiBFRkkgd2FzIGEgc2hvcnQgbGl2ZWQgZXhwZXJpbWVudCB0aGF0IGRp
ZWQKd2l0aG91dCBldmVyIHRha2luZyBvZmYuCgo+Cj4gSXQgZG9lcyBtZWFuIHRoYXQgR1JVQiBz
aG91bGQgbm90IGF0dGVtcHQgdG8gaW52b2tlIHRoZSBmaXJtd2FyZSdzCj4gTG9hZEltYWdlL1N0
YXJ0SW1hZ2UgbWV0aG9kcyBvbiBrZXJuZWwgYnVpbGRzIHRoYXQgaXQga25vd3MgY2Fubm90IGJl
Cj4gc3RhcnRlZCBuYXRpdmVseS4gU28gYWRkIGEgY2hlY2sgZm9yIHRoaXMgaW4gdGhlIG5hdGl2
ZSBFRkkgYm9vdCBwYXRoLAo+IGFuZCBmYWxsIGJhY2sgdG8gbGVnYWN5IHg4NiBtb2RlIGluIHN1
Y2ggY2FzZXMuCj4KPiBOb3RlIHRoYXQgaW4gdGhlIGdlbmVyYWwgY2FzZSwgYm9vdGluZyBub24t
bmF0aXZlIGltYWdlcyBvZiB0aGUgc2FtZQo+IG5hdGl2ZSB3b3JkIHNpemUgKGUuZy4sIFg2NCBF
RkkgYXBwcyBvbiBhcm02NCBmaXJtd2FyZSkgbWlnaHQgYmUKPiBzdXBwb3J0ZWQgYnkgbWVhbnMg
b2YgZW11bGF0aW9uLCBzbyBsZXQncyBvbmx5IGRpc2FsbG93IGltYWdlcyB0aGF0IHVzZQo+IGEg
bm9uLW5hdGl2ZSB3b3JkIHNpemUuIFRoaXMgd2lsbCBhbHNvIHBlcm1pdCBib290aW5nIGk2ODYg
a2VybmVscyBvbgo+IHg4Nl82NCBidWlsZHMsIGFsdGhvdWdoIHdpdGhvdXQgYWNjZXNzIHRvIHJ1
bnRpbWUgc2VydmljZXMsIGFzIHRoaXMgaXMKPiBub3Qgc3VwcG9ydGVkIGJ5IExpbnV4Lgo+Cj4g
VGhpcyBjaGFuZ2Ugb24gdG9wIG9mIDIuMTItcmMxIGlzIHN1ZmZpY2llbnQgdG8gYm9vdCBvcmRp
bmFyeSBMaW51eAo+IG1peGVkIG1vZGUgYnVpbGRzIGFuZCBnZXQgZnVsbCBhY2Nlc3MgdG8gdGhl
IEVGSSBydW50aW1lIHNlcnZpY2VzLgo+Cj4gQ2M6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Cj4gQ2M6IFN0ZXZlIE1jSW50eXJlIDxzdGV2ZUBlaW52YWwuY29tPgo+IENj
OiBKdWxpYW4gQW5kcmVzIEtsb2RlIDxqdWxpYW4ua2xvZGVAY2Fub25pY2FsLmNvbT4KPiBTaWdu
ZWQtb2ZmLWJ5OiBBcmQgQmllc2hldXZlbCA8YXJkYkBrZXJuZWwub3JnPgo+IC0tLQo+ICBncnVi
LWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIHwgNSArKysrKwo+ICBpbmNsdWRlL2dydWIvZWZpL3Bl
MzIuaCAgICAgIHwgNiArKysrKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCsp
Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiBpbmRleCBlZDMyNWYyYjBhYWUyZDZmLi4xZDA3MzRlMjk1
MDQzZGY3IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiArKysg
Yi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCj4gQEAgLTEyMCw2ICsxMjAsMTEgQEAgZ3J1
Yl9hcmNoX2VmaV9saW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZ3J1Yl9maWxlX3QgZmlsZSwKPiAg
ICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfRklMRV9SRUFEX0VSUk9SLCAiZmFp
bGVkIHRvIHJlYWQgQ09GRiBpbWFnZSBoZWFkZXIiKTsKPiAgICAgIH0KPgo+ICsgIGlmIChsaC0+
cGVfaW1hZ2VfaGVhZGVyLm9wdGlvbmFsX2hlYWRlci5tYWdpYyAhPSBHUlVCX1BFMzJfTkFUSVZF
X01BR0lDKQo+ICsgICAgewo+ICsgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfTk9U
X0lNUExFTUVOVEVEX1lFVCwgIm5vbi1uYXRpdmUgaW1hZ2Ugbm90IHN1cHBvcnRlZCIpOwo+ICsg
ICAgfQo+ICsKPiAgICAvKgo+ICAgICAqIExpbnV4IGtlcm5lbHMgYnVpbHQgZm9yIGFueSBhcmNo
aXRlY3R1cmUgYXJlIGd1YXJhbnRlZWQgdG8gc3VwcG9ydCB0aGUKPiAgICAgKiBMb2FkRmlsZTIg
YmFzZWQgaW5pdHJkIGxvYWRpbmcgcHJvdG9jb2wgaWYgdGhlIGltYWdlIHZlcnNpb24gaXMgPj0g
MS4KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggYi9pbmNsdWRlL2dydWIv
ZWZpL3BlMzIuaAo+IGluZGV4IDEwMTg1OWFmMWVhNjQyMzcuLjRlNmU5ZDI1NGJkMzVjOWIgMTAw
NjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2VmaS9wZTMyLmgKPiArKysgYi9pbmNsdWRlL2dydWIv
ZWZpL3BlMzIuaAo+IEBAIC0yNjcsNiArMjY3LDEyIEBAIHN0cnVjdCBncnViX3BlMzJfc2VjdGlv
bl90YWJsZQo+Cj4gICNkZWZpbmUgR1JVQl9QRTMyX1NJR05BVFVSRV9TSVpFIDQKPgo+ICsjaWYg
R1JVQl9UQVJHRVRfU0laRU9GX1ZPSURfUCA9PSA4Cj4gKyNkZWZpbmUgR1JVQl9QRTMyX05BVElW
RV9NQUdJQyAgICAgICAgICAgICAgICAgR1JVQl9QRTMyX1BFNjRfTUFHSUMKPiArI2Vsc2UKPiAr
I2RlZmluZSBHUlVCX1BFMzJfTkFUSVZFX01BR0lDICAgICAgICAgICAgICAgICBHUlVCX1BFMzJf
UEUzMl9NQUdJQwo+ICsjZW5kaWYKPiArCj4gIHN0cnVjdCBncnViX3BlX2ltYWdlX2hlYWRlcgo+
ICB7Cj4gICAgLyogVGhpcyBpcyBhbHdheXMgUEVcMFwwLiAgKi8KPiAtLQo+IDIuMzkuMgo+Cj4K
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
