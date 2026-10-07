Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FF41CA5FFC
	for <grub-devel@archiver.kernel.org>; Wed,  7 Oct 2026 17:06:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xEV5V-0005zb-0L; Wed, 07 Oct 2026 13:05:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1xEV5S-0005yv-Bb
 for grub-devel@gnu.org; Wed, 07 Oct 2026 13:05:50 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1xEV5Q-0001Hg-Cx
 for grub-devel@gnu.org; Wed, 07 Oct 2026 13:05:50 -0400
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 91371340E2D
 for <grub-devel@gnu.org>; Wed, 07 Oct 2026 17:05:37 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c31745ad205so220458766b.0
 for <grub-devel@gnu.org>; Wed, 07 Oct 2026 10:05:37 -0700 (PDT)
X-Gm-Message-State: AFuF++mkhQmFe6SzxV4RUa/uFjigYdz8POTfdXaN28oiYbeM25jG4UqR
 gkjF5A+eipBaYK5WbP1vD/9neShJRVF4j1fQoPOHow4rxlySv8cG7D1q4dqPl8cBvRpQQGAhFXG
 iiybGSgZXUYyyV9zO8sfshc7ck1zFqO0=
X-Received: by 2002:a17:907:86a1:b0:c2e:1e4c:35a0 with SMTP id
 a640c23a62f3a-c31610ecd3dmr709903966b.14.1791392734621; Wed, 07 Oct 2026
 10:05:34 -0700 (PDT)
MIME-Version: 1.0
References: <20261006193412.214327-1-logang@deltatee.com>
In-Reply-To: <20261006193412.214327-1-logang@deltatee.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Wed, 7 Oct 2026 13:05:21 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41d_XqXsQekhtgJ4_80sTveVWqB-KhTz=tj3P5V6q3mBg@mail.gmail.com>
X-Gm-Features: AclHuK8Z2mlznUH3L1LA47XxSgJZ9_5G9rtq-QvTqGwbcUDAeQ9XJsyJVchZ1Bk
Message-ID: <CAJ0EP41d_XqXsQekhtgJ4_80sTveVWqB-KhTz=tj3P5V6q3mBg@mail.gmail.com>
Subject: Re: [PATCH] io/zstdio: Fix heap overrun of the decompression buffers
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Logan Gunthorpe <logang@deltatee.com>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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

T24gVHVlLCBPY3QgNiwgMjAyNiBhdCAzOjM04oCvUE0gTG9nYW4gR3VudGhvcnBlIHZpYSBHcnVi
LWRldmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gZ3J1Yl96c3RkaW9fb3Blbigp
IHNpemVzIGl0cyBhbGxvY2F0aW9uIHdpdGggc2l6ZW9mICh6c3RkaW9fdCksIHdoaWNoIGlzCj4g
dGhlIHBvaW50ZXIgdHlwZWRlZiByYXRoZXIgdGhhbiBzdHJ1Y3QgenN0ZGlvLiBUaGUgYnVmZmVy
cyBpbiBidWZzW10KPiB0aGVyZWZvcmUgc3RhcnQgc2l6ZW9mIChzdHJ1Y3QgenN0ZGlvKSAtIHNp
emVvZiAoenN0ZGlvX3QpIGJ5dGVzICg4MCBvbgo+IHg4Nl82NCkgZnVydGhlciBpbnRvIHRoZSBh
bGxvY2F0aW9uIHRoYW4gaXQgYWxsb3dzIGZvciwgYW5kIGV2ZXJ5IGZ1bGwKPiBvdXRwdXQgY2h1
bmsgd3JpdGVzIHRoYXQgbWFueSBieXRlcyBwYXN0IGl0cyBlbmQuCj4KPiBPbiBhIFhlbiBQViBn
dWVzdCBib290aW5nIGEgenN0ZC1jb21wcmVzc2VkIGtlcm5lbCB0aGlzIGNvcnJ1cHRzIHRoZSBo
ZWFwCj4gYW5kIEdSVUIgYWJvcnRzIHdpdGggImFsbG9jIG1hZ2ljIGlzIGJyb2tlbiIgd2hpbGUg
bG9hZGluZyB0aGUgaW5pdHJkLgo+IChUaG91Z2gsIHRoaXMgbWF5IGRlcGVuZCBvbiB3aGF0IGhh
cHBlbnMgdG8gZm9sbG93IHRoZSBhbGxvY2F0aW9uLikKPgo+IEZpeGVzOiA4ZWE4M2MzZWUgKGlv
L3pzdGRpbzogSW1wbGVtZW50IHpzdGRpbyBkZWNvbXByZXNzaW9uKQo+IFNpZ25lZC1vZmYtYnk6
IExvZ2FuIEd1bnRob3JwZSA8bG9nYW5nQGRlbHRhdGVlLmNvbT4KCkdSVUIgZGV2ZWxvcG1lbnQg
aGFzIG1vdmVkIHRvIGZyZWVkZXNrdG9wLm9yZy4gUGxlYXNlIHN1Ym1pdCBwYXRjaGVzIHRoZXJl
LgoKaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2dudS1ncnViL2dydWIvCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
