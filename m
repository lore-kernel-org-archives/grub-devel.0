Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 974B3C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:40:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWD7-0003zL-Qv; Sun, 10 Dec 2023 21:39:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWD7-0003z8-03
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:39:57 -0500
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWD5-0005aS-Ds
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:39:56 -0500
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-6d9f9fbfd11so1246549a34.2
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262394; x=1702867194; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=UsswNDjH5tA8bubv4AlqzksdcI/xfn88y4pc8dp8j98=;
 b=fUtjT2GuVxlLHr0nDBfjMnjxJwTZcOSXvGpPsYHPvVBpbVuFpMxsVbVaXs7Ug1VLc0
 abM92tdIMyRBQ3jWjPEeF6a5fUbokbFBhBGtPslyAusVFSyDiOumgjZ09QFJdTPozqa8
 iWeMGE3zyxoTiJhWlfyiooslGvBg7+tXLGLzeveF1qqfBjKmHg6em4244AkdXmBTU+5Y
 ZddqLoVgcUFAShSToP3tBDR00hfU/mKNDwiYgeTSD2geJQFNoF4/wiqmKjpCeeFvQNQw
 tZWODafvpFWtriBBsPInBvcadSn5yUIxAf+al7PKJtfj6+6HBblZ9pq0xMt9EkVX3MO6
 8hSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262394; x=1702867194;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=UsswNDjH5tA8bubv4AlqzksdcI/xfn88y4pc8dp8j98=;
 b=i9XUp2HhaErVuIBzU4NmpldyIOHhDdoDM/Q0K0gv5SWn1g9zi4dD7sho+vft9UdWW+
 YebWgZvZoy4sw1q7N7gBOs+qywvDoSUFiCRuK5iOqDlNnl4iTG7iXFHOLmWpk1FvNKxc
 GaXug174F7b//nuIBH9Qs6biiiMXRXCZbzerMFqkHVJ1z3fzeat/0az8/SMier9pNiqC
 3mBsH+08XDEJ851TqGELnS/YOSPwi696M3nTbKnNq9xTn/oFF+VfKxDLV4A9OX1veyLO
 frxnJVynJ7AolzsCB9yUQTm7/zYAJz57QXVVwIJRNSd0D7eaZwuy/6yQGVeIWTGJUp7Y
 Fycg==
X-Gm-Message-State: AOJu0Yz4TzzR4scyypqcUI2D2kUppY8BmEpObq1oFCZHG+9t+YWVZMJS
 tajeZODyvSWFRwFBZWMNUCMFLedv76yockq1i3f2kGs3f8rpXRIh
X-Google-Smtp-Source: AGHT+IFQlJYW8O0AfNsZVv4LEL7KPQfYKzW/vOJ3Qpf96+CIRQzr3rqQM2Z7r0bhy+38EtkDZ5FPCvqy9Il6x31szRc=
X-Received: by 2002:a05:6359:2c43:b0:170:2c52:2b4d with SMTP id
 qv3-20020a0563592c4300b001702c522b4dmr981977rwb.19.1702262393585; Sun, 10 Dec
 2023 18:39:53 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:39:40 +0100
Message-ID: <CAEaD8JNacQ8rYjGiv=sqdWMV83AF1VtgZO6Nsw5eCgVYQ18eLg@mail.gmail.com>
Subject: [PATCH 04/14] Fix compilation of generic/blocklist
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000498360060c32d9ee"
Received-SPF: pass client-ip=2607:f8b0:4864:20::32c;
 envelope-from=phcoder@gmail.com; helo=mail-ot1-x32c.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000498360060c32d9ee
Content-Type: text/plain; charset="UTF-8"

After recent change in blocklist types we have a type mismatch. Fixing it
requires a wrapper or large changes. I feel like wrapper makes more sense

Without this patch we end up with a compilation problem and without wrapping
callback data is not passed properly anymore

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
---
 grub-core/osdep/generic/blocklist.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

--000000000000498360060c32d9ee
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0004-Fix-compilation-of-generic-blocklist.patch"
Content-Disposition: attachment; 
	filename="0004-Fix-compilation-of-generic-blocklist.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b2he60>
X-Attachment-Id: f_lq0b2he60

RnJvbSBlOGVkMjU3MWM0MjE1YWM4Y2JjNTZiODUyNGQ2ZDM2MzQ4NWM4YzFmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAwOTozMzo0NyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDQvMTRdIEZpeCBjb21waWxhdGlvbiBvZiBnZW5lcmljL2Jsb2NrbGlzdAoKQWZ0ZXIgcmVjZW50
IGNoYW5nZSBpbiBibG9ja2xpc3QgdHlwZXMgd2UgaGF2ZSBhIHR5cGUgbWlzbWF0Y2guIEZpeGlu
ZyBpdApyZXF1aXJlcyBhIHdyYXBwZXIgb3IgbGFyZ2UgY2hhbmdlcy4gSSBmZWVsIGxpa2Ugd3Jh
cHBlciBtYWtlcyBtb3JlIHNlbnNlCgpXaXRob3V0IHRoaXMgcGF0Y2ggd2UgZW5kIHVwIHdpdGgg
YSBjb21waWxhdGlvbiBwcm9ibGVtIGFuZCB3aXRob3V0IHdyYXBwaW5nCmNhbGxiYWNrIGRhdGEg
aXMgbm90IHBhc3NlZCBwcm9wZXJseSBhbnltb3JlCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBT
ZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvb3NkZXAvZ2VuZXJp
Yy9ibG9ja2xpc3QuYyB8IDI3ICsrKysrKysrKysrKysrKysrKysrKysrKystLQogMSBmaWxlIGNo
YW5nZWQsIDI1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL29zZGVwL2dlbmVyaWMvYmxvY2tsaXN0LmMgYi9ncnViLWNvcmUvb3NkZXAvZ2VuZXJp
Yy9ibG9ja2xpc3QuYwppbmRleCAyZDkwNDAzMDIuLjk3ZTQxNjg2NiAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL29zZGVwL2dlbmVyaWMvYmxvY2tsaXN0LmMKKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2dl
bmVyaWMvYmxvY2tsaXN0LmMKQEAgLTMwLDYgKzMwLDI1IEBACiAKICNkZWZpbmUgTUFYX1RSSUVT
CTUKIAorc3RydWN0IHdyYXBwZXJfaG9va19kYXRhCit7CisgIHZvaWQgKCpjYWxsYmFjaykgKGdy
dWJfZGlza19hZGRyX3Qgc2VjdG9yLAorCQkgICAgdW5zaWduZWQgb2Zmc2V0LAorCQkgICAgdW5z
aWduZWQgbGVuZ3RoLAorCQkgICAgdm9pZCAqZGF0YSk7CisgIHZvaWQgKmNhbGxiYWNrX2RhdGE7
Cit9OworCitzdGF0aWMgZ3J1Yl9lcnJfdAorY2FsbGJhY2tfd3JhcHBlciAoZ3J1Yl9kaXNrX2Fk
ZHJfdCBzZWN0b3IsCisJCSAgdW5zaWduZWQgb2Zmc2V0LCB1bnNpZ25lZCBsZW5ndGgsCisJCSAg
Y2hhciAqYnVmLCB2b2lkICpkYXRhKQoreworICBzdHJ1Y3Qgd3JhcHBlcl9ob29rX2RhdGEgKndy
YXAgPSBkYXRhOworICB3cmFwLT5jYWxsYmFjayhzZWN0b3IsIG9mZnNldCwgbGVuZ3RoLCB3cmFw
LT5jYWxsYmFja19kYXRhKTsKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9CisKIHZvaWQKIGdy
dWJfaW5zdGFsbF9nZXRfYmxvY2tsaXN0IChncnViX2RldmljZV90IHJvb3RfZGV2LAogCQkJICAg
IGNvbnN0IGNoYXIgKmNvcmVfcGF0aCwgY29uc3QgY2hhciAqY29yZV9pbWcsCkBAIC00Myw2ICs2
MiwxMCBAQCBncnViX2luc3RhbGxfZ2V0X2Jsb2NrbGlzdCAoZ3J1Yl9kZXZpY2VfdCByb290X2Rl
diwKICAgaW50IGk7CiAgIGNoYXIgKnRtcF9pbWc7CiAgIGNoYXIgKmNvcmVfcGF0aF9kZXY7Cisg
IHN0cnVjdCB3cmFwcGVyX2hvb2tfZGF0YSB3cmFwX2hvb2tfZGF0YSA9IHsKKyAgICAuY2FsbGJh
Y2sgPSBjYWxsYmFjaywKKyAgICAuY2FsbGJhY2tfZGF0YSA9IGhvb2tfZGF0YQorICB9OwogCiAg
IGNvcmVfcGF0aF9kZXYgPSBncnViX21ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jv
b3QgKGNvcmVfcGF0aCk7CiAKQEAgLTEyMCw4ICsxNDMsOCBAQCBncnViX2luc3RhbGxfZ2V0X2Js
b2NrbGlzdCAoZ3J1Yl9kZXZpY2VfdCByb290X2RldiwKICAgaWYgKCEgZmlsZSkKICAgICBncnVi
X3V0aWxfZXJyb3IgKCIlcyIsIGdydWJfZXJybXNnKTsKIAotICBmaWxlLT5yZWFkX2hvb2sgPSBj
YWxsYmFjazsKLSAgZmlsZS0+cmVhZF9ob29rX2RhdGEgPSBob29rX2RhdGE7CisgIGZpbGUtPnJl
YWRfaG9vayA9IGNhbGxiYWNrX3dyYXBwZXI7CisgIGZpbGUtPnJlYWRfaG9va19kYXRhID0gJndy
YXBfaG9va19kYXRhOwogICBpZiAoZ3J1Yl9maWxlX3JlYWQgKGZpbGUsIHRtcF9pbWcsIGNvcmVf
c2l6ZSkgIT0gKGdydWJfc3NpemVfdCkgY29yZV9zaXplKQogICAgIGdydWJfdXRpbF9lcnJvciAo
IiVzIiwgXygiZmFpbGVkIHRvIHJlYWQgdGhlIHNlY3RvcnMgb2YgdGhlIGNvcmUgaW1hZ2UiKSk7
CiAKLS0gCjIuMzkuMgoK
--000000000000498360060c32d9ee
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000498360060c32d9ee--

