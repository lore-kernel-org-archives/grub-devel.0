Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C0EAD64072
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 18:49:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9U2c-0003iK-Bs; Fri, 08 Nov 2024 13:49:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9U2a-0003hu-1l
 for grub-devel@gnu.org; Fri, 08 Nov 2024 13:49:04 -0500
Received: from mail-qk1-x72f.google.com ([2607:f8b0:4864:20::72f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1t9U2X-0007wx-Iv
 for grub-devel@gnu.org; Fri, 08 Nov 2024 13:49:03 -0500
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-7b1474b1377so163260085a.2
 for <grub-devel@gnu.org>; Fri, 08 Nov 2024 10:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1731091740;
 x=1731696540; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=yaGXDyn4qlkN/ngMGzEY8MXYKL7p75X2TQoIsGB5cyg=;
 b=nbTUE2bY6j+sBqXHIAAG15DetL9NMubP7waYLTV1F1oi/7Wcyg9a9XvX9GX5wf7nFa
 I+1nBUpIhI3u5Gj5/axCIelVnu+rKIVtt1xau9F+8CY8MuMKUBTlZayy+O+m3veA//kd
 kOn+PDL8JUmt5whoaHiOPeJRN1a9gEaKcxv8z5jT5QiwUkAQC9TkEK7IvZgaNRXSLOGP
 TF2nwSVOBjCZlB8Rp1uXx+tXcsorJyLGncVFgbu0Fwx36ZVVCw7PI//NOtPgFoRytak5
 l/E13HahMej5Zt86T70PuMLQabWk/UL9GCRwOfRw4GJmg3jMpHM9bbBhiLsOBGdMHEv7
 jEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731091740; x=1731696540;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yaGXDyn4qlkN/ngMGzEY8MXYKL7p75X2TQoIsGB5cyg=;
 b=Ag54Xx8nrUnoK1nDr5YV+XSoT2N2AYDOmzWPVR6BLaNrM30IgbKRevnoxYWf/L2btR
 Jepqw5pmF8xXI+8VdO9iH6STR2zgoK67RUcua6DUbl/6NtgIyOMYrP5Ia3DwlnlwPIfT
 G3jBqJL3OdZteGRJXV8eR5QQ3sQSpEXSzU91GBZ6Sf3YN1wJ6gAKT3USDvwgwukKDLac
 IRfy2kfCpR/tX2vLyrFWrVlBSg6jYfbFk0dU/NSm+a9kxn7ArbQNEf8oEL2AFtMpXzRU
 C5XazhYsmNrBjzo1s0MPXNbCMNEufPrZXjZQxy9mx9GbRTwKNI2DYtHVjekFK1YksMoG
 RgIw==
X-Gm-Message-State: AOJu0YxLSpjoPebbKwtJhgA2dHu6iUq83Mno4HiFLaHjESn0bE2qHb4N
 Epzg/ulK/MRfU5W1zYKjopwXT06AwaVp+/Lheh3BSYjlNsTIpMrSJg6zrj+FPrhcTNCOBRDvjQa
 qMQ==
X-Google-Smtp-Source: AGHT+IEMF9ZbL1ko5ZeJRhMGpqt+Du3bb0+VxJ20EsKTyy/ljucLmFEeK3u67+L/QBZLHdLEZrW0hQ==
X-Received: by 2002:a05:620a:3909:b0:7b1:54f6:d1e0 with SMTP id
 af79cd13be357-7b331e6dca6mr464553485a.62.1731091740126; 
 Fri, 08 Nov 2024 10:49:00 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7b32acae47asm184325985a.85.2024.11.08.10.48.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Nov 2024 10:48:59 -0800 (PST)
Date: Fri, 8 Nov 2024 12:48:52 -0600
From: Glenn Washburn <development@efficientek.com>
To: Mate Kukri <mate.kukri@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH v8 10/10] efi: Disallow fallback to legacy Linux loader
 when shim says NX is required.
Message-ID: <20241108124852.2bd0ddac@crass-HP-ZBook-15-G2>
In-Reply-To: <20241009081645.27489-11-mate.kukri@canonical.com>
References: <20241009081645.27489-1-mate.kukri@canonical.com>
 <20241009081645.27489-11-mate.kukri@canonical.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

SGkgRGFuaWVsLAoKTG9va3MgbGlrZSB0aGlzIGFuZCB0aGUgdHdvIHBhdGNoZXMgcHJlY2VkaW5n
IHRoaXMgd2VyZSBub3QgbWVyZ2VkCmludG8gZ2l0LCBub3IgZG8gSSBzZWUgZGlzY3Vzc2lvbiBv
ciBoaW50cyB0aGF0IHRoZXkgd291bGQgYmUgZHJvcHBlZC4KSXMgdGhpcyBpbnRlbnRpb25hbD8K
CkdsZW5uCgpPbiBXZWQsICA5IE9jdCAyMDI0IDA5OjE2OjQ1ICswMTAwCk1hdGUgS3VrcmkgPG1h
dGUua3VrcmlAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cgo+IFNpZ25lZC1vZmYtYnk6IE1hdGUgS3Vr
cmkgPG1hdGUua3VrcmlAY2Fub25pY2FsLmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2tlcm4vZWZp
L3NiLmMgICAgICB8IDI4ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvbGludXguYyB8IDEyICsrKysrKystLS0tLQo+ICBpbmNsdWRlL2dydWIvZWZp
L2FwaS5oICAgICAgIHwgIDIgKysKPiAgaW5jbHVkZS9ncnViL2VmaS9zYi5oICAgICAgICB8ICAy
ICsrCj4gIDQgZmlsZXMgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkK
PiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMgYi9ncnViLWNvcmUva2Vy
bi9lZmkvc2IuYwo+IGluZGV4IGQzZGUzOTU5OS4uY2JkYjI5YWUxIDEwMDY0NAo+IC0tLSBhL2dy
dWItY29yZS9rZXJuL2VmaS9zYi5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vZWZpL3NiLmMKPiBA
QCAtMjI1LDMgKzIyNSwzMSBAQCBncnViX3NoaW1fbG9ja192ZXJpZmllcl9zZXR1cCAodm9pZCkK
PiAgICBncnViX2Vudl9zZXQgKCJzaGltX2xvY2siLCAieSIpOwo+ICAgIGdydWJfZW52X2V4cG9y
dCAoInNoaW1fbG9jayIpOwo+ICB9Cj4gKwo+ICtib29sCj4gK2dydWJfZWZpX2NoZWNrX254X3Jl
cXVpcmVkICh2b2lkKQo+ICt7Cj4gKyAgaW50IG54X3JlcXVpcmVkID0gMTsgLyogYXNzdW1lIHJl
cXVpcmVkLCB1bmxlc3Mgd2UgY2FuIHByb3ZlIG90aGVyd2lzZSAqLwo+ICsgIGdydWJfZWZpX3N0
YXR1c190IHN0YXR1czsKPiArICBncnViX3NpemVfdCBtb2tfcG9saWN5X3N6ID0gMDsKPiArICBj
aGFyICptb2tfcG9saWN5ID0gTlVMTDsKPiArICBncnViX3VpbnQzMl90IG1va19wb2xpY3lfYXR0
cnMgPSAwOwo+ICsKPiArICBzdGF0dXMgPSBncnViX2VmaV9nZXRfdmFyaWFibGVfd2l0aF9hdHRy
aWJ1dGVzICgiTW9rUG9saWN5IiwKPiArCQkJCQkJICAmKGdydWJfZ3VpZF90KSBHUlVCX0VGSV9T
SElNX0xPQ0tfR1VJRCwKPiArCQkJCQkJICAmbW9rX3BvbGljeV9zeiwKPiArCQkJCQkJICAodm9p
ZCAqKikmbW9rX3BvbGljeSwKPiArCQkJCQkJICAmbW9rX3BvbGljeV9hdHRycyk7Cj4gKyAgaWYg
KHN0YXR1cyAhPSBHUlVCX0VGSV9TVUNDRVNTIHx8Cj4gKyAgICAgIG1va19wb2xpY3lfc3ogIT0g
MSB8fAo+ICsgICAgICBtb2tfcG9saWN5ID09IE5VTEwgfHwKPiArICAgICAgbW9rX3BvbGljeV9h
dHRycyAhPSBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MpCj4gKyAgICBnb3Rv
IG91dDsKPiArCj4gKyAgbnhfcmVxdWlyZWQgPSAhIShtb2tfcG9saWN5WzBdICYgR1JVQl9NT0tf
UE9MSUNZX05YX1JFUVVJUkVEKTsKPiArCj4gKyBvdXQ6Cj4gKyAgZ3J1Yl9mcmVlIChtb2tfcG9s
aWN5KTsKPiArCj4gKyAgcmV0dXJuIG54X3JlcXVpcmVkOwo+ICt9Cj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5j
Cj4gaW5kZXggZDY4NjBmZGJhLi44NzYwZjJkYTkgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYwo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKPiBA
QCAtNDczLDIxICs0NzMsMjMgQEAgZ3J1Yl9jbWRfbGludXggKGdydWJfY29tbWFuZF90IGNtZCBf
X2F0dHJpYnV0ZV9fICgodW51c2VkKSksCj4gIAo+ICAgIGtlcm5lbF9zaXplID0gZ3J1Yl9maWxl
X3NpemUgKGZpbGUpOwo+ICAKPiAtICBpZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2FkX2ltYWdl
X2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FKQo+ICAjaWYgIWRlZmluZWQoX19p
Mzg2X18pICYmICFkZWZpbmVkKF9feDg2XzY0X18pCj4gKyAgaWYgKGdydWJfYXJjaF9lZmlfbGlu
dXhfbG9hZF9pbWFnZV9oZWFkZXIgKGZpbGUsICZsaCkgIT0gR1JVQl9FUlJfTk9ORSkKPiAgICAg
IGdvdG8gZmFpbDsKPiAgI2Vsc2UKPiAtICAgIGdvdG8gZmFsbGJhY2s7Cj4gLQo+IC0gIGlmICgh
aW5pdHJkX3VzZV9sb2FkZmlsZTIpCj4gKyAgaWYgKGdydWJfYXJjaF9lZmlfbGludXhfbG9hZF9p
bWFnZV9oZWFkZXIgKGZpbGUsICZsaCkgIT0gR1JVQl9FUlJfTk9ORSB8fAo+ICsgICAgICAhaW5p
dHJkX3VzZV9sb2FkZmlsZTIpCj4gICAgICB7Cj4gKyAgICAgIC8qIFdlIGNhbm5vdCB1c2UgdGhl
IGxlZ2FjeSBsb2FkZXIgd2hlbiBOWCBpcyByZXF1aXJlZCAqLwo+ICsgICAgICBpZiAoZ3J1Yl9l
ZmlfY2hlY2tfbnhfcmVxdWlyZWQgKCkpCj4gKyAgICAgICAgZ290byBmYWlsOwo+ICsKPiAgICAg
ICAgLyoKPiAgICAgICAgICogVGhpcyBpcyBhIEVGSSBzdHViIGltYWdlIGJ1dCBpdCBpcyB0b28g
b2xkIHRvIGltcGxlbWVudCB0aGUgTG9hZEZpbGUyCj4gICAgICAgICAqIGJhc2VkIGluaXRyZCBs
b2FkaW5nIHNjaGVtZSwgYW5kIExpbnV4L3g4NiBkb2VzIG5vdCBzdXBwb3J0IHRoZSBEVAo+ICAg
ICAgICAgKiBiYXNlZCBtZXRob2QgZWl0aGVyLiBTbyBmYWxsIGJhY2sgdG8gdGhlIHg4Ni1zcGVj
aWZpYyBsb2FkZXIgdGhhdAo+ICAgICAgICAgKiBlbnRlcnMgTGludXggaW4gRUZJIG1vZGUgYnV0
IHdpdGhvdXQgZ29pbmcgdGhyb3VnaCBpdHMgRUZJIHN0dWIuCj4gICAgICAgICAqLwo+IC1mYWxs
YmFjazoKPiAgICAgICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsKPiAgICAgICAgcmV0dXJuIGdy
dWJfY21kX2xpbnV4X3g4Nl9sZWdhY3kgKGNtZCwgYXJnYywgYXJndik7Cj4gICAgICB9Cj4gZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5o
Cj4gaW5kZXggOWFlOTA4NzI5Li41NzcxZDk2ZjIgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnVi
L2VmaS9hcGkuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKPiBAQCAtMTc4NSw2ICsx
Nzg1LDggQEAgc3RydWN0IGdydWJfZWZpX2Jsb2NrX2lvCj4gIH07Cj4gIHR5cGVkZWYgc3RydWN0
IGdydWJfZWZpX2Jsb2NrX2lvIGdydWJfZWZpX2Jsb2NrX2lvX3Q7Cj4gIAo+ICsjZGVmaW5lIEdS
VUJfTU9LX1BPTElDWV9OWF9SRVFVSVJFRAkweDEKPiArCj4gIHN0cnVjdCBncnViX2VmaV9zaGlt
X2xvY2tfcHJvdG9jb2wKPiAgewo+ICAgIC8qCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9l
Zmkvc2IuaCBiL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaAo+IGluZGV4IGJmOGQyZGI1Zi4uYmU1MTdi
MWRjIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmkvc2IuaAo+ICsrKyBiL2luY2x1ZGUv
Z3J1Yi9lZmkvc2IuaAo+IEBAIC0zMyw2ICszMyw4IEBAIEVYUE9SVF9GVU5DIChncnViX2VmaV9n
ZXRfc2VjdXJlYm9vdCkgKHZvaWQpOwo+ICAKPiAgZXh0ZXJuIHZvaWQKPiAgZ3J1Yl9zaGltX2xv
Y2tfdmVyaWZpZXJfc2V0dXAgKHZvaWQpOwo+ICtleHRlcm4gYm9vbAo+ICtFWFBPUlRfRlVOQyAo
Z3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWlyZWQpICh2b2lkKTsKPiAgI2Vsc2UKPiAgc3RhdGljIGlu
bGluZSBncnViX3VpbnQ4X3QKPiAgZ3J1Yl9lZmlfZ2V0X3NlY3VyZWJvb3QgKHZvaWQpCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
