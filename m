Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C52FC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:54:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuoI-0007oC-0M; Tue, 31 Oct 2023 15:53:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuoH-0007o4-1C
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:53:57 -0400
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuoF-0007e9-BN
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:53:56 -0400
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-5b9377e71acso4131225a12.0
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:53:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698782033; x=1699386833; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=W5X7GWMKXQ+t9/3ASgIBuweRMXfTdYh4M2aJDX42SV4=;
 b=i/yDRxC0vqJMeC3LhioYWBjeOCL5FFbe2x4O+mlKlQEOFTbJxwdNx6wkbhKYnYp3sp
 5dbau088uPCwWuug+CW3ABbJQRpm9/LjvppHZDLyjjBjiimPQuuFM6VYYMFAvKtnJ0Sh
 0dUnFxcRwVvBFYge7bNtCDfO4UROhF5t8AuW5WxXDsaYzckNRsCxxHFUca53yKyjh9DK
 0YV7T6bd7bCFE1YGoq0XKIOfw7OAWjd6YawSFleW8Y3tgCOIjuWY9VQ/Hq+0ggR+4z3i
 dZd++bBt0Z4CTXOYzoyu8zJbRAB+7Ykqz1iveVxgQgUaVuK1n0ibtK+a+MyU5F4VqUwO
 aPYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698782033; x=1699386833;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=W5X7GWMKXQ+t9/3ASgIBuweRMXfTdYh4M2aJDX42SV4=;
 b=Y4XbqPrV7z6Kn+8ZJDi2QGkWqBOsjzEU/Y+QzDpeje5SdwKHd+uDLdNacdhk9gddAZ
 FUWnIfDd67DxXe6umThO5Kj9weszeGqlxUbtPMLw1LInMxIznOZyNvEGBdCLUYxBuDR8
 h5ud2Lo015wQBSvWVV7dRA2Er7UXb7URzuthSsJSBGbRjJ6AynBFyK0PO9a4L7lhbRmQ
 BbPvyykq+7dk8rKXVTr78V7qWjKqLahLluhzpalS/h4O7IzrP3OSX1wNEbaWaYMfxtVC
 xMxZLIwWsOEPac/8/+XVKTffxS47ZnTohR3Xoi7RFdXVzJr6Kc508deNC+s36SjJfSd/
 6rEA==
X-Gm-Message-State: AOJu0Yymn+k6Qq2Aba7ndp91ASGa4XpBcm6IwII6rvPV5Q/54MXzdvCc
 PfIxV8zWX2AlClAohfUneY3zHGIYs2+feBDSjcdGsbS+TRNq8Q==
X-Google-Smtp-Source: AGHT+IGNUIMvvkkCLllkB8HI97YqXhtl9bNlNmbbmu8g5AGLolRaVWv+yVF3sMtP2a7JASDukvgX+BaCZeZHTTVwf5Q=
X-Received: by 2002:a17:90b:1482:b0:27d:916a:23ec with SMTP id
 js2-20020a17090b148200b0027d916a23ecmr13739124pjb.37.1698782033537; Tue, 31
 Oct 2023 12:53:53 -0700 (PDT)
MIME-Version: 1.0
References: <20231031182752.83117-1-jandryuk@gmail.com>
In-Reply-To: <20231031182752.83117-1-jandryuk@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:53:41 +0100
Message-ID: <CAEaD8JMyK2pREqto2G_kuQsWLjMryW+sqh5nvDiT+x+TQ5Zc9g@mail.gmail.com>
Subject: Re: [PATCH v2] gzio: Avoid spurious failures
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x529.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBPY3QgMzEsIDIwMjMgYXQgNzoyOOKAr1BNIEphc29uIEFuZHJ5dWsgPGphbmRyeXVr
QGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiBncnViX2d6aW9fcmVhZF9yZWFsKCkgdXNlcyBncnViX2Vy
cm5vIHRvIGlkZW50aWZ5IGRlY29tcHJlc3Npb24gZmFpbHVyZXMKPiB3aGVuIHRoZSBmdW5jdGlv
biBjb21wbGV0ZXMuICBJdHMgY2FsbGVlcyBpbiBnemlvLmMgYXJlIHZvaWQtcmV0dXJuaW5nCj4g
ZnVuY3Rpb25zIHRoYXQgc2V0IGdydWJfZXJybm8gb24gdGhlaXIgZXhpdCBwYXRocy4KPgo+IEEg
RmVkb3JhIDM4IG1hY2hpbmUgd2FzIG9ic2VydmVkIHRvIGZhaWwgYG11bHRpYm9vdDIgL3hlbi5n
emAgd2l0aAo+ICJwcmVtYXR1cmUgZW5kIG9mIGZpbGUiLiAgeGVuLmd6IHdhcyB3ZWxsIGZvcm1l
ZCBhbmQgY291bGQgYmUKPiBzdWNjZXNzZnVsbHkgZ3VuemlwLWVkIGluIExpbnV4Lgo+Cj4gVGhl
IFRQTSBpcyBmbGFreSBhbmQgcHJvZHVjZXMgZXJyb3JzIHdoZW4gdGhlIHZlcmlmaWVyIHRyaWVz
IHRvIGV4dGVuZAo+IFBDUnMgd2l0aCBtZWFzdXJlbWVudHMuICBMb2dzIHNob3cgIlVua293biBU
UE0gZXJyb3IiIGFuZCBncnViX2Vycm5vIGlzCj4gc2V0IHRvIEdSVUJfRVJSX1VOS05PV05fREVW
SUNFLiAgVGhpcyBwcmUtZXhpc3RpbmcgZ3J1Yl9lcnJubyBjYXVzZXMgYW4KPiBvdGhlcndpc2Ug
c3VjY2Vzc2Z1bCBncnViX2d6aW9fcmVhZF9yZWFsKCkgY2FsbCB0byByZXR1cm4gZXJyb3IuClRo
aXMgYnVzIGlzIGxpa2VseSB0byBjcmVhdGUgb3RoZXIgcHJvYmxlbXMgYXMgd2VsbC4gV2h5IG5v
dCBmaXggaXQ/CklmIHRoaXMgZXJyb3IgaXMgbWVhbnQgdG8gYmUgaWdub3JlZCByYXRoZXIgdGhh
biBzdG9wIGxvYWRpbmcsIHRoZW4gaXQKc2hvdWxkIGJlIGRpc2NhcmRlZCBlYXJseSwgcG9zc2li
bHkgcHJpbnRlZC4gSWYgaXQgc2hvdWxkIHN0b3AgbG9hZGluZwp0aGVuIHRoaXMgc2hvdWxkIHJl
YWxseSBzdG9wIGFuZCBub3QgZXZlbiBnZXQgaGVyZQo+Cj4gQWRkIGEgZ3J1Yl9kZWJ1Z19lcnJu
bygpIG1hY3JvIHRvIHByaW50IGV4aXN0aW5nIGdydWJfZXJybm8gbWVzc2FnZXMgYXQKPiB0aGUg
c3RhcnQgb2YgdGhlIGZ1bmN0aW9uLCBhbmQgcmVzZXQgZ3J1Yl9lcnJubyB0byBhdm9pZCBzdWNo
IGVycm9ycy4KPgo+IFNpZ25lZC1vZmYtYnk6IEphc29uIEFuZHJ5dWsgPGphbmRyeXVrQGdtYWls
LmNvbT4KPiAtLS0KPiB2MjoKPiBBZGQgZ3J1Yl9kZWJ1Z19lcnJubyBoZWxwZXIKPiBTZXBhcmF0
ZSBkZWJ1ZyBmcm9tIHJlc2V0Lgo+IC0tLQo+ICBncnViLWNvcmUvaW8vZ3ppby5jIHwgNCArKysr
Cj4gIGluY2x1ZGUvZ3J1Yi9lcnIuaCAgfCA5ICsrKysrKysrKwo+ICAyIGZpbGVzIGNoYW5nZWQs
IDEzIGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvaW8vZ3ppby5jIGIv
Z3J1Yi1jb3JlL2lvL2d6aW8uYwo+IGluZGV4IGNhOTM1NTc1MS4uODgzZGYwMDExIDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS9pby9nemlvLmMKPiArKysgYi9ncnViLWNvcmUvaW8vZ3ppby5jCj4g
QEAgLTEyOTQsNiArMTI5NCwxMCBAQCBncnViX2d6aW9fcmVhZF9yZWFsIChncnViX2d6aW9fdCBn
emlvLCBncnViX29mZl90IG9mZnNldCwKPiAgewo+ICAgIGdydWJfc3NpemVfdCByZXQgPSAwOwo+
Cj4gKyAgLyogQXZvaWQgc3B1cmlvdXMgZmFpbHVyZXMgb24gZXhpdCB3aGVuIGdydWJfZXJybm8g
aXMgYWxyZWFkeSBzZXQuICovCj4gKyAgZ3J1Yl9kZWJ1Z19lcnJubygpOwo+ICsgIGdydWJfZXJy
bm8gPSBHUlVCX0VSUl9OT05FOwo+ICsKPiAgICAvKiBEbyB3ZSByZXNldCBkZWNvbXByZXNzaW9u
IHRvIHRoZSBiZWdpbm5pbmcgb2YgdGhlIGZpbGU/ICAqLwo+ICAgIGlmIChnemlvLT5zYXZlZF9v
ZmZzZXQgPiBvZmZzZXQgKyBXU0laRSkKPiAgICAgIGluaXRpYWxpemVfdGFibGVzIChnemlvKTsK
PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2Vyci5oIGIvaW5jbHVkZS9ncnViL2Vyci5oCj4g
aW5kZXggMWMwNzAzNGNkLi5mNjk0OGVjZjggMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2Vy
ci5oCj4gKysrIGIvaW5jbHVkZS9ncnViL2Vyci5oCj4gQEAgLTk2LDQgKzk2LDEzIEBAIGV4dGVy
biBpbnQgRVhQT1JUX1ZBUihncnViX2Vycl9wcmludGVkX2Vycm9ycyk7Cj4gIGludCBncnViX2Vy
cl9wcmludGYgKGNvbnN0IGNoYXIgKmZtdCwgLi4uKQo+ICAgICAgIF9fYXR0cmlidXRlX18gKChm
b3JtYXQgKEdOVV9QUklOVEYsIDEsIDIpKSk7Cj4KPiArI2RlZmluZSBncnViX2RlYnVnX2Vycm5v
KCkgXAo+ICtkbyB7IFwKPiArICBpZiAoIGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9ORSApIFwK
PiArICAgIHsgXAo+ICsgICAgICBncnViX2RwcmludGYgKCJlcnJubyIsICIlczogY2xlYXJpbmcg
cHJlLWV4aXNpbmcgZXJybXNnICVzXG4iLCBcCj4gKyAgICAgICAgICAgICAgICAgICAgX19mdW5j
X18sIGdydWJfZXJybXNnKTsgXAo+ICsgICAgfSBcCj4gK30gd2hpbGUgKDApOwo+ICsKPiAgI2Vu
ZGlmIC8qICEgR1JVQl9FUlJfSEVBREVSICovCj4gLS0KPiAyLjQxLjAKPgo+Cj4gX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgoKLS0gClJlZ2FyZHMKVmxhZGltaXIgJ3BoY29kZXIn
IFNlcmJpbmVua28KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
