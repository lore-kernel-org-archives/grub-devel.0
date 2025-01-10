Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A31A3E77188
	for <grub-devel@archiver.kernel.org>; Fri, 10 Jan 2025 13:59:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tWFXc-0001Ar-5k; Fri, 10 Jan 2025 08:59:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1tWFXZ-0001AO-Om
 for grub-devel@gnu.org; Fri, 10 Jan 2025 08:59:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1tWFXS-0002PV-Va
 for grub-devel@gnu.org; Fri, 10 Jan 2025 08:59:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1736517541;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iExbxBRX1HgB3rXlKA96Y5anJVzGmVlXgJysFpueWO8=;
 b=idcghkFoOB+FtXhWTh7bGIGweoyGToAi9c8gHyiAlKHIX6O6bcPRnKtxfsNceBKwftTSyZ
 IPQbhTRSfcLpUZxALgzfTWJRQu54Pm0wv+8meGaVBZqOnqFPGOVKoiv/L4v9+ZYnFZ042/
 pvM6uE8r5uceCRtlNERo+N9t/1QLoPA=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-685-zZl_CMEANFywbzAQo0jiZw-1; Fri, 10 Jan 2025 08:57:05 -0500
X-MC-Unique: zZl_CMEANFywbzAQo0jiZw-1
X-Mimecast-MFC-AGG-ID: zZl_CMEANFywbzAQo0jiZw
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-53eca4ec061so1600596e87.1
 for <grub-devel@gnu.org>; Fri, 10 Jan 2025 05:57:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736517423; x=1737122223;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=iExbxBRX1HgB3rXlKA96Y5anJVzGmVlXgJysFpueWO8=;
 b=NWGlHmXpTfBstoVDK5M9bjQOV8JQm2QKU1AEQ6gvYJtf7A7kEOvU3MDs0VTNfsYxn7
 LL87EkDxa2CympelB7XARN86VRVS2oCe/Mn7xBAGJQkBfbc/xd9XUdX1eqsYQNh4vGZb
 uPxNIEOiDBjPxlspgKympxE3lj4e2x4K9oXQQ2eHAe5e1detWuoWhkc0SolLuOGMj9v/
 oHw4pl3iOfbb//cZKQtMcUnoSyvpvAsPFsxoCPMLOIZ6y5SAlItyDqZGhYTP+4iXzfeJ
 JXlNjux7lh2q8d3JqikG8AxOnqb92To1y8UsCMLgayxboZUtrRR0dNyOKPmPr+ItCvjo
 j3DQ==
X-Gm-Message-State: AOJu0YyJRuQNr0qxXDRe3z+ZrzEpsv4gKjqsVoe5E1pLAZb8Jdb5Ql6I
 +XJWC3KpNadn9MNHi+df/13m9XqN3c2YpPfT58TUly56+Aucbu6fPJ9ODyrYbrZ6feM5YVyRbyp
 jzzu8mZuJuiVvohvHmkDT13SdqHknIpu5M+mCF6IkflUwwnzDKxvUN5UtJhYiFL0ewP4a8+pv+c
 iqHeMia8zKuUFys8EeiyvuMBfh+CTVmH6Xk+eg
X-Gm-Gg: ASbGncss+A9n16Xh/svUUjPBMwx8yQPsVd/0ErziElvRX9zVN9DNy+AioqQYjb9ksmq
 JAcXcxLaoieYOCfo3HUtUTFWDc0AuuSG+VwylAQ==
X-Received: by 2002:a05:6512:3b07:b0:542:8b0e:eef5 with SMTP id
 2adb3069b0e04-5428b0eef29mr2225810e87.14.1736517422772; 
 Fri, 10 Jan 2025 05:57:02 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHlWaJykjS9Jk7mYqdOeTWIH4FVE1TPFgZ3vKyj2ZaizkhqdXiD1AOBM7kjOPfimhYi7si9t+YP2v9GNIHIzqA=
X-Received: by 2002:a05:6512:3b07:b0:542:8b0e:eef5 with SMTP id
 2adb3069b0e04-5428b0eef29mr2225804e87.14.1736517422347; Fri, 10 Jan 2025
 05:57:02 -0800 (PST)
MIME-Version: 1.0
References: <CAJ9orWTUgsmROJHhggCJapk0FN44qTKZbhW=nYbbOAg9BOd+Kg@mail.gmail.com>
In-Reply-To: <CAJ9orWTUgsmROJHhggCJapk0FN44qTKZbhW=nYbbOAg9BOd+Kg@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
Date: Fri, 10 Jan 2025 14:56:50 +0100
X-Gm-Features: AbW1kvZmlrefkxxpjIK44ZgzVoJhZxLwP1GJolugPESBkYer9CTQntBJiitKiqA
Message-ID: <CA+bRGFqih7Ev2j2mA_AgekXVXhYhBpj6L69rdgrGCYCQW4RFZQ@mail.gmail.com>
Subject: Re: latest grub2 compilation error for syminfo.lst
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: adhamilt@gmail.com, daniel.kiper@oracle.com, xxc3ncoredxx@gmail.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uVyYYC7HJ75KgYEXqfy2jBNOvAnRqlRnG1OQPNEzlmc_1736517423
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.432,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gRnJpLCBKYW4gMTAsIDIwMjUgYXQgMTo1MeKAr1BNIFN1bWVldCBSLlAuIDxzdW1lZXQ0bGlu
dXhAZ21haWwuY29tPiB3cm90ZToKPgo+IEhpLAo+Cj4gSSBnb3QgdGhlIGxhdGVzdCBncnViIGNv
ZGUgaW4gdGFyIGZpbGUgZnJvbSBodHRwczovL2dpdC5zYXZhbm5haC5nbnUub3JnL2NnaXQvZ3J1
Yi5naXQvc25hcHNob3QvZ3J1Yi0yLjEyLnRhci5neiAgYW5kIGFmdGVyIHVudGFycmluZyBpdCwg
SSBhbSBmYWNpbmcgY29tcGlsYXRpb24gZXJyb3IgYXMgYmVsb3cgd2hpbGUgcnVubmluZyAibWFr
ZSIgY29tbWFuZCAoYXMgbWVudGlvbmVkIGluIFszXSkuCj4KPiBGb2xsb3dlZCBiZWxvdyBzdGVw
cyB0byBjb21waWxlIHRoZSBncnViMiBsYXRlc3QgY29kZS4KPiBbMV0gLi9hdXRvZ2VuLnNoCgpJ
IGFzc3VtZSB5b3UgcmFuIGJvb3RzdHJhcCBiZWZvcmUsIHJpZ2h0PwpJSVVDLCBydW5uaW5nIGF1
dG9nZW4gaXMgbm90IHJlcXVpcmVkIGFmdGVyIGJvb3RzdHJhcCwgYnV0IEkgZG9uJ3QKdGhpbmsg
aXQgaHVydHMuCgo+IFsyXSAuL2NvbmZpZ3VyZSAtLXdpdGgtcGxhdGZvcm09ZWZpCj4gWzNdIG1h
a2UKPgoKSSBkb3dubG9hZGVkIHRoZSB0YXJiYWxsIHlvdSBtZW50aW9uZWQgYW5kIEkgZmluZAou
L2dydWItY29yZS9leHRyYV9kZXBzLmxzdCBpbiBpdC4KCkkgYW0gYWJsZSB0byBidWlsZCBpdCB3
aXRoCi4vYm9vdHN0cmFwCi4vY29uZmlndXJlIC0td2l0aC1wbGF0Zm9ybT1lZmkKbWFrZQoKQ2Fu
IHlvdSBzaGFyZSBzb21lIG1vcmUgaW5mbyBvbiB3aGF0IHlvdSBhcmUgZG9pbmc/CgotIE9saXZl
cgoKPiAuLi4uCj4gIGdjcnlfdHdvZmlzaC5tYXJrZXIgZ2NyeV93aGlybHBvb2wubWFya2VyOyBk
byBcCj4gICBiPWBiYXNlbmFtZSAkcHAgLm1hcmtlcmA7IFwKPiAgIGlmIGdyZXAgJ1ZJREVPX0xJ
U1RfTUFSS0VSJyAkcHAgPi9kZXYvbnVsbCAyPiYxOyB0aGVuIFwKPiAgICAgZWNobyAkYjsgXAo+
ICAgZmk7IFwKPiBkb25lKSB8IHNvcnQgLXUgPiB2aWRlby5sc3QKPiBjcCBsaWIvbGliZ2NyeXB0
LWdydWIvY2lwaGVyL2NyeXB0by5sc3QgY3J5cHRvLmxzdAo+IG1ha2VbM106ICoqKiBObyBydWxl
IHRvIG1ha2UgdGFyZ2V0ICcuLi9ncnViLWNvcmUvZXh0cmFfZGVwcy5sc3QnLCBuZWVkZWQgYnkg
J3N5bWluZm8ubHN0Jy4gIFN0b3AuCj4gbWFrZVszXTogTGVhdmluZyBkaXJlY3RvcnkgJy9ob21l
L3N1bWVldC9ncnViLTIuMTIvZ3J1Yi1jb3JlJwo+IG1ha2VbMl06ICoqKiBbTWFrZWZpbGU6Mjg4
NTU6IGFsbF0gRXJyb3IgMgo+IG1ha2VbMl06IExlYXZpbmcgZGlyZWN0b3J5ICcvaG9tZS9zdW1l
ZXQvZ3J1Yi0yLjEyL2dydWItY29yZScKPiBtYWtlWzFdOiAqKiogW01ha2VmaWxlOjEyMTMxOiBh
bGwtcmVjdXJzaXZlXSBFcnJvciAxCj4gbWFrZVsxXTogTGVhdmluZyBkaXJlY3RvcnkgJy9ob21l
L3N1bWVldC9ncnViLTIuMTInCj4gbWFrZTogKioqIFtNYWtlZmlsZTozOTU4OiBhbGxdIEVycm9y
IDIKPgo+IEkgZGlkIHRyeSB0aGlzIGF2YWlsYWJsZSBwYXRjaCAgaHR0cHM6Ly9naXQuc2F2YW5u
YWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0L2NvbW1pdC9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3Q/
aWQ9YjgzNTYwMWM3NjM5ZWQxODkwZjJkM2RiOTE5MDBhODUwNjAxMWE4ZSAgIGF0IGh0dHBzOi8v
c2F2YW5uYWguZ251Lm9yZy9idWdzL2luZGV4LnBocD82NTA2NSAsIGJ1dCBpdCBkaWRuJ3QgaGVs
cCB0byBmaXggdGhpcyBjb21waWxhdGlvbiBlcnJvci4KPgo+IEFueSBpbnB1dCBvciBzdWdnZXN0
aW9uIHRvIGFkZHJlc3MgdGhpcyB3b3VsZCBiZSBoZWxwZnVsLgo+Cj4gUmVnYXJkcywKPiBTdW1l
ZXQuCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBH
cnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
