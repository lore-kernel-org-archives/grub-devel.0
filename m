Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63B24D2C562
	for <grub-devel@archiver.kernel.org>; Tue, 22 Oct 2024 14:46:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3G9g-0007oC-WB; Tue, 22 Oct 2024 10:46:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1t3G9g-0007o3-1c
 for grub-devel@gnu.org; Tue, 22 Oct 2024 10:46:40 -0400
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1t3G9c-0000pm-K4
 for grub-devel@gnu.org; Tue, 22 Oct 2024 10:46:39 -0400
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4315eeb2601so67738445e9.2
 for <grub-devel@gnu.org>; Tue, 22 Oct 2024 07:46:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729608394; x=1730213194; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KyD8g9of5UkG9eespe6pEX+RrVlXVBBta7XVTCEwuDg=;
 b=bZV6afJs5wusGeQTd9b7vNyWtxUrBbbWwJsBTLyHz0+izDJOIvtnrbiphLvTdUhEs/
 ETpdD9pa0BLPPK0Q57PPAglwH5jv0MvLTVpWiqehK8JQVz/K8pt85MQGyOLSPYdwm8YM
 gCMoOHNglibOomNefowwKXJRRCKfnRv++8MQpprY3WWl3RymAz9rjCRmxXXKN9CKL399
 6lxdo4NcwRjrGj/UIAPlRv1Bxu81YFpJwnZOSwt2wwFsA2h8Lp1XtVB3Z3TjrH3Bx8XX
 wA4/p0K8Ll2E8vuusFiiF9OsXQoXbtzTUJC/yKAf2oyWIWoXSZuYuMsKvSiHeocRAp2l
 pIZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729608394; x=1730213194;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KyD8g9of5UkG9eespe6pEX+RrVlXVBBta7XVTCEwuDg=;
 b=R9jWCLEQEYFeeMEg/lOPGaElLgPc7MfxombDJHcM7xUKgizTH0i2/0ncw9+W6T11Mq
 rP9hsinAYBciYr56Ox3kaoqiuKZCOspozQkwmDDRRfVtMk3hjG6BUmX6dzt2VZO7Sn31
 Z8GrpWyvC0HNpUQBQx1r9Y8GHPr1Vky//LU/hQf+4p2JHNnYsd8ZQo1qO/twbkFgbD02
 qiCmhWcA8iKO3AGk3gUQrpEFcdeAuzc8omkH6YrcXilrkkGfPOAfF4GbLHRQGN06HBxc
 VId5K1LdjSRTmmEwVXSumFFqQgnMYk4Eo5zYpRj417yaK4FumChpQHWIYscTPvSqYU/E
 jjmg==
X-Gm-Message-State: AOJu0Yys9YA/YI6fUNBdxqGiwxFV/lxLjZ8M+qSDfYaUM/PF4ImAdSbt
 bdYRCz1we06E/AjrQASKxclAenCLPpifnjixq56wYr2jMvYFvUSprLFRyc1EgpyBu3us/5kIxk/
 Jh5HmcDYkmI7EPP7KqmoxhgMuHNK72Q==
X-Google-Smtp-Source: AGHT+IHsDY409UpRlysDuFtFW6jmiy6SVjNeSRB/DPv/RDK7e+2sNijbjTsoXVsAXb+sAs32x7MYyfM40dw6AKvjoXU=
X-Received: by 2002:a05:600c:358b:b0:430:9fde:3b92 with SMTP id
 5b1f17b1804b1-43161636661mr173281815e9.14.1729608393445; Tue, 22 Oct 2024
 07:46:33 -0700 (PDT)
MIME-Version: 1.0
References: <CAOCpoWeDv7_H5WEsqNf5x4gqGUXuLuApmbOigHGC0S56RRLH4A@mail.gmail.com>
 <CAOCpoWcyLiPUkPwZkTVCOQyrO3_VVQjq1X3VEK7mtfbjZR5qDg@mail.gmail.com>
In-Reply-To: <CAOCpoWcyLiPUkPwZkTVCOQyrO3_VVQjq1X3VEK7mtfbjZR5qDg@mail.gmail.com>
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Tue, 22 Oct 2024 10:46:22 -0400
Message-ID: <CAOCpoWcktBQDLK1CVvXL27av1MgZeCTFcyWhOCOx0256r8Ps2Q@mail.gmail.com>
Subject: Re: [PATCH 0/3 v8] LVM Cachevol and Integrity volumes break entire
 LVM VG
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

SGVsbG8sIGEgZnJpZW5kbHkgcG9rZSB0aGF0IHRoaXMgaGFzIGJlZW4gd2FpdGluZyBhcm91bmQg
Zm9yIHNldmVyYWwKbW9udGhzIGZvciBhIHJldmlldwpQYXRyaWNrCgpPbiBNb24sIFNlcCAxNiwg
MjAyNCBhdCA3OjA34oCvUE0gUGF0cmljayBQbGVuZWZpc2NoIDxzaW1vbnBhdHBAZ21haWwuY29t
PiB3cm90ZToKPgo+IEhlbGxvLCBJJ2QgbG92ZSB0byBnZXQgdGhpcyBsYXRlc3QgdmVyc2lvbiBy
ZXZpZXdlZCBhdCBzb21lIHBvaW50Cj4KPiBUaGFua3MsCj4gUGF0cmljawo+Cj4KPiBPbiBUdWUs
IEF1ZyAxMywgMjAyNCBhdCA4OjUw4oCvUE0gUGF0cmljayBQbGVuZWZpc2NoIDxzaW1vbnBhdHBA
Z21haWwuY29tPiB3cm90ZToKPiA+Cj4gPiBJbiBhbiBlZmZvcnQgdG8gc29sdmUKPiA+IGh0dHBz
Oi8vYnVncy5kZWJpYW4ub3JnL2NnaS1iaW4vYnVncmVwb3J0LmNnaT9idWc9MTA2MTE2OCBmb3Ig
bXlzZWxmLAo+ID4gSSBpbXBsZW1lbnRlZCBiYXNpYyBzdXBwb3J0IGZvciBjYWNoZXZvbCBhbmQg
aW50ZWdyaXR5IHZvbHVtZXMgaW4gTFZNLgo+ID4KPiA+IFRoaXMgaXMganVzdCBhbiBleHRlbnNp
b24gb2YgdGhlIGNhY2hlcG9vbCBzdXBwb3J0IHRoYXQgYWxyZWFkeQo+ID4gZXhpc3RlZCwgYW5k
IGp1c3QgbGlrZSB0aGF0IHN1cHBvcnQsIEkgaWdub3JlIGFsbCBvZiB0aGUgbWV0YWRhdGEgYW5k
Cj4gPiBqdXN0IGdvIGZvciB0aGUgZGF0YS4gVGhpcyBvYnZpb3VzbHkgbWVhbnMgdGhhdCB3cml0
aW5nIHRvICJ3cml0ZWJhY2siCj4gPiBjYWNoZXBvb2xzLCBhbmQgYW55IHJhaWRpbnRlZ3JpdHkg
dm9sdW1lcyB3aWxsIGNhdXNlIGNvcnJ1cHRpb24gYXMKPiA+IGJlZm9yZSwgYnV0IGFzIGdydWIg
b25seSByZWFkcyBmaWxlcywgSSB0aGluayB0aGF0IHNob3VsZCBiZSBmaW5lLgo+ID4KPiA+IFdp
dGhvdXQgdGhlc2UgcGF0Y2hlcywgYSBzeXN0ZW0gd2l0aCAvYm9vdCBvbiBhIExWIHdpdGggY2Fj
aGV2b2wgb3IKPiA+IGludGVncml0eSB2b2x1bWVzIHdpbGwgZmFpbCB0byBib290Cj4gPgo+ID4g
VGhlc2UgcGF0Y2hlcyBhcmUgYWxzbyBhdmFpbGFibGUgYXR0YWNoZWQgYW5kIGF0Cj4gPiBodHRw
czovL2dpdGh1Yi5jb20vYnl0ZWl0MTAxL2dydWIyL2NvbW1pdHMvZ3J1Yi1sdm1pbnRlZ3JpdHkv
Cj4gPgo+ID4gUGxlYXNlIGlnbm9yZSB0aGUgb25lcyBub3QgbGFiZWxlZCAidjgiLCBhcyBJIGhh
ZCBhIGNoZXJyeSBwaWNraW5nCj4gPiBlcnJvci4gSG93IGRvIHlvdSBlZGl0IHBhdGNoZXMgc2Fu
ZWx5Pwo+ID4KPiA+IFBhdHJpY2sgUGxlbmVmaXNjaCAoMyk6Cj4gPiAgIGRpc2svbHZtOiBNYWtl
IGNhY2hlX2x2IG1vcmUgZ2VuZXJpYyBhcyBpZ25vcmVkX2ZlYXR1cmVfbHYKPiA+ICAgZGlzay9s
dm06IFJlbW92ZSB1bnVzZWQgY2FjaGVfcG9vbAo+ID4gICBsdm06IEFkZCBzdXBwb3J0IGZvciBj
YWNoZXZvbCBhbmQgaW50ZWdyaXR5IGx2Cj4gPgo+ID4gIGdydWItY29yZS9kaXNrL2Rpc2tmaWx0
ZXIuYyB8ICAgNiArLQo+ID4gIGdydWItY29yZS9kaXNrL2x2bS5jICAgICAgICB8IDI2NyArKysr
KysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0KPiA+ICAyIGZpbGVzIGNoYW5nZWQsIDEz
NiBpbnNlcnRpb25zKCspLCAxMzcgZGVsZXRpb25zKC0pCj4gPgo+ID4gLS0KPiA+IDIuMzkuMgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
