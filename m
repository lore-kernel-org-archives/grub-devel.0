Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F21DD0E6C1
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 08:10:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t2nSY-0005VX-7Z; Mon, 21 Oct 2024 04:08:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nSS-0005TA-0J
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:08 -0400
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t2nSQ-0001uR-73
 for grub-devel@gnu.org; Mon, 21 Oct 2024 04:08:07 -0400
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4315eeb2601so46815035e9.2
 for <grub-devel@gnu.org>; Mon, 21 Oct 2024 01:08:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729498084; x=1730102884; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=efd5fhI5gv08DoqRzCLIJgNUpkc+m2JBd60mPgBgBuY=;
 b=fuuHvcS+5iyWqe9uTS8TNwjaQLH0RsnbQKcOH2lNy3mWUD0pWHg1BpVOEhBWLYttuk
 y32PBO9UgEUrRPWagvwsJulaB4NYmjxVZOrc9HYIPEZIchAWUoluQYJWH9bWpJXSxsbe
 sk89sEIzrJNGeMPZNGfwRLJTfkf9QDgOE40NmYuEhHJpUWCZUQ7vYa7ntl5FuHo0Jxi0
 mqriVNi3ZEbcQ1dyjM1N5ujzwN0bBridUR9YF13r7oPI5NfXMfjGChJbel/ev4pk1Fhj
 36i/loKl06oDZNTCWA/ALn/Odizz3uheqQgaSj9QVUVkmxceEo7ctfk4C4FFqVyHDWtL
 HSdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729498084; x=1730102884;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=efd5fhI5gv08DoqRzCLIJgNUpkc+m2JBd60mPgBgBuY=;
 b=bEi69kaIHZCwYPy2Qxc8IcsKZcSa3Ieau3xkeeEX66B7KlkiTfuCW3jUF/xHPDxUD2
 xZiTOcs/1aD2SnoXchcppTzLJr7Pk9+UhARPYa2Xt8eZFsoQdRaAYu9PfUVgnSefJxh2
 MnlJTYlt2CFe08y5bi+BexYtn7AsTDmoIxqCdjposK3P9S4JnWHScGI5/3Sl2u/5XpCo
 YWJ53t4MeknOn6/BJPbSg1X47e4Il7z3eUHjIdsLRXsC3dSR6z8LISa2IQVoZyql+cXZ
 nNf/LqdW/gvrjjwfDQ2Z5lW/G5a2GhUvepCnIAHOayj4+oSMZ8fcPSTfInGGBUEjAotQ
 ah9Q==
X-Gm-Message-State: AOJu0YyVS8N7nCehWRLr2yvw4hqlCfwsXh3RtFgavsEWIF0DZJ9DUGCD
 54ulMfKTgT2QWkSJlByv6W66JJ6a6Du2pACOgm8ej5FvUvjb4v+Jlq7Wh2Th3iAZoaIi+OIs/FG
 k
X-Google-Smtp-Source: AGHT+IFknIAur4fGLUhcrGlBZNvG4iUKCQltvyF1PUacuHOgDuLY46dZMBelydJxJVgraQnnfvk0hw==
X-Received: by 2002:adf:9bc4:0:b0:37c:cdbf:2cc0 with SMTP id
 ffacd0b85a97d-37eb485d9d0mr8507127f8f.53.1729498084460; 
 Mon, 21 Oct 2024 01:08:04 -0700 (PDT)
Received: from localhost (111-240-137-26.dynamic-ip.hinet.net.
 [111.240.137.26]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-2e5ad5178ebsm2948685a91.57.2024.10.21.01.08.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Oct 2024 01:08:04 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v20 15/33] asn1_test: exclude a testcase when long and int are
 the same
Date: Mon, 21 Oct 2024 16:06:53 +0800
Message-ID: <20241021080712.14138-16-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241021080712.14138-1-glin@suse.com>
References: <20241021080712.14138-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=glin@suse.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlcmUgaXMgYSB0ZXN0Y2FzZSB0byB0ZXN0IHRoZSB2YWx1ZXMgbGFyZ2VyIHRoYW4gJ2ludCcg
YnV0IHNtYWxsZXIKdGhhbiAnbG9uZycuIEhvd2V2ZXIsIGZvciBzb21lIGFyY2hpdGVjdHVyZXMs
ICdsb25nJyBhbmQgJ2ludCcgYXJlIHRoZQpzYW1lLCBhbmQgdGhlIGNvbXBpbGVyIG1heSBpc3N1
ZSBhIHdhcm5pbmcgbGlrZSB0aGlzOgoKZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9v
dmVyZmxvdy5jOjQ4OjUwOiBlcnJvcjogbGVmdCBzaGlmdCBvZiBuZWdhdGl2ZSB2YWx1ZSBbLVdl
cnJvcj1zaGlmdC1uZWdhdGl2ZS12YWx1ZV0KICAgICAgIHVuc2lnbmVkIGxvbmcgbnVtID0gKChs
b25nKSBHUlVCX1VJTlRfTUFYKSA8PCAyOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIF5+CgpUbyBhdm9pZCB0aGUgdW5uZWNlc3NhcnkgZXJyb3IsIHRo
ZSB0ZXN0Y2FzZSBpcyBvcHRlZCBvdXQgd2hlbgpHUlVCX0xPTkdfTUFYIGlzIG5vdCBsYXJnZXIg
dGhhbiBHUlVCX0lOVF9NQVguCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0
ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogLi4u
ZS1hLXRlc3RjYXNlLXdoZW4tbG9uZy1hbmQtaW50LWFyZS10LnBhdGNoIHwgNDcgKysrKysrKysr
KysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDQ3IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAxMy1hc24xX3Rlc3QtZXhj
bHVkZS1hLXRlc3RjYXNlLXdoZW4tbG9uZy1hbmQtaW50LWFyZS10LnBhdGNoCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMTMtYXNuMV90ZXN0LWV4Y2x1ZGUt
YS10ZXN0Y2FzZS13aGVuLWxvbmctYW5kLWludC1hcmUtdC5wYXRjaCBiL2dydWItY29yZS9saWIv
bGlidGFzbjEtcGF0Y2hlcy8wMDEzLWFzbjFfdGVzdC1leGNsdWRlLWEtdGVzdGNhc2Utd2hlbi1s
b25nLWFuZC1pbnQtYXJlLXQucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi5lM2ZkZTc2MzkKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
LXBhdGNoZXMvMDAxMy1hc24xX3Rlc3QtZXhjbHVkZS1hLXRlc3RjYXNlLXdoZW4tbG9uZy1hbmQt
aW50LWFyZS10LnBhdGNoCkBAIC0wLDAgKzEsNDcgQEAKK0Zyb20gNzM3YmVmMTM3OTZmNmRiZWI0
MTc4ZDQyYmRiMWYzZTQ5Njk3MWQ1MiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgorRGF0ZTogTW9uLCA3IE9jdCAyMDI0IDExOjMzOjE5ICsw
ODAwCitTdWJqZWN0OiBbUEFUQ0ggMTMvMTNdIGFzbjFfdGVzdDogZXhjbHVkZSBhIHRlc3RjYXNl
IHdoZW4gbG9uZyBhbmQgaW50IGFyZSB0aGUKKyBzYW1lCisKK1RoZXJlIGlzIGEgdGVzdGNhc2Ug
dG8gdGVzdCB0aGUgdmFsdWVzIGxhcmdlciB0aGFuICdpbnQnIGJ1dCBzbWFsbGVyCit0aGFuICds
b25nJy4gSG93ZXZlciwgZm9yIHNvbWUgYXJjaGl0ZWN0dXJlcywgJ2xvbmcnIGFuZCAnaW50JyBh
cmUgdGhlCitzYW1lLCBhbmQgdGhlIGNvbXBpbGVyIG1heSBpc3N1ZSBhIHdhcm5pbmcgbGlrZSB0
aGlzOgorCitncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmM6NDg6NTA6
IGVycm9yOiBsZWZ0IHNoaWZ0IG9mIG5lZ2F0aXZlIHZhbHVlIFstV2Vycm9yPXNoaWZ0LW5lZ2F0
aXZlLXZhbHVlXQorICAgICAgIHVuc2lnbmVkIGxvbmcgbnVtID0gKChsb25nKSBHUlVCX1VJTlRf
TUFYKSA8PCAyOworICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBefgorCitUbyBhdm9pZCB0aGUgdW5uZWNlc3NhcnkgZXJyb3IsIHRoZSB0ZXN0Y2FzZSBp
cyBvcHRlZCBvdXQgd2hlbgorR1JVQl9MT05HX01BWCBpcyBub3QgbGFyZ2VyIHRoYW4gR1JVQl9J
TlRfTUFYLgorCitTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4K
K1NpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorLS0tCisgZ3J1Yi1jb3Jl
L3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jIHwgMyArKy0KKyAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCisKK2RpZmYgLS1naXQgYS9ncnViLWNv
cmUvdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmMgYi9ncnViLWNvcmUvdGVzdHMvYXNu
MS90ZXN0cy9UZXN0X292ZXJmbG93LmMKK2luZGV4IDY1ODQzYWJmNi4uZmRlZmY1NjM0IDEwMDY0
NAorLS0tIGEvZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jCisrKysg
Yi9ncnViLWNvcmUvdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmMKK0BAIC00Myw3ICs0
Myw3IEBAIHRlc3Rfb3ZlcmZsb3cgKHZvaWQpCisgCisgICAvKiBUZXN0IHRoYXQgdmFsdWVzIGxh
cmdlciB0aGFuIGludCBidXQgc21hbGxlciB0aGFuIGxvbmcgYXJlCisgICAgICByZWplY3RlZC4g
IFRoaXMgbGltaXRhdGlvbiB3YXMgaW50cm9kdWNlZCB3aXRoIGxpYnRhc24xIDIuMTIuICovCist
ICBpZiAoR1JVQl9MT05HX01BWCA+IEdSVUJfSU5UX01BWCkKKysjaWYgKEdSVUJfTE9OR19NQVgg
PiBHUlVCX0lOVF9NQVgpCisgICAgIHsKKyAgICAgICB1bnNpZ25lZCBsb25nIG51bSA9ICgobG9u
ZykgR1JVQl9VSU5UX01BWCkgPDwgMjsKKyAgICAgICB1bnNpZ25lZCBjaGFyIGRlclsyMF07CitA
QCAtNjEsNiArNjEsNyBAQCB0ZXN0X292ZXJmbG93ICh2b2lkKQorIAkgIHJldHVybiAxOworIAl9
CisgICAgIH0KKysjZW5kaWYKKyAKKyAgIC8qIFRlc3QgdGhhdCB2YWx1ZXMgbGFyZ2VyIHRoYW4g
d291bGQgZml0IGluIHRoZSBpbnB1dCBzdHJpbmcgYXJlCisgICAgICByZWplY3RlZC4gIFRoaXMg
cHJvYmxlbSB3YXMgZml4ZWQgaW4gbGlidGFzbjEgMi4xMi4gKi8KKy0tIAorMi40My4wCisKLS0g
CjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
