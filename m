Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 830ABC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:41:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWEq-0004zR-LQ; Sun, 10 Dec 2023 21:41:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWEo-0004zF-LH
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:41:42 -0500
Received: from mail-yb1-xb32.google.com ([2607:f8b0:4864:20::b32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWEn-0006cT-75
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:41:42 -0500
Received: by mail-yb1-xb32.google.com with SMTP id
 3f1490d57ef6-db537948ea0so3788559276.2
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262500; x=1702867300; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=+ggvzVCiH8uU9xKvrOh7FUL+Zj5adT2GtXTsO6SYBtY=;
 b=IozKb+O920dDCjVCUOWb6vOQ/fcmIBYcZX7qwm3DpdE9vaHZV7MUZ10Pgj6PMPObIY
 URfcr4hVIc0VegBqZLkHh5VZEQyr/9EzK0JXIGnzQOumcCqj+sYCZCCPFsaSZDs36B6j
 ToCFxNRT6VdJo5bzh+TBt/V0gn9wrsnnLskbgL8dkY04n5GsNn30tneT0BzeZ/JRjBRV
 74g+rSIjxzd3Ft33UMHdmESGv9NatVOU98UGxTAWOkbAHAhWf/cc5YCNQ63gUUbMn8PD
 gtBDkDbphYiRxhbqj9TnJ1DrVWh8qIXnbafxEdhlEOSG39rYnogat2/ggCD+PI8RqYsL
 MVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262500; x=1702867300;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=+ggvzVCiH8uU9xKvrOh7FUL+Zj5adT2GtXTsO6SYBtY=;
 b=tbxp2wpxP4cffh7O4ooPVvysIuh91uTgYtnkgtntmdGzdgcx16Z1Ua2VDXqnUYE6/i
 BhZd3pKBld/2LHksHFL/GOKh6yGPvL+xeZ/7HgXclY+P0uuGe3OzMgj/Mg91qZocR5Bn
 Te6HKqrNyCM/JEXMb0uLw0P+SWMAW+/dKiaGrDaUKlqZtf6HTjA1j8BN7vaINDec01U/
 8u9E8a4dNHU4dCWhLo+PI2Y8IBR3Oc20UhynuZb+0dn1wt+DeKudRbGz8iF9nInLMMcc
 CjCndsK6uswTvyfUhqQqOeo8bJNJRBXlfuwtS509XWtzbp5TEsvjCJ0Hj9ZknjE5PHGa
 BGCg==
X-Gm-Message-State: AOJu0YwU6z24bcRyy0VfpV/wMB0Nn30eA12DrRZL1RRncq/AD2qe1A7t
 3SI+kh6YdAFrkWHk6bRL84ZeguQO9jDj72+900onRsJyDZexVmVU
X-Google-Smtp-Source: AGHT+IE8BjUzfsI0KqhHIThx32vORnDDgvjic6njVYsruqfyO3xH64bsLdWV/ZePf+UziKIMFRQyB0C/dUZs8WEte3U=
X-Received: by 2002:a25:ae84:0:b0:db7:dacf:59d1 with SMTP id
 b4-20020a25ae84000000b00db7dacf59d1mr2020546ybj.69.1702262499575; Sun, 10 Dec
 2023 18:41:39 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:41:26 +0100
Message-ID: <CAEaD8JPwi7ekdAzNLeYgE-6XZ=vqw4kcVH4tchTLs1eViLEEbg@mail.gmail.com>
Subject: [PATCH 07/14] Don't use %m formatter
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009b0a0c060c32dfb6"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b32;
 envelope-from=phcoder@gmail.com; helo=mail-yb1-xb32.google.com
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

--0000000000009b0a0c060c32dfb6
Content-Type: text/plain; charset="UTF-8"

It's not available on NetBSD outside of syslog. Using strerror is more reliable
as we retrieve errno immediately rather than down the stack

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000009b0a0c060c32dfb6
Content-Type: text/x-patch; charset="US-ASCII"; name="0007-Don-t-use-m-formatter.patch"
Content-Disposition: attachment; filename="0007-Don-t-use-m-formatter.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b4rir0>
X-Attachment-Id: f_lq0b4rir0

RnJvbSBjODk5MGJkYTJkZTU0Y2Y4N2RlNjU4MzU0MzZiYTBiMjE4MmIwZTVjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMjozMjo0NSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDcvMTRdIERvbid0IHVzZSAlbSBmb3JtYXR0ZXIKCkl0J3Mgbm90IGF2YWlsYWJsZSBvbiBOZXRC
U0Qgb3V0c2lkZSBvZiBzeXNsb2cuIFVzaW5nIHN0cmVycm9yIGlzIG1vcmUgcmVsaWFibGUKYXMg
d2UgcmV0cmlldmUgZXJybm8gaW1tZWRpYXRlbHkgcmF0aGVyIHRoYW4gZG93biB0aGUgc3RhY2sK
ClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgot
LS0KIHV0aWwvZWRpdGVudi5jIHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZWRpdGVudi5jIGIvdXRpbC9l
ZGl0ZW52LmMKaW5kZXggYzUzMmIwNDZmLi45Y2FmZDgzOGQgMTAwNjQ0Ci0tLSBhL3V0aWwvZWRp
dGVudi5jCisrKyBiL3V0aWwvZWRpdGVudi5jCkBAIC05MSw3ICs5MSw3IEBAIGdydWJfdXRpbF9j
cmVhdGVfZW52YmxrX2ZpbGUgKGNvbnN0IGNoYXIgKm5hbWUpCiAgICAgICBlbHNlIGlmIChyZXRz
aXplIDwgMCkKICAgICAgICAgewogICAgICAgICAgIGZyZWUgKGxpbmtidWYpOwotICAgICAgICAg
IGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IHJlbmFtZSB0aGUgZmlsZSAlcyB0byAlczogJW0i
KSwgbmFtZW5ldywgbmFtZSk7CisgICAgICAgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qg
cmVuYW1lIHRoZSBmaWxlICVzIHRvICVzOiAlcyIpLCBuYW1lbmV3LCBuYW1lLCBzdHJlcnJvcihl
cnJubykpOwogICAgICAgICB9CiAgICAgICBlbHNlIGlmIChyZXRzaXplID09IHNpemUpCiAgICAg
ICAgIHsKQEAgLTEyOCw3ICsxMjgsNyBAQCBncnViX3V0aWxfY3JlYXRlX2VudmJsa19maWxlIChj
b25zdCBjaGFyICpuYW1lKQogICBmcmVlIChyZW5hbWVfdGFyZ2V0KTsKIAogICBpZiAocmMgPCAw
KQotICAgIGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IHJlbmFtZSB0aGUgZmlsZSAlcyB0byAl
czogJW0iKSwgbmFtZW5ldywgbmFtZSk7CisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qg
cmVuYW1lIHRoZSBmaWxlICVzIHRvICVzOiAlcyIpLCBuYW1lbmV3LCBuYW1lLCBzdHJlcnJvcihl
cnJubykpOwogI2VuZGlmCiAKICAgZnJlZSAobmFtZW5ldyk7Ci0tIAoyLjM5LjIKCg==
--0000000000009b0a0c060c32dfb6
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000009b0a0c060c32dfb6--

