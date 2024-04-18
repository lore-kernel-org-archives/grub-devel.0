Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9A99CC4345F
	for <grub-devel@archiver.kernel.org>; Thu, 18 Apr 2024 21:34:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxZO6-0002lx-5w; Thu, 18 Apr 2024 17:33:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sertonix@posteo.net>)
 id 1rxZO2-0002lk-KU
 for grub-devel@gnu.org; Thu, 18 Apr 2024 17:33:43 -0400
Received: from mout01.posteo.de ([185.67.36.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sertonix@posteo.net>)
 id 1rxZO0-0003t0-LT
 for grub-devel@gnu.org; Thu, 18 Apr 2024 17:33:42 -0400
Received: from submission (posteo.de [185.67.36.169]) 
 by mout01.posteo.de (Postfix) with ESMTPS id B584C240027
 for <grub-devel@gnu.org>; Thu, 18 Apr 2024 23:33:37 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=posteo.net; s=2017;
 t=1713476017; bh=QFYubTX3FHLRYoRTHIZyYGbZKoNjOR2ZnE5ffB6NW5k=;
 h=Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
 Message-Id:Subject:From:To:From;
 b=EcwoRXwTVmqRgPwTRmRbcFuE7QR54QkncDxzzTxVwk/Awh1Z8Hm+weqhV01+v1qqS
 6wg6zZQjkOJ7FYr0AdTyoJUqvPie4H/49h07GpsteKBRIjaN7+Dn2Q3dD6BU4CLzX1
 9R8lBlEtdFWCjpiw7jrAucH32SKkLMs1SyEDH7mlfl+YPkrrPnAYifqGIkzMAjTqF5
 BXuOHIxXF3SZgeg80bBgDMQ4mQXDZeF2ZcoUdnzqIbkqvOT2lxpNYjqplA0CmVjGAC
 hZW1uu5tXoGEyr/2QQvUSl2ehuzLwbbM78PApHoNszf4M6L+Hg9d9vgZnQ3t1lBcjq
 hO6v+bqCcLKaA==
Received: from customer (localhost [127.0.0.1])
 by submission (posteo.de) with ESMTPSA id 4VL9xs1r6Dz9rxD
 for <grub-devel@gnu.org>; Thu, 18 Apr 2024 23:33:37 +0200 (CEST)
Mime-Version: 1.0
Date: Thu, 18 Apr 2024 21:33:36 +0000
Message-Id: <D0NKJZBEHOE0.3H0QAXYWFXDV4@posteo.net>
Subject: [PATCH] 30_os-prober.in: only warn if os-prober is available
From: "Sertonix" <sertonix@posteo.net>
To: <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.67.36.65; envelope-from=sertonix@posteo.net;
 helo=mout01.posteo.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogQ2hyaXN0b3BoIEFudG9uIE1pdHRlcmVyIDxtYWlsQGNocmlzdG9waC5hbnRvbi5taXR0
ZXJlci5uYW1lPgoKSXQgZG9lc27igJl0IG1ha2Ugc2Vuc2UgdG8gd2FybiB0aGF0IG9zLXByb2Jl
ciBpcyBub3QgZ29pbmcgdG8gYmUgZXhlY3V0ZWQgd2hlbgp0aGF0IGlzbuKAmXQgYXZhaWxhYmxl
IGFueXdheS4KClNpZ25lZC1vZmYtYnk6IENocmlzdG9waCBBbnRvbiBNaXR0ZXJlciA8bWFpbEBj
aHJpc3RvcGguYW50b24ubWl0dGVyZXIubmFtZT4KU2lnbmVkLW9mZi1ieTogU2VydG9uaXggPHNl
cnRvbml4QHBvc3Rlby5uZXQ+Ci0tLQogVGhlIGluaXRpYWwgcGF0Y2ggd2FzIGF0dGFjaGVkIGlu
IHRoaXMgYnVnIHJlcG9ydDogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3MvaW5kZXgucGhw
PzYxNzE4CiBJIHNpbXBsaWZpZWQgaXQgc2xpZ2h0bHkuCgogdXRpbC9ncnViLmQvMzBfb3MtcHJv
YmVyLmluIHwgOSArKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDUg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluIGIv
dXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCmluZGV4IDY1NjMwMWVhZi4uZjNjNjgyZGE4IDEw
MDY0NAotLS0gYS91dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4KKysrIGIvdXRpbC9ncnViLmQv
MzBfb3MtcHJvYmVyLmluCkBAIC0yNiwxNiArMjYsMTUgQEAgZXhwb3J0IFRFWFRET01BSU5ESVI9
IkBsb2NhbGVkaXJAIgogCiAuICIkcGtnZGF0YWRpci9ncnViLW1rY29uZmlnX2xpYiIKIAotaWYg
WyAieCR7R1JVQl9ESVNBQkxFX09TX1BST0JFUn0iID0gInh0cnVlIiBdOyB0aGVuCi0gIGdydWJf
d2FybiAiJChnZXR0ZXh0X3ByaW50ZiAib3MtcHJvYmVyIHdpbGwgbm90IGJlIGV4ZWN1dGVkIHRv
IGRldGVjdCBvdGhlciBib290YWJsZSBwYXJ0aXRpb25zLlxuU3lzdGVtcyBvbiB0aGVtIHdpbGwg
bm90IGJlIGFkZGVkIHRvIHRoZSBHUlVCIGJvb3QgY29uZmlndXJhdGlvbi5cbkNoZWNrIEdSVUJf
RElTQUJMRV9PU19QUk9CRVIgZG9jdW1lbnRhdGlvbiBlbnRyeS4iKSIKLSAgZXhpdCAwCi1maQot
CiBpZiAhIGNvbW1hbmQgLXYgb3MtcHJvYmVyID4gL2Rldi9udWxsIHx8ICEgY29tbWFuZCAtdiBs
aW51eC1ib290LXByb2JlciA+IC9kZXYvbnVsbCA7IHRoZW4KICAgIyBtaXNzaW5nIG9zLXByb2Jl
ciBhbmQvb3IgbGludXgtYm9vdC1wcm9iZXIKICAgZXhpdCAwCiBmaQogCitpZiBbICJ4JHtHUlVC
X0RJU0FCTEVfT1NfUFJPQkVSfSIgPSAieHRydWUiIF07IHRoZW4KKyAgZ3J1Yl93YXJuICIkKGdl
dHRleHRfcHJpbnRmICJvcy1wcm9iZXIgd2lsbCBub3QgYmUgZXhlY3V0ZWQgdG8gZGV0ZWN0IG90
aGVyIGJvb3RhYmxlIHBhcnRpdGlvbnMuXG5TeXN0ZW1zIG9uIHRoZW0gd2lsbCBub3QgYmUgYWRk
ZWQgdG8gdGhlIEdSVUIgYm9vdCBjb25maWd1cmF0aW9uLlxuQ2hlY2sgR1JVQl9ESVNBQkxFX09T
X1BST0JFUiBkb2N1bWVudGF0aW9uIGVudHJ5LiIpIgorICBleGl0IDAKK2ZpCiBncnViX3dhcm4g
IiQoZ2V0dGV4dF9wcmludGYgIm9zLXByb2JlciB3aWxsIGJlIGV4ZWN1dGVkIHRvIGRldGVjdCBv
dGhlciBib290YWJsZSBwYXJ0aXRpb25zLlxuSXRzIG91dHB1dCB3aWxsIGJlIHVzZWQgdG8gZGV0
ZWN0IGJvb3RhYmxlIGJpbmFyaWVzIG9uIHRoZW0gYW5kIGNyZWF0ZSBuZXcgYm9vdCBlbnRyaWVz
LiIpIgogCiBPU1BST0JFRD0iYG9zLXByb2JlciB8IHRyICcgJyAnXicgfCBwYXN0ZSAtcyAtZCAn
ICdgIgotLSAKMi40NC4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
