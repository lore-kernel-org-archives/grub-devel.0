Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0C27E7D240
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 07:29:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ql2VN-0007RS-S0; Tue, 26 Sep 2023 03:29:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1ql2VI-0007RH-V4
 for grub-devel@gnu.org; Tue, 26 Sep 2023 03:29:09 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1ql2V6-0000uO-Q0
 for grub-devel@gnu.org; Tue, 26 Sep 2023 03:29:08 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id E3FE1240103
 for <grub-devel@gnu.org>; Tue, 26 Sep 2023 09:28:50 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695713330; bh=IGND60KzgLJ1s84nLbd8JoTfbbiU3mSdgoxtD48/LKM=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=OY11i1A1OezUJe1gLWb3bsjgi8xvNXbuPjOBI/5uReUmYIGNf30/NZvN45uH4YogQ
 dkZ8cfw/2+vyhIVgD+4FsT92E3HBtbN+EutXRSGHwrpY9txiaO6lh4z5i6eEX1pI2L
 zWKAGQWqgN7jMLdPIrrZpvS9TwsH48kGylw2FvNKD8XZCsSGGNlTC6nRkGb2yYsUaB
 lTTgVTA24x6zVoxOiNBr/UgoR0AGhQ2L+LIt4Texvx0dheN+aZb6QBh7UP6p0N5x7s
 dDfOrCNyrgm68/nwbOD3ZVUQrhfhCMmpiH1G0bohCJPrBC2VtXwPU1MQ7c+NhkyWV+
 9FZqHhScxGKyQ==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4Rvrvk2wWrz6tvr
 for <grub-devel@gnu.org>; Tue, 26 Sep 2023 09:28:50 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
Date: Tue, 26 Sep 2023 07:28:48 +0000
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
Received-SPF: pass client-ip=185.67.36.66; envelope-from=darkpenguin@posteo.de;
 helo=mout02.posteo.de
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gMTEvMDkvMjMgMDE6MjAsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+
IFVubGlrZSBVVUlELCBsYWJlbCBtYXkgY29udGFpbiBzcGFjZXMuIEFGQUlDVCB5b3VyIGNvZGUg
ZmFpbHMgd2l0aCBzcGFjZXMKCkl0IGZhaWxzIGluZGVlZC4gSG93ZXZlciwgSSBjYW4ndCBldmVu
IGZpZ3VyZSBvdXQgaG93IHRvIG1ha2Ugc3BhY2VzIGluCmxhYmVscyB3b3JrIGZvciAqYW55dGhp
bmcqIC0gbm90IG9ubHkgZ3J1Yi5jZmcsIGJ1dCBhbHNvIGZzdGFiLiBOZWl0aGVyCnF1b3Rpbmcg
bm9yIGVzY2FwaW5nIHRoZW0gd29ya3MuIEFsc28sIGl0IGNhbiBwcm9iYWJseSBjb250YWluIG90
aGVyCnN5bWJvbHMgdGhhdCBnZXQgbWFuZ2xlZCBpbnRvIGVzY2FwZWQgc2VxdWVuY2VzIGluIC9k
ZXYvZGlzay9ieS1sYWJlbC8uClNvLCBzZWVpbmcgdGhhdCBzdXBwb3J0aW5nIHNwYWNlcyBhbmQg
b3RoZXIgc3ltYm9scyBpbiB0aGUgYm9vdCBkZXZpY2UKaXMgYmFyZWx5IHBvc3NpYmxlLCB3b3Vs
ZG4ndCBpdCBiZSBiZXR0ZXIgdG8ganVzdCBmYWxsIGJhY2sgdG8gVVVJRCBpZgp0aGUgbGFiZWwg
aXMgdG9vICJ1bnVzdWFsIiB0byBub3QgcmVxdWlyZSBhbnkgIm1hbmdsaW5nIiBpbnRvIGVzY2Fw
ZQpzZXF1ZW5jZXM/CgpJZiBub3QsIHRoZW4gaG93IHNob3VsZCBJIGFwcHJvYWNoIHRoaXMgZm9y
IGJvdGggZ3J1Yi5jZmcgYW5kIGZzdGFiPwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
