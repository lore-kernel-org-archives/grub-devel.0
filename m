Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50BD1C369C2
	for <grub-devel@archiver.kernel.org>; Fri, 25 Apr 2025 12:28:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u8IAM-0006zF-47; Fri, 25 Apr 2025 08:28:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8IAK-0006xi-Dj
 for grub-devel@gnu.org; Fri, 25 Apr 2025 08:28:24 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8IAI-0004xX-Ee
 for grub-devel@gnu.org; Fri, 25 Apr 2025 08:28:24 -0400
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-ac2bb7ca40bso382502566b.3
 for <grub-devel@gnu.org>; Fri, 25 Apr 2025 05:28:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745584100; x=1746188900; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=+vmLcCj0kdAtqgQaXOTGQgEDtJTjq9YmAa76JdjjNas=;
 b=bGtb54Z9HM4Sxp/Q1Whs1MS3xryRJulE5ar3kcuXu85bqJkIG3pF/YnCNfPMf1Q6G+
 Qe9cqoYxlQHbnvLpZBOiF7bHcXv0y0ZngrIr3uYvojWY3g+UiUIo4S60fo45iCxahq1K
 niypu4bQEo3wulqz6ntGHkc8HiK5SAyAAhpznPKgvOYhh3Dghbc2LgRRu8xeq/NVWsLw
 q+HPpY3JmggxhV4GWQJrF26e7UsyjhhAkWoBVN4oACOI6KE0M5Q8wtQU3zHzFz9Xn0S0
 c9wygok13J6gLNyOUE3ymrRiWinUsUonX3eHsgzByj8PSur3RpVhVqv8y7TiBn7sdoDH
 g0TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745584100; x=1746188900;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=+vmLcCj0kdAtqgQaXOTGQgEDtJTjq9YmAa76JdjjNas=;
 b=spGoHBQEiGvxo+XEGU1u6PjwdvOSgZIVqRCunfwnuUdzE03FhFyGKJorlAg3Zr4bbH
 MT7Ju24nImo+fzPlOd3Hpa1Rs1MA+IGqJyyGDfU6J3ZyeZtWIjZkKV2E+CWLQP+Qovp5
 74H69DUjvyoKZ9K+LKEyE25HgO4Nw6oLbRm+TMf/Em1EBuEzJivjUJ6tx6IbEdq0d8f7
 u+MrkwbwMwX+iHMFdMqRd5/3D9nZdMU+vbg+1ockxj0/GOZwp9WNrQoeRNgSZP1MKmg1
 XLr+BeNqB4Zmofrri26BsUYETRgjblQYnU2hdIKegWkYTX4hKefirHqVukZeSS9FGKIm
 QPTw==
X-Gm-Message-State: AOJu0YwkYdo+dd6QCn1qTqtaCRTbN+xxgVrOnqJqiCMnaZ5ae6PhwjAS
 DsSKlj7+lBJBQ0mg4jz9555W3tzwpoZY5NJ/n+WBkYilhSl2r4iaYDMJO2oTquqJNLQ1lVjFWuZ
 M/g0eyqIPfW/DRrk9q7di5AUDsmxsWMQb
X-Gm-Gg: ASbGncuK7hLoBUpKPtRfCa9Jzt6C0qTeRjD9xVkzhOWlWYf2L6oRrWNVu+opts688Gw
 erJcLjmtDz1tG6codDCOwV86hN1oWtJOjbn/BzX7tdxPCvq8RwlyH/3jRppt7PDfcpRdwp2NvtR
 cjztll/TZTw51TWvyNtRJP
X-Google-Smtp-Source: AGHT+IF5MUV2LN+QH55LVWck4DAu/vmNYKYcF6PwT1xvu/rnYhPdQa0Ve6fHm8leyaStj2dq7wXw8M2iby+BRxmAIv0=
X-Received: by 2002:a17:907:7f93:b0:ac3:3fe4:3378 with SMTP id
 a640c23a62f3a-ace739ddf14mr178708366b.12.1745584098942; Fri, 25 Apr 2025
 05:28:18 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Fri, 25 Apr 2025 15:28:07 +0300
X-Gm-Features: ATxdqUGtO3KhJf-pitNEOVBJjqFObO84mdppGj-Xx856CCK_6wkN5oH4qhuDgOs
Message-ID: <CADnyKV_5xKf0Nc8+XYNsr6qjBTexyXVeZ0EJXE0Fuz--nUeFsA@mail.gmail.com>
Subject: [PATCH 1/1] loader/efi/linux: Enhance linux command error messages
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x636.google.com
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
NzhlYTA3Y2E4Li4xYWUyMzI4YjAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYwpAQCAtMTkwLDYgKzE5MCw4
IEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFnZSAoZ3J1Yl9hZGRyX3QgYWRkciwKZ3J1
Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKICBncnViX2VmaV9ib290X3NlcnZpY2VzX3QgKmI7
CiAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVzOwogIGdydWJfZWZpX2xvYWRlZF9pbWFnZV90ICps
b2FkZWRfaW1hZ2U7CisgIGdydWJfZWZpX3VpbnRuX3QgZXhpdF9kYXRhX3NpemU7CisgIGdydWJf
ZWZpX2NoYXIxNl90ICpleGl0X2RhdGEgPSBOVUxMOwogIGludCBsZW47CgogIG1lbXBhdGggPSBn
cnViX21hbGxvYyAoMiAqIHNpemVvZiAoZ3J1Yl9lZmlfbWVtb3J5X21hcHBlZF9kZXZpY2VfcGF0
aF90KSk7CkBAIC0yMTEsOSArMjEzLDE1IEBAIGdydWJfYXJjaF9lZmlfbGludXhfYm9vdF9pbWFn
ZSAoZ3J1Yl9hZGRyX3QgYWRkciwKZ3J1Yl9zaXplX3Qgc2l6ZSwgY2hhciAqYXJncykKICBzdGF0
dXMgPSBiLT5sb2FkX2ltYWdlICgwLCBncnViX2VmaV9pbWFnZV9oYW5kbGUsCiAgICAgICAgICAg
ICAgICAgICAgICAgICAoZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCAqKSBtZW1wYXRoLAogICAgICAg
ICAgICAgICAgICAgICAgICAgKHZvaWQgKikgYWRkciwgc2l6ZSwgJmltYWdlX2hhbmRsZSk7Ci0g
IGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VDQ0VTUykKLSAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UiKTsKLQorCisgIGlmIChzdGF0dXMg
IT0gR1JVQl9FRklfU1VDQ0VTUykgeworICAgICAgICAgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9J
TlZBTElEX1BBUkFNRVRFUikKKyAgICAgICAgICAgICAgIHJldHVybiAgZ3J1Yl9lcnJvciAoR1JV
Ql9FUlJfQkFEX0FSR1VNRU5ULCAiaW52YWxpZCBhcmd1bWVudCIpOworICAgICAgICAgZWxzZSBp
ZiAoc3RhdHVzID09IEdSVUJfRUZJX09VVF9PRl9SRVNPVVJDRVMpCisgICAgICAgICAgICAgICBy
ZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiByZXNvdXJj
ZXMiKTsKKyAgICAgICAgIGVsc2UKKyAgICAgICAgICAgICAgIHJldHVybiBncnViX2Vycm9yIChH
UlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFnZQoweCUiIFBSSXhHUlVCX0VGSV9VSU5U
Tl9ULCBzdGF0dXMpOworICB9CiAgZ3J1Yl9kcHJpbnRmICgibGludXgiLCAibGludXggY29tbWFu
ZCBsaW5lOiAnJXMnXG4iLCBhcmdzKTsKCiAgLyogQ29udmVydCBjb21tYW5kIGxpbmUgdG8gVVRG
LTE2LiAqLwpAQCAtMjM1LDEyICsyNDMsMzAgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2lt
YWdlIChncnViX2FkZHJfdAphZGRyLCBncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogICAg
ICAgICAgICAgICAgICAgICAgICAgICAoZ3J1Yl91aW50OF90ICopIGFyZ3MsIGxlbiwgTlVMTCk7
CgogIGdydWJfZHByaW50ZiAoImxpbnV4IiwgInN0YXJ0aW5nIGltYWdlICVwXG4iLCBpbWFnZV9o
YW5kbGUpOwotICBzdGF0dXMgPSBiLT5zdGFydF9pbWFnZSAoaW1hZ2VfaGFuZGxlLCAwLCBOVUxM
KTsKKyAgc3RhdHVzID0gYi0+c3RhcnRfaW1hZ2UgKGltYWdlX2hhbmRsZSwgJmV4aXRfZGF0YV9z
aXplLCAmZXhpdF9kYXRhKTsKCiAgLyogV2hlbiBzdWNjZXNzZnVsLCBub3QgcmVhY2hlZCAqLwot
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJzdGFydF9pbWFnZSgpIHJldHVybmVkIDB4
JSIKUFJJeEdSVUJfRUZJX1VJTlROX1QsIHN0YXR1cyk7CisgIGlmIChleGl0X2RhdGEpCisgIHsK
KyAgICBjaGFyICpidWY7CisKKyAgICBidWYgPSBncnViX21hbGxvYyAoZXhpdF9kYXRhX3NpemUg
KiA0ICsgMSk7CisgICAgaWYgKGJ1ZikKKyAgICB7CisgICAgICAqZ3J1Yl91dGYxNl90b191dGY4
ICgoZ3J1Yl91aW50OF90ICopIGJ1ZiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBleGl0
X2RhdGEsIGV4aXRfZGF0YV9zaXplKSA9IDA7CisKKyAgICAgICBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfT1MsICIlcyIsIGJ1Zik7CisgICAgICAgZ3J1Yl9mcmVlIChidWYpOworICAgICAgfQor
ICAgIH0KKyAgZWxzZQorICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImNhbm5v
dCBzdGFydCBpbWFnZSAweCUiClBSSXhHUlVCX0VGSV9VSU5UTl9ULCBzdGF0dXMpOworCiAgZ3J1
Yl9lZmlfZnJlZV9wYWdlcyAoKGdydWJfYWRkcl90KSBsb2FkZWRfaW1hZ2UtPmxvYWRfb3B0aW9u
cywKICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX0JZVEVTX1RPX1BBR0VTIChsZW4pKTsK
KyAgaWYgKGV4aXRfZGF0YSkKKyAgICAgICBiLT5mcmVlX3Bvb2woZXhpdF9kYXRhKTsKICBsb2Fk
ZWRfaW1hZ2UtPmxvYWRfb3B0aW9ucyA9IE5VTEw7CnVubG9hZDoKICBiLT51bmxvYWRfaW1hZ2Ug
KGltYWdlX2hhbmRsZSk7CgpJZiBhbnkgaW1wcm92ZW1lbnQsIGFkanVzdG1lbnQgb3IgYW55IGZl
ZWRiYWNrIGxldCBtZSBrbm93CgpCZXN0IHJlZ2FyZHMsIGtoYWFsaWQKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
