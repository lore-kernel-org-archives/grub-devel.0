Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7CBD3C64EBC
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 21:20:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWkPs-0004Rd-BJ; Thu, 17 Aug 2023 17:20:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qWkPn-0004RO-AT
 for grub-devel@gnu.org; Thu, 17 Aug 2023 17:20:24 -0400
Received: from mail.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qWkPk-0007fv-I9
 for grub-devel@gnu.org; Thu, 17 Aug 2023 17:20:23 -0400
Received: by mail-yw1-f175.google.com with SMTP id
 00721157ae682-589d7755213so2676257b3.2
 for <grub-devel@gnu.org>; Thu, 17 Aug 2023 14:20:17 -0700 (PDT)
X-Gm-Message-State: AOJu0YyBx1aJWKF13KjurglLbs1co22yRO7pNN9S2MstvqVL7d3/uUFZ
 0imo1MToI/djmKriUwVqq59zXOYTpZdRNfU/hzc=
X-Google-Smtp-Source: AGHT+IGcwyBmuyTLra/Prr+jNwBm/6NZjGCKDRvGJ6LYL5c6rPJ8odmvlQvznnzUZjTv1RTFJBMFG88jrHtr0ALylaQ=
X-Received: by 2002:a81:5b43:0:b0:570:126:feaf with SMTP id
 p64-20020a815b43000000b005700126feafmr661363ywb.19.1692307215977; Thu, 17 Aug
 2023 14:20:15 -0700 (PDT)
MIME-Version: 1.0
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
 <20230817110044.238d7c1a.olaf@aepfle.de>
 <20230817151104.18331b6b@crass-HP-ZBook-15-G2>
In-Reply-To: <20230817151104.18331b6b@crass-HP-ZBook-15-G2>
From: Mike Gilbert <floppym@gentoo.org>
Date: Thu, 17 Aug 2023 17:20:05 -0400
X-Gmail-Original-Message-ID: <CAJ0EP42m93XqyrPGkUa-LPhLZzFV93R-ig68dUdULwFymOX5XA@mail.gmail.com>
Message-ID: <CAJ0EP42m93XqyrPGkUa-LPhLZzFV93R-ig68dUdULwFymOX5XA@mail.gmail.com>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Olaf Hering <olaf@aepfle.de>
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVGh1LCBBdWcgMTcsIDIwMjMgYXQgNDoyMeKAr1BNIEdsZW5uIFdhc2hidXJuCjxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+IFdoYXQgdmVyc2lvbiBvZiBhdXRvbWFrZSBh
cmUgeW91IHVzaW5nPyBJJ20gb24gMS4xNi4zLTIgZnJvbSBEZWJpYW4gMTEuCj4gcnNfZGVjb2Rl
ci5oIGlzIGVuZGluZyB1cCBpbiBCVUlMVF9TT1VSQ0VTLCBzbyBpdCBzaG91bGQgZ2V0IGJ1aWx0
Cj4gYmVmb3JlIGFueXRoaW5nIGlzIGNvbXBpbGVkLiBDYW4geW91IGNoZWNrIEJVSUxUX1NPVVJD
RVM/IEZvciBtZQo+IHJzX2RlY29kZXIuaCBpcyBpbmNsdWRlZCB2aWEgYSBmZXcgbGV2ZWxzIG9m
IHZhcmlhYmxlIGV4cGFuc2lvbiwgc28gaXQKPiB3b24ndCBiZSBsaXRlcmFsbHkgaW4gdGhlIGRl
ZmluaXRpb24gb2YgQlVJTFRfU09VUkNFUy4gSSdtIHdvbmRlcmluZyBpZgo+IG1heWJlIHlvdSdy
ZSB1c2luZyBhbiBvbGRlciB2ZXJzaW9uIG9mIGF1dG9tYWtlIHdpdGggYSBidWcuCgpBaCwgSSBm
b3Jnb3QgYWJvdXQgQlVJTFRfU09VUkNFUy4gVGhhdCBzaG91bGQgY292ZXIgaXQgaW5kZWVkLgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
