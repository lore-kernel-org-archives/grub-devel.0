Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 98F6CC6FA8F
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 14:24:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbM71-0006MD-IA; Wed, 30 Aug 2023 10:24:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qbM6z-0006Lv-Vl
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:24:02 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qbM6x-0001ox-KS
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:24:01 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 410B062060
 for <grub-devel@gnu.org>; Wed, 30 Aug 2023 14:23:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A9CC433C8
 for <grub-devel@gnu.org>; Wed, 30 Aug 2023 14:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1693405429;
 bh=HXG6noqpvr8k5lMWIL1tm3ezOC7YbExnNrICjrh0w2Q=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=mqo2QX/quxpcrLPWgQuZGN/B5gHtxs8Vg/yFxqIOOcNdE0wiphEHSDuArSnp9+dWs
 kOrK1cXmxCE84zIDsXtjvE77Q23OZMf72ekL9TQRSVvZ4Nzia7AaF9VouArOVdHca0
 QKnksr+5eDEccUm4bpxBCZ/8VgSB0fmKEFy4vFlDZn1RlsbfqO73Mzj9+s07KxsYHR
 AGZZhPCn4ZZZeh07VIhZCEwXoMHgKZg8qlh5vtEnXo6FJz1ToDzCsavkMS9N3UTBn8
 RUJ+9NBWS67AjlqMnEVRft6/A34KOiYIAytG3WBiJXnfNatLztm3m5sxYs1R3ajDXq
 MDKBxiWxAUKDg==
Received: by mail-lj1-f178.google.com with SMTP id
 38308e7fff4ca-2bccda76fb1so86582461fa.2
 for <grub-devel@gnu.org>; Wed, 30 Aug 2023 07:23:49 -0700 (PDT)
X-Gm-Message-State: AOJu0Yx6p+hqXy65R9OQlRsuZ9UAkYtyztJeHzQUfca5Fs5qzPPxzNST
 jLnXx+oZse67lhRKl2vjkWAWwNp6rX2EV8Ldjd4=
X-Google-Smtp-Source: AGHT+IH9PxbxlU2BEn5RdHvVQbqEUaJhN4G8FlEk6teKbpNZLnbAVFrgdDkhJKv/Mp8lJ6Tle/q45r0lF7lEsQSfhzU=
X-Received: by 2002:a2e:874c:0:b0:2b9:aa4d:3719 with SMTP id
 q12-20020a2e874c000000b002b9aa4d3719mr2027566ljj.12.1693405427685; Wed, 30
 Aug 2023 07:23:47 -0700 (PDT)
MIME-Version: 1.0
References: <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
In-Reply-To: <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 30 Aug 2023 16:23:36 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFujZ16Yg6iWW6o_nDaP8UMWXphOO-on1ZkAywW-1gbFA@mail.gmail.com>
Message-ID: <CAMj1kXFujZ16Yg6iWW6o_nDaP8UMWXphOO-on1ZkAywW-1gbFA@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Oliver Steffen <osteffen@redhat.com>, Laszlo Ersek <lersek@redhat.com>, 
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Frank Scheiner <frank.scheiner@web.de>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gV2VkLCAzMCBBdWcgMjAyMyBhdCAxNjoxOCwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNw
YWNlLnBsPiB3cm90ZToKPgo+IE9uIEZyaSwgQXVnIDI1LCAyMDIzIGF0IDA1OjUwOjU4QU0gLTA3
MDAsIE9saXZlciBTdGVmZmVuIHdyb3RlOgo+ID4gUXVvdGluZyBWbGFkaW1pciAncGhjb2Rlcicg
U2VyYmluZW5rbyAoMjAyMy0wOC0xNSAxODoxNDoxMSkKPgo+IFsuLi5dCj4KPiA+IEkgYW0gbm90
IHN1cmUgd2hhdCB0aGUgYmVzdCB3YXkgZm9yd2FyZCBpcyBub3csIGJ1dCB3ZSBhdCBsZWFzdCBo
YXZlIHRoZQo+ID4gcGF0Y2hlcyBmcm9tIFZsYWRpbWlyICh0aGFua3MhKS4KPiA+Cj4gPiBQZWRy
bywgQWRyaWFuLCBjb3VsZCB5b3UgLSBpZiB5b3UgZ2V0IGEgY2hhbmNlIC0gdHJ5IHRoZW0gd2l0
aCBhIDQgYnl0ZQo+ID4gYWxpZ25tZW50IHRvbz8KPgo+IFllcywgdGhhdCB3b3VsZCBiZSBwZXJm
ZWN0LiBJZiBJdGFuaXVtIHdvcmtzIHRoZW4gSSBzdWdnZXN0IHRvIGFsaWduCj4gR1VJRHMgdG8g
NCBieXRlcy4gVGhpcyBhbGlnbm1lbnQgaXMgdXNlZCBpbiB0aGUga2VybmVsIGZvciBtb3JlIHRo
YW4KPiA0IHllYXJzIGFuZCBpdCBsb29rcyBub2JvZHkgY29tcGxhaW5zLi4uCj4KPiBQZWRybywg
QWRyaWFuLCBjb3VsZCB5b3UgY2hhbmdlIEdVSURzIGFsaWdubWVudCBpbiBWbGFkaW1pcidzIHBh
dGNoZXMgdG8KPiA0IGFuZCB0ZXN0IHRoZW0gb24gSXRhbml1bT8KPgoKTm90ZSB0aGF0IGl0YW5p
dW0gaXMgYSA2NC1iaXQgYXJjaGl0ZWN0dXJlLCB3aGVyZWFzIHRoZSBwb3RlbnRpYWwKYWxpZ25t
ZW50L3BhZGRpbmcgaXNzdWUgSSByYWlzZWQgb25seSBvY2N1cnMgb24gMzItYml0IHN5c3RlbXMu
CgpTbyBhbm90aGVyIG9wdGlvbiBpcyB0byBhbGlnbiBHVUlEcyB0byBfX2FsaWdub2ZfXyh2b2lk
KikKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
