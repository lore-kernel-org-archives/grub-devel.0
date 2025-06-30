Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 925EBC8302D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Jun 2025 18:14:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWJ0T-0007rp-3P; Mon, 30 Jun 2025 14:13:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1uWJ0R-0007rO-5D
 for grub-devel@gnu.org; Mon, 30 Jun 2025 14:13:27 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1uWJ0P-0003BO-EX
 for grub-devel@gnu.org; Mon, 30 Jun 2025 14:13:26 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id E049F461B65; Mon, 30 Jun 2025 14:13:22 -0400 (EDT)
Date: Mon, 30 Jun 2025 14:13:22 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Enabling hardware flow control for serial console?
Message-ID: <aGLTwpVJEfV84MrC@csclub.uwaterloo.ca>
References: <CAG9BPSUCb5L5bLXT=u4QQGUEPtC47fa6xtVKP+5s7ssD+1GsvA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAG9BPSUCb5L5bLXT=u4QQGUEPtC47fa6xtVKP+5s7ssD+1GsvA@mail.gmail.com>
From: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Received-SPF: pass client-ip=129.97.134.17;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gTW9uLCBKdW4gMzAsIDIwMjUgYXQgMDk6MzU6MTZBTSAtMDQwMCwgTmljayB3cm90ZToKPiBI
b3cgaXMgdGhpcyBhY2NvbXBsaXNoZWQsIGlmIGl0J3MgZXZlbiBwb3NzaWJsZT8KPiAKPiAKPiBJ
IHNlZSB0aGUgZm9sbG93aW5nLCBob3dldmVyIEkgZG9uJ3QgdGhpbmsgYW55IGZsb3cgY29udHJv
bCBnZXRzIGVuYWJsZWQ6Cj4gCj4gR1JVQl9DTURMSU5FX0xJTlVYX0RFRkFVTFQ9Im5vZmIgbm9t
b2Rlc2V0IGNvbnNvbGU9dHR5UzAsMTE1MjAwIgo+IEdSVUJfVEVSTUlOQUw9InNlcmlhbCIKPiBH
UlVCX1NFUklBTF9DT01NQU5EPSJzZXJpYWwgLS1zcGVlZD0xMTUyMDAgLS11bml0PTAgLS13b3Jk
PTgKPiAtLXBhcml0eT1ubyAtLXN0b3A9MSIKCldlbGwgZm9yIHRoZSBrZXJuZWwgY29tbWFuZCBj
b21tYW5kIGxpbmUgeW91IHdvdWxkIGRvOgpjb25zb2xlPXR0eVMwLDExNTIwMG44cgoKSSBkb24n
dCByZWNhbGwgZXZlciBzZWVpbmcgYW55dGhpbmcgYWJvdXQgZmxvdyBjb250cm9sIGluIGdydWIg
Zm9yIHRoZQpzZXJpYWwgcG9ydC4KCi0tIApMZW4gU29yZW5zZW4KCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
