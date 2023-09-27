Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7597E810CB
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 11:05:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlSMG-0001CE-MG; Wed, 27 Sep 2023 07:05:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSME-0001BU-3T
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:05:30 -0400
Received: from mout02.posteo.de ([185.67.36.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darkpenguin@posteo.de>)
 id 1qlSMC-0003LG-0F
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:05:29 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout02.posteo.de (Postfix) with ESMTPS id 9FECB240104
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:05:23 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.de; s=2017;
 t=1695812723; bh=Vs/vV+/qaWqr4LKmbIy7SGYoCFItkfHwCYG5gDdILX8=;
 h=Subject:To:From:Message-ID:Date:MIME-Version:
 Content-Transfer-Encoding:From;
 b=nrEtnptypEgz+xcQXEbodJOgODUUH7bLXD2HHyKtFr+t11lFLaQh4eS5u/wIo5SG7
 FPgpwNhhgdDB1X0p/k1NAPmaVSm+u7pN4BfJ3MjX/2D6RDGtBHfHthPOJYFdpf1U8p
 hn7ELNeXFIs5EcvpnkBGu2RzNZ+D/pV9EeZbE4R/dVtUobae2oQOZdizr04RR6OTKQ
 FEp8LeVLChefwheAVme0cr3RrUX7rwado2C1/qwKo5PDOTEStE7c7jQQoJAjWPff7x
 4YcK5kXK8Xlgz8E+2Rvo23xa2ZrMeFaJLVovJJLL+j2i/ArVr3KxMTR0v/wEKYQqaN
 lwZsZ4YyRLx+A==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4RwYg723kFz6v3P
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 13:05:23 +0200 (CEST)
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <CAEaD8JOmzNpjx_N6WRHQHgFMAQwB6Q4Ywh9jjHotq-SV-KL0aw@mail.gmail.com>
 <daa84538-80ef-e215-015d-e59bbcb963d2@posteo.de>
 <19c6c708-8330-2d8e-7c92-8c9426d1bab5@posteo.de>
 <20230927101651.jseblagxziyunujp@tomti.i.net-space.pl>
From: darkpenguin <darkpenguin@posteo.de>
Message-ID: <02478277-79c3-25e5-a7ca-10ce6db350f5@posteo.de>
Date: Wed, 27 Sep 2023 11:05:19 +0000
MIME-Version: 1.0
In-Reply-To: <20230927101651.jseblagxziyunujp@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.67.36.66; envelope-from=darkpenguin@posteo.de;
 helo=mout02.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T2gsIHNvIHRoYXQncyBob3cgeW91IHNlbmQgdGhlbSEgVGhhbmtzLCBJIGRpZCBub3Qga25vdyB0
aGUgY29ycmVjdApwcm9jZWR1cmUuCgoKT24gMjcvMDkvMjMgMTQ6MTYsIERhbmllbCBLaXBlciB3
cm90ZToKPiBPbiBXZWQsIFNlcCAyNywgMjAyMyBhdCAwNjo1MTozOEFNICswMDAwLCBkYXJrcGVu
Z3VpbiB3cm90ZToKPj4gSGVyZSBpcyBhbiB1cGRhdGVkIHBhdGNoIHRoYXQgdXNlcyBHUlVCX0VO
QUJMRV9MSU5VWF9MQUJFTD10cnVlIGluc3RlYWQuCj4+Cj4+IFN1cHBvcnRpbmcgd2hpdGVzcGFj
ZSBvciBvdGhlciBzeW1ib2xzIGluIHRoZSBsYWJlbCBkb2Vzbid0IG1ha2Ugc2Vuc2UKPj4gdW50
aWwgd2UgY2FuIGZpZ3VyZSBvdXQgaG93IHRvIHByb3Blcmx5IHNwZWNpZnkgdGhlbSBpbiBncnVi
LmNmZyAtIHNvCj4+IGZhciwgbm90aGluZyBJJ3ZlIHRyaWVkIHdvcmtzIChlc2NhcGluZywgcXVv
dGluZywgJTIwLCBceDIwKS4KPiAKPiBJIHN1Z2dlc3QgdG8gcmVwb3N0IHRoaXMgcGF0Y2ggdXNp
bmcgImdpdCBmb3JtYXQtcGF0Y2giIGFuZAo+ICJnaXQgc2VuZC1lbWFpbCIgY29tbWFuZHMgd2l0
aCBwcm9wZXIgY29tbWl0IG1lc3NhZ2UgYW5kIENDCj4gYWxsIHBlb3BsZSBpbnZvbHZlZCBpbiB0
aGlzIHRocmVhZC4KPiAKPiBEYW5pZWwKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZl
bEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
