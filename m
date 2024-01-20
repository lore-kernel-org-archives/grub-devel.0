Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F79FC47258
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 20:11:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rRHgv-0002HV-Iw; Sat, 20 Jan 2024 15:11:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rRHgp-0002F2-FU; Sat, 20 Jan 2024 15:11:39 -0500
Received: from domu-toccata.ens-lyon.fr ([140.77.166.138]
 helo=sonata.ens-lyon.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rRHgn-00057Y-5v; Sat, 20 Jan 2024 15:11:38 -0500
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id C1DE0A02CE;
 Sat, 20 Jan 2024 21:11:35 +0100 (CET)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id LyL3PMFbxViN; Sat, 20 Jan 2024 21:11:35 +0100 (CET)
Received: from begin (aamiens-653-1-111-57.w83-192.abo.wanadoo.fr
 [83.192.234.57])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 9D9C6A02CD;
 Sat, 20 Jan 2024 21:11:35 +0100 (CET)
Received: from samy by begin with local (Exim 4.97)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1rRHgl-00000007KQF-0vRH; Sat, 20 Jan 2024 21:11:35 +0100
Date: Sat, 20 Jan 2024 21:11:35 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>, bug-hurd@gnu.org
Subject: Re: [PATCH] osdep/hurd/getroot: Fix 64bit build
Message-ID: <20240120201135.whzk7uz727zuwh6t@begin>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
 bug-hurd@gnu.org
References: <20240120183513.oavypbt5uxmdepks@begin>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240120183513.oavypbt5uxmdepks@begin>
Organization: I am not organized
User-Agent: NeoMutt/20170609 (1.8.3)
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

U2FtdWVsIFRoaWJhdWx0LCBsZSBzYW0uIDIwIGphbnYuIDIwMjQgMTk6MzU6MTMgKzAxMDAsIGEg
ZWNyaXQ6Cj4gZmlsZV9nZXRfZnNfb3B0aW9ucyB0YWtlcyBhIG1hY2hfbXNnX3R5cGVfbnVtYmVy
X3QgKDMyYml0KSwgbm90IGEgc2l6ZV90Cj4gKDY0Yml0IG9uIDY0Yml0IHBsYXRmb3JtcykuCgpT
aWduZWQtb2ZmLWJ5OiBTYW11ZWwgVGhpYmF1bHQgPHNhbXVlbC50aGliYXVsdEBlbnMtbHlvbi5v
cmc+Cgo+IC0tLQo+ICBncnViLWNvcmUvb3NkZXAvaHVyZC9nZXRyb290LmMgfCAyICstCj4gIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvb3NkZXAvaHVyZC9nZXRyb290LmMgYi9ncnViLWNvcmUvb3NkZXAvaHVy
ZC9nZXRyb290LmMKPiBpbmRleCAwZWZlZmRhYjQuLmI4NDk3MDBlNiAxMDA2NDQKPiAtLS0gYS9n
cnViLWNvcmUvb3NkZXAvaHVyZC9nZXRyb290LmMKPiArKysgYi9ncnViLWNvcmUvb3NkZXAvaHVy
ZC9nZXRyb290LmMKPiBAQCAtNTgsNyArNTgsNyBAQCBncnViX3V0aWxfZmluZF9odXJkX3Jvb3Rf
ZGV2aWNlIChjb25zdCBjaGFyICpwYXRoKQo+ICAgIGZpbGVfdCBmaWxlOwo+ICAgIGVycm9yX3Qg
ZXJyOwo+ICAgIGNoYXIgKmFyZ3ogPSBOVUxMLCAqbmFtZSA9IE5VTEwsICpyZXQ7Cj4gLSAgc2l6
ZV90IGFyZ3pfbGVuID0gMDsKPiArICBtYWNoX21zZ190eXBlX251bWJlcl90IGFyZ3pfbGVuID0g
MDsKPiAgICBpbnQgaTsKPiAgCj4gICAgZmlsZSA9IGZpbGVfbmFtZV9sb29rdXAgKHBhdGgsIDAs
IDApOwo+IC0tIAo+IDIuNDMuMAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
