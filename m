Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAE66CCD19A
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:04:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gM8-0005cw-Pa; Fri, 17 Oct 2025 05:02:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gM1-0005cK-Ek
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:31 -0400
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLn-0007bg-Nv
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:28 -0400
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4711825a02bso5694915e9.2
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691733; x=1761296533; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hbYnIJ16ysOeprMzLs+uDds/IgV+PxbGtmQU3Bk/KO4=;
 b=NWuK00hk2ysKTp1LpRRJ+k2cbxLEefL6mo8zlgjezDsAqYJ38ZwsMmD88yqWGLynoF
 7uKZuANMu2co4orGf0G8W9TY3pCkNOtUCWYYo+ZnE6wpgLd9CsuoIQzlIX72wizPTvN/
 dz9bh2O/HuevEVkcE6tGG9KvgtGSh502NfrOhH70MM5UPhbc7Zr0lsW/CD5zlirve0Fw
 VtokMP77f3PCvpyXgo5IfbwL35xkEXHYURZEcnZXBm0W2HnPqKZat6hG8/w0k5LYKkjx
 VNHU1//beXYBok2BESMmU2tXexCncMqV2CsBXPN3wqAja06mp6OGH4yqWBHKT5c/iveb
 0Cbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691733; x=1761296533;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=hbYnIJ16ysOeprMzLs+uDds/IgV+PxbGtmQU3Bk/KO4=;
 b=IP499z1QbvHLoXw+TKPiE91DfihD0koKO4JaNNldwNGTrqAvly186dJ+H68yRGJwsc
 pbYb5HGBIi0BH9VT+13MB7NL2IVy4jeVdePFvTqBuQML9KcM4TaHvcsr6D6n7m1OyjP/
 L1PuEKL8Bae6INyVynTbrXthsrDPIbARKJjMbjLqNJIqFAaDGnRTRArfB00RtRpJJhk4
 di1V/SY+uhzQLxqBjeAzga1JKpdC33ZLKT3S65r19yljuYzdP1FsapnABSTT+pMBL+E2
 eNvZC0Tj2dCjaKe5+T7Ep2YIrwBlyiAkoVf84TX7gvn9B7jqDqAZeDH7mPM3x6vgL20Y
 4PDw==
X-Gm-Message-State: AOJu0YzhZdFPDxcYN0PVXR1DVVEK8lfgp2ZhZTYUlNS3lbx2Irclwf0A
 XCRHGpvO/NcSG2nWcHvlkk3YHaIt6i6oI75+xENx9E38YBABxqrubSp6OPfbjHvXkkkNGX8H4Kg
 8DhHH
X-Gm-Gg: ASbGncuEpx0iIyqVdBJfYNeJ9vYrNp3ut4c45P9mXei6ej6ciWPigwRPRlxISO2qO9E
 jRYHhHUt3qRiYnCK1LSDMGTwMKwwBQii7749LsNiSL2pzXsrGN2MyXrsvBNgD/OUYTJGigIHccw
 0w6aYWoWt7Va5357B2X+VbobjHkIIzhvmFuab33j49a+yDKTdNLuHjkXD4tQNKBKHyWZ9qODFsD
 q/sFQmj6H6Y5dMz/wE6ytgkkU26eEsyeiuwaa/QwBdEV+4Q8TuDLHRYkarH9REH3yQ1Ik5UtotO
 SBNAuu7zm8DgqvK11TqyaioN6gQ/oVB+pgfg0aG9/4M4PGe+3lYHkO3vxkL0dSd6AGQEbGMxlzo
 m2U8g+GcvcbWZR4f/lvz6udAwPB40omnLC/QwRyMEk+xuq8TGfmVgFzksehBIBSRPcecfhHZyGZ
 R4GjhHPOi/zWOz9hRno8wBraztHzPrmS+tQUv4dqfDiMH7adPb/bkHxAgeZqz9e29WPMid
X-Google-Smtp-Source: AGHT+IEEwDeoWUUrLaew7oIaob8l9bYQ83xsbvwRjy0/EGLkSYjHzrXRaugrEnwbhhRds+vhyqOAFg==
X-Received: by 2002:a5d:64c4:0:b0:40f:5eb7:f234 with SMTP id
 ffacd0b85a97d-42704d442f9mr2349440f8f.5.1760691732607; 
 Fri, 17 Oct 2025 02:02:12 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7992dd854a2sm25013509b3a.76.2025.10.17.02.02.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:12 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 09/12] btrfs: add environment block to reserved header area
Date: Fri, 17 Oct 2025 17:01:40 +0800
Message-ID: <20251017090143.326215-10-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCByZXNlcnZlcyBzcGFjZSBmb3IgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sg
aW5zaWRlIHRoZQpCdHJmcyBoZWFkZXIuIFRoZSBibG9jayBpcyBwbGFjZWQgYXQgYW4gb2Zmc2V0
IG9mIEdSVUJfRU5WX0JUUkZTX09GRlNFVAosIDI1NiBLaUIgZnJvbSB0aGUgc3RhcnQgb2YgdGhl
IGRldmljZSwgYW5kIG9jY3VwaWVzIG9uZSBzZWN0b3IuIFRvCnByb3RlY3QgdGhlIHNwYWNlLCBv
dmVyZmxvdyBndWFyZCBzZWN0b3JzIGFyZSBwbGFjZWQgYmVmb3JlIGFuZCBhZnRlcgp0aGUgcmVz
ZXJ2ZWQgYmxvY2suCgpUaGUgQnRyZnMgaGVhZGVyIGFscmVhZHkgZGVmaW5lcyByZWdpb25zIGZv
ciBib290bG9hZGVyIHVzZS4gQnkgYWRkaW5nCnRoaXMgZW50cnksIEdSVUIgZ2FpbnMgYSBmaXhl
ZCBhbmQgc2FmZSBsb2NhdGlvbiB0byBzdG9yZSB0aGUKZW52aXJvbm1lbnQgYmxvY2sgd2l0aG91
dCBjb25mbGljdGluZyB3aXRoIG90aGVyIHN0cnVjdHVyZXMgaW4gdGhlCmhlYWRlci4KCkFkZCBC
dHJmcyBhbmQgaXRzIHJlc2VydmVkIGFyZWEgaW5mb3JtYXRpb24gdG8gdGhlIGZzX2VudmJsa19z
cGVjIHRhYmxlLgpXaXRoIHRoZSBncm91bmR3b3JrcyBkb25lIGluIHByZXZpb3VzIHBhdGNoZXMs
IHRoZSBmdW5jdGlvbiBpcyBub3cKY29tcGxldGUgYW5kIHdvcmtpbmcgaW4gZ3J1Yi1lZGl0ZW52
LgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdl
ZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9mcy9i
dHJmcy5jIHwgMTAgKysrKysrKysrLQogaW5jbHVkZS9ncnViL2ZzLmggICAgfCAgMiArKwogdXRp
bC9ncnViLWVkaXRlbnYuYyAgfCAgOSArKysrKysrKy0KIDMgZmlsZXMgY2hhbmdlZCwgMTkgaW5z
ZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvYnRy
ZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCmluZGV4IDdiZjhkOTIyZi4uZmE1ZDg2MGViIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMuYworKysgYi9ncnViLWNvcmUvZnMvYnRyZnMu
YwpAQCAtMjMzNywxMSArMjMzNywxNiBAQCBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHsKICAqIGh0dHBz
Oi8vYnRyZnMud2lraS5rZXJuZWwub3JnL2luZGV4LnBocC9NYW5wYWdlL2J0cmZzKDUpI0JPT1RM
T0FERVJfU1VQUE9SVAogICogVGhlIGZpcnN0IDEgTWlCIG9uIGVhY2ggZGV2aWNlIGlzIHVudXNl
ZCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcHJpbWFyeQogICogc3VwZXJibG9jayB0aGF0IGlzIG9u
IHRoZSBvZmZzZXQgNjQgS2lCIGFuZCBzcGFucyA0IEtpQi4KKyAqCisgKiBOb3RlOiBJZiB0aGlz
IHRhYmxlIGlzIG1vZGlmaWVkLCBhbHNvIHVwZGF0ZQorICogdXRpbC9ncnViLWVkaXRlbnYuYzo6
ZnNfZW52YmxrX3NwZWMsIHdoaWNoIGRlc2NyaWJlcyB0aGUgZmlsZS1zeXN0ZW0KKyAqIHNwZWNp
ZmljIGxheW91dCBvZiByZXNlcnZlZCByYXcgYmxvY2tzIHVzZWQgYXMgZW52aXJvbm1lbnQgYmxv
Y2tzIHNvIHRoYXQKKyAqIGJvdGggc3RheSBjb25zaXN0ZW50LgogICovCiAKIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgewogICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIGF2YWlsYWJsZTsKLSAgc3RydWN0IGVt
YmVkX3JlZ2lvbiB1c2VkWzZdOworICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHVzZWRbOV07CiB9IGJ0
cmZzX2hlYWQgPSB7CiAgIC5hdmFpbGFibGUgPSB7MCwgR1JVQl9ESVNLX0tpQl9UT19TRUNUT1JT
ICgxMDI0KX0sIC8qIFRoZSBmaXJzdCAxIE1pQi4gKi8KICAgLnVzZWQgPSB7CkBAIC0yMzQ5LDYg
KzIzNTQsOSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgICB7R1JVQl9ESVNLX0tpQl9UT19T
RUNUT1JTICg2NCkgLSAxLCAxfSwgICAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVyZmxvdyBn
dWFyZC4gKi8KICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2NCksIEdSVUJfRElTS19L
aUJfVE9fU0VDVE9SUyAoNCl9LCAvKiA0IEtpQiBzdXBlcmJsb2NrLiAqLwogICAgIHtHUlVCX0RJ
U0tfS2lCX1RPX1NFQ1RPUlMgKDY4KSwgMX0sICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8q
IE92ZXJmbG93IGd1YXJkLiAqLworICAgIHsoR1JVQl9FTlZfQlRSRlNfT0ZGU0VUID4+IEdSVUJf
RElTS19TRUNUT1JfQklUUykgLSAxLCAxfSwgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLworICAg
IHsoR1JVQl9FTlZfQlRSRlNfT0ZGU0VUID4+IEdSVUJfRElTS19TRUNUT1JfQklUUyksIDF9LCAg
ICAgICAgIC8qIEVudmlyb25tZW50IEJsb2NrLiAqLworICAgIHsoR1JVQl9FTlZfQlRSRlNfT0ZG
U0VUID4+IEdSVUJfRElTS19TRUNUT1JfQklUUykgKyAxLCAxfSwgICAgIC8qIE92ZXJmbG93IGd1
YXJkLiAqLwogICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDEwMjQpIC0gMSwgMX0sICAg
ICAgICAgICAgICAgICAgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLwogICAgIHswLCAwfSAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8qIEFy
cmF5IHRlcm1pbmF0b3IuICovCiAgIH0KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9mcy5oIGIv
aW5jbHVkZS9ncnViL2ZzLmgKaW5kZXggZGY0YzkzYjE2Li44OWU0ZDJiOWIgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZ3J1Yi9mcy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9mcy5oCkBAIC0xMzIsNCArMTMy
LDYgQEAgZ3J1Yl9mc191bnJlZ2lzdGVyIChncnViX2ZzX3QgZnMpCiAKIGdydWJfZnNfdCBFWFBP
UlRfRlVOQyhncnViX2ZzX3Byb2JlKSAoZ3J1Yl9kZXZpY2VfdCBkZXZpY2UpOwogCisjZGVmaW5l
IEdSVUJfRU5WX0JUUkZTX09GRlNFVCAoMjU2ICogMTAyNCkKKwogI2VuZGlmIC8qICEgR1JVQl9G
U19IRUFERVIgKi8KZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMgYi91dGlsL2dydWIt
ZWRpdGVudi5jCmluZGV4IDFiOTIzYmY5Ny4uNDFiYjg2NzM5IDEwMDY0NAotLS0gYS91dGlsL2dy
dWItZWRpdGVudi5jCisrKyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKQEAgLTE1Myw5ICsxNTMsMTYg
QEAgc3RhdGljIGZzX2VudmJsa19vcHNfdCBmc19lbnZibGtfb3BzID0gewogCiAvKgogICogZnNf
ZW52YmxrX3NwZWMgZGVzY3JpYmVzIHRoZSBmaWxlLXN5c3RlbSBzcGVjaWZpYyBsYXlvdXQgb2Yg
cmVzZXJ2ZWQgcmF3Ci0gKiBibG9ja3MgdXNlZCBhcyBlbnZpcm9ubWVudCBibG9ja3MuCisgKiBi
bG9ja3MgdXNlZCBhcyBlbnZpcm9ubWVudCBibG9ja3MuIEF0IHByZXNlbnQgb25seSBCdHJmcyBp
cyBzdXBwb3J0ZWQuIE90aGVyCisgKiBmaWxlLXN5c3RlbXMgbWF5IGJlIGFkZGVkIGlmIHRoZXkg
cHJvdmlkZSBhIHNpbWlsYXIgZmFjaWxpdHkgYW5kIGF2b2lkIHRoZQorICogbGltaXRhdGlvbiBv
ZiB3cml0aW5nIHRvIENPVy4KKyAqCisgKiBOb3RlOiBJZiB0aGlzIHRhYmxlIGlzIG1vZGlmaWVk
LCBhbHNvIHVwZGF0ZQorICogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmM6OmJ0cmZzX2hlYWQsIHdoaWNo
IGRlZmluZXMgdGhlIGxheW91dCBpbiB0aGUgQnRyZnMKKyAqIGhlYWRlciBhbmQgZXhwb3J0cyBH
UlVCX0VOVl9CVFJGU19PRkZTRVQsIHNvIHRoYXQgYm90aCBzdGF5IGNvbnNpc3RlbnQuCiAgKi8K
IHN0YXRpYyBmc19lbnZibGtfc3BlY190IGZzX2VudmJsa19zcGVjW10gPSB7CisgIHsgImJ0cmZz
IiwgR1JVQl9FTlZfQlRSRlNfT0ZGU0VULCBHUlVCX0RJU0tfU0VDVE9SX1NJWkUgfSwKICAgeyBO
VUxMLCAwLCAwIH0KIH07CiAKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
