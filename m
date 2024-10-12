Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52F47CF2568
	for <grub-devel@archiver.kernel.org>; Sat, 12 Oct 2024 14:55:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szdWJ-0004wP-71; Sat, 12 Oct 2024 10:55:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1szdWF-0004wB-HR
 for grub-devel@gnu.org; Sat, 12 Oct 2024 10:54:59 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1szdW9-0005Kf-Hi
 for grub-devel@gnu.org; Sat, 12 Oct 2024 10:54:59 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-a99e3b3a411so123281966b.0
 for <grub-devel@gnu.org>; Sat, 12 Oct 2024 07:54:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728744889; x=1729349689; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UHgOD0usM2mSL9XfvtAYmJOFqRelVma75OJg+HOGV8M=;
 b=M/9W8V8vhEaAf2G9YQAaN12vlSIE7llxwTVX7w8qYrdsq5txacBp61dM6QTIRCAOSe
 szoAHSXNyoguU/9Uq8Vi7eXBmYDhBIesfHG7MNzktfnjRz1n+62biUmGyr4nRFV7OPgL
 YxavRzxA7L46j8FNfZ0P55jnJiLuVnr4JtZ3Xv1XynzDCyIYuN9AZWYW2XnTJxGI8Ili
 NDm5Eu2Nwa2QMzeuTY6nKP2VyRlO802W5COaemKfPGxUlaePeirBGdCj8FtILJn1vMlw
 YZTxWL+kr2ltkKG2E6ACSOJGteT1BJBftoDmoRjt5YsSPSzPsPOVN/OwunnTN4IzgnyR
 EZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728744889; x=1729349689;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UHgOD0usM2mSL9XfvtAYmJOFqRelVma75OJg+HOGV8M=;
 b=kc6iytxNo9Y19cKK+PenJYj1hhnE2s7gmG+R+NtIu44tjhksi7AyQhBjWRdobqxSUH
 haclNkh2/fukotmi6XMqn+AhzMx718hMZpx9eRom9rlzuh5xdZEGfuHmn2TcNx+dbQu5
 36wfF8d/U+AlvWhV7x5vhnVTpCJm4/zOgmnd249oJkcaYozCr4cE/JvjQ67t376brA/K
 vjcGXAWWpx0Ay6q3ESImlz9Qkh7Whr+u/W9kUFD5WymosgQY/XxhcTxjjdzllNFU8jWD
 jvHhPoiiEhXm3S5XNdy9WhZSSvoZzNoe6VV+oBk9hMjCZVJCYqqpsU007XW4OwCcbBcE
 m4QA==
X-Gm-Message-State: AOJu0Yx0W4s/HxouEw4sTnLkg9/zQzpsalK8O0dCcTE8V3nFkZ/t9PEd
 bZGZaFULxsxCW09zxhFKQ5REW620ElzO8Xl3DrIt2IKvOoEtwNbYybGBUeAKj9NXI7UPh91LKdJ
 UPcre3dg8bR9Y6cvnoQx2c1CNoBZ5culV30U=
X-Google-Smtp-Source: AGHT+IHt+KgP+SvYoEYUp23eliCoV2oWntgp6otB9HM0JLXRWiS6wBsJhXqBuiwl+ooeZhsRjHM0aym3DikASX1FL6E=
X-Received: by 2002:a17:907:97d5:b0:a99:6357:fd62 with SMTP id
 a640c23a62f3a-a99a0eb7de2mr747393266b.2.1728744888592; Sat, 12 Oct 2024
 07:54:48 -0700 (PDT)
MIME-Version: 1.0
References: <20241011223836.368273-1-lsandova@redhat.com>
In-Reply-To: <20241011223836.368273-1-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Sat, 12 Oct 2024 10:54:12 -0400
Message-ID: <CAEg-Je8-v300_FX2=7t9FwbEPLt3=GRJwAaWzeAe7=3UvPnL5w@mail.gmail.com>
Subject: Re: [PATCH v2 00/30] Second Distro-agnostic series taken from Fedora
 Rawhide
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gRnJpLCBPY3QgMTEsIDIwMjQgYXQgNjozOeKAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBUaGlzIGlzIHRoZSBzZWNvbmQgcGF0Y2ggc2VyaWVzLCB0
YWtlbiBmcm9tIEZlZG9yYSBSYXdoaWRlIHNwZWMgWzFdIHRoYXQKPiBpcyBkaXN0cm8tYWdub3N0
aWMuIFRoZSBnb2FsIGlzIHRvIG1lcmdlIG1vc3Qgb2YgdGhlbSBzbyBhbGwgdGhlIGNvbW11bml0
eS9kaXN0cm9zCj4gd291bGQgYmVuZWZpdC4KPgo+IENoYW5nZXMgc2luY2UgdjE6Cj4gICAgIC0g
ZGVsZXRlIDAwMjQtZWZpbmV0LWFuZC1ib290cC1hZGQtc3VwcG9ydC1mb3ItZGhjcHY2LnBhdGNo
Cj4gICAgICAgYnVpbGQgaXNzdWUsIHNvIGZvciB0aGUgbW9tZW50IGRpc2NhcnRpbmcgaXQKPgo+
ICAgICAtIGRlbGV0ZSAwMDI1LWJvb3RwLU5ldy1uZXRfYm9vdHA2LWNvbW1hbmQucGF0Y2gKPiAg
ICAgICBwYXRjaCB3aWxsIGJlIHNlbnQgc2VwYXJhdGVseSBieSBtY2hhbmcKPgo+ICAgICAtIGRl
bGV0ZSAwMDI3LU1ha2UtZ3J1Yl9mYXRhbC1hbHNvLWJhY2t0cmFjZS5wYXRjaAo+ICAgICAgIG5v
dCBhY2NlcHRlZAo+Cj4gICAgIC0gZGVsZXRlIDAwMjgtTWFrZS1vdXItaW5mby1wYWdlcy1zYXkt
Z3J1YjItd2hlcmUtYXBwcm9wcmlhdGUucGF0Y2gKPiAgICAgICBub24tZGlzdHJvIGFnbm9zdGlj
Cj4KPiAgICAgLSBkZWxldGUgMDAzNC1ncnViMi1idHJmcy0wNC1ncnViMi1pbnN0YWxsLnBhdGNo
Cj4gICAgICAgcGF0Y2ggd2lsbCBiZSByZXZpc2l0ZWQgYnkgYXV0aG9yIChtY2hhbmcpCj4KPiAg
ICAgLSBkZWxldGUgMDAzNi1ncnViMi1idHJmcy0wNi1zdWJ2b2wtbW91bnQucGF0Y2gKPiAgICAg
ICBub3QgYWNjZXB0ZWQKPgo+IEFuZHJlaSBCb3J6ZW5rb3YgKDEpOgo+ICAgYnRyZnM6IEZhbGxi
YWNrIHRvIG9sZCBzdWJ2b2wgbmFtZSBzY2hlbWUgdG8gc3VwcG9ydCBvbGQgc25hcHNob3QKPiAg
ICAgY29uZmlnCj4KPiBKZWZmIE1haG9uZXkgKDEpOgo+ICAgYnRyZnM6IEFkZCBhYmlsaXR5IHRv
IGJvb3QgZnJvbSBzdWJ2b2x1bWVzCj4KPiBKb3NlZiBCYWNpayAoMSk6Cj4gICBuZXQvdGNwOiBh
ZGQgd2luZG93IHNjYWxpbmcgc3VwcG9ydAo+Cj4gTWljaGFlbCBDaGFuZyAoNCk6Cj4gICBidHJm
czogZXhwb3J0IGJ0cmZzX3N1YnZvbCBhbmQgYnRyZnNfc3Vidm9saWQKPiAgIGJ0cmZzOiBncnVi
Mi1idHJmcy0wMy1mb2xsb3dfZGVmYXVsdAo+ICAgYnRkZnM6IGdydWIyLWJ0cmZzLTA1LWdydWIy
LW1rY29uZmlnCj4gICBidHJmczogR3J1YiBub3Qgd29ya2luZyBjb3JyZWN0bHkgd2l0aCBidHJm
cyBzbmFwc2hvdHMgKGJzYyMxMDI2NTExKQo+Cj4gUGV0ZXIgSm9uZXMgKDYpOgo+ICAgMTBfbGlu
dXguaW46IE1ha2UgZ3J1YjItbWtjb25maWcgY29uc3RydWN0IHRpdGxlcyB0aGF0IGxvb2sgbGlr
ZSB0aGUKPiAgICAgb25lcyB3ZSB3YW50IGVsc2V3aGVyZS4KPiAgIGdydWItZ2V0LWtlcm5lbC1z
ZXR0aW5ncy5pbjogQWRkIGdydWItZ2V0LWtlcm5lbC1zZXR0aW5ncyBhbmQgdXNlIGl0Cj4gICAg
IGluIDEwX2xpbnV4Cj4gICAzMF9vcy1wcm9iZXIuaW46IGp1c3QgYnVpbGQgY2hhaW5sb2FkZXIg
ZW50cmllcywgZG9uJ3QgdHJ5IGFueSB4bnUKPiAgICAgeG51Lgo+ICAgYnRyZnM6IGZpeCBhIGJh
ZCBudWxsIGNoZWNrCj4gICBlZmk6IEFkZCBncnViX2VmaV9hbGxvY2F0ZV9wb29sKCkgYW5kIGdy
dWJfZWZpX2ZyZWVfcG9vbCgpIHdyYXBwZXJzLgo+ICAgY2hhaW5sb2FkZXI6IFVzZSBncnViX2Vm
aV8uLi4oKSBtZW1vcnkgaGVscGVycyB3aGVyZSByZWFzb25hYmxlLgo+Cj4gUm9iZXJ0IE1hcnNo
YWxsICgxKToKPiAgIGdydWItc2V0LXBhc3N3b3JkLmluOiBBZGQgZnJpZW5kbHkgZ3J1YjIgcGFz
c3dvcmQgY29uZmlnIHRvb2wKPiAgICAgKCM5ODU5NjIpCj4KCkkgYXBwcmVjaWF0ZSB0aGF0IHlv
dSdyZSBkb2luZyB0aGlzLCB0aGFuayB5b3UhIEkndmUgZ2l2ZW4gc29tZQpmZWVkYmFjayBvbiB0
aGUgYnRyZnMgcGF0Y2hlcywgdGhvdWdoIGFsYXMgSSBtaXNzZWQgdGhlIHYxIHJvdW5kIHdoZXJl
CnNvbWUgb2YgdGhlIHBhdGNoZXMgd2VyZSBkZWJhdGVkLgoKCgotLSAK55yf5a6f44Gv44GE44Gk
44KC5LiA44Gk77yBLyBBbHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
