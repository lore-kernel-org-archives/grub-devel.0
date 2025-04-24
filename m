Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C16D8C369AB
	for <grub-devel@archiver.kernel.org>; Thu, 24 Apr 2025 09:46:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7t9i-00071t-NS; Thu, 24 Apr 2025 05:46:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1u7t9g-0006xD-Gk
 for grub-devel@gnu.org; Thu, 24 Apr 2025 05:46:04 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1u7t9e-0002VJ-1A
 for grub-devel@gnu.org; Thu, 24 Apr 2025 05:46:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1745487961;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=KwCkFpwqFBcR/UjWgVyo+xuq+t9/u+tpnKGnpT2h/bs=;
 b=gVJUY7jAich6FTUuO3PeDkt66tpG0UxoJWh9617THefPcCQadQtBHfXfJIRblKF6ZyFaKs
 Wy/92Xf3H+AYKoiJH3OD9m5MUPFeF92pAN3Ze+a+vKpFXMrCfZRDmteZt8pGvK9ionjVE1
 TvOQpZgsUTfsLjk6l3mJVMtkXiSMUE0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-641-iI8zs3WhNPODkLQS46CjjA-1; Thu, 24 Apr 2025 05:44:16 -0400
X-MC-Unique: iI8zs3WhNPODkLQS46CjjA-1
X-Mimecast-MFC-AGG-ID: iI8zs3WhNPODkLQS46CjjA_1745487855
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-39ee4b91d1cso839376f8f.0
 for <grub-devel@gnu.org>; Thu, 24 Apr 2025 02:44:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745487855; x=1746092655;
 h=in-reply-to:autocrypt:from:content-language:references:cc:to
 :subject:user-agent:mime-version:date:message-id:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=KwCkFpwqFBcR/UjWgVyo+xuq+t9/u+tpnKGnpT2h/bs=;
 b=sa9czAm1FR+gQQERSQ1TdciMUyazTyJhDjW1qplQApHE3FpKso0qJnMxZlydTTwxky
 blHowRM3p+YpY7et1cRMxA6Fvg5JoNoa9/2CHwl/ZUYFyqxSHdAru0JGnb+PVnt5c6xA
 e1jo+5cqQcHklpYGofbZJkMd5Ffctbj8zguGCUUszmjaC+US+uDBldnyVof4w256pTGy
 U1ih3shzXfYpuKez+2/Hyq0rR0R9ES6Mwoh0+5kIW6Aarf/7vlS+6fVOr5D6f/vo95+G
 mfJrUFeWvvHS7u5pDgIWXSjAYomyL1JL4RhCez+WpcE/MTVpIM5UGhR9Zu+XegX0Gb2g
 Zabg==
X-Forwarded-Encrypted: i=1;
 AJvYcCWmVEkTeDb5Bq7mrEG+sg5KkKFbJkoHu/hoCyNdCJGEXs/KZF1gs5UTesjrYgUjJp6z9Qmm2ITu8Z4s@gnu.org
X-Gm-Message-State: AOJu0YzwSkCTuWMRDnl95qURzDRqQ+vXxuOnPtAGdEZTzH7Tu+kB0F0J
 o+TSIRXNzxeQ2aPtK+083vqsZPv/X5kMggS9VB5/5kHpnmZ1XP1g3YK5TBpeYBnOob3gvM+opH5
 rdlC4oGuXzOxbbrKEHfO9Adc6Y8DXa+ndKLqdhLkTRYsP2VWN
X-Gm-Gg: ASbGnctLpEpLbH0z58HHJkHzDftxR2IdcO+OheWgQabrSAVFbX9lacYv/sES2ButGOH
 G41MBcuidyXfa8lCNcLwQ1QuABeSJyJlA+cnUtjF1AnPYu5rMQ4dHbu9SNHHRW2xipRxNIj6e5Z
 o9vlyb7CMG0J+iagf/K9LYFrV6rxfsX5KVJr8QmPecW56rjxORMCGMWVV/pqU1ETet2KmdvYFnD
 MWQrCKxm/W4BjYwbIlXdrbYpUDbfPYahMzSBOrbyZIcDZxkQmkFxFi3zWpVkPT69GEPTk2TgLdV
 BjKVYZibUmqM
X-Received: by 2002:a05:6000:1b87:b0:38f:4ffd:c757 with SMTP id
 ffacd0b85a97d-3a06d647273mr1394555f8f.2.1745487855099; 
 Thu, 24 Apr 2025 02:44:15 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEICq9nrzid5XRRLQT8q2ojrUg8wCK8pZ6raJc3i2wHWCCVjklgtEVu+mfXfg+QxAeYslc+Kw==
X-Received: by 2002:a05:6000:1b87:b0:38f:4ffd:c757 with SMTP id
 ffacd0b85a97d-3a06d647273mr1394534f8f.2.1745487854687; 
 Thu, 24 Apr 2025 02:44:14 -0700 (PDT)
Received: from [192.168.1.158] ([87.89.125.1])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a06d4a8065sm1522648f8f.12.2025.04.24.02.44.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Apr 2025 02:44:14 -0700 (PDT)
Message-ID: <d7917274-2652-47f7-b52d-877929de9c81@redhat.com>
Date: Thu, 24 Apr 2025 11:44:13 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] grub-probe: detect DDF container similar to IMSM
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20240621081919.212329-1-rmetrich@redhat.com>
 <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>
Content-Language: fr-FR
Autocrypt: addr=rmetrich@redhat.com; keydata=
 xsFNBFia7XUBEACi8XmnmMo9Sr6/bBc76dbYUP71Gn5WYHjHzUe5SD7oM0VKXEdCqY66g/ge
 pmQMoadXC+P4SN+R0zT7HasoOryYTC2EiJwGX/OBs/Bg/Nx4wW6H0Qm6wST4wP2qFGWOVCm2
 giCDf5/UzHqLoVGcSRvazEdT0GNPaDOmi1nJrfV50IkbjtJFt+2Bw7Md7GM1B5oROtBPlJo9
 T4wAz3H+iuWOHjftkWxKWVhoJHUXjKWLAThyBDy2SYtYTesaK1Y9irox6C+Nw01ptXV+ZUif
 dRnyEzisxny0O6t0EXSgLE842AoaXinZ83R6CS+BLGFR2E6TIA4ll/owum3FkgAT90ggRnOS
 aJvb0zlfKwiTsgSpZoDsz7O3OiNlEzh9lgXVrOSCjlxebOhjXWPl2E/aM/aCe147nknHY4h1
 Uxs/TV4R3wN3rwMx+av1/76Rc8/uYPgTLMfhBES25MHPjHRHc7/TskwZFWbjSpNFDpGzNPIl
 lYQqcjR5Eqske1Wp8itF4LzJHf2DOF7bxQ99Dc3LhzQpN/nOupmthxasvAG6wdhAyaGYtXCM
 mcsGUeeBVyMwGtKZDiqqP4skpS4q/hWx/TPF8LKU06cNkMyUft1rQcPdohK1h712JxExlfJk
 FAqMXUTxtgpuB7h1EYMuoCKuoxrQVYI2PX1P+Z8CW3QacJTuWQARAQABzSVSZW5hdWQgTcOp
 dHJpY2ggPHJtZXRyaWNoQHJlZGhhdC5jb20+wsGWBBMBCABAAhsjBwsJCAcDAgEGFQgCCQoL
 BBYCAwECHgECF4AWIQQN1YYcXRIz7ZVfmH1dEpCU+25DJgUCYgP4BgUJHDUNkQAKCRBdEpCU
 +25DJlHnD/wNECHXDVxrpTKxBlMOPTrXSD2I0d31fdG+PP6+i3dbJ8L5paKTbtnzs/yRBcpr
 Jwr7s0NgpHP1YGjkNIA067zwR6FBQ2IpMHlMKUWy8/+4lMtuQDl9xsNBgWokKp2uTfUhqd6M
 c3dlv0QUJfJMUBb7Etv1vmo46sPvorB1qT9BoBC6kBxR/w7UzG2K21mXZpkRWOpOe0s6PBH4
 WcjHn/a9gF4jpldumWZyEvC9tntkht0wPge/aB7ztq1C1hYOv6j9ZH4aU9Y7ivnW0gZLnoJW
 yIwntLXCOnSDXn2iKv9o/TgYfYXojWc95nn9BOcYNIv1RsowrG9T1ZPClxzl7NUwuqGxQWyY
 KaggtrNe2kvdL0A6LI1SVba2h46kZ9cC+CgRAEgPNgTAc+Kue7ljXrVlM9o8zfpdiswaIrw/
 6WRO9Ki3GO+NIPFmNzsFMESUdfkAknJ22/hY4om14ZH85un4PA631utFLCpnz+CtDxiPVemw
 +YepZMnJdo+/BsdKtmFLCgc6Vfv3Y+NZ4ey+cbfHHfvtVm7fjGzBBNPk9Thj9K5wU78MjAWX
 2AScR0EXkhPO4F3cKt459KHIGV/mSWmXStsQpwSEKIhBtQ3/bV/MNzImL6zBlA+Z5TUtHPhp
 9gJJpjtDVN6jILhzPw13D7BS0ynFsBDzo/bF4D8olx6kmM7BTQRYmu11ARAAvhxhUW72J7Ma
 1pMhP3byzi2rkTwmqqvwtLOo6WBCqxFqrluf7JX+72gLvEH56166bGWjxwrno3KmcEp3C0wS
 L1aIsnGv1BJSZm9hhXBfnjOrBpmKqC/XuRwpHjr86o+q56j8pLVFZ3U0Xl9MW6mfR8ZqcL6B
 oe0bcFMUMLTiLMNleStkCZuVGrbJbbXptpd3j7jqA3h8sanH1QExVkvmuAvHx52L1RyXMmj2
 MeMVHslWS76Ug9id8mxFlXz27zvBpZlNbO/MMbEIqmiwCIrC6RVcFhxbCzXxJvEl6hMQaeKy
 RlXueVNwQyjflQNKKDBy4VLczpL8wZg5Jo8T9v9h9zXOkitdi42EEHGd+mSOG/UZn6vE7i3W
 HF0JoPr0qHr1Br6zxhkVMBxYRvXPit56h6VdNko+7lHzs9tzkcfjADfc8xHKhQU9RA1V9fHZ
 jfle6Fyg0KDeAmVeUDaohpySS32pyf1ePuza6ERQKJE4s1Xwzc32WYN0MXv2a6bL3jJ+iUs3
 D0hpW/2ULo4oC/Vjn/sVSh618RLS1DVXZ+L4EiHZsMzpfa2CUYKInhxTSRC7ZhMwgsGiATpY
 RLzWxVKuStYUVolfR8EXsNmE3OaMAvLoe0HahqFdECUKaWxanme4+JfBYnCdLhCRTtjjevWg
 dh5YCYSUl/PidBU/Cdq1jtEAEQEAAcLBfAQYAQgAJgIbDBYhBA3VhhxdEjPtlV+YfV0SkJT7
 bkMmBQJiA/gnBQkcNQ2yAAoJEF0SkJT7bkMm6OEQAJr50pF5NSRo+AJFp9n5z6wfIOwwJ5Vw
 sKirZEuS8jGHUZbv/yEVw7cVUN6fv+y95gT/iDgrROmItYKPA/+HMQjXUn1Fe6ZxoB3TLg7J
 uURp/ti/0CxTXroKyG8+NU21/JcoOTgRGTI7ffHIFCOOqZEMjlMmMf7ixWTMwORwZFTpX+89
 M8r1M2GKLtXIaknzsvecyjsZcXBotkNHnqmabBsMfZFbqC9O3MoV00MZeKqdse9MD9bwOs+t
 tJx9UPCawKtKEyBAtCjTGv2gD0JXCLL+B3dhmmcQvPYfY76ijQn21D2yu9b5JStonTFQbbuL
 9BJP3MJl/JVrAGL4FUYT/2YQWbzoBPlBUiexrDdljBhzsfLQuXBuh/bDTIKcc4FmhkuHzIw/
 pT8IvhcYxyYg6hhrU3VYqDqrp5ghKMe4O7CP/ES8PEjwTnHX56pXv0ctvYcU2ZD1XJhD3JmM
 hg28Ygn5w7mKWK3L0/CplaM1xxvbGUThRjy1dvDxsneWYyTUolVWQzPx6rVqQxB7p+FJMTVJ
 bWGFyNZHyVmB5Q6a1JhmgJy9R6YRxo/kYOu+rhLgJdsa8vfndH248Yvy7UpVMYTHnKKRj33u
 5MLV1NeOeehU4GFza613FXPTrq6eFNWhUvKHoU2KoebVuMvjEHe/MLNkx9COATOoEksj4J32 uVyW
In-Reply-To: <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.294,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
From: =?utf-8?q?Renaud_M=C3=A9trich_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>,
 Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/mixed; boundary="===============7637772939617529307=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--===============7637772939617529307==
Content-Language: fr-FR
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------b2hUYq7GpmN3P64QYL71YZBd"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------b2hUYq7GpmN3P64QYL71YZBd
Content-Type: multipart/mixed; boundary="------------4MqLWoo0ugC3O0SeuXOepdBU";
 protected-headers="v1"
From: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Message-ID: <d7917274-2652-47f7-b52d-877929de9c81@redhat.com>
Subject: Re: [PATCH v1] grub-probe: detect DDF container similar to IMSM
References: <20240621081919.212329-1-rmetrich@redhat.com>
 <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>
In-Reply-To: <CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmail.com>

--------------4MqLWoo0ugC3O0SeuXOepdBU
Content-Type: multipart/alternative;
 boundary="------------SD8Y3d82pp6FI81I0xM0vgpo"

--------------SD8Y3d82pp6FI81I0xM0vgpo
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

WWVzIGV4YWN0bHksIHRoZXJlIGFyZSBCSU9TIG9yIFVFRkkgaW1wbGVtZW50YXRpb25zIHRo
YXQgc3VwcG9ydCBEREYgDQpjb250YWluZXJzIG5hdGl2ZWx5Lg0KDQpJJ3ZlIHNlbnQgdGhl
IG5ldyB2ZXJzaW9uIG9mIHRoZSBwYXRjaCByaWdodCBub3cuDQoNCkxlIDQvMTQvMjUgw6Ag
MTE6NDcgQU0sIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIGEgw6ljcml0wqA6DQo+
DQo+DQo+IExlIHZlbi4gMjEganVpbiAyMDI0LCAxMToyMSwgUmVuYXVkIE3DqXRyaWNoIDxy
bWV0cmljaEByZWRoYXQuY29tPiBhIA0KPiDDqWNyaXTCoDoNCj4NCj4gICAgIERERiBhbmQg
SU1TTSBhcmUgdmVyeSBzaW1pbGFyIGluIGhhbmRsaW5nLCBlc3BlY2lhbGx5IHRoZXNlIHNo
b3VsZCBub3QNCj4gICAgIGJlIGNvbnNpZGVyZWQgYXMgUkFJRCBhYnN0cmFjdGlvbi4NCj4g
ICAgIFRoaXMgZml4ZXMgdGhlIHJlcXVpcmVtZW50IG9mIGhhdmluZyBhIGRldmljZSBtYXAg
d2hlbiBwcm9iaW5nIERERg0KPiAgICAgY29udGFpbmVycy4NCj4NCj4gRG8geW91IG1lYW4g
dGhhdCBEREYgaXMgaGFuZGxlZCBieSBCSU9TL1VFRkk/IElmIHNvLCBsb29rcyBnb29kLiBD
YW4gDQo+IHlvdSBhZGQgdGhpcyB0byBjb21taXQgbWVzc2FnZT8NCj4NCj4NCj4gICAgIEZp
eGVzIGh0dHBzOi8vaXNzdWVzLnJlZGhhdC5jb20vYnJvd3NlL1JIRUwtNDQzMzYNCj4NCj4g
ICAgIFNpZ25lZC1vZmYtYnk6IFJlbmF1ZCBNw6l0cmljaCA8cm1ldHJpY2hAcmVkaGF0LmNv
bT4NCj4gICAgIC0tLQ0KPiAgICAgwqBncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5j
IHwgMTkgKysrKysrKysrKysrKy0tLS0tLQ0KPiAgICAgwqAxIGZpbGUgY2hhbmdlZCwgMTMg
aW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkNCj4NCj4gICAgIGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jDQo+ICAgICBiL2dydWItY29yZS9vc2Rl
cC9saW51eC9nZXRyb290LmMNCj4gICAgIGluZGV4IDdkZDc3NWQyYS4uMGM2YzEyOTQ1IDEw
MDY0NA0KPiAgICAgLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYw0KPiAg
ICAgKysrIGIvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYw0KPiAgICAgQEAgLTEx
OSw3ICsxMTksNyBAQCBzdHJ1Y3QgYnRyZnNfaW9jdGxfc2VhcmNoX2FyZ3Mgew0KPiAgICAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgc3RydWN0
IGJ0cmZzX2lvY3RsX2ZzX2luZm9fYXJncykNCj4NCj4gICAgIMKgc3RhdGljIGludA0KPiAg
ICAgLWdydWJfdXRpbF9pc19pbXNtIChjb25zdCBjaGFyICpvc19kZXYpOw0KPiAgICAgK2dy
dWJfdXRpbF9pc19pbXNtX29yX2RkZiAoY29uc3QgY2hhciAqb3NfZGV2KTsNCj4NCj4NCj4g
ICAgIMKgI2RlZmluZSBFU0NBUEVEX1BBVEhfTUFYICg0ICogUEFUSF9NQVgpDQo+ICAgICBA
QCAtNjM1LDEwICs2MzUsMTAgQEAgb3V0Og0KPiAgICAgwqB9DQo+DQo+ICAgICDCoHN0YXRp
YyBpbnQNCj4gICAgIC1ncnViX3V0aWxfaXNfaW1zbSAoY29uc3QgY2hhciAqb3NfZGV2KQ0K
PiAgICAgK2dydWJfdXRpbF9pc19pbXNtX29yX2RkZiAoY29uc3QgY2hhciAqb3NfZGV2KQ0K
PiAgICAgwqB7DQo+ICAgICDCoCDCoGludCByZXRyeTsNCj4gICAgIC3CoCBpbnQgaXNfaW1z
bSA9IDA7DQo+ICAgICArwqAgaW50IGlzX2ltc21fb3JfZGRmID0gMDsNCj4gICAgIMKgIMKg
aW50IGNvbnRhaW5lcl9zZWVuID0gMDsNCj4gICAgIMKgIMKgY29uc3QgY2hhciAqZGV2ID0g
b3NfZGV2Ow0KPg0KPiAgICAgQEAgLTY5OSwxMCArNjk5LDE3IEBAIGdydWJfdXRpbF9pc19p
bXNtIChjb25zdCBjaGFyICpvc19kZXYpDQo+ICAgICDCoCDCoCDCoCDCoCDCoCBpZiAoc3Ry
bmNtcCAoYnVmLCAiTURfTUVUQURBVEE9aW1zbSIsDQo+ICAgICDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoHNpemVvZiAoIk1EX01FVEFEQVRBPWltc20iKSAtIDEpID09
IDApDQo+ICAgICDCoCDCoCDCoCDCoCDCoCDCoCB7DQo+ICAgICAtwqAgwqAgwqAgwqAgwqAg
wqAgwqBpc19pbXNtID0gMTsNCj4gICAgICvCoCDCoCDCoCDCoCDCoCDCoCDCoGlzX2ltc21f
b3JfZGRmID0gMTsNCj4gICAgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIGdydWJfdXRpbF9pbmZv
ICgiJXMgaXMgaW1zbSIsIGRldik7DQo+ICAgICDCoCDCoCDCoCDCoCDCoCDCoCDCoCBicmVh
azsNCj4gICAgIMKgIMKgIMKgIMKgIMKgIMKgIH0NCj4gICAgICvCoCDCoCDCoCDCoCDCoGlm
IChzdHJuY21wIChidWYsICJNRF9NRVRBREFUQT1kZGYiLA0KPiAgICAgK8KgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIHNpemVvZiAoIk1EX01FVEFEQVRBPWRkZiIpIC0gMSkg
PT0gMCkNCj4gICAgICvCoCDCoCDCoCDCoCDCoCDCoHsNCj4gICAgICvCoCDCoCDCoCDCoCDC
oCDCoCDCoGlzX2ltc21fb3JfZGRmID0gMTsNCj4gICAgICvCoCDCoCDCoCDCoCDCoCDCoCDC
oGdydWJfdXRpbF9pbmZvICgiJXMgaXMgZGRmIiwgZGV2KTsNCj4gICAgICvCoCDCoCDCoCDC
oCDCoCDCoCDCoGJyZWFrOw0KPiAgICAgK8KgIMKgIMKgIMKgIMKgIMKgfQ0KPiAgICAgwqAg
wqAgwqAgwqAgfQ0KPg0KPiAgICAgwqAgwqAgwqAgwqBmcmVlIChidWYpOw0KPiAgICAgQEAg
LTcxMyw3ICs3MjAsNyBAQCBncnViX3V0aWxfaXNfaW1zbSAoY29uc3QgY2hhciAqb3NfZGV2
KQ0KPg0KPiAgICAgwqAgwqBpZiAoZGV2ICE9IG9zX2RldikNCj4gICAgIMKgIMKgIMKgZnJl
ZSAoKHZvaWQgKikgZGV2KTsNCj4gICAgIC3CoCByZXR1cm4gaXNfaW1zbTsNCj4gICAgICvC
oCByZXR1cm4gaXNfaW1zbV9vcl9kZGY7DQo+ICAgICDCoH0NCj4NCj4gICAgIMKgY2hhciAq
DQo+ICAgICBAQCAtMTA3OCw3ICsxMDg1LDcgQEAgZ3J1Yl91dGlsX2dldF9kZXZfYWJzdHJh
Y3Rpb25fb3MgKGNvbnN0IGNoYXINCj4gICAgICpvc19kZXYpDQo+DQo+ICAgICDCoCDCoC8q
IENoZWNrIGZvciBSQUlELsKgICovDQo+ICAgICDCoCDCoGlmICghc3RybmNtcCAob3NfZGV2
LCAiL2Rldi9tZCIsIDcpICYmICENCj4gICAgIGdydWJfdXRpbF9kZXZpY2VfaXNfbWFwcGVk
IChvc19kZXYpDQo+ICAgICAtwqAgwqAgwqAgJiYgIWdydWJfdXRpbF9pc19pbXNtIChvc19k
ZXYpKQ0KPiAgICAgK8KgIMKgIMKgICYmICFncnViX3V0aWxfaXNfaW1zbV9vcl9kZGYgKG9z
X2RldikpDQo+ICAgICDCoCDCoCDCoHJldHVybiBHUlVCX0RFVl9BQlNUUkFDVElPTl9SQUlE
Ow0KPiAgICAgwqAgwqByZXR1cm4gR1JVQl9ERVZfQUJTVFJBQ1RJT05fTk9ORTsNCj4gICAg
IMKgfQ0KPiAgICAgLS0gDQo+ICAgICAyLjQ1LjINCj4NCj4NCj4gICAgIF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fDQo+ICAgICBHcnViLWRldmVs
IG1haWxpbmcgbGlzdA0KPiAgICAgR3J1Yi1kZXZlbEBnbnUub3JnDQo+ICAgICBodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQo+DQo=
--------------SD8Y3d82pp6FI81I0xM0vgpo
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body>
    <p>Yes exactly, there are BIOS or UEFI implementations that support
      DDF containers natively.</p>
    <p>I've sent the new version of the patch right now.<br>
    </p>
    <div class=3D"moz-cite-prefix">Le 4/14/25 =C3=A0 11:47 AM, Vladimir
      'phcoder' Serbinenko a =C3=A9crit=C2=A0:<br>
    </div>
    <blockquote type=3D"cite"
cite=3D"mid:CAEaD8JNcna3PHAyX1BBZGPf8VzB3TjJ+CD+D2_dg3EP-8jwBsQ@mail.gmai=
l.com">
      <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DU=
TF-8">
      <div dir=3D"auto">
        <div>
          <div><br>
          </div>
          <div><br>
          </div>
          <div class=3D"gmail_quote gmail_quote_container">
            <div dir=3D"ltr" class=3D"gmail_attr">Le ven. 21 juin 2024,
              11:21, Renaud M=C3=A9trich &lt;<a
                href=3D"mailto:rmetrich@redhat.com" moz-do-not-send=3D"tr=
ue"
                class=3D"moz-txt-link-freetext">rmetrich@redhat.com</a>&g=
t;
              a =C3=A9crit=C2=A0:<br>
            </div>
            <blockquote class=3D"gmail_quote"
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">D=
DF
              and IMSM are very similar in handling, especially these
              should not<br>
              be considered as RAID abstraction.<br>
              This fixes the requirement of having a device map when
              probing DDF<br>
              containers.<br>
            </blockquote>
          </div>
        </div>
        <div dir=3D"auto">Do you mean that DDF is handled by BIOS/UEFI? I=
f
          so, looks good. Can you add this to commit message?</div>
        <div dir=3D"auto">
          <div class=3D"gmail_quote gmail_quote_container">
            <blockquote class=3D"gmail_quote"
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
              <br>
              Fixes <a
                href=3D"https://issues.redhat.com/browse/RHEL-44336"
                rel=3D"noreferrer noreferrer" target=3D"_blank"
                moz-do-not-send=3D"true" class=3D"moz-txt-link-freetext">=
https://issues.redhat.com/browse/RHEL-44336</a><br>
              <br>
              Signed-off-by: Renaud M=C3=A9trich &lt;<a
                href=3D"mailto:rmetrich@redhat.com" target=3D"_blank"
                rel=3D"noreferrer" moz-do-not-send=3D"true"
                class=3D"moz-txt-link-freetext">rmetrich@redhat.com</a>&g=
t;<br>
              ---<br>
              =C2=A0grub-core/osdep/linux/getroot.c | 19 +++++++++++++---=
---<br>
              =C2=A01 file changed, 13 insertions(+), 6 deletions(-)<br>
              <br>
              diff --git a/grub-core/osdep/linux/getroot.c
              b/grub-core/osdep/linux/getroot.c<br>
              index 7dd775d2a..0c6c12945 100644<br>
              --- a/grub-core/osdep/linux/getroot.c<br>
              +++ b/grub-core/osdep/linux/getroot.c<br>
              @@ -119,7 +119,7 @@ struct btrfs_ioctl_search_args {<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct
              btrfs_ioctl_fs_info_args)<br>
              <br>
              =C2=A0static int<br>
              -grub_util_is_imsm (const char *os_dev);<br>
              +grub_util_is_imsm_or_ddf (const char *os_dev);<br>
              <br>
              <br>
              =C2=A0#define ESCAPED_PATH_MAX (4 * PATH_MAX)<br>
              @@ -635,10 +635,10 @@ out:<br>
              =C2=A0}<br>
              <br>
              =C2=A0static int<br>
              -grub_util_is_imsm (const char *os_dev)<br>
              +grub_util_is_imsm_or_ddf (const char *os_dev)<br>
              =C2=A0{<br>
              =C2=A0 =C2=A0int retry;<br>
              -=C2=A0 int is_imsm =3D 0;<br>
              +=C2=A0 int is_imsm_or_ddf =3D 0;<br>
              =C2=A0 =C2=A0int container_seen =3D 0;<br>
              =C2=A0 =C2=A0const char *dev =3D os_dev;<br>
              <br>
              @@ -699,10 +699,17 @@ grub_util_is_imsm (const char
              *os_dev)<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (strncmp (buf, "MD_ME=
TADATA=3Dimsm",<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0sizeof ("MD_METADATA=3Dimsm") - 1) =3D=3D
              0)<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
              -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm =3D=
 1;<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm_or=
_ddf =3D 1;<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_=
info ("%s is imsm", dev);<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>=

              =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (strncmp (buf, "MD_ME=
TADATA=3Dddf",<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 sizeof ("MD_METADATA=3Dddf") - 1) =3D=3D
              0)<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is_imsm_or=
_ddf =3D 1;<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_=
info ("%s is ddf", dev);<br>
              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>=

              +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
              <br>
              =C2=A0 =C2=A0 =C2=A0 =C2=A0free (buf);<br>
              @@ -713,7 +720,7 @@ grub_util_is_imsm (const char *os_dev)<=
br>
              <br>
              =C2=A0 =C2=A0if (dev !=3D os_dev)<br>
              =C2=A0 =C2=A0 =C2=A0free ((void *) dev);<br>
              -=C2=A0 return is_imsm;<br>
              +=C2=A0 return is_imsm_or_ddf;<br>
              =C2=A0}<br>
              <br>
              =C2=A0char *<br>
              @@ -1078,7 +1085,7 @@ grub_util_get_dev_abstraction_os
              (const char *os_dev)<br>
              <br>
              =C2=A0 =C2=A0/* Check for RAID.=C2=A0 */<br>
              =C2=A0 =C2=A0if (!strncmp (os_dev, "/dev/md", 7) &amp;&amp;=
 !
              grub_util_device_is_mapped (os_dev)<br>
              -=C2=A0 =C2=A0 =C2=A0 &amp;&amp; !grub_util_is_imsm (os_dev=
))<br>
              +=C2=A0 =C2=A0 =C2=A0 &amp;&amp; !grub_util_is_imsm_or_ddf =
(os_dev))<br>
              =C2=A0 =C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_RAID;<br>
              =C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_NONE;<br>
              =C2=A0}<br>
              -- <br>
              2.45.2<br>
              <br>
              <br>
              _______________________________________________<br>
              Grub-devel mailing list<br>
              <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank"
                rel=3D"noreferrer" moz-do-not-send=3D"true"
                class=3D"moz-txt-link-freetext">Grub-devel@gnu.org</a><br=
>
              <a
                href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel=
"
                rel=3D"noreferrer noreferrer" target=3D"_blank"
                moz-do-not-send=3D"true" class=3D"moz-txt-link-freetext">=
https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
            </blockquote>
          </div>
        </div>
      </div>
    </blockquote>
  </body>
</html>

--------------SD8Y3d82pp6FI81I0xM0vgpo--

--------------4MqLWoo0ugC3O0SeuXOepdBU--

--------------b2hUYq7GpmN3P64QYL71YZBd
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEEDdWGHF0SM+2VX5h9XRKQlPtuQyYFAmgKB+0FAwAAAAAACgkQXRKQlPtuQyZM
iRAAlIwZRpSNDQ1uwJykkATWhEtW6nhdJ6CsiGgscQxHV/he2+ZICZyZ7qV16lvnXiL5mWi3o2pf
cnrcGb9QoYHxTJgnfRrm0c7ZKQ0MGSGN0ajEBmL+1BC9k3BlDtQCRqbBQ8sxSjjeqrKwUdapl38J
7/ujmNhgzXHRvOte+XFPX/XCjGRRPTmyPXvj68uMsmZC9cWUDzydu7UKEkgmWnDBFnXdwXAnnb8F
mXzZBZE4T/5dG/BVAzSQIfGz7yCFaGlQQb9Y5AK2F8ilq8suTYtaukRNme5h31D1U+NPC3p/Yy7C
aU5xTfwmuR+6sVl2iK2ofMoiyJmZtz5/TyOkaVsmd/yAtG8en+JRzlHxPHW0Vuiof5ImjWY5oKmr
EPDA98eJTXAwkDHic6IjvHbUTbtPgerP/VjAfsppIWGdCFMZiEtjGa5egbvz8jZrSY4NMBesP51O
EQTqpok3V1cuvST/5D3nixwyY4eugvmRjooUvne1eb6Opfp3cnO162MvhcG8DgVVDf8ZqzVhbnXJ
s/yP6uvCzmeRlbv/0RtdfougERhRN1WuORfxFsPtNHJYhrDC0oh8SVhf+I3gMe2wo3e4IhRLHPWW
L011eU7G2aTTJ7SPYAPIp33MzmLUhC156R5FLpSVfWnNG7eytZFYVurMml9LgxLlFa++gTUT+x5q
LWo=
=nWrM
-----END PGP SIGNATURE-----

--------------b2hUYq7GpmN3P64QYL71YZBd--



--===============7637772939617529307==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7637772939617529307==--


