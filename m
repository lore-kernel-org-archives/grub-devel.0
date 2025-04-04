Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D443FC36010
	for <grub-devel@archiver.kernel.org>; Fri,  4 Apr 2025 17:33:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0kuE-0001yF-Tl; Fri, 04 Apr 2025 13:32:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0ktx-0001wp-G5
 for grub-devel@gnu.org; Fri, 04 Apr 2025 13:32:22 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0ktq-00016Q-RK
 for grub-devel@gnu.org; Fri, 04 Apr 2025 13:32:20 -0400
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-5f0c8448f99so1555078a12.1
 for <grub-devel@gnu.org>; Fri, 04 Apr 2025 10:32:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743787929; x=1744392729; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=1+pEYV9OGj95Z6AEag0rGaqWAFkMigjkQwcP7ZAcyPA=;
 b=GAOT1tz7fvKC8UsrqwRN5vHBxZ1GIGu6MSaOZAso4urhW4hnTif9y6WVDm3RULzFbu
 p63skJAh8Q/iv7j1H+CTTii/PgYYWyWGpzwxacVhq2EtrDxi7ICU6qgz4V1UlqVBmxGT
 KisrOEBr/zqgJ1ZoGq25jEEQO3YqZ/NPR8HuELEyuLxkR7ju6T8X8PRjYUqMjO+qYRIV
 GpyBEh9Nbo+0/SlESCO3AB9HZdaK4Hj4+PrhwDQHQvypeEVLbKQ9jro/JdJxzVdsPtcV
 DS4LP/kNwrdMPquM1unl25q3QkEU1PGPmS9r0jq8f/9wzs/CYrkChKGkpp78OmLookDx
 PKoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743787929; x=1744392729;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1+pEYV9OGj95Z6AEag0rGaqWAFkMigjkQwcP7ZAcyPA=;
 b=mHfa1N6EaTcGW4uhxwTStj5+cZ2l/D10ILTTNvwWsIzebbGGjUaFl44tnQQavybhXF
 iVHC6wBGnnBQnHOyG8ExUD57ChWHDTAl1L7sWjlQZGEDIQNbYjZ3iTaNryMPrx7ADqkp
 yoiUFsDoFr9WMDsiWm/QeDXkQR+F2EK8/84kIwbRiEoKeHUhosr7TmdtM3/FStmWAWrS
 5lyTUTkG0M7/hQbAX0yKSG+3p7bOYR+BkNhPYCR7O4zYOX65MZVAksqqBjz5PR3uSCWk
 iMuY0F698ngcHCT2TTbh7v7cK9wCECtYyQGphfiaesD97fiWNcoLtraG7DXh4uM+7jAc
 lzTA==
X-Gm-Message-State: AOJu0YxNdwet7LX54SNYXKTBxlG6sGCr2eVJdLMqtBr8xrSWf2CuFe53
 fmf4WSc1elcIvU3jIElFb9Jplin9IVulxeTDIPqZg23sjCEs0kSU+L//6iUF0uQGbSd3nRy4mza
 ENprisj+ul2/Em6JHF460f+xXZo0D8lR3
X-Gm-Gg: ASbGncu+SfYZUGvFvbxtN+fAMMc0+s+0tZZbOIv6PElZEqB7IfFWCR6sas++kp3kZVq
 ylYr9r1pNQjSh4wpL1wEjv/DokvCQ38s33BAE4JnSiiIeuh2SVtfnaekGmbxqk8qKBDbqDtho5j
 9P404HVkUXaeYvysaeKs6J3oA5
X-Google-Smtp-Source: AGHT+IHuNvbmgJcU/Q0VXZrPpQnF5V4isyKBB0is68DbDIfus6Cnp9rtAd1ZE4/Uv9A1ZnqcUkP5A8Zy8ckYtq8mQPY=
X-Received: by 2002:a17:907:7d8c:b0:ac3:3fdf:d46f with SMTP id
 a640c23a62f3a-ac7d1854f27mr283652866b.8.1743787929410; Fri, 04 Apr 2025
 10:32:09 -0700 (PDT)
MIME-Version: 1.0
Date: Fri, 4 Apr 2025 20:31:58 +0300
X-Gm-Features: ATxdqUHXzPfM3VomrgHmSxLHoxYhJh_CYe--d_M0kzUnu0gvUxifqPXUtQQcN-0
Message-ID: <CADnyKV8cFqjTW7_oY5C8JegiXvqq4qW93WL_128h4HX4_GiEwA@mail.gmail.com>
Subject: Re: [RESEND PATCH 1/1] loader/efi/chainloader: Enhance error messages
 in chainloader command
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x530.google.com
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
From: khaliid caliy via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: khaliid caliy <khaliidcaliy@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QXBvbG9naWVzIGZvciBteSBtaXN0YWtlLCB5b3UgYXJlIGNvcnJlY3QuIFRoZSBlcnJvciBtZXNz
YWdlIHdhcwpvcmlnaW5hdGVkIGZyb20gdGhlIGZpcm13YXJlLCBhbmQgaSBhbSBub3QgYmxhbWlu
ZyBncnViLiBCdXQgdGhlIHRoaW5nCmlzIGNvdWxkIHlvdSB0ZWxsIG1lIHdoYXQgZG9lcyAiY2Fu
bm90IGxvYWQgaW1hZ2UiIG1lYW4/CgpXZWxsIHRlY2huaWNhbGx5IHNwZWFraW5nLCBpZiB5b3Ug
aGF2ZSBhIGJldHRlciBlcnJvciBtZXNzYWdlIHRoYW4KbWluZSB0aGVuIHBsZWFzZSB0ZWxsIG1l
IG9yIGltcHJvdmUgaXQuIE15IHBvaW50IGlzIHRoZXJlIG11c3QgYmUgc29tZQpiZXR0ZXIgZXJy
b3IgbWVzc2FnZSB0aGFuICJjYW5ub3QgbG9hZCBpbWFnZSIuIEFuZCB5ZXMgaSByZWNlaXZlZCB0
aGF0Cm1lc3NhZ2UsIHRyeWluZyB0byByZXNvbHZlIGl0IGZvciAyIGRheXMgYmVjYXVzZSBpIGRp
ZG4ndCBrbm93IHdoYXQgaQp3YXMgbWVhbnQuIFdlbGwgd2hlbiBpIGFkZGVkIHRoaXMgY29kZSB3
ZWxsIGkga25vdyBub3cuIFBsZWFzZSBtYWtlCnRoZSBlcnJvciBtb3JlIGRlc2NyaXB0aXZlLgoK
TXkgaXNzdWUgd2FzIGkgZW5jb3VudGVyZWQgZnJvbSBjaGFpbmxvYWQgY29tbWFuZCBpcyBiZWNh
dXNlCmBMb2FkSW1hZ2UoKWAgd2FzIHJldHVybmluZyBgRUZJX1VOU1VQUE9SVEVEYC4KCk15IHBh
dGNoIGFkZHJlc3NlcyB0aGlzIGlzc3VlLCBpIHNwZW50IGRvaW5nIHRoZSBoYXJkIHdvcmsgbXlz
ZWxmCmluc3RlYWQgb2YgcmVwb3J0aW5nIGFzIGFuIGVuaGFuY2VtZW50LCBzbyBhcG9sb2dpZXMg
bXkgbWlzdGFrZXMuCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2Fk
ZXIuYwpiL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKaW5kZXggODY5MzA3YmYz
Li40ZmQ0NmRmZGEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVy
LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwpAQCAtMzQ2LDYgKzM0
NiwxMiBAQCBncnViX2NtZF9jaGFpbmxvYWRlciAoZ3J1Yl9jb21tYW5kX3QgY21kCl9fYXR0cmli
dXRlX18gKCh1bnVzZWQpKSwKICAgIHsKICAgICAgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9PVVRf
T0ZfUkVTT1VSQ0VTKQogICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwg
Im91dCBvZiByZXNvdXJjZXMiKTsKKyAgICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9J
TlZBTElEX1BBUkFNRVRFUikKKyAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1F
TlQsICJ0aGUgaW1hZ2Ugc3VwcGxpZWQKcGFyYW10ZXJzIGFyZSBpbnZhbGlkIik7CisgICAgICBl
bHNlIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfTk9UX0ZPVU5EKQorICAgICAgIGdydWJfZXJyb3Ig
KEdSVUJfRVJSX0ZJTEVfTk9UX0ZPVU5ELCAidGhlIGltYWdlIG5vdCBmb3VuZCIpOworICAgICAg
ZWxzZSBpZiAoc3RhdHVzID09IEdSVUJfRUZJX1VOU1VQUE9SVEVEKQorICAgICAgIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9PUywgInRoZSBpbWFnZSBpcyB1bnN1cHBvcnRlZCIpOwogICAgICBl
bHNlCiAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3QgbG9hZCBpbWFn
ZSIpOwoKUGxlYXNlIGNvdWxkIHlvdSBjbGFyaWZ5LCBpZiB0aGVyZSBpcyBzb21lIGlzc3VlIHN0
aWxsIHRoZXJlLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
