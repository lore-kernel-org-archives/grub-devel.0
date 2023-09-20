Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F8B9CE79AC
	for <grub-devel@archiver.kernel.org>; Wed, 20 Sep 2023 07:19:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qirTr-0008DG-SJ; Wed, 20 Sep 2023 03:18:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1qirTp-0008Cj-IZ
 for grub-devel@gnu.org; Wed, 20 Sep 2023 03:18:37 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1qirTn-0001PV-Kt
 for grub-devel@gnu.org; Wed, 20 Sep 2023 03:18:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1695194309; x=1695799109; i=scdbackup@gmx.net;
 bh=GTyAdEihOz1/jnQPycyhiznFSubFIf/EcP/33uOCL0E=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Cc:References:In-Reply-To;
 b=nAOn05df3jpqjqifAl+RKKV8mfsC6X8K4prPmcpydAs9DVarTdQXS3ik3opuELzWvPXUQVKn/Wr
 gdG0FKkySaFmz5AWWQb+ypW2Xgd7TPsLy1/ptBrmkotwquAhwvAWmT2n0Za7n6u5Ni4hM/UbQ2Fq4
 JFJtX2cO+zSauQKpDnaI64/Bsu+eWbvJs6nMYSopGobtPSz6qP2Wjj7cvEBEd7pST/lDZuUldbWbR
 EAvfl+dWRpRLKPMKJR6WO+tmjLoLysGSqErvK/9KlRujLE6ktp3UGFdSoQ0Akc4/G6eAb/bi49tXS
 h0TqQ63SKX6Jhm1GjNZ+lyI/ZuLrGdPDL+Yg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([79.222.45.128]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MtOGU-1rXvb918yk-00utsb; Wed, 20 Sep 2023 09:18:29 +0200
Date: Wed, 20 Sep 2023 09:17:45 +0200
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-mkrescue: specify -iso-level 3 in xorriso
 options
Cc: jeffbai@aosc.io
References: <4cc8af80062837238ec026d30783eecb@aosc.io>
In-Reply-To: <4cc8af80062837238ec026d30783eecb@aosc.io>
Message-Id: <2551629672848525138@scdbackup.webframe.org>
X-Provags-ID: V03:K1:y/E8xR4BzL2UIY92SXNxXmIjuLD2s5rrU/ek6DBBYy8fmtZuD1S
 +MCM9kbHvSWJZw6RzH5ZkfLqYqU1VgKVsKO/6cVu0Uj483yw6g0jJaCsZ/4cDqc+eU9ceL8
 SmEc+VFZ9UGkQLROCtDVZeP6PVvt9wUEP9l6vnTHIQPj3WsYcC8IWWwcC6ttIqQWwx3ZpZT
 rGxkJ9+ZR7/JdQDEp2ecw==
UI-OutboundReport: notjunk:1;M01:P0:SXNqJ8avSoY=;3Tx3iysyIpA00FaDUJbwrvW7lrB
 KOcC0PoYsppokjQZnBGVtUQxv+k8E1i21zna501T/O5XniKDUQkU5dstSvVD8TojQgQTZ6zUj
 g0yHyBhEEg8r1jzNKg2tnEh+SjCMz+FiPo42sK3ySQm6ZGD6q+MYxC7yj9/gzwzZa9/0qPKcX
 EuU9DuFVvSS01kP6vuClTazuXsw4qx+qC4oFZBGjaB7jPadsh52eEtyyiT2H1ugnHDV3uScf4
 VCAZu0vH7kvWAm04X4kLVLn31bbWdcz7cUApBN3uLDhr6Vlnxa2blcx/UNaDByWdK1qkB2buc
 bJxQMOetRwCNZTV8AHXlVTBYgi0BjckLLHxpV265ArtGKvInrGIr12na/yBvBPWX//uc2cuAI
 zC8P6rkQKHC+inHPetdnwu7kFkiuQKdoWAB6i6l1G34iukJsdyzwyxilOrSp0yH8UoHdbLeYW
 LEKMpaRgwaqDgDcT+R4qgp3R6BGNZ9bBC+h8j+LqM4MUzyCNV2wMkN7ffo76iPlUOgKZWE7Yc
 aYuj6OA5z52H1mIqfcLXL7zlgK2a2N/hZVfWWHG5iH+hK8zCa0GNHMpjrjPjxY6RUDJS17ntq
 SxFJEyIXlVp4FiPjxJ6qf7hgts3Z3oIt6L0zJ58jM+Te6GEBvdiRDAY2wA50lPcoBSnJRLx37
 AxlJIzJSDgYABktXj+9NjX5Utlepit4Cc081faaQFcE4rpk1IfwrZmrU0+BjqFwM9LMCRhO33
 42Cov5tqWDEjZeX1rmauAUZdkI6paUq3QNsqHY1T+5rxz6mnvez0oD1pmZSYVvUSr6DcQjejA
 VNkjHziomzup2bz6MUpNLcqRnAWyHi6ZEqnoCIcmwDZmHVyfzXN+eCImBoOIbtnHiaNsbdgG2
 XRYZMIEo9QwaAzCWTSnMyNfT4a0XwS2l6asUOEiIivwl/pB/Yt1ZjVHAaPdawYC52tVp+jBuk
 G9hhvoAOdRSSIYTN69y6fWejJ7E=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpNaW5nY29uZyBCYWkgPGplZmZiYWlAYW9zYy5pbz4gd3JvdGU6Cj4gVGhpcyBpcyBuZWVk
ZWQgZm9yIGFyY2hpdGVjdHVyZXMgd2hvc2UgRUZJIGV4ZWN1dGFibGVzIGhhcyBmaWxlIG5hbWVz
IHRoYXQKPiBleGNlZWRzIHRoZSA4LjMgKGV4dGVuc2lvbi5zdWZmaXgpIGNvbnZlbnRpb24sIHN1
Y2ggYXMgTG9vbmdBcmNoNjQKPiAoYm9vdGxvb25nYXJjaDY0LmVmaSkuCgpJbiBnZW5lcmFsIC1p
c28tbGV2ZWwgMyBpcyBhIGhhcm1sZXNzIHNldHRpbmcgaWYgdGhlIHJlYWRpbmcgb3BlcmF0aW5n
CnN5c3RlbSBpcyBMaW51eCBvciBNUy1XaW5kb3dzLiBPbiBvdGhlciByZWFkaW5nIHN5c3RlbSB5
b3VyIG1pbGVhZ2UgbWF5CnZhcnkuIEluIGFueSBjYXNlIGxldmVsIDMgaXMgaGFybWxlc3MgaWYg
aXQgaXMgbm90IGFjdHVhbGx5IG5lZWRlZCwgaS5lLgphbGwgZmlsZSBuYW1lcyBhcmUgOC4zIGFu
ZCBhbGwgZmlsZXMgYXJlIHNtYWxsZXIgdGhhbiA0IEdpQi4KCkJ1dCBpIHdvbmRlcjoKCi0gV2h5
IGxldmVsIDMgYW5kIG5vdCAyID8KCiAgSWYgaXQgaXMgb25seSBhYm91dCBmaWxlIG5hbWUgbGVu
Z3RoLCB0aGVuIC1pc28tbGV2ZWwgMiB3b3VsZCBzdWZmaWNlCiAgYW5kIG5vdCBlbmFibGUgZmls
ZSBzaXplcyBvZiA0IEdpQiBhbmQgbGFyZ2VyLiBTdWNoIGZpbGVzIGhhdmUgdG8gYmUKICByZXBy
ZXNlbnRlZCBieSBtb3JlIHRoYW4gb25lIGV4dGVudCwgd2hpY2ggbWlnaHQgYmUgbm90IHN1cHBv
cnRlZCBieQogIHRoZSBCU0RzIGFuZCBvdGhlciBzeXN0ZW1zLgogIEVzcGVjaWFsbHkgaW4gZ3J1
Yi1jb3JlL2ZzL2lzbzk2NjAuYyBmdW5jdGlvbiBncnViX2lzbzk2NjBfcmVhZCgpIGkgc2VlCiAg
YSByZW1hcms6ICJYWFg6IFRoZSBmaWxlIGlzIHN0b3JlZCBpbiBhcyBhIHNpbmdsZSBleHRlbnQi
IGFuZCBjYW5ub3QKICBzcG90IHByb3Zpc2lvbnMgdG8gcmVhZCBtb3JlIHRoYW4gb25lIGRpcmVj
dG9yeSBlbnRyeSBwZXIgZmlsZS4KICBTbyBpIGRvdWJ0IHRoYXQgR1JVQiBpcyBwcmVwYXJlZCBm
b3IgbXVsdGktZXh0ZW50IGZpbGVzLgoKICAoSWYgc29tZWJvZHkgd2FudHMgdG8gdGVzdDogbGli
Y2RpbyBoYXMgYSBzbWFsbCBJU08gaW1hZ2UKICAgaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9y
Zy9jZ2l0L2xpYmNkaW8uZ2l0L3RyZWUvdGVzdC9kYXRhL211bHRpX2V4dGVudF84ay5pc28KICAg
b2Ygc2l6ZSAxMjIgS0Igd2l0aCBhcnRpZmljaWFsbHkgc21hbGwgZXh0ZW50IHNpemUuIFNvIGl0
cyBmaWxlCiAgIC9tdWx0aV9leHRlbnRfZmlsZSBiZWFycyA4IGV4dGVudHMgYWx0aG91Z2ggaXQg
aGFzIG9ubHkgNTQgS0Igb2Ygc2l6ZS4KICAgQ29tcGFyZSBHUlVCJ3MgcmVwcmVzZW50YXRpb24g
b2YgdGhlIGZpbGUgd2l0aCB0aGF0IG9mIEdOVS9MaW51eC4pCgotIFdoeSBpcyB0aGUgbmFtZSBi
b290bG9vbmdhcmNoNjQuZWZpIGEgcHJvYmxlbSBpbiB0aGUgSVNPIGZpbGVzeXN0ZW0gPwoKICBU
aGUgbmFtZSBsZW5ndGggcmVzdHJpY3Rpb24gb2YgLWlzby1sZXZlbCAxIGFwcGxpZXMgb25seSB0
byB0aGUgZHVsbAogIElTTyA5NjYwIG5hbWVzLCBidXQgbm90IHRvIFJvY2sgUmlkZ2UgbmFtZXMs
IHdoaWNoIEdSVUIgdXNlcyBpZiBwcmVzZW50LgogIChPdGhlciB0aGFuIG1raXNvZnMgb3IgZ2Vu
aXNvaW1hZ2UsIHhvcnJpc28gcHJvZHVjZXMgUm9jayBSaWRnZSBieQogICBkZWZhdWx0LiBKdXN0
IGRvbid0IHVzZSBvcHRpb24gLS1ub3JvY2suKQoKCkhhdmUgYSBuaWNlIGRheSA6KQoKVGhvbWFz
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
