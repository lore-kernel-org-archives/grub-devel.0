Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A56A0C52D7D
	for <grub-devel@archiver.kernel.org>; Sat, 17 Aug 2024 14:20:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfKHl-0008Rq-Jv; Sat, 17 Aug 2024 10:20:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfKHk-0008Ri-SK
 for grub-devel@gnu.org; Sat, 17 Aug 2024 10:20:04 -0400
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfKHj-0002xZ-1T
 for grub-devel@gnu.org; Sat, 17 Aug 2024 10:20:04 -0400
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-690aabe2600so25047087b3.0
 for <grub-devel@gnu.org>; Sat, 17 Aug 2024 07:20:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723904402; x=1724509202; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Fn3tfZK17PSf9Vt4l7MQl2D0ynnw5UA1MRsHsB28iIU=;
 b=kNmG8WbtOuZKyUtfrbgn0QUesnNB8Hd7gWiaIATZTIFUDAcQiIy+xh1EOZXj8gmURW
 fsSrWz4DDrj86Ni5+o/yRqvwTrqnEbccWgKfP4bYa/806vHQQ0WDEpGMEgHshTCt0bao
 XO521MryPleju2yf30kUp7tlcuWhai01L+uO6GRpFgjMx/AFxQme0aGBkDakTuQ0v7Iy
 Ha6LxOc0iuQEKsxA3cHFtY6i3BCfvoKaX4etgBUt4gwoFk4CUMTVBbnWS2JRTk/XJot0
 ++BHvbX0HMP7f0rAl7aa2KwgNcRGp7EejyaoVijUhc4HGw1SLqShdd90bmngJUpdXSlW
 6Amg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723904402; x=1724509202;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Fn3tfZK17PSf9Vt4l7MQl2D0ynnw5UA1MRsHsB28iIU=;
 b=eBg/bv9kxXa5EMWC6YZ/CxJeNGYWDC7ZgJ1FrJImjufwRQPjI0FCCi2Ik1B31DSc4A
 bGsM/Re+YQEwBqBIIGn9u9fR27W/Fh+5BHQHRLOX0t1nCKXR/avo4dG5yy6n5yzTP3N4
 zzi7W0yWWUenFKqRanut+4P3RxYVp7lbwcO3QqAYjbPS0YSBLrtBdEcWc1ey0pdw8Roi
 b0mGL/TXe1DM1clkyaiotBpp720ci1WVayBqAc9rH/bQ0ShHXKL5TDIt+PtLCZuQqDiW
 CelzxDl90Xphl56SnVYie8Vegc2QEdAaZaYJb7Tc73UiE1V4ly6Qy/PT22YHQzdDmfGX
 i3Nw==
X-Gm-Message-State: AOJu0Yw8gYYjAYwfmjHuae5ZxMoAZzI9RduM4CHpa4/plCT3shRtksE1
 wpq21loc+Yf1+tpFcEBcATIkjQsae9g1r5+xCVpD5HOXaDmn3v9eK0yUFjr8eWsfVYpauZUrr3J
 oSvs1i7dyN5f3y6XWaJ+8hsVOkaDVkA==
X-Google-Smtp-Source: AGHT+IGAXgNbQBORQX/alaT5EYtkcHwb9aotDz0R3O1FpDHyFUXX6vnOuLSj5jRFk4hb6RSz1+rR/tOjau85uHn18oQ=
X-Received: by 2002:a05:690c:d1a:b0:64a:3e36:7fd1 with SMTP id
 00721157ae682-6b1ba5f82f5mr67611137b3.10.1723904401458; Sat, 17 Aug 2024
 07:20:01 -0700 (PDT)
MIME-Version: 1.0
References: <CA+04=Db6cMxz-Rt01=pgSSD6XN+FUWdnOqT18qhFOi+R9NLpWw@mail.gmail.com>
 <CAEaD8JPQ-=VD5qE0rATO6c0uPXqoJ=c1kV6SG5drZa6LNfb7KQ@mail.gmail.com>
In-Reply-To: <CAEaD8JPQ-=VD5qE0rATO6c0uPXqoJ=c1kV6SG5drZa6LNfb7KQ@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 17 Aug 2024 09:19:51 -0500
Message-ID: <CA+04=Da8YbAsMhh01bPMJ7=nPB0zJp7iWZ6X2-_OHmvQcwpC7Q@mail.gmail.com>
Subject: Re: Feedback Request: Bug #63894 (2038 issue) Proposed Change
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x112e.google.com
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

VGhhbmsgeW91LCBJIHNlZSBub3cgdGhlcmUgYXJlIHNvbWUgZnVuY3Rpb25zIEkgbWF5IGJlIGFi
bGUgdG8gdXNlCmFscmVhZHkgaW4gdGhlIEdSVUIgZ251bGliLCBJIHdpbGwgaW52ZXN0aWdhdGUg
dGhhdC4KClRoYW5rIHlvdSBmb3IgdGhlIHF1aWNrIGZlZWRiYWNrIQoKLSBBbmRyZXcKCk9uIFNh
dCwgQXVnIDE3LCAyMDI0IGF0IDk6MDPigK9BTSBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5r
bwo8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gTm8sIGl0J3MgbGljZW5zZS1pbmNvbXBh
dGlibGUuIFBsZWFzZSBkb24ndCB1c2UgdGhhdCBjb2RlLgo+Cj4gTGUgc2FtLiAxNyBhb8O7dCAy
MDI0LCAxNjo0NCwgQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+IGEgw6ljcml0
IDoKPj4KPj4gSGVsbG8sCj4+Cj4+IEknbSB0aGlua2luZyB0byB0cnkgdG8gYWRkcmVzcyBidWcg
NjM4OTQgKGdydWJfZGF0ZXRpbWUydW5peHRpbWUoKQo+PiBzdGlsbCBoYXMgdGhlIHllYXIgMjAz
OCBwcm9ibGVtKToKPj4gaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvPzYzODk0Cj4+Cj4+
IEkgY29uZmlybWVkIHRoZSBpc3N1ZSBpcyBzdGlsbCBwYXJ0aWFsbHkgcHJlc2VudCBpbgo+PiBp
bmNsdWRlL2dydWIvZGF0ZXRpbWUuaC4uLiB0aGUgZm9sbG93aW5nIGNoZWNrcyBhcmUgc3RpbGwg
cHJlc2VudCBhbmQKPj4gdGhlIGlzc3VlIG1lbnRpb25lZCBsb2NhbCB2YXJpYWJsZSBsaW1pdGF0
aW9ucyBhcmUgYWxzbyBzdGlsbCBhbgo+PiBpc3N1ZToKPj4KPj4gZ3J1Yl9kYXRldGltZTJ1bml4
dGltZSAoY29uc3Qgc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0aW1lLCBncnViX2ludDY0X3Qg
Km5peCkKPj4gewo+PiAgIGdydWJfaW50MzJfdCByZXQ7Cj4+IC4uLgo+PiAgIGlmIChkYXRldGlt
ZS0+eWVhciA+IDIwMzggfHwgZGF0ZXRpbWUtPnllYXIgPCAxOTAxKQo+PiAgICAgcmV0dXJuIDA7
Cj4+IC4uLgo+Pgo+PiBTaW1wbHkgY2hhbmdpbmcgdGhlIGxvY2FscyB0byA2NC1iaXQgYW5kIHJl
bW92aW5nIHRoZSAyMDM4IGxpbWl0IGRvZXMKPj4gbm90IGNvbXBsZXRlbHkgc29sdmUgdGhlIGlz
c3VlLCBhdCBzb21lIHBvaW50IHBhc3QgMjAzOCB0aGUgcmVzdWx0IG9mCj4+IHRoaXMgYWxnb3Jp
dGhtIHByb2R1Y2VzIGluY29ycmVjdCByZXN1bHRzLgo+Pgo+PiBUbyBjb21wbGV0ZWx5IHNvbHZl
IHRoZSBpc3N1ZSwgSSB3YW50ZWQgdG8gdXNlIHRoZSBhbGdvcml0aG0KPj4gaW1wbGVtZW50ZWQg
YnkgdGhlIExpbnV4IGtlcm5lbCBpbiBta3RpbWU2NCAodGltZS5jIGFyb3VuZCBsaW5lIDQ0OSk6
Cj4+IGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L3RvcnZh
bGRzL2xpbnV4LmdpdC90cmVlL2tlcm5lbC90aW1lL3RpbWUuYz9oPXY2LjExLXJjMwo+Pgo+PiBX
b3VsZCBpdCBiZSBhY2NlcHRhYmxlIHRvIGJhc2UgdGhlIEdSVUIgaW1wbGVtZW50YXRpb24gb24g
dGhlIExpbnV4Cj4+IEtlcm5lbCBhbGdvcml0aG0gYWJvdmU/Cj4+Cj4+IFRoYW5rcywKPj4gQW5k
cmV3Cj4+Cj4+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4KPiBfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFp
bGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
