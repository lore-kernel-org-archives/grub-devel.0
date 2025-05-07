Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7066C3ABC0
	for <grub-devel@archiver.kernel.org>; Wed,  7 May 2025 16:23:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uChYC-0001e9-Ft; Wed, 07 May 2025 12:23:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uChYA-0001de-5u
 for grub-devel@gnu.org; Wed, 07 May 2025 12:23:14 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uChY8-0007kF-0C
 for grub-devel@gnu.org; Wed, 07 May 2025 12:23:13 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-5fbc736f0c7so2663618a12.2
 for <grub-devel@gnu.org>; Wed, 07 May 2025 09:23:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746634989; x=1747239789; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Sbp3jHeUFvQES4j3TmHSJdRER/Z9MlexoN1kPmRrxgc=;
 b=Ph/FFbXJRdj2rfjtQfhC4gFaxR4Rxotc+SHPxleNy5oC5r8Z7cZI7N8LJSSKJQGv6K
 a+ZNejSoue2i1YOuyBnOqzizsZKkhE92dtmoCAtnzNsGb6Km7Isxj37Zw23O/NLIJiV8
 SM8ay9hG44f8Jnj4S4affu7UQ6q4mxWsnEAzxCskvwg8B2RugNtrViAZcmIIKIJtr1sz
 7Hc8+FMUxnIXnRqj3vGgYCaSABvgJUnhoFp+9HJMBlh9djOx5SkwQsLnw+4iGTlD1ET9
 z8SXy5kC+QYSYSD90LcQDRauPys9J7+auxmKjTzESDk2zFruqKssFVjkUczKkaaVzOU8
 xroQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746634989; x=1747239789;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Sbp3jHeUFvQES4j3TmHSJdRER/Z9MlexoN1kPmRrxgc=;
 b=bFoTthcpsKl7MamNkLpDgjGZ1idd2OI15UoyjzhAZ/HfHqWt0nHJrdAdGJ5+mOYMZO
 nxICxOxoTSz0WlXd3VN2LOQDynTXVJfvZR7gYmGF9AY+C+Z7aCTClfWK6WZEcuHcZJ41
 mGp3FLVzd/v3K4FPgzhO0R2XAx1FGv3oUOwWfAtJ5EqkDgc4BTAOg3/VPuQZOeTaOBl1
 DZk1G2Nv/o7N+kvzrK2nMbaEwXZMG6lpayKfcOtdjC6o5V9S9yRwjPD4quYjaXNvCHsw
 h3rXWoU7Hb/ZRbgH7Yhcfhwo8n3PBhT5Uo/AitshN66ZyOTFR5kHO5v5TbBQ0bq1knEE
 Ox1g==
X-Gm-Message-State: AOJu0Yw6ajN5p2W0b2Yc9vPHNu1+PmsEBUZMv2hyBcHUuxF64hvTnlvB
 MsLnfIS3zttUlZzDeUlS4WL8paXsg9D5oqF3uqzD6Vdt4LhDslnBrHeD+kEC5aWjtyeoihsRcnI
 7gWWDUtqdYD7SteV+5b7iapvOWk5io21s1+s=
X-Gm-Gg: ASbGncsE8ZTyF9g7mn9KZocXr4n1fSr1K2h798hdpuWKEhJQzq4yxezIWIWiApnnqWc
 DspBUawSJKI0rxEscJAyJ2K/L9SRapb9vW86TTsArauhxuWi8xR4Ahkq0mNTObq7c/QbwtirOS6
 m/sp+98+EJmkL1zRZvrlA/
X-Google-Smtp-Source: AGHT+IE1oUETihYAahlTeGHu6gcPCoJkDkztE9FuNmKGiG2W/IArjnIhYHWkjbCPMxqMe1QN2S560KsPMBLmoLVguWI=
X-Received: by 2002:a17:907:86a4:b0:abf:733f:5c42 with SMTP id
 a640c23a62f3a-ad1e8cacfb8mr368603166b.8.1746634988552; Wed, 07 May 2025
 09:23:08 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Wed, 7 May 2025 19:22:57 +0300
X-Gm-Features: ATxdqUHPW0Z6HYnIQoHuYc6acYRbKYCq0lS3C0wcpq3Njb_VZ8UiyL95lE1qs3A
Message-ID: <CADnyKV9MY9FCgUU91XZR_PwQ0Mxes5LQrNQKwztCTZOKM0qVrQ@mail.gmail.com>
Subject: [PATCH v2 1/1] loader/efi/linux: Enhance linux command error messages
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x52a.google.com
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

T24gbGludXggY29tbWFuZCBhbHNvIGl0IHJlcXVpcmVzIHRvIGltcHJvdmUgdGhlIHdheSBgU3Rh
cnRJbWFnZSBhbmQKYExvYWRJbWFnZWAgaXMgY2hlY2tlZC4KCkJ1dCBmaXJzdCB0aGVyZSBpcyB0
aGluZ3MgaSBuZWVkIHRvIHBvaW50LCB3aGlsZSBjdXJyZW50bHkgdGhlIGNvbW1hbmQKaXMgZGlk
IHdlbGwgYnkgcHJpbnRpbmcgdGhlIGhleCB2YWx1ZSBvZiB0aGUgc3RhdHVzIG9mIGBTdGFydElt
YWdlYApob3dldmVyIHNvbWUgVUVGSSBzdGF0dXMgY29kZSBkb2N1bWVudGF0aW9uIGlzIGJhZCBh
bmQgbm90IHdlbGwKZG9jdW1lbnRlZCBhbmQgc29tZSBwZW9wbGUgbWF5IGV4cGVyaWVuY2UgZGlm
ZmljdWx0aWVzICBmb3IgZmluZGluZwpvdXQgdGhlIG1lYW5pbmcgb2YgdGhlIGVycm9yIGNvZGVz
IHNvIGZvciBtb3N0IGNvbW1vbiBleHBlY3RhYmxlIGVycm9yCmNvZGVzIHdlIG5lZWQgdG8gcHJp
bnQgZGVzY3JpcHRpdmUgZXJyb3IgbWVzc2FnZXMgdG8gc2F2ZSB0aGVtIGZvcgp0aW1lIGFuZCBz
b21lIHVuY29tbW9uIHByaW50IGVycm9ycyBvbiBoZXguCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvbGludXguYyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKaW5kZXgg
NzhlYTA3Y2E4Li4wNjJhMDdmOWUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwpAQCAtMjExLDkgKzIxMSwx
NSBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdydWJfYWRkcl90IGFkZHIsCmdy
dWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgc3RhdHVzID0gYi0+bG9hZF9pbWFnZSAoMCwg
Z3J1Yl9lZmlfaW1hZ2VfaGFuZGxlLAogICAgICAgICAgICAgICAgICAgICAgICAgKGdydWJfZWZp
X2RldmljZV9wYXRoX3QgKikgbWVtcGF0aCwKICAgICAgICAgICAgICAgICAgICAgICAgICh2b2lk
ICopIGFkZHIsIHNpemUsICZpbWFnZV9oYW5kbGUpOwotICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJ
X1NVQ0NFU1MpCi0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNhbm5v
dCBsb2FkIGltYWdlIik7Ci0KKworICBpZiAoc3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MpIHsK
KyAgICAgICAgIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfSU5WQUxJRF9QQVJBTUVURVIpCisgICAg
ICAgICAgICAgICByZXR1cm4gIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgImlu
dmFsaWQgYXJndW1lbnQiKTsKKyAgICAgICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9P
VVRfT0ZfUkVTT1VSQ0VTKQorICAgICAgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX09VVF9PRl9NRU1PUlksICJvdXQgb2YgcmVzb3VyY2VzIik7CisgICAgICAgICBlbHNlCisg
ICAgICAgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90
IGxvYWQgaW1hZ2UKMHglIiBQUkl4R1JVQl9FRklfVUlOVE5fVCwgc3RhdHVzKTsKKyAgfQogIGdy
dWJfZHByaW50ZiAoImxpbnV4IiwgImxpbnV4IGNvbW1hbmQgbGluZTogJyVzJ1xuIiwgYXJncyk7
CgogIC8qIENvbnZlcnQgY29tbWFuZCBsaW5lIHRvIFVURi0xNi4gKi8KQEAgLTIzOCw3ICsyNDQs
MTMgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChncnViX2FkZHJfdCBhZGRyLApn
cnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogIHN0YXR1cyA9IGItPnN0YXJ0X2ltYWdlIChp
bWFnZV9oYW5kbGUsIDAsIE5VTEwpOwoKICAvKiBXaGVuIHN1Y2Nlc3NmdWwsIG5vdCByZWFjaGVk
ICovCi0gIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgInN0YXJ0X2ltYWdlKCkgcmV0dXJu
ZWQgMHglIgpQUkl4R1JVQl9FRklfVUlOVE5fVCwgc3RhdHVzKTsKKyAgaWYgKHN0YXR1cyA9PSBH
UlVCX0VGSV9JTlZBTElEX1BBUkFNRVRFUikKKyAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJS
X0JBRF9BUkdVTUVOVCwgImludmFsaWQgYXJndW1lbnQiKTsKKyAgZWxzZSBpZiAoc3RhdHVzID09
IEdSVUJfRUZJX09VVF9PRl9SRVNPVVJDRVMpCisgICAgICAgICBncnViX2Vycm9yIChHUlVCX0VS
Ul9PVVRfT0ZfTUVNT1JZLCAib3V0IG9mIG1lbW9yeSIpOworICBlbHNlCisgICAgICAgICBncnVi
X2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3Qgc3RhcnQgaW1hZ2UgMHglIgpQUkl4R1JV
Ql9FRklfVUlOVE5fVCwgc3RhdHVzKTsKKwogIGdydWJfZWZpX2ZyZWVfcGFnZXMgKChncnViX2Fk
ZHJfdCkgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsCiAgICAgICAgICAgICAgICAgICAgICBH
UlVCX0VGSV9CWVRFU19UT19QQUdFUyAobGVuKSk7CiAgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlv
bnMgPSBOVUxMOwoKQmVzdCByZWdhcmRzLCBraGFhbGlkCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
