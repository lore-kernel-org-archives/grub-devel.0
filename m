Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ACB86E77183
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 06:49:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNnrS-0000hY-4K; Wed, 18 Dec 2024 01:48:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tNnrM-0000hF-Qy
 for grub-devel@gnu.org; Wed, 18 Dec 2024 01:48:42 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tNnrK-0004Yp-P6
 for grub-devel@gnu.org; Wed, 18 Dec 2024 01:48:40 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-385df53e559so4925154f8f.3
 for <grub-devel@gnu.org>; Tue, 17 Dec 2024 22:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734504515; x=1735109315; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=GEslQWHgpUHdU72CbxH1eB7AugXFGgckgeoGacbLoUo=;
 b=RNbX07wFzeo3JbaEXQJMK4dCf11U6747OUBXhfYwVdIA/rPcW42PQAqfl6l8I5m0yY
 8qus4QB/7/MKvn+YP0PVkjDMAa8LvNFg/lxBYfKzZp2xjuviAeb5bxHZ9E7s6b3eMUn3
 lkx6r8/YtwmLBZT9ax2jixcFvFcYtWA/UWwBlWJ6C5aF4ggqHmOvD116pDiHAJ7HoVow
 q/r6hLXT79B3TcNFlXTWsv/ygwkPFtcJeK0rXXp5X5SEZNvFQsPxVAY4zZ9ZZiv79lhm
 YUlSa62u1Slv6xmh5Wur2tQVXLRwwSODHl4KPGllBCvL68VTxCD3M0Kxzh2INAJbwM3b
 rWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734504515; x=1735109315;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GEslQWHgpUHdU72CbxH1eB7AugXFGgckgeoGacbLoUo=;
 b=KhF7dqIbMX7pEpqKqD6njDYLhLMrZNlu4uWi3lbDeKLFPdobbrK/Y+43zLdXY+bUu6
 gH4djtY7m6nCyvncxlogpcw24UhO+YRZGE1ezwt6J2lgdpk1CnJAUjTH9TexVy4eU0/L
 eQ/eD0VC+2yojOHe+xMnrtqfM3yJi/wTURarRO4avFusx2dAci7KUoyIIK17xnGVMFVD
 1oudb4SErZLpBe7jbMxW5l1ae/XpKZpO6t/P/tlKIVu3dAdT023RDQ3+S572npEQRMTm
 awBT7so3q7nU4gF3NkyQo1XLXDuyvnKWxUzGFmocb+MJUO1AtwpdgO+32OVAevIIc7AQ
 FoFA==
X-Gm-Message-State: AOJu0Yx3cdE6iwDN0c/KM+D7Q8wZoLMY+QlPHqi5n3e1G7hUCZh/SaXQ
 HM9bQmQfeqHGeFniEcD2U2+3f0I+HJZAEIpB3e87iLA1dRXYATjJg4rQWatCvp0=
X-Gm-Gg: ASbGncudZ8S09QW7P5pUHQu8wzVNc1d7AM9IT42QbDpJDLFPVyqjD1TPKm4Tp1+jL7I
 B7X0WQofLfJuRYh/wuXwkOcDd3LfZNO1/+h539i5WsczBRigB8HEsDxYVdpL1H3+4r9RBllD3T3
 X0Micy25RqzvMHIaL0igT9EFTHWPlTFWNETM0XJx52dkshNgwWXlBf9smHs4USw0He/MT6kCOCc
 RCoo5gnzkqOpssw16BecG0F6Hk62dKN+sE7rbIhKk1oE3iocZI6Vfq9MVS4pbZ33Q9Q6qJ8F8jP
 VyF77NkGnQ==
X-Google-Smtp-Source: AGHT+IGkpEh19wn5nbPn2gPIdfgoxWvBO1EHWVqpNAFI8/F8JbuIhJ5H2It1d6wTxhirVAtrCotL3w==
X-Received: by 2002:a5d:47af:0:b0:386:4a0d:bb23 with SMTP id
 ffacd0b85a97d-388e4d2f4d7mr1190528f8f.11.1734504515580; 
 Tue, 17 Dec 2024 22:48:35 -0800 (PST)
Received: from GaryLaptop (111-240-151-87.dynamic-ip.hinet.net.
 [111.240.151.87]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-218a1db5883sm69168365ad.41.2024.12.17.22.48.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Dec 2024 22:48:35 -0800 (PST)
Date: Wed, 18 Dec 2024 14:48:31 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v2] tpm2_key_protector: dump PCRs on policy fail
Message-ID: <uryrkai3i4xh6qwggpc6csq3trqjqa5rzbtdzjzfdpr5k675lm@b35yhbyhkh7e>
References: <20241212061124.20052-1-glin@suse.com>
 <Z2BVMpBZdSs+AdFp@tomti.i.net-space.pl>
 <h5av6lshqxdejdjnzid6opjv62vykckobho53cpv4f4zelieu6@lbjzi7dgtjyg>
 <pvf6ggxv3pfe5joout2ljhwsmqxne63qahemwxjgigg2q6wede@wktw77ffx3ze>
 <Z2GKrgBa5C/uv40Z@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <Z2GKrgBa5C/uv40Z@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=glin@suse.com; helo=mail-wr1-x42f.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 mchang@suse.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBEZWMgMTcsIDIwMjQgYXQgMDM6Mjk6MDJQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgRGVjIDE3LCAyMDI0IGF0IDExOjQ1OjMyQU0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gT24gVHVlLCBEZWMgMTcsIDIwMjQgYXQgMDk6MzU6MzRBTSArMDgwMCwgR2Fy
eSBMaW4gd3JvdGU6Cj4gPiA+IE9uIE1vbiwgRGVjIDE2LCAyMDI0IGF0IDA1OjI4OjM0UE0gKzAx
MDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+ID4gPiBPbiBUaHUsIERlYyAxMiwgMjAyNCBhdCAw
MjoxMToyNFBNICswODAwLCBHYXJ5IExpbiB3cm90ZToKPiA+ID4gPiA+IFBDUiBtaXNtYXRjaGlu
ZyBpcyBvbmUgY29tbW9uIGNhdXNlIG9mIFRQTSBrZXkgdW5zZWFsaW5nIGZhaWwuIFNpbmNlIHRo
ZQo+ID4gPiA+ID4gc3lzdGVtIG1heSBiZSBjb21wcm9taXNlZCwgaXQgaXMgbm90IHNhZmUgdG8g
Ym9vdCBpbnRvIE9TIHRvIGdldCB0aGUgUENSCj4gPiA+ID4gPiB2YWx1ZXMgYW5kIFRQTSBldmVu
dGxvZyBmb3IgdGhlIGZ1cnRoZXIgaW52ZXN0aWdhdGlvbi4KPiA+ID4gPiA+Cj4gPiA+ID4gPiBU
byBwcm92aWRlIHNvbWUgaGludHMsIEdSVUIgbm93IGR1bXBzIFBDUnMgb24gcG9saWN5IGZhaWws
IHNvIHRoZSB1c2VyCj4gPiA+ID4gPiBjYW4gY2hlY2sgdGhlIGN1cnJlbnQgUENSIHZhbHVlcy4g
UENSIDB+MTUgYXJlIGNob3NlbiB0byBjb3ZlciB0aGUKPiA+ID4gPiA+IGZpcm13YXJlLCBib290
bG9hZGVyLCBhbmQgT1MuCj4gPiA+ID4gPgo+ID4gPiA+ID4gVGhlIHNhbXBsZSBvdXRwdXQ6Cj4g
PiA+ID4gPgo+ID4gPiA+ID4gUENSIE1pc21hdGNoaW5nISBDaGVjayBmaXJtd2FyZSBhbmQgYm9v
dGxvYWRlciBiZWZvcmUgdHlwaW5nIHBhc3NwaHJhc2UhCj4gPiA+ID4gPiBUUE0gUENSIFtzaGEy
NTZdOgo+ID4gPiA+ID4gICAwMDogMTE1Yzg5YmZhMGU1OWUwNTBjZGE1ZDI2NjQwMzFkMjI1MzA1
ZjM1ODJjZjBjMmFmY2I3YzFmMWFjMmE3Y2Y4ZAo+ID4gPiA+ID4gICAwMTogMDc5YjNlYWRjYTI1
ZTEwMjQ4ZGFlYTRiMWQ1MDhlNWNmYjcwM2RiMjgzODZiZTgwOWEwYjM3NWMwYTBhODBhNQo+ID4g
PiA+ID4gICAwMjogMmNkOGVjM2RlNmEwN2UxZmQzOTY3NjEwMGRiNTdiYTYyMzcyZTgyMGMxOTgx
MmZlZTU1ODk5ZjY1NzQ2ZTE5Mgo+ID4gPiA+ID4gICAwMzogOTQyM2I1ODVkNGVhYzA1Yzk3YTBj
MDZiY2E4ODk4YWQwY2E1MTlhNmI4MTBkY2I5MTEyOWJjZGMxMGY0YjExMgo+ID4gPiA+ID4gICAw
NDogZmEzNmJmNWM5MTEwZDM4OTFmMDQwZTIxNDZkMTU3NDg0Y2Q0MTEyM2ZhOGZhZjRiYzZiOTFk
YjNkMTJiNzBjYQo+ID4gPiA+ID4gICAwNTogMTNlOWVhOWUzOGU1MjU4ZTZlZTJiNmFlOTRhM2Nl
Y2UwMTM3NDkwZWY5NWM2NWNhYWFjMTBjZGY1ZTFiYzQwZAo+ID4gPiA+ID4gICAwNjogM2FjMTBk
NzQ5MDU0YTgxODgwNjc4OGY0ZTRlYWEyZmI0ZGQ3ZDEzY2UwZTk5ZGMxNzUxNDViNjNjMzRiYjcx
Ywo+ID4gPiA+ID4gICAwNzogYTY2NTdhNjBmNzc5MjhjYWQ2MTRhN2FkMTUzYWI5YWUwYmVkNDhl
MzNiNzAzNDhhZTExYTI2NzYyMDAyYjNiYwo+ID4gPiA+ID4gICAwODogNDJlMDRmNWJhYzE5NjU1
MzVjYjZiZGIzMGM2MmJiMTk5YjFiYTIxZDFlYzZiMjJkMGRhMTU5ZGZjOTI1YjhiYgo+ID4gPiA+
ID4gICAwOTogNWM4M2U4YmU3OWQ0YTQzMmU2ZDQwOTYxMGRlMzg5ZWU2ZjFhYzBjMTkzZjM4ZDg0
YTlmZjk0ZjM2MGJkNDU4Ygo+ID4gPiA+ID4gICAxMDogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gPiA+ID4gICAxMTog
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMAo+ID4gPiA+ID4gICAxMjogMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gPiA+ID4gICAxMzogMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+
ID4gPiA+ID4gICAxNDogODk0ZGQ4ZTRjYTFiYjYyZTA1NWY2NzRmOTM5MGEzOWM0NjQzZWJkZDEw
MTQ3MDJmZWVmMDAwYzQ3ZTM2YTAwMwo+ID4gPiA+ID4gICAxNTogMDAwMDAwMDAwMDAwMDAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMAo+ID4gPiA+ID4g
ZXJyb3I6IGZhaWxlZCB0byB1bnNlYWwgc2VhbGVkIGtleSAoVFBNMl9VbnNlYWw6IDB4OTlkKS4K
PiA+ID4gPiA+IGVycm9yOiBubyBrZXkgcHJvdGVjdG9yIHByb3ZpZGVkIGEgdXNhYmxlIGtleSBm
b3IgbHVrcyAoYWYxNmU0OGYtNzQ2Yi00YTEyLWFhZTEtYzE0ZGNlZTQyOWUwKS4KPiA+ID4gPgo+
ID4gPiA+IElmIHlvdSBkbyB0aGlzIHdoeSBkbyBub3QgYWRkIGFsc28gYSBHUlVCIGNvbW1hbmQg
dG8gZHVtcCBhbGwgUENScywKPiA+ID4gPiBpbmNsdWRpbmcgRFJUTSBvbmVzLgo+ID4gPiA+Cj4g
PiA+IFN1cmUsIGEgbmV3IGNvbW1hbmQgd291bGQgYmUgaGVscGZ1bCB0byBpbnNwZWN0IFBDUnMg
d2l0aCBHUlVCIHNoZWxsLgo+ID4gPiBJJ2xsIGFkZCB0aGUgY29tbWFuZCBpbiB2My4KPiA+ID4K
PiA+IFRoZXJlIGlzIG9uZSBwcm9ibGVtIHdpdGggdGhlIGNvbW1hbmQuIFNpbmNlIEdSVUIgYWx3
YXlzIG1lYXN1cmVzIHRoZQo+ID4gY29tbWFuZHMgaW50byBQQ1IgOCwgc28gdGhlIFBDUiBkdW1w
IGNvbW1hbmQgbWF5IGFsc28gYWZmZWN0IFBDUiA4IGFuZAo+ID4gdGhlIHVzZXIgbWF5IG5ldmVy
IGdldCBhIHN0YWJsZSBQQ1IgOC4KPiAKPiBJdCBpcyBhIHByb2JsZW0gd2l0aCBldmVyeSBHUlVC
IGNvbW1hbmQsIGV2ZW4gbHMuIFNvLCBJIHdvdWxkIG5vdCBjYXJlCj4gbXVjaCBoZXJlLiBUaG91
Z2ggSSB0aGluayB3ZSBzaG91bGQgYWRkIGEgYmx1cmIgdG8gdGhlIEdSVUIgZG9jdW1lbnRhdGlv
bgo+IHNheWluZyBhYm91dCBzaWRlIGVmZmVjdCBvZiBydW5uaW5nIGNvbW1hbmRzIGZyb20gdGhl
IEdSVUIgc2hlbGwuCj4gCj4gQW5kIEkgd291bGQgYWRkIGEgR1JVQiBjb21tYW5kLCBpbmNsdWRp
bmcgaXRzIGRvY3VtZW50YXRpb24sIGluIHRoZQo+IHNlcGFyYXRlIHBhdGNoLiBTbywgd2Ugd2ls
bCBoYXZlIHR3byBwYXRjaGVzIHRoZW4uLi4gT3IgdGhyZWUgaWYgd2UKPiBjb3VudCBhIGJsdXJi
IG1lbnRpb25lZCBhYm92ZSBhcyBhIHNlcGFyYXRlIHBhdGNoLgo+IApPa2F5LiBJIGhhdmUgYW5v
dGhlciBwYXRjaCBzZXJpZXMgdG8gaW1wcm92ZSB0aGUgTlYgaW5kZXggc3VwcG9ydCwgYW5kCkkn
bGwgbWVyZ2UgdGhpcyBwYXRjaCBpbnRvIHRoYXQgcGF0Y2hzZXQgd2l0aCB0d28gbW9yZSBwYXRj
aGVzOiBvbmUgZm9yCnRoZSBjb21tYW5kIGFuZCB0aGUgb3RoZXIgZm9yIHRoZSBkb2N1bWVudC4K
CkdhcnkgTGluCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
