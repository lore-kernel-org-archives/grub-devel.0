Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 08C45C4345F
	for <grub-devel@archiver.kernel.org>; Sat, 27 Apr 2024 06:33:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0bcb-0004nc-RV; Sat, 27 Apr 2024 02:33:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0bc4-0004h7-J0
 for grub-devel@gnu.org; Sat, 27 Apr 2024 02:32:45 -0400
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1s0bc2-0002hM-OL
 for grub-devel@gnu.org; Sat, 27 Apr 2024 02:32:44 -0400
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-61b92a83216so33104297b3.2
 for <grub-devel@gnu.org>; Fri, 26 Apr 2024 23:32:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1714199561;
 x=1714804361; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=yJln1NR4R+/SEe5tYI35U2YAnkJadyY1li4zHzPvgP8=;
 b=G/L/70Y6jnGbiw4RY1ezFCUvGqcxuHiH6TPir8rmTBs6kADnm2U5b/UDT9kuohnE8Z
 0+FbsNv5NevugI3opsqvmQl78lJF/jfiJ5Jgxw/EHOV8eKYxsIaXAnlvQ/uWphT4u0w/
 Nno0I0yeDMh8fhEag5+u7O+UWVPqGheTGg92brta1PoIs0dkyopXfCB9K3JJEwdJ+uA4
 67O3lVesPmwXjFIbiYTFNh2zMHWTXUMfX28xc6nzR+8P0/UmQXNruuL68NYVsipoZbCS
 mgrLUEeJDxLi80WiXLE4r16CL5sGpQVfIxzu8Rdk8MR170h0PzA1sVL+eql/3q+3aFj7
 Ud9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714199561; x=1714804361;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=yJln1NR4R+/SEe5tYI35U2YAnkJadyY1li4zHzPvgP8=;
 b=JRc4s2C375YTjXKMtu/MupcIuH3i+PEVEdoCfUNM13WzdUunzZNbv7i3lBFyB+6Em/
 mCSYBlHrCqOXlOo3O4y+wB97bT7PZVIn6zMCHYG2DaR78S0/8AcUQXMCV6rGzt0+v/jL
 czTVQgJ/aHQWyPrOjdd4vToERf20xbDf8ls95nBJ1TqyeBWFagUINEAkwiLiJzrwIWvN
 U2ZJ0yCu6yYOdixJvAEiqdBoO6R1MrEHu5u8Nvru6m+lOM9EgsSpUAYMpJE+AITQVoK3
 M8CBaRQaMfuvrXZGjv7TKO5A4JONDnXH4iPZZV9n8pSAQhUmgvs3Ja3MbhCZwiDy2fY2
 SJnw==
X-Gm-Message-State: AOJu0YwC6PRqt4QdHUi4lRZlAYxhMv9sDIrLiYCiMJAlHXNFKwg837Rk
 3SCcJ+WwCj/UmrUxckG1y07ovmvbffa669ENxjo1nZA2wLHcOJ2PR1xqhDstSw==
X-Google-Smtp-Source: AGHT+IE0a/OugcliOthhHIF7R+4F5HZvgIu4dCA5dmx8ySE+8+WiZz3CCxZzlrn/DNU9CPOylg54aw==
X-Received: by 2002:a05:690c:6c01:b0:614:2886:77ad with SMTP id
 ir1-20020a05690c6c0100b00614288677admr5250238ywb.14.1714199561262; 
 Fri, 26 Apr 2024 23:32:41 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 i190-20020a0dc6c7000000b00618876dc75fsm4402761ywd.27.2024.04.26.23.32.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 26 Apr 2024 23:32:40 -0700 (PDT)
Date: Sat, 27 Apr 2024 01:32:35 -0500
From: Glenn Washburn <development@efficientek.com>
To: Pascal Hambourg <pascal@plouf.fr.eu.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Fix
 GRUB_OS_PROBER_SKIP_LIST for non-EFI
Message-ID: <20240427013235.0e6ab6de@crass-HP-ZBook-15-G2>
In-Reply-To: <71538fee-34e5-4d4a-81b5-91bcf5d1b08b@plouf.fr.eu.org>
References: <71538fee-34e5-4d4a-81b5-91bcf5d1b08b@plouf.fr.eu.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=development@efficientek.com; helo=mail-yw1-x1129.google.com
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

T24gRnJpLCAxOSBKYW4gMjAyNCAxMToyODo1NSArMDEwMApQYXNjYWwgSGFtYm91cmcgPHBhc2Nh
bEBwbG91Zi5mci5ldS5vcmc+IHdyb3RlOgoKPiBHUlVCIGRvY3VtZW50YXRpb24gc3RhdGVzOgo+
IAo+ICdHUlVCX09TX1BST0JFUl9TS0lQX0xJU1QnCj4gICBMaXN0IG9mIHNwYWNlLXNlcGFyYXRl
ZCBGUyBVVUlEcyBvZiBmaWxlc3lzdGVtcyB0byBiZSBpZ25vcmVkIGZyb20KPiAgIG9zLXByb2Jl
ciBvdXRwdXQuIEZvciBlZmkgY2hhaW5sb2FkZXJzIGl0J3MgPFVVSUQ+QDxFRkkgRklMRT4KPiAK
PiBCdXQgdGhlIGFjdHVhbCBiZWhhdmlvdXIgZG9lcyBub3QgbWF0Y2ggdGhpcyBkZXNjcmlwdGlv
bi4gU2V0dGluZwo+IAo+ICAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUPSI8VVVJRD4iCj4gCj4g
ZG9lcyBub3QgaWdub3JlIG5vbi1FRkkgYm9vdCBsb2FkZXJzIGRldGVjdGVkIG9uIGZpbGVzeXN0
ZW0gPFVVSUQ+Lgo+IEluIG9yZGVyIHRvIHNraXAgbm9uLUVGSSBib290IGxvYWRlcnMsIHlvdSBt
dXN0IHNldAo+IAo+ICAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUPSI8VVVJRD5APERFVklDRT4i
Cj4gCj4gd2hpY2ggaXMgYm90aCBhYnN1cmQgKFVVSUQgYW5kIGRldmljZSBhcmUgcmVkdW5kYW50
KSBhbmQgd3JvbmcKPiAoZGV2aWNlIG5hbWVzIHN1Y2ggYXMgL2Rldi9zZCogbWF5IG5vdCBiZSBw
ZXJzaXN0ZW50IGFjcm9zcyBib290cykuCj4gCj4gVGhpcyBwYXRjaCBmaXhlcyB0aGUgZGV0ZWN0
aW9uIG9mICJAPEVGSSBGSUxFPiIgaW4gdGhlIGRldmljZSBzdHJpbmcKPiByZXBvcnRlZCBieSBv
cy1wcm9iZXIuCj4gCj4gRml4ZXM6IDU1ZTcwNmM5IChBZGQgR1JVQl9PU19QUk9CRVJfU0tJUF9M
SVNUIHRvIHNlbGVjdGl2ZWx5IHNraXBwaW5nIHN5c3RlbXMpCj4gCj4gTm90ZTogdGhlIFVVSUQg
bWF0Y2hpbmcgcmVnZXggdXNlcyB3b3JkIGJvdW5kYXJpZXMgJ1xiJyBidXQgJ0AnIGlzCj4gbm90
IGEgd29yZCBjaGFyYWN0ZXIuIEFzIGEgY29uc2VxdWVuY2UsIHNldHRpbmcKPiAKPiAgIEdSVUJf
T1NfUFJPQkVSX1NLSVBfTElTVD0iPFVVSUQ+QDxBTllUSElORz4iCj4gCj4gd2lsbCBpZ25vcmUg
bm9uLUVGSSBib290IGxvYWRlcnMgZGV0ZWN0ZWQgb24gZmlsZXN5c3RlbSA8VVVJRD4gZXZlbgo+
IHRob3VnaCB0aGUgZ29hbCBpcyB0byBpZ25vcmUgYSBnaXZlbiBFRkkgYm9vdCBsb2FkZXIgb25s
eS4KPiBIb3dldmVyIEkgdGhpbmsgdGhpcyBpcyBkZXNpcmFibGUgdG8gcHJlc2VydmUgdGhlIGJl
aGF2aW91ciBvZgo+IGV4aXN0aW5nIHNldHVwcyB3aGljaCB1c2UgR1JVQl9PU19QUk9CRVJfU0tJ
UF9MSVNUPSI8VVVJRD5APERFVklDRT4iLgoKSXQgd291bGQgYmUgZ29vZCB0byBoYXZlIHRoaXMg
aW4gYSBjb21tZW50IGluIGFuIGFwcHJvcHJpYXRlIHBsYWNlIGluCnRoZSBjb2RlLiBJIGtub3cg
b2Ygbm8gY29tcGxhaW50cyBhYm91dCB0aGlzLCBidXQgSSB0aGluayBpdCB3b3VsZCBiZQpnb29k
IHRvIHdvcmsgb24gdHJhbnNpdGlvbmluZyB0byB3aGF0IHNob3VsZCBiZSBkb25lLiBQZXJoYXBz
IHRoZQpjb3JyZWN0IGJlaGF2aW9yIHNob3VsZCBiZSBhdmFpbGFibGUgd2l0aCBhIGVudnZhciBh
bmQgd2FpdCBhIGZ1bGwKcmVsZWFzZSB0byB0byBlbmFibGUgYnkgZGVmYXVsdCBnaXZpbmcgcGVv
cGxlIHRpbWUgdG8gdHJhbnNpdGlvbi4KCkdsZW5uCgo+IAo+IFNpZ25lZC1vZmYtYnk6IFBhc2Nh
bCBIYW1ib3VyZyA8cGFzY2FsQHBsb3VmLmZyLmV1Lm9yZz4KPiAtLS0KPiAgdXRpbC9ncnViLmQv
MzBfb3MtcHJvYmVyLmluIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVy
LmluIGIvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCj4gaW5kZXggZTllMjE3MjA4Li5hMjRj
MDEzMzQgMTAwNjQ0Cj4gLS0tIGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCj4gKysrIGIv
dXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCj4gQEAgLTEyNSw3ICsxMjUsNyBAQCBmb3IgT1Mg
aW4gJHtPU1BST0JFRH0gOyBkbwo+ICAgIGlmIFVVSUQ9ImAke2dydWJfcHJvYmV9IC0tdGFyZ2V0
PWZzX3V1aWQgLS1kZXZpY2UgJHtERVZJQ0UlQCp9YCI7IHRoZW4KPiAgICAgIEVYUFVVSUQ9IiRV
VUlEIgo+ICAKPiAtICAgIGlmIFsgeCIke0RFVklDRSMqQH0iICE9IHggXSA7IHRoZW4KPiArICAg
IGlmIFsgeCIke0RFVklDRSVAKn0iICE9IHgiJHtERVZJQ0V9IiBdIDsgdGhlbgo+ICAgICAgICBF
WFBVVUlEPSIke0VYUFVVSUR9QCR7REVWSUNFIypAfSIKPiAgICAgIGZpCj4gIAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
