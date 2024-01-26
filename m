Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 269EAC47422
	for <grub-devel@archiver.kernel.org>; Fri, 26 Jan 2024 08:14:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rTHM5-0003cU-SQ; Fri, 26 Jan 2024 03:14:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rTHM2-0003c9-Fz
 for grub-devel@gnu.org; Fri, 26 Jan 2024 03:14:26 -0500
Received: from mail-yb1-xb33.google.com ([2607:f8b0:4864:20::b33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rTHLy-0001Ji-KP
 for grub-devel@gnu.org; Fri, 26 Jan 2024 03:14:25 -0500
Received: by mail-yb1-xb33.google.com with SMTP id
 3f1490d57ef6-dc64926af85so97939276.0
 for <grub-devel@gnu.org>; Fri, 26 Jan 2024 00:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706256858; x=1706861658; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MqN+/dUT4v3TdPfwZd3Ch0kcAJelp1kLeM55U4f0ZzA=;
 b=YN0sheOYIPJPJ6Nm1/jTjgDiVKqfK9OPAHr5McFAxvyM3GVd76MLcvvykytG/5nwZw
 tIirfX/hICHekc/Iw3eh3zHyskna8oK4yyzu7wdGP15RTfh7Y9jzXhu5yYtJd4Zp+HXB
 58j4jAavYa5pe+Qm9me2O3L2gPwYvzlBsa1tZisVTtVf7hrDC88IeoKxUVQXtaxu0oMU
 63W4r7KD8u65DFyX4RZSM6mDEgcraqBkbXoKb0lZcJ96i/LaX+tDzZW7qE2mAucCwWvv
 UildyTTZ4+pEGyjpV3dcmY/YRuLWMBsdNrmjko8l11+eOCTIvb6vrp+iRHPGTEzUO3L0
 Nzsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706256858; x=1706861658;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=MqN+/dUT4v3TdPfwZd3Ch0kcAJelp1kLeM55U4f0ZzA=;
 b=N/Gr1vNraaltDCtGMf7zHkt11xfq3A2Mpw/r2y5K4Wtc10Kue4aBJwi061izPpMGaM
 1ay9qpVv8h10gRP3J1QF687kBkFIe6zGV4zu0JrQvgzx8UmqSz315iPwAhpXmesJC7vI
 9wlI1hO8LbxPNLB7WcYTe6/ZtMWxgIzvwdRFWPxSL6M0mYtNSopohNdBgfpeNpNds7AS
 kzTryb+SN+xWDTWq2riBZTNvKAN5OwareGFj7/jpUNmrvmS/d8I5vGCrNCHeldibTmAp
 U71SVMH+3J0XRZbxTjT11Aj/Bx6QLGtqkFc36nuDiGvMhek0C5ggZn4Sulm1MsOFyhNd
 izlw==
X-Gm-Message-State: AOJu0Yw4Xdd3zC51Q+tS8n3SLKE1NZ97HbqlhWald97Ojk1QMU2dSEoV
 aRXRPlC7ktrupbXbzjjGomlZlVT6dPRmCuM1+BVEUTi9RAzj7jTa8IVrnLcnKgg+rCfSnHASQ4y
 arfNrhEnvEzlQKdy+VDBsP05uaSjepdozUpg=
X-Google-Smtp-Source: AGHT+IGh34Kc+UErTeYT6FlK5bhawDHYnPqqgShcOp96+vEY7m2H7x/wOiXfsTx+fXSPbJQXAWV6z9dRxMTwPxPMV3I=
X-Received: by 2002:a25:ac54:0:b0:dc2:2093:462f with SMTP id
 r20-20020a25ac54000000b00dc22093462fmr853008ybd.62.1706256857998; Fri, 26 Jan
 2024 00:14:17 -0800 (PST)
MIME-Version: 1.0
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
 <CAEaD8JOd_SCOi+L_ZOGOw09CmeqRLqMtqfkb5G0qhiRH80Sg8w@mail.gmail.com>
In-Reply-To: <CAEaD8JOd_SCOi+L_ZOGOw09CmeqRLqMtqfkb5G0qhiRH80Sg8w@mail.gmail.com>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Fri, 26 Jan 2024 03:14:07 -0500
Message-ID: <CAAQmekdPHnWgCUjXQ9n8cO33BiBYQ-siTQZC1ZdNDF4axUhyHA@mail.gmail.com>
Subject: Re: [PATCH 0/3] Clean up unused values
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b33;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb33.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

SWYgSSBtYXkgYWRkIGEgc21hbGwgcG9pbnQsIGFwYXJ0IGZyb20gdGhlIGludmFyaWFudCBiZWlu
ZyBrZXB0LAppbml0aWFsaXppbmcgb24gZGVmaW5pdGlvbiBhbHNvIG1ha2VzIGJ1ZyBiZWhhdmlv
ciBtb3JlIGRldGVybWluaXN0aWMuCkh1bnRpbmcgZm9yIGEgYnVnIHRoYXQgb25seSBtYW5pZmVz
dHMgb24gY2VydGFpbiB1bmluaXRpYWxpemVkIHZhbHVlcwppbiBtZW1vcnkgaXMgaGFyZC4KCk9u
IFRodSwgSmFuIDI1LCAyMDI0IGF0IDU6MzLigK9QTSBWbGFkaW1pciAncGhjb2RlcicgU2VyYmlu
ZW5rbwo8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gSSBvcHBvc2UgdG8gYWxsIDMgcGF0
Y2hlcy4gVGhlc2UgYXNzaWdubWVudHMgYXJlIG5vdCByZWR1bmRhbnQgYnV0IGtlZXAgYW4gaW1w
b3J0YW50IGludmFyaWFudDogdGhlIHZhcmlhYmxlIGluIHF1ZXN0aW9uIGNhbiBiZSBwYXNzZWQg
dG8gZnJlZSgpLgo+IEZvciB0aGlzIGl0IG5lZWRzIHRvIGVpdGhlciBiZSBOVUxMIG9yIHBvaW50
IHRvIGEgdmFsaWQgYWxsb2NhdGVkIG1lbW9yeS4gSW4gdGhpcyBjb2RlIHRoaXMgZW5zdXJlcyB0
aGF0IHdlIG5ldmVyIGRvdWJsZSBmcmVlIGV2ZW4gYWZ0ZXIgY29kZSBjaGFuZ2VzCj4KPiBMZSBz
YW0uIDIwIGphbnYuIDIwMjQsIDA1OjUzLCBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3JhY2xl
LmNvbT4gYSDDqWNyaXQgOgo+Pgo+PiBDb3Zlcml0eSBsaXN0ZWQgdGhyZWUgdW51c2VkIHZhbHVl
IGJ1Z3MgaW4gdGhlIEdSVUIuIFRoZXNlIHBhdGNoZXMgaGVscCBjbGVhbgo+PiB1cCBhbmQgcmVt
b3ZlIHRoZXNlIHVuZWNjZXNzYXJ5IGJpdHMgb2YgY29kZS4KPj4KPj4gVGhlIENvdmVyaXR5IGJ1
Z3MgYmVpbmcgYWRkcmVzc2VkIGFyZToKPj4gQ0lEIDQyODg3NQo+PiBDSUQgNDI4ODc2Cj4+IENJ
RCA0Mjg4NzcKPj4KPj4gQWxlYyBCcm93biAoMyk6Cj4+ICAgICAgIGZzL2pmcy5jOiBDbGVhbiB1
cCByZWR1bmRhbnQgY29kZQo+PiAgICAgICBvc2RlcC91bml4L2dldHJvb3QuYzogQ2xlYW4gdXAg
cmVkdW5kYW50IGNvZGUKPj4gICAgICAgbG9hZGVyL2kzODYvbXVsdGlib290X21iaS5jOiBDbGVh
biB1cCByZWR1bmRhbnQgY29kZQo+Pgo+PiAgZ3J1Yi1jb3JlL2ZzL2pmcy5jICAgICAgICAgICAg
ICAgICAgICB8IDEgLQo+PiAgZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L211bHRpYm9vdF9tYmkuYyB8
IDIgKy0KPj4gIGdydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYyAgICAgICAgfCAxIC0KPj4g
IDMgZmlsZXMgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDMgZGVsZXRpb25zKC0pCj4+Cj4+Cj4+
Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4KPiBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBs
aXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
