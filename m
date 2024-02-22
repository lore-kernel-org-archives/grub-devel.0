Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8195C48BF8
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 13:36:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rd9F2-0006et-W6; Thu, 22 Feb 2024 08:36:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rd9F1-0006eZ-Dz
 for grub-devel@gnu.org; Thu, 22 Feb 2024 08:35:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rd9Ew-0004u0-Ih
 for grub-devel@gnu.org; Thu, 22 Feb 2024 08:35:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1708608952;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=by1CjUFihO8Eq9Jzb681wO1UiN7DZahqcWBTvI4qJ1M=;
 b=Ft5rJ6VwS9pS8x3YzJZqOWVnQTRYviz8YdZU74J0gZa2d21y6WANQHvfhqkuPjySn0VHLG
 fxgkipoGZGm7ArJFh3lxRr9MjmUjYxNJ8I8iiFx3I/ilwUEuBBeqJcWp24YpCoDHizsj+r
 +W86mORWBjzqxwvdibpU6wR6qGgR6rI=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-519-UiJwY-aVOaqwGMKq9hwb1A-1; Thu, 22 Feb 2024 08:35:50 -0500
X-MC-Unique: UiJwY-aVOaqwGMKq9hwb1A-1
Received: by mail-lf1-f70.google.com with SMTP id
 2adb3069b0e04-512aa50323cso5361608e87.0
 for <grub-devel@gnu.org>; Thu, 22 Feb 2024 05:35:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708608949; x=1709213749;
 h=to:subject:message-id:date:user-agent:from:references:in-reply-to
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=by1CjUFihO8Eq9Jzb681wO1UiN7DZahqcWBTvI4qJ1M=;
 b=iI4bs0C2n76EhyaDsPA09bigCIu6juvQ4WRg75sDVqgUYjP5NWRn5gcqY/Aqjf74UC
 y/qUEdlb2X9YarZraP/DtQw9Eoc1O9KiIEViwdeJc5tJvgTYp5J6wcC2Z+DecvyH5N3j
 ifRgNo0LZOyGfMmt+BLgyFJbBsHXbBzICvO5rYqZ2B4I4tPNVfNFftT0OtgwXfwoy8JN
 C5k79QFymI8IPIM7SIbQ8u8tWrnsjRvn+oYefiVB4vbrOZETiU2ZJckAs697Cc6V2X7v
 BWVovhjDqBWJeMEaKYdjNEGKwI8iUoZ7l80Hbjn6Si93Jsy0ByV/qWnkNWzmUHQaXaBu
 NFpg==
X-Forwarded-Encrypted: i=1;
 AJvYcCXFn14QjWEwYKiws2tkgf2R5EGZGgla86ec9bkcHfJUaqPuyElfucqkmf56aqBHfh+ThfUneQiR7jjJK2oNbPK4gAE=
X-Gm-Message-State: AOJu0YyV8VjOvXc/DEjziTH7ZR8MFgfZqt5lyzZmiTVvVW9ejxlRyoTe
 U1mODs6q3Svu3sxi2H6BafoMs1ACrWluP4WAJtqc9JZxMOfuGEZq4R1u9X62Oon87k57oXTWnlA
 LtpKnhpXEE7N7d+uzlalO4LaefZLusWY4XE5lfPeWpBMj+vYouaaXTyrjZymwwDDElj935CASNK
 329srDTi18CIR7G5+/3rKYCxw=
X-Received: by 2002:a19:e05b:0:b0:512:b2b9:3618 with SMTP id
 g27-20020a19e05b000000b00512b2b93618mr8630836lfj.17.1708608949137; 
 Thu, 22 Feb 2024 05:35:49 -0800 (PST)
X-Google-Smtp-Source: AGHT+IE/giaE6YD+ucYctYmQHagBmHimEhDn8Ra7C4aP+Ts6fuVqwa+REmKnSHATuK0lrUkGyyxy4ZKcO7hrW9PQ/5Y=
X-Received: by 2002:a19:e05b:0:b0:512:b2b9:3618 with SMTP id
 g27-20020a19e05b000000b00512b2b93618mr8630823lfj.17.1708608948843; Thu, 22
 Feb 2024 05:35:48 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 22 Feb 2024 05:35:48 -0800
MIME-Version: 1.0
In-Reply-To: <20231222141844.okcmcog7yw4ayp3g@tomti.i.net-space.pl>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo>
 <20231222141844.okcmcog7yw4ayp3g@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Thu, 22 Feb 2024 05:35:48 -0800
Message-ID: <CA+bRGFoC2QmKGvRN6oyvtxVoboqQ-v-4v-mTnGxiF-aGw1a9Eg@mail.gmail.com>
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org,
 mate.kukri@canonical.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

UXVvdGluZyBEYW5pZWwgS2lwZXIgKDIwMjMtMTItMjIgMTU6MTg6NDQpCj4gT24gVGh1LCBEZWMg
MjEsIDIwMjMgYXQgMDE6MTc6MzVBTSAtMDYwMCwgT3NrYXJpIFBpcmhvbmVuIHdyb3RlOgo+ID4g
Rml4ZXMgYnVpbGQgZmFpbHVyZSBkdWUgdG8gdGhlIGV4dHJhX2RlcHMubHN0IGZpbGUgbm90IGV4
aXN0aW5nIGluIHRoZQo+ID4gdGFyYmFsbC4gRm91bmQgd2hpbGUgdHJ5aW5nIHRvIHBhY2thZ2Ug
R1JVQiAyLjEyIGZvciBHZW50b28uCj4gPgo+ID4gbWFrZVszXTogKioqIE5vIHJ1bGUgdG8gbWFr
ZSB0YXJnZXQgJy92YXIvdG1wL3BvcnRhZ2Uvc3lzLWJvb3QvZ3J1Yi0yLjEyL3dvcmsvZ3J1Yi0y
LjEyL2dydWItY29yZS9leHRyYV9kZXBzLmxzdCcsIG5lZWRlZCBieSAnc3ltaW5mby5sc3QnLiAg
U3RvcC4KPiA+Cj4gPiBGaXhlczogODlmYmUwY2FjIChncnViLWNvcmUvTWFrZWZpbGUuYW06IE1h
a2UgcGF0aCB0byBleHRyYV9kZXBzLmxzdCByZWxhdGl2ZSB0byAkKHRvcF9zcmNkaXIpL2dydWIt
Y29yZSkKPiA+IEZpeGVzOiAxNTRkY2IxYWUgKGJ1aWxkOiBBbGxvdyBleHBsaWNpdCBtb2R1bGUg
ZGVwZW5kZW5jaWVzKQo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IE9za2FyaSBQaXJob25lbiA8eHhj
M25jb3JlZHh4QGdtYWlsLmNvbT4KPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgo+Cj4gRGFuaWVsCj4KCkkgaGFkIGFzc3VtZWQgdGhhdCB0aGlz
IHdlbnQgaW4gYWxyZWFkeS4KCkkgdGhpbmsgdGhpcyBpcyBPSyBpZiB3ZSB3YW50IHRoZSBzaW1w
bGUgc29sdXRpb24uCkZvciB0aGUgbW9yZSBlbGFib3JhdGUgbWFjaGluZXJ5IHNlZSBteSBwYXRj
aCBJIGp1c3Qgc2VudC4KCkFueXdheSwKCkFja2VkLWJ5OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZm
ZW5AcmVkaGF0LmNvbT4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
