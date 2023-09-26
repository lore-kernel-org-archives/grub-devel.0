Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E8C9E7E644
	for <grub-devel@archiver.kernel.org>; Tue, 26 Sep 2023 15:50:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlAKi-0002sF-Ee; Tue, 26 Sep 2023 11:50:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlAKg-0002s4-Hf
 for grub-devel@gnu.org; Tue, 26 Sep 2023 11:50:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlAKe-0005qO-S7
 for grub-devel@gnu.org; Tue, 26 Sep 2023 11:50:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34930 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203446AbjIZPug (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Sep 2023 17:50:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Sep 2023 17:50:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Fix 64-bit FreeBSD booting on BIOS
Message-ID: <20230926155035.cqwldxursibugvfb@tomti.i.net-space.pl>
References: <CAEaD8JOMWWTKgaKwg95WaheiB=Ch9UkCLp=+=DLMHmUv9GoeWA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JOMWWTKgaKwg95WaheiB=Ch9UkCLp=+=DLMHmUv9GoeWA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gU2F0LCBKdWwgMDgsIDIwMjMgYXQgMDM6NTA6MjNQTSArMDIwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gRnJvbSA1NzcyNWI3MTk3YmJiNTk2NGFmY2JmNjEwNTQ5
NTUxZTIwYzE3OWFlIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+IEZyb206IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IERhdGU6IFNhdCwgOCBKdWwgMjAyMyAwNzox
NjoyMiArMDIwMAo+IFN1YmplY3Q6IFtQQVRDSF0gcmVsb2NhdG9yOiBGaXggaW5jb3JyZWN0IGlu
c3RydWN0aW9uIG9uIDMyLXRvLTY0IGJpdCBib290CgpzI3JlbG9jYXRvciNsaWIvaTM4Ni9yZWxv
Y2F0b3I2NCMKCj4gVGhpcyBoYXMgYnJva2VuIDY0LWJpdCBGcmVlQlNEIG9uIEJJT1Mgc2luY2Ug
ODA5NDhmNTMyZAoKSSB3b3VsZCBhZGQgYWZ0ZXIgODA5NDhmNTMyZDoKICAobGliL2kzODYvcmVs
b2NhdG9yNjQ6IEJ1aWxkIGZpeGVzIGZvciBpMzg2KS4KCkZpeGVzOiA4MDk0OGY1MzJkIChsaWIv
aTM4Ni9yZWxvY2F0b3I2NDogQnVpbGQgZml4ZXMgZm9yIGkzODYpCgo+IFNpZ25lZC1vZmYtYnk6
IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpJIGNhbiBtYWtlIGFib3ZlIGNo
YW5nZXMgZm9yIHlvdSBiZWZvcmUgcHVzaC4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
