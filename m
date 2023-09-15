Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8DEF4EE645C
	for <grub-devel@archiver.kernel.org>; Fri, 15 Sep 2023 13:59:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qh9LX-0008Aa-Ql; Fri, 15 Sep 2023 09:58:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qh9LU-0008AB-NZ
 for grub-devel@gnu.org; Fri, 15 Sep 2023 09:58:56 -0400
Received: from pinero.vault24.org ([69.164.212.126])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <nuxi@vault24.org>) id 1qh9LT-00058C-8l
 for grub-devel@gnu.org; Fri, 15 Sep 2023 09:58:56 -0400
Received: from feynman.vault24.org (unknown [76.20.183.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by pinero.vault24.org (Postfix) with ESMTPS id 0CB726126
 for <grub-devel@gnu.org>; Fri, 15 Sep 2023 09:58:54 -0400 (EDT)
Received: by feynman.vault24.org (Postfix, from userid 1000)
 id 10B77302DCAB; Fri, 15 Sep 2023 09:58:52 -0400 (EDT)
Date: Fri, 15 Sep 2023 09:58:52 -0400
From: Jon DeVree <nuxi@vault24.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Fix XFS directory extent parsing
Message-ID: <ZQRjHEfFr-lKZAIp@feynman.vault24.org>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20230915041041.28315-1-nuxi@vault24.org>
 <CAEaD8JMn9f6_0YCh2DYTNOddi5rXYYNRV0iQM2ArpP27TVs5mA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JMn9f6_0YCh2DYTNOddi5rXYYNRV0iQM2ArpP27TVs5mA@mail.gmail.com>
Received-SPF: pass client-ip=69.164.212.126; envelope-from=nuxi@vault24.org;
 helo=pinero.vault24.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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

T24gRnJpLCBTZXAgMTUsIDIwMjMgYXQgMTU6MjM6MjMgKzAyMDAsIFZsYWRpbWlyICdwaGNvZGVy
JyBTZXJiaW5lbmtvIHdyb3RlOgo+ID4gQEAgLTg3Nyw5ICs4ODMsOCBAQCBncnViX3hmc19pdGVy
YXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwKPiA+ICAgICAgICAgICB7Cj4gPiAgICAg
ICAgICAgICBzdHJ1Y3QgZ3J1Yl94ZnNfZGlyMl9lbnRyeSAqZGlyZW50cnkgPQo+ID4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfeGZzX2ZpcnN0X2RlKGRpci0+
ZGF0YSwKPiA+IGRpcmJsb2NrKTsKPiA+IC0gICAgICAgICAgIGludCBlbnRyaWVzOwo+ID4gLSAg
ICAgICAgICAgc3RydWN0IGdydWJfeGZzX2RpcmJsb2NrX3RhaWwgKnRhaWwgPQo+ID4gLSAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfeGZzX2Rpcl90YWlsKGRpci0+
ZGF0YSwKPiA+IGRpcmJsb2NrKTsKPiA+ICsgICAgICAgICAgIGludCBlbnRyaWVzID0gLTE7Cj4g
PiArICAgICAgICAgICBjaGFyICplbmQgPSBkaXJibG9jayArIGRpcmJsa19zaXplOwo+ID4KPiAK
PiBJcyBncnViX3hmc19kaXJfdGFpbCBzdGlsbCB1c2VkPyBJZiBub3Qgd2UgY2FuIHJlbW92ZSBp
dAo+IAoKeWVhaCwgdGhhdCBpcyBzdGlsbCB1c2VkLiBUaGlzIGxpbmUgb2YgY29kZSBqdXN0IGdv
dCBtb3ZlZCBkb3duIGEgZmV3CmxpbmVzLgoKPiA+ICsgICAgICAgICAgICAgICAvKiB0aGUgZXhw
ZWN0ZWQgbnVtYmVyIG9mIGRpcmVjdG9yeSBlbnRyaWVzIGlzIG9ubHkKPiA+IHRyYWNrZWQgZm9y
IHRoZQo+ID4gKyAgICAgICAgICAgICAgICAqIHNpbmdsZSBleHRlbnQgY2FzZSAqLwo+ID4gKyAg
ICAgICAgICAgICAgIGlmIChncnViX2JlX3RvX2NwdTMyIChkaXItPmlub2RlLm5leHRlbnRzKSA9
PSAxKQo+ID4KPiBTbWFsbCBuaXQgOiBieXRlLXN3YXAgdGhlIGNvbnN0IHVzaW5nIGdydWJfY3B1
X3RvX2JlMzJfY29tcGlsZV90aW1lIHJhdGhlcgo+IHRoYW4gdGhlIHZhbHVlLgo+IAoKWW91IG1l
YW4gbGlrZSB0aGlzPwoKaWYgKGRpci0+aW5vZGUubmV4dGVudHMgPT0gZ3J1Yl9jcHVfdG9fYmUz
Ml9jb21waWxlX3RpbWUgKDEpKQoKLS0gCkpvbgpEb2dlIFdyYW5nbGVyClgoNyk6IEEgcHJvZ3Jh
bSBmb3IgbWFuYWdpbmcgdGVybWluYWwgd2luZG93cy4gU2VlIGFsc28gc2NyZWVuKDEpIGFuZCB0
bXV4KDEpLgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
