Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51B6BEE49A8
	for <grub-devel@archiver.kernel.org>; Mon, 21 Aug 2023 19:54:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYAyU-0005OD-Ho; Mon, 21 Aug 2023 15:54:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYAyT-0005Ny-2I
 for grub-devel@gnu.org; Mon, 21 Aug 2023 15:54:05 -0400
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYAyQ-000898-91
 for grub-devel@gnu.org; Mon, 21 Aug 2023 15:54:04 -0400
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-76d9a79e2fdso165076185a.1
 for <grub-devel@gnu.org>; Mon, 21 Aug 2023 12:54:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692647641;
 x=1693252441; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=t/18Btq84tWVCodz8wZ3vnp1X4PBiWH1uVV9P93XN3o=;
 b=xXE8vI7HD88bb7cFi/rEoGcu6/zTkPc3CkkyxtcNoH36iN8JwzarX6wRxvG61OHFVu
 nPjvxq5KAyYR559HXM5JxZ8bocGfWonb6u1lC7Yqvi/RO/Ru/8rlGc6HlMXgZ0HeuR63
 UPBCC3Iazr/p3HC88g4yFuYk8jC9KbQuYLssz7CHUaoD76f1gt6WIO+lV/uEmlVRW1gF
 PAI1GZfDfTyQRgqSmdJz7szer6PlqFsG0UiJS6KG6hiWwDlJItuSWfSPJ2uU5VTa6jDa
 vY6NE+lyjRy8jC3ctT0CUmDqCXJ/UU5wK/fMTHuFVCNy0kA3YdIw+prdYOms1XAFUY/c
 y67g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692647641; x=1693252441;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=t/18Btq84tWVCodz8wZ3vnp1X4PBiWH1uVV9P93XN3o=;
 b=IjmZpJNIgSRUcUHSyZZ7d1HLVYXC3GWNRC57i8xqmsm63puvncowxmiPJGrDRPr5MN
 4hOjBrOgTprL10u7nn1Lg8gWRpfszD9p1WjCvnSNMI6R9su4lMfFqtWoGUYEikGmN4NN
 6kN7RdE/LVwDgeYFk+q54XkzYhPkh0YktaYGmmANwVkyR6SmWgiqAkJ0Ef4uTs2F/t1s
 eRrjVv6Y48RTDoe42WNmbwZpDFCc7ENiho1uZFQf1rgdAdj9GUP0O1bYEwG1kCw3q5S/
 lVU2G/BFtdArERRU7UOm7ImNtucmzK0nxwUhHb59llE5oT7VYZpRZoMaKZcqB82iv8m0
 sH+w==
X-Gm-Message-State: AOJu0Yypo0c00XtFG0Q/YQz78QNTGeYgWUfiVhmpoR28e3pUGFyPCYD/
 L9mBKNIhXEWvqtBi0LPIKsgzKg==
X-Google-Smtp-Source: AGHT+IF7hucxxjh3JWdmPXoOXDnv6p7cyln7wUwcQrNAvRE+cTm2iDiOe5pPtMUCy/u7GDov7gt4gw==
X-Received: by 2002:a05:620a:3951:b0:76c:81b1:498f with SMTP id
 qs17-20020a05620a395100b0076c81b1498fmr9830616qkn.14.1692647641194; 
 Mon, 21 Aug 2023 12:54:01 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 g13-20020ae9e10d000000b0076827ce13f6sm2707495qkm.10.2023.08.21.12.53.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Aug 2023 12:54:00 -0700 (PDT)
Date: Mon, 21 Aug 2023 14:53:50 -0500
From: Glenn Washburn <development@efficientek.com>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, Olaf Hering
 <olaf@aepfle.de>
Subject: Re: [PATCH 1/2] docs: Use @pxref instead of @xref inside parenthesis
Message-ID: <20230821145350.0a52fb92@crass-HP-ZBook-15-G2>
In-Reply-To: <ZOFzGaOOvrEOyAdt@dj3ntoo>
References: <cover.1692426184.git.development@efficientek.com>
 <d85c7efc568196cd0e15f8d22bbdd6f81fd32a88.1692426184.git.development@efficientek.com>
 <ZOFzGaOOvrEOyAdt@dj3ntoo>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gU2F0LCAxOSBBdWcgMjAyMyAyMDo1Nzo0NSAtMDUwMApPc2thcmkgUGlyaG9uZW4gPHh4YzNu
Y29yZWR4eEBnbWFpbC5jb20+IHdyb3RlOgoKPiBPbiBTYXQsIEF1ZyAxOSwgMjAyMyBhdCAwMToy
NToxNiAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiBUaGUgQHhyZWYgY29tbWFuZCBp
cyBtZWFudCB0byBiZSB1c2VkIGF0IHRoZSBiZWdpbm5pbmcgb2YgYSBzZW50ZW5jZQo+ID4gYmVj
YXVzZSBpdHMgZXhwYW5zaW9uIGNyZWF0ZXMgYSAiU2VlICIgcHJlZml4LiBUaGUgQHB4cmVmIGV4
cGFuZHMgd2l0aAo+ID4gYSBwcmVmaXggb2YgInNlZSAiIGFuZCBpcyBtZWFudCB0byBiZSB1c2Vk
IHdpdGhpbiBwYXJlbnRoZXNpcy4gVGhpcyBhbHNvCj4gPiBmaXhlcyBhbiBpc3N1ZSB3aGVyZSB0
aGVyZSB3YXMgYSByZXBlYXRlZCAic2VlIiBpbiB0aGUgb3V0cHV0Lgo+IAo+IEknbSBub3QgcXVp
dGUgY29udmluY2VkIHRoaXMgaXMgY29ycmVjdC4KPiAKPiBUaGUgb3JpZ2luYWwgbG9va3MgbGlr
ZSB0aGlzIHdoZW4gdmlld2VkIGluIGluZm8oMSk6Cj4gCj4gICAgIEl0IHdpbGwgcmVhZCBhbGwg
Y29uZmlndXJhdGlvbiBzY3JpcHRzIGFzIGlmIGJvb3RpbmcgZGlyZWN0bHkgKHNlZQo+ICAgICAq
Tm90ZSBMb2FkaW5nIGFuIG9wZXJhdGluZyBzeXN0ZW0gZGlyZWN0bHk6OikuCj4gCj4gV2l0aCB5
b3VyIHBhdGNoIGFwcGxpZWQgaXQgbG9va3MgbGlrZSB0aGlzOgo+IAo+ICAgICBJdCB3aWxsIHJl
YWQgYWxsIGNvbmZpZ3VyYXRpb24gc2NyaXB0cyBhcyBpZiBib290aW5nIGRpcmVjdGx5ICgqbm90
ZQo+ICAgICBMb2FkaW5nIGFuIG9wZXJhdGluZyBzeXN0ZW0gZGlyZWN0bHk6OikuCj4gCj4gQWNj
b3JkaW5nIHRvIFRleGluZm8gZG9jcyBvbiBAcHhyZWYgWzFdLCBpdCB3aWxsIGV4cGFuZCBvdXQg
dG8gInNlZQo+IFsuLi5dIiBpbiBhIHByaW50ZWQgbWFudWFsIG9ubHkuIEl0IGV2ZW4gcmVjb21t
ZW5kcyB1c2luZyB0aGlzIHRvIG1ha2UKPiBpdCBjbGVhciAoYW5kIHZpc2libGUgaW4gaW5mbykg
dGhhdCAic2VlIiBpcyBwYXJ0IG9mIHRoZSByZW5kZXJlZCB0ZXh0Ogo+IAo+ICAgICBzZWUgQHJl
Zntub2RlLW5hbWV9Cj4gPiAKPiA+IFJlcG9ydGVkLWJ5OiBPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZm
aWNpZW50ZWsuY29tPgo+ID4gLS0tCj4gPiAgZG9jcy9ncnViLnRleGkgfCAyICstCj4gPiAgMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4gPiAKPiA+IGRpZmYg
LS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gPiBpbmRleCA2MWU5YTBl
OWViZjguLjhkYTVjM2YzNTljNSAxMDA2NDQKPiA+IC0tLSBhL2RvY3MvZ3J1Yi50ZXhpCj4gPiAr
KysgYi9kb2NzL2dydWIudGV4aQo+ID4gQEAgLTk1Niw3ICs5NTYsNyBAQCBpbmZvcm1hdGlvbi4K
PiA+ICBAc3Vic2VjdGlvbiBLZXhlYyB3aXRoIGdydWIyLWVtdQo+ID4gIAo+ID4gIEdSVUIgY2Fu
IGJlIHJ1biBpbiB1c2Vyc3BhY2UgYnkgaW52b2tpbmcgdGhlIGdydWIyLWVtdSB0b29sLiBJdCB3
aWxsCj4gPiAtcmVhZCBhbGwgY29uZmlndXJhdGlvbiBzY3JpcHRzIGFzIGlmIGJvb3RpbmcgZGly
ZWN0bHkgKHNlZSBAeHJlZntMb2FkaW5nCj4gPiArcmVhZCBhbGwgY29uZmlndXJhdGlvbiBzY3Jp
cHRzIGFzIGlmIGJvb3RpbmcgZGlyZWN0bHkgKEBweHJlZntMb2FkaW5nCj4gCj4gTWFraW5nIHRo
aXMgInNlZSBAcmVmIiBpbnN0ZWFkIG9mICJAcHhyZWYiIGtlZXBzIHRoZSAic2VlIiB3aGVuIHZp
ZXdlZAo+IGluIGluZm8gYW5kIGhvcGVmdWxseSBhbHNvIGZpeGVzIE9sYWYncyAiQHhyZWYgaW4g
cGFyZW50aGVzZXMiIGlzc3VlOgo+IAo+ICAgICBJdCB3aWxsIHJlYWQgYWxsIGNvbmZpZ3VyYXRp
b24gc2NyaXB0cyBhcyBpZiBib290aW5nIGRpcmVjdGx5IChzZWUKPiAgICAgKm5vdGUgTG9hZGlu
ZyBhbiBvcGVyYXRpbmcgc3lzdGVtIGRpcmVjdGx5OjopLgoKWWVwLCBJIGFncmVlLiBWMiBjb21p
bmcuCgpHbGVubgoKPiAKPiAtIE9za2FyaQo+IAo+IFsxXTogaHR0cHM6Ly93d3cuZ251Lm9yZy9z
b2Z0d2FyZS90ZXhpbmZvL21hbnVhbC90ZXhpbmZvLWh0bWwvXzAwNDBweHJlZi5odG1sCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
