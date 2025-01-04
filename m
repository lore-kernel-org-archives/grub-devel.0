Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01078E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 18:37:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tU91T-0007tK-Uf; Sat, 04 Jan 2025 13:37:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tU91R-0007t1-Ty
 for grub-devel@gnu.org; Sat, 04 Jan 2025 13:37:17 -0500
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tU91P-0001Ej-Sh
 for grub-devel@gnu.org; Sat, 04 Jan 2025 13:37:17 -0500
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-30229d5b229so138897241fa.0
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 10:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736015832; x=1736620632; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Dj9pb16clLnnYOhArod7BXfM7fn6uBCRhh6vJhAYkho=;
 b=QQ7HD0C8kvkG69Zx5QG571qpMPDysyN4pVsjtqJ0U7+HHiZaUp0cMpzg/SIOEgMKFq
 xugidB7vEjQPilYMn6ZFzMhDZH3z7N5fX2hcMFswdvqJ4+U3ATfZkxpJlOmsqutOjbUQ
 v2vl3mM3DS/FbXwANANl9De/ql9yE57qtiNdtbye1GBl64ree2oCUDhtmLYdiU85Zp5s
 dcclRfSkPZsQ+9tJMrJzbYhZesbs/hECc7UR9K8HuR7WS+WTsh1zdLB2DEn7Kl1EU3K0
 lS5j+MVne41zh6/h3EVDE05lajZXDU/odyME9jURmL0YrtCtiud3mPKgURhUxSyVe9fJ
 2WRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736015832; x=1736620632;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Dj9pb16clLnnYOhArod7BXfM7fn6uBCRhh6vJhAYkho=;
 b=rBTwWNkPW/pjyJ/zPYGMpdvS9j7WLmKAroVRbLo+JW3OC/YNF7PPkqI+V9NzbPRVcd
 l3qRpcm2ESF45rvJ1lP9dKxvtV8cIthsCxnqPua42s89dsJ1Lhnl6GfvppbhQ/CP9aJm
 oRr4VLwPLdfyPiqZyqbCgK8bVT/Tz7YTWe4aOdTRlvfZmaIejabfI3V3KCYf9xqBs0pr
 G/FJVp5DipcptqzsISGvPhCTCPHvuSiXXlIQHyDSco0NCANEM5Ep14EK5X7ZIsnQ7X2h
 VF9TaYyQr1AhaDsD2Efz+YNvrGZ/x4eXjmsJ3ttiHA+gqQGi10U/Yj3KF1GaYRYWhQpS
 qjkw==
X-Gm-Message-State: AOJu0YyyoFffZ0WF47WTvW5ZodlDOGlIegxUTKw5UVQgRzfJc/Myz5V0
 nSgVcV4jONabHPwzJv7FISNwTeWnKEiYjRalytSgyVlINRH/b/fzwnd4AVfblMroa0ukgD7oFKd
 vmd4zRn1+QD7ywZ4WVV1Fmo5C+p0oIg==
X-Gm-Gg: ASbGncvfxUKacHkdq7q+uR9sH9sV7bh+h3DLJ0iko/rNQZIqwyUQXJ0H7KD70Oz55f6
 egGYXflzD+6cfbtcBlOISh3bJ70DTX7EgrFpsTA==
X-Google-Smtp-Source: AGHT+IHn4xd0XDeNwr9Qc6ZouqVEeIIrn+q3HTk5mT6LPU9P3S0VmRsr3648xhsLsDoA7LCNHB4TQ/mCNnMSY+oXvKQ=
X-Received: by 2002:a05:651c:141f:b0:302:336a:82a1 with SMTP id
 38308e7fff4ca-304685e7072mr123027171fa.39.1736015832239; Sat, 04 Jan 2025
 10:37:12 -0800 (PST)
MIME-Version: 1.0
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-5-sudhakar@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-5-sudhakar@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 4 Jan 2025 21:36:56 +0300
Message-ID: <CAEaD8JPk1cxuY11Cqx+T9BcCvEFBa3FQ0KUPajq094-UU7Q_MA@mail.gmail.com>
Subject: Re: [PATCH v1 04/21] dl: provide a fake grub_dl_set_persistent for
 the emu target
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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

Z3J1Yi1lbXUgaGFzIDIgbW9kZXM6IGZ1bGwgd2l0aCBhbGwgbW9kdWxlcyBjb21waWxlZC1pbiBh
bmQgbGl0ZSB3aXRoCmFjdHVhbCBtb2R1bGUgbG9hZGluZyAobW9zdGx5IHVzZWZ1bCBmb3IgdGVz
dGluZyBtb2R1bGUgbG9hZGluZwppdHNlbGYuClNvIGp1c3QgYWRkaW5nIGlmIChtb2QpIC4uLiBp
cyBnb2luZyB0byBmaXggYWxsIGNhc2VzIGFuZCBhdm9pZHMgaWZkZWYKCk9uIFdlZCwgRGVjIDE4
LCAyMDI0IGF0IDU6NTjigK9QTSBTdWRoYWthciBLdXBwdXNhbXkKPHN1ZGhha2FyQGxpbnV4Lmli
bS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4K
PiBUcnlpbmcgdG8gc3RhcnQgZ3J1Yi1lbXUgd2l0aCBhIG1vZHVsZSB0aGF0IGNhbGxzIGdydWJf
ZGxfc2V0X3BlcnNpc3RlbnQKPiB3aWxsIGNyYXNoIGJlY2F1c2UgZ3J1Yi1lbXUgZmFrZXMgbW9k
dWxlcyBhbmQgcGFzc2VzIE5VTEwgdG8gdGhlIG1vZHVsZQo+IGluaXQgZnVuY3Rpb24uCj4KPiBQ
cm92aWRlIGFuIGVtcHR5IGZ1bmN0aW9uIGZvciB0aGUgZW11IGNhc2UuCj4KPiBGaXhlczogZWU3
ODA4ZTIxOTdjIChkbDogQWRkIHN1cHBvcnQgZm9yIHBlcnNpc3RlbnQgbW9kdWxlcykKPiBTaWdu
ZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5
OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGlu
Y2x1ZGUvZ3J1Yi9kbC5oIHwgMTEgKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDExIGlu
c2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZGwuaCBiL2luY2x1ZGUv
Z3J1Yi9kbC5oCj4gaW5kZXggNzUwZmM4ZDNkLi5mYjQ0NzY3OTcgMTAwNjQ0Cj4gLS0tIGEvaW5j
bHVkZS9ncnViL2RsLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZGwuaAo+IEBAIC0yNDIsMTEgKzI0
MiwyMiBAQCBncnViX2RsX2dldCAoY29uc3QgY2hhciAqbmFtZSkKPiAgICByZXR1cm4gMDsKPiAg
fQo+Cj4gKyNpZmRlZiBHUlVCX01BQ0hJTkVfRU1VCj4gKy8qCj4gKyAqIFVuZGVyIGdydWItZW11
LCBtb2R1bGVzIGFyZSBmYWtlZCBhbmQgTlVMTCBpcyBwYXNzZWQgdG8gR1JVQl9NT0RfSU5JVC4K
PiArICogU28gd2UgZmFrZSB0aGlzIG91dCB0byBhdm9pZCBhIE5VTEwgZGVyZWYuCj4gKyAqLwo+
ICtzdGF0aWMgaW5saW5lIHZvaWQKPiArZ3J1Yl9kbF9zZXRfcGVyc2lzdGVudCAoZ3J1Yl9kbF90
IG1vZCBfX2F0dHJpYnV0ZV9fKCh1bnVzZWQpKSkKPiArewo+ICt9Cj4gKyNlbHNlCj4gIHN0YXRp
YyBpbmxpbmUgdm9pZAo+ICBncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kKQo+
ICB7Cj4gICAgbW9kLT5wZXJzaXN0ZW50ID0gMTsKPiAgfQo+ICsjZW5kaWYKPgo+ICBzdGF0aWMg
aW5saW5lIGludAo+ICBncnViX2RsX2lzX3BlcnNpc3RlbnQgKGdydWJfZGxfdCBtb2QpCj4gLS0K
PiAyLjQzLjUKPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgoKLS0gClJl
Z2FyZHMKVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
