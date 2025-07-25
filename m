Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12090C87FCA
	for <grub-devel@archiver.kernel.org>; Fri, 25 Jul 2025 13:55:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ufIt8-0000f9-KE; Fri, 25 Jul 2025 09:55:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ufIoy-0000GL-Os
 for grub-devel@gnu.org; Fri, 25 Jul 2025 09:50:50 -0400
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1ufIow-0005bX-O0
 for grub-devel@gnu.org; Fri, 25 Jul 2025 09:50:48 -0400
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-41b4ebb15e2so1063854b6e.3
 for <grub-devel@gnu.org>; Fri, 25 Jul 2025 06:50:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1753451443; x=1754056243; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KZXa4eMZJ/BcCGsUJQ3btEVghrt4XOx+7mHj4278JWc=;
 b=LwluO6hBJCzBSermKjpUOejCjJQj8+09n64PJuwXb8qB76+Q495MbzhFJYvoJVMH3u
 Ufxf6uL6joduFdFMCwQZJJ5E5No7gZtDOIZoW8ePrr+ItuEE7UTaJUSZdmvBIJ3LAjDw
 4ykbwvKhRvP5xEG/Zsh6kL8DBQapV5h6FrL6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753451443; x=1754056243;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KZXa4eMZJ/BcCGsUJQ3btEVghrt4XOx+7mHj4278JWc=;
 b=oH8qP+WvUPyL9mpmpDQqjugdUDWGHGJy19tU8CX6oCjL1W+LUqE0YGQoO5FRGJNGlh
 pTSIZgYHBqaERnjAD6y2v97ObF+kFGiUK10etS70a9ZJ8AyL4oV/nK/xfikTh5zI3VEU
 RazKt9MxdNZTQZ/JFD/Wphr4eZ/PUpkPIRJcmNoBezLQU/qJom1+DQw4DywLa5b4aQJe
 fNWlg+U1nMaW586bbw1/8yHLgUV1DXTIR39mwwItjREdF6o6D64sJSWi8v3jt4LpaUVL
 tBNT+Ce5qtr/j1O8N11zO/3A+D6gd5VQItcIJIZ7PFePjoFZDR+bk0hUzm4fhP9kCuzA
 yCkg==
X-Gm-Message-State: AOJu0YwOgl24ctu5TWuUJhcO/stS6VePrM/ibXn9/PH43JEwnB8dvd/q
 szImtB2pvVFvc1pdPKSJQZxkFNc+9RYqv650PhXCQQLTgaD99JY5YHNpCUTCqc/Q2xWqMvIYb/m
 K/0kjgT0W8Cc1ajn4+vYUJs1yHHsLQ90jUoViEWQAADLYeu1j4/8Wya4=
X-Gm-Gg: ASbGncv7hgsoOiSNLhL47mMfKNOa+sCs8w8y2mboxI8gele6yAcLXRyoM5/r+qIBbuc
 WzJ0gnuoes3cFfZL/K6sWr0Rh/sxX1d1hGLTLk+2MfP/Tahs+vsM2NM2knFNLuB/t6cheQo9KYC
 fxCeJ+yQtjflruJjTjZU2PmnHmQC2aMfpyWVqFeAJj0g7QtCG4nfbAO9sGBV7QyioGWcLyQlm2s
 7o78A==
X-Google-Smtp-Source: AGHT+IE2xttk/xBWGlLx6LssAshHClXE8EJC/xaR8j9WNFve9i3iVnTujTKjO06xHxFZ9tEk1LSvRH15GYbwfaaB3yA=
X-Received: by 2002:a05:6808:11cf:b0:40b:2566:942c with SMTP id
 5614622812f47-42bb991ca8amr1020860b6e.32.1753451443580; Fri, 25 Jul 2025
 06:50:43 -0700 (PDT)
MIME-Version: 1.0
References: <20250721162559.460454-1-frediano.ziglio@cloud.com>
 <20250725125633.zajiuzv3jvgyweed@tomti.i.net-space.pl>
In-Reply-To: <20250725125633.zajiuzv3jvgyweed@tomti.i.net-space.pl>
Date: Fri, 25 Jul 2025 14:50:32 +0100
X-Gm-Features: Ac12FXxVDDvm95mHuEfgBeA7pL9mKvFJ731UBfC24cvdmfakVNJ9bH3kEJs3HE4
Message-ID: <CACHz=ZjhxTjCCm2eUBiRjJ=Qh15FCbbBHKTnus_FY+459riAFw@mail.gmail.com>
Subject: Re: [PATCH] arm64/xen: Set correctly bootargs property for modules
To: Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::232;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-oi1-x232.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdWwgMjUsIDIwMjUgYXQgMTo1NuKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBOZXh0IHRpbWUgd2hlbiB5b3UgcG9zdCBYZW4gcGF0Y2hl
cyBwbGVhc2UgQ0MgWGVuLWRldmVsIHRvby4KPgo+IE9uIE1vbiwgSnVsIDIxLCAyMDI1IGF0IDA1
OjI1OjU3UE0gKzAxMDAsIEZyZWRpYW5vIFppZ2xpbyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+
ICJjbWRsaW5lX3NpemUiIGFscmVhZHkgYWNjb3VudCBmb3IgTlVMIHRlcm1pbmF0b3IsIHlvdSBj
YW4gc2VlCj4KPiBZb3UgY2FuIGRyb3AgcXVvdGVzIGZyb20gaGVyZS4KPgo+ID4gdGhpcyBpbiAi
eGVuX2Jvb3RfYmluYXJ5X2xvYWQiLgo+Cj4geGVuX2Jvb3RfYmluYXJ5X2xvYWQoKSB3aXRob3V0
IHF1b3RlcyBpbnN0ZWFkLi4uCj4KPiA+IFRoZSBzYW1lIHByb3BlcnR5IGlzIHNldCBjb3JyZWN0
bHkgZm9yIFhlbiBjb21tYW5kIGxpbmUuCj4gPgo+ID4gU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8g
WmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQuY29tPgo+Cj4gSSB3aWxsIGZpeCB0aGVzZSB0
d28gbWlub3IgaXNzdWVzIGZvciB5b3UuCj4KClRoYW5rcywgSSdsbCB0cnkgdG8gcmVtZW1iZXIg
Zm9yIG5leHQgdGltZQoKPiBTbywgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Li4uCj4KPiBEYW5pZWwKCkZyZWRpYW5vCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
