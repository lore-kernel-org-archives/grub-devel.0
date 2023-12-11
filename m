Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2190C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 08:24:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCbaX-0003A2-UP; Mon, 11 Dec 2023 03:24:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rCbaV-00039Z-MB
 for grub-devel@gnu.org; Mon, 11 Dec 2023 03:24:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rCbaU-0002Tr-9j
 for grub-devel@gnu.org; Mon, 11 Dec 2023 03:24:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1702283065;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=JOOYQ27UTwgnwSjpRqYm+hcsHugmxQMBh8Ufq8hj7bM=;
 b=gTJYFbLOavChiBm94P83kmE+yNmYJbWC+WK04TU9FsHbYhMXTKc/RxDaKVKt7aIYCJ3iwM
 yOulLiInzVu3Md44XJstuSCDA1IfrUmnuduAXct/Gdzo7kRxPJLQ/taZrWgI2tPRK7NKpl
 UTLqH5EafgnRNgtW87hvhrD/Ltzktyk=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-8fxV1YEeN-e3Sh-tcGhctw-1; Mon, 11 Dec 2023 03:24:23 -0500
X-MC-Unique: 8fxV1YEeN-e3Sh-tcGhctw-1
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-50bec8466b6so3065768e87.0
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 00:24:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702283062; x=1702887862;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JOOYQ27UTwgnwSjpRqYm+hcsHugmxQMBh8Ufq8hj7bM=;
 b=igdXAPIxDTaEx1yMUV6Cq4QPnAjLl8WMjNpRrTLt5TcH3uO4BcYWVqCU2KW2c2M7VX
 mTzwuFZbDrFXwNAN7Folm1J23Lh/ociNz8UCHapkpEuOyqBFOPySRwPJqpTyGAU/Mean
 esUcTem8RjXzJpEDMe9NsyMkVoBEfzbcBEVfMoW07uYK+doaxn/Zwtwrc86PmYCLj8Xq
 ZHgkp/z+ye+v0qcUHU4mVwXSFXugk4q8vfJ3SAdSw20ocrhBPjBe0+XHnnrN4FQgO2wn
 3bkkSdjF4pxda1ozUzrc13U0osk1aPC6NC7DaOza60N1o85wDRZ3ovsrGDTatlTQzBHr
 7PuQ==
X-Gm-Message-State: AOJu0Yy+r+tr2UNxJPkx2fwueylK/iAyhO5ep6In9h1WftLQSf6vBiJw
 iLNxJkIGv7k1TXFWC58YI5BhnhAn3yc/7lim2e/MAStgVwvcdx4y70cnxBp1DakARckfuIM07Te
 j0Qtsbp48WYssDQsmoUvZmSq/L7Y=
X-Received: by 2002:a05:6512:2192:b0:50b:fed7:d41d with SMTP id
 b18-20020a056512219200b0050bfed7d41dmr1480368lft.105.1702283061965; 
 Mon, 11 Dec 2023 00:24:21 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGTZVEsLa3O0UP1yvwLz9DPGrhUrJ0Gc/vcDiHAj12YFTvgBo176IQg+JBI1zL1WT1yWnJ727y7Nre+dheANKQ=
X-Received: by 2002:a05:6512:2192:b0:50b:fed7:d41d with SMTP id
 b18-20020a056512219200b0050bfed7d41dmr1480361lft.105.1702283061683; Mon, 11
 Dec 2023 00:24:21 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 11 Dec 2023 00:24:21 -0800
MIME-Version: 1.0
In-Reply-To: <20231208172952.d6e34mhgg6ijoklu@jak-t14-g3>
References: <20231116153740.23512-1-osteffen@redhat.com>
 <20231116153740.23512-2-osteffen@redhat.com>
 <20231206091906.3da4f6b5.olaf@aepfle.de>
 <20231206152453.ybgu63aituntxmyb@tomti.i.net-space.pl>
 <20231206163929.64c90fca.olaf@aepfle.de>
 <20231206163953.4et3yfdcn5nclngc@tomti.i.net-space.pl>
 <20231208122037.cdmdbxctlswxvtsn@tomti.i.net-space.pl>
 <20231208172952.d6e34mhgg6ijoklu@jak-t14-g3>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Mon, 11 Dec 2023 00:24:21 -0800
Message-ID: <CA+bRGFrFWc74ZXjMSQUyRec3R1ZyOFedVjpr+AJQfmLGHaaQLA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] Allow explicit module dependencies
To: Julian Andres Klode <julian.klode@canonical.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Olaf Hering <olaf@aepfle.de>, Daniel Axtens <dja@axtens.net>, 
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>, 
 Frank Scheiner <frank.scheiner@web.de>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

UXVvdGluZyBKdWxpYW4gQW5kcmVzIEtsb2RlICgyMDIzLTEyLTA4IDE4OjI5OjUyKQo+IE9uIEZy
aSwgRGVjIDA4LCAyMDIzIGF0IDAxOjIwOjM3UE0gKzAxMDAsIERhbmllbCBLaXBlciB3cm90ZToK
PiA+IE9uIFdlZCwgRGVjIDA2LCAyMDIzIGF0IDA1OjM5OjUzUE0gKzAxMDAsIERhbmllbCBLaXBl
ciB3cm90ZToKPiA+ID4gT24gV2VkLCBEZWMgMDYsIDIwMjMgYXQgMDQ6Mzk6MjlQTSArMDEwMCwg
T2xhZiBIZXJpbmcgd3JvdGU6Cj4gPiA+ID4gV2VkLCA2IERlYyAyMDIzIDE2OjI0OjUzICswMTAw
IERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD46Cj4gPiA+ID4KPiA+ID4gPiA+IENv
dWxkIHlvdSBwcm92aWRlIHVzIGV4YWN0IHN0ZXBzIHRvIHJlcHJvZHVjZSB0aGUgcHJvYmxlbT8K
PiA+ID4gPgo+ID4gPiA+IFNvbWV0aGluZyBsaWtlIHRoaXM/Cj4gPiA+ID4KPiA+ID4gPiBta2Rp
ciAuYgo+ID4gPiA+IGNkICRfCj4gPiA+ID4gLi4vZ3J1Yi1zcmMtZGlyL2NvbmZpZ3VyZSBbb3B0
aW9uc10KPiA+ID4KPiA+ID4gVWdoLCB5ZWFoLCB0aGUgZmlsZSBpcyBtaXNzaW5nIGluIHRoaXMg
Y2FzZS4gT2xpdmVyLCBjb3VsZCB5b3UgZml4IHRoYXQ/Cj4gPiA+Cj4gPiA+ID4gQSBicmllZiBs
b29rIGF0IHRoZSBzb3VyY2VzIGluZGljYXRlcyB0aGUgbmV3IGZpbGUgY291bGQgYmUgZ2VuZXJh
dGVkIGR1cmluZyBidWlsZCwgd2l0aCAiZWNobyBjb250ZW50ID4gJEAiLgo+ID4gPgo+ID4gPiBP
ciBjb3B5IG9yaWdpbmFsIGZpbGUuLi4gQnV0IGdlbmVyYXRpb24gY2FuIGJlIGEgYml0IG1vcmUg
dW5pdmVyc2FsLi4uCj4gPgo+ID4gT2xpdmVyLCBwaW5nPwo+ID4KPiA+IEkgcmVhbGx5IHdhbnQg
dG8gY3V0IHJlbGVhc2UgbmV4dCB3ZWVrIGFuZCB0aGlzIGlzIGEgYmxvY2tlci4uLgo+Cj4gTWF0
ZSBqdXN0IHBvc3RlZAo+Cj4gW1BBVENIXSBncnViLWNvcmUvTWFrZWZpbGUuYW06IE1ha2UgcGF0
aCB0byBleHRyYV9kZXBzLmxzdCByZWxhdGl2ZSB0bwo+ICQodG9wX3NyY2RpcikvZ3J1Yi1jb3Jl
Cj4KPiB3aGljaCBzaG91bGQgcmVzb2x2ZSB0aGlzIGlzc3VlLgo+ClNvcnJ5IGZvciB0aGUgbGF0
ZSByZXBseSwgSSB3YXMgYXdheS4KCi1PbGl2ZXIKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
