Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E557EF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:09:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr49c-0001ZE-5H; Fri, 13 Feb 2026 20:09:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr49O-0001YA-6J
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:08:53 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr49L-0005YZ-Ti
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:08:45 -0500
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-895341058b1so19890066d6.3
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031322; x=1771636122; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=PnhaWySxY/vOlI9fEsFmoIgCchdfOUvwD6Ci+SFOX3Q=;
 b=QHDnjNWgrd6ROniqWNkqAQUHIUGFWUyHWoLTxwbrX95m9FVEPvKOQrTTQ2YllX2xpK
 8EzYbqiN7vLE91NZui9WfaPHPwRMk96LHQzo56VR3wlvoR/R4Lgxs3JMLbYysX1tqG4H
 5itH6JGVJC12tdk4FXFZWLbeLXXjY/sc/yy3wOIEp7m7IP8UEAQwrMHp/X3SND5nSE2Q
 4INw29TmKtStkk3Z4KVDyjcAgbulKGfnOcPf3ysqrFMZp/IVIf19dQoM6LdiYp55gxck
 NGkXJeYGrHIcMDR2u/6yOPmyh8hxO9BxARvcAEJIEt007/pRRb5tdeDZW/nmrYcEKwhz
 sTOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031322; x=1771636122;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=PnhaWySxY/vOlI9fEsFmoIgCchdfOUvwD6Ci+SFOX3Q=;
 b=l5ybxaBPL8ngt9pQEjmCQ1BBTpbHKvWfAROhzCka5jY/ZwP0y6qTG0R2jdKFg/KSp5
 zMkoWKovviEHNCnxRABmm1vmFd8Q4Fp93C26uTatScfMEUFzpI/LIMM20YG76tfsVvtU
 qFdjkMngkHB9ivp7WizKeGbVP7j0pFzY66UU6WxyajsIROwoHdJ/OPjJV4CYY5286b+r
 MzM80uJyJ1S8zPL4jvGepMeCII49Z3Zlzs7E/35kGHp7AueYfoaQtmVWosU/uJAXHvau
 TtXT0gkHtm2X4Dn7oGppoMV80o3laDf+1bS9OatsHrwwnQTzuJpWCvXM12pi1qbi8uhh
 +LrQ==
X-Gm-Message-State: AOJu0Yz/KQwog7OkOuSrCmVltek09/kUDyxfZWATgGHYiX8mAaG9eXoT
 hCoSXZZ7vd7pf1mbgqURZAULs6wHdHJNnjUf9GrqZ0C+EtsID21hw7a6cgE3AA==
X-Gm-Gg: AZuq6aLSPH8EyBae+7QXyfulJ7B8gzS/8ZjA+7wHiF9nNeBRNA0oAeQx9N3CnQNcOLA
 0h0ojKYpz93tgXGEYO0uVNDhx/abmtEvvTf9kKOVSHZhv7KLiSx2AlRxJcOOWS4vrC+YOkYmyHf
 tw/jNhAa16fNUGzAdMFtPBY7QFb7eIA13j/bUcImW8ykN8f7LGxHxBl5IH4fBUrtqduiZCpTiWm
 Bxt1LP9vLWu43KXfnBB6eYKTQUjbl1sAlQdeq7P8EIBmKsaJe+RNdRSCrcQFuElio8qK5D5KV3G
 adqUoQifkfQi5ul2EVkp1Exza4F35EiOId7nyn/YgvNKBA5fb45/w97joIavwFJ2XM3OOxljwDM
 0A9tVZsTqVsaN74cZq6sFGrjpaXzmMMIrvuQinLUC23Gz85OOxSkmQ7r+JW6HVw1TlVJtUdTEIC
 r0XOQGtVAbXdgy6eqFHCzGNFuC/t9hpDp+TcJoFwdeCdUzeQisZkfNP68kmZTB3IiWTzg=
X-Received: by 2002:a05:6214:ca2:b0:896:fc78:b832 with SMTP id
 6a1803df08f44-8974047ba61mr21543176d6.32.1771031322524; 
 Fri, 13 Feb 2026 17:08:42 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:c2c6:f2ce:bd4f:905b?
 ([2602:47:d950:ab00:c2c6:f2ce:bd4f:905b])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-8971cc90783sm74646116d6.12.2026.02.13.17.08.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 13 Feb 2026 17:08:42 -0800 (PST)
Message-ID: <d34ecf20-8d85-40c2-896b-a8a68dc78ce7@gmail.com>
Date: Fri, 13 Feb 2026 20:08:41 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 9/9] conf/i386-cygwin-img.lds: Update to use
 _grub_text_base symbol
To: grub-devel@gnu.org, dkiper@net-space.pl, floppym@gentoo.org
References: <cover.1771028573.git.nvinson234@gmail.com>
 <054f370a15cfdb576ff6b4a191c6f8a895843336.1771028573.git.nvinson234@gmail.com>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <054f370a15cfdb576ff6b4a191c6f8a895843336.1771028573.git.nvinson234@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf33.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBpcyBvcHRpb25hbCBhbmQgaWYgdGhlIGNoYW5nZXMgaXQgbWFrZXMgYXJlIG5v
dCBkZXNpcmFibGUsIGl0IApjYW4gYmUgZHJvcHBlZCBmcm9tIHRoZSBzZXJpZXMgd2l0aG91dCBh
ZmZlY3RpbmcgYW55IG9mIHRoZSBvdGhlcnMuIEkgCmluY2x1ZGVkIGl0IHNvIGkzODYtY3lnd2lu
LWltZy5sZHMgYW5kIGkzODYtcGMta2VybmVsLmxkcyB3b3VsZCB1c2UgdGhlIApzYW1lIG1lY2hh
bmlzbSBmb3Igc2V0dGluZyB0aGUgaW1hZ2UgYmFzZSBhZGRyZXNzLgoKUmVnYXJkcywKTmljaG9s
YXMgVmluc29uCgpPbiAyLzEzLzI2IDIwOjA1LCBOaWNob2xhcyBWaW5zb24gd3JvdGU6Cj4gVGhp
cyBwYXRjaCB1cGRhdGVzIGNvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyB0byB1c2UgdGhlIF9ncnVi
X3RleHRfYmFzZQo+IHN5bWJvbCBqdXN0IGxpa2UgY29uZi9pMzg2LXBjLWtlcm5lbC5sZHMuIEl0
IGFsc28gdXBkYXRlcyBjb25maWd1cmUuYWMKPiB0byBhY2NvdW50IGZvciB0aGlzIGNoYW5nZS4K
PiAKPiBTaWduZWQtb2ZmLWJ5OiBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29t
Pgo+IC0tLQo+ICAgY29uZi9pMzg2LWN5Z3dpbi1pbWcubGRzIHwgMSArCj4gICBjb25maWd1cmUu
YWMgICAgICAgICAgICAgfCA0ICsrLS0KPiAgIDIgZmlsZXMgY2hhbmdlZCwgMyBpbnNlcnRpb25z
KCspLCAyIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9jb25mL2kzODYtY3lnd2luLWlt
Zy5sZHMgYi9jb25mL2kzODYtY3lnd2luLWltZy5sZHMKPiBpbmRleCA1NzhkYTkxYjAuLjI2OTM1
Y2U5MiAxMDA2NDQKPiAtLS0gYS9jb25mL2kzODYtY3lnd2luLWltZy5sZHMKPiArKysgYi9jb25m
L2kzODYtY3lnd2luLWltZy5sZHMKPiBAQCAtMiw2ICsyLDcgQEAKPiAgIAo+ICAgU0VDVElPTlMK
PiAgIHsKPiArICAuID0gX2dydWJfaW1hZ2VfYmFzZTsKPiAgICAgLnRleHQgOgo+ICAgICB7Cj4g
ICAgICAgc3RhcnQgPSAuIDsKPiBkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJl
LmFjCj4gaW5kZXggOTQyMThlMDE0Li42MzY3YWZkZGMgMTAwNjQ0Cj4gLS0tIGEvY29uZmlndXJl
LmFjCj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTE0NTMsOCArMTQ1Myw4IEBAIGlmIHRlc3Qg
eCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtYXJjaCxpMzg2IHx8IHRlc3QgeCRn
cnViX2N2X3RhcmdldF9jCj4gICAgICBUQVJHRVRfSU1HX0NGTEFHUz0iLXN0YXRpYyIKPiAgICAg
IFRBUkdFVF9JTUdfTERGTEFHUz0nLW5vc3RkbGliIC1zdGF0aWMgLVdsLC1wcmVsb2FkIC1XbCwt
c2VnYWxpZ24sMjAnCj4gICAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Jy1ub3N0ZGxpYiAtc3Rh
dGljIC1XbCwtcHJlbG9hZCAtV2wsLXNlZ2FsaWduLDIwJwo+IC0gICBUQVJHRVRfSU1HX0JBU0Vf
TERPUFQ9Ii1XbCwtaW1hZ2VfYmFzZSIKPiAtICAgVEFSR0VUX0lNR19CQVNFX0xET1BUX0FSR19T
RVA9IiwiCj4gKyAgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVdsLC0tZGVmc3ltLF9ncnViX3Rl
eHRfYmFzZSIKPiArICAgVEFSR0VUX0lNR19CQVNFX0xET1BUX0FSR19TRVA9Ij0iCj4gICAgICBU
QVJHRVRfTERGTEFHU19PTERNQUdJQz0iIgo+ICAgZWxpZiB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRf
Y2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUgfHwgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xp
bmtfZm9ybWF0ID0geC1taTM4NnBlcCA7IHRoZW4KPiAgICAgVEFSR0VUX0FQUExFX0xJTktFUj0w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
