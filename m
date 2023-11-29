Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D7E32C4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 18:29:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8PIc-0007Y4-OK; Wed, 29 Nov 2023 13:28:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1r8PIa-0007Xp-S4
 for grub-devel@gnu.org; Wed, 29 Nov 2023 13:28:36 -0500
Received: from smtpout.efficios.com ([167.114.26.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.desnoyers@efficios.com>)
 id 1r8PIY-0003x3-M1
 for grub-devel@gnu.org; Wed, 29 Nov 2023 13:28:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=efficios.com;
 s=smtpout1; t=1701282511;
 bh=j3PzTCUS/JNlMXiwX3pogyWVJKlHUH0C5oQzP6yfnFQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=JCmw7rT7F6LYo4cRBvsg+iujPMIGVh1VtCnj6D4moYiR1thRAw9tgwJa1nBae+8vX
 I8Gw2FEZHDqKEFkYPNEhvr4JqnTVfdIu6pUE3uFNcPaTop1NFrEhHphfoS0aQuBOIJ
 71XBQEw+6ptnAipBOZ3Ql832GxcrphQEWr6ifDB+qxv7qY6FvVT9J6r1f2qT2vTt1Z
 OLT05OZaC1YpO9Qr1BvwGDJv2SiR7xmKSzG/1OskMvgQMrccnSh+k8WK9RMxImbkIr
 j2HprCqaamCsow3Lof9v5q8/3oTwDAMuG2Lder4aPaybRAcUbr7S42B41pOR553inO
 P525DfQrduILQ==
Received: from [172.16.0.134] (192-222-143-198.qc.cable.ebox.net
 [192.222.143.198])
 by smtpout.efficios.com (Postfix) with ESMTPSA id 4SgSWM1fHyz1dcT;
 Wed, 29 Nov 2023 13:28:31 -0500 (EST)
Message-ID: <38d70dc6-251b-4350-a8d6-9a55bdd095ea@efficios.com>
Date: Wed, 29 Nov 2023 13:28:30 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] templates: Reinstate unused version comparison functions
 w/ warning
Content-Language: en-US
To: Julian Andres Klode <julian.klode@canonical.com>, grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Robbie Harwood <rharwood@redhat.com>
References: <20231129124255.3819125-1-julian.klode@canonical.com>
 <20231129125159.2kr72yp4mctgwino@jak-t14-g3>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
In-Reply-To: <20231129125159.2kr72yp4mctgwino@jak-t14-g3>
Received-SPF: pass client-ip=167.114.26.122;
 envelope-from=mathieu.desnoyers@efficios.com; helo=smtpout.efficios.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyMy0xMS0yOSAwNzo1MSwgSnVsaWFuIEFuZHJlcyBLbG9kZSB3cm90ZToKPiBPbiBXZWQs
IE5vdiAyOSwgMjAyMyBhdCAwMTo0Mjo1NVBNICswMTAwLCBKdWxpYW4gQW5kcmVzIEtsb2RlIHdy
b3RlOgo+PiBSZXZlcnQgInRlbXBsYXRlczogUmVtb3ZlIHVudXNlZCB2ZXJzaW9uIGNvbXBhcmlz
b24gZnVuY3Rpb25zIgo+PiBhbmQgYWRkIGEgd2FybmluZyB0byB0aGUgZnVuY3Rpb25zIHRoYXQg
dGhleSBhcmUgZGVwcmVjYXRlZC4KPj4KPj4gUmVtb3ZpbmcgdGhlIGZ1bmN0aW9ucyBkaXJlY3Rs
eSBjYXVzZWQgYSBsb3Qgb2YgdXBncmFkZSBpc3N1ZXMKPj4gdy8gY3VzdG9tIHVzZXIgc2NyaXB0
cyB0aGF0IGNhbGxlZCB0aGUgZnVuY3Rpb25zLiBJbiBEZWJpYW4gYW5kCj4+IFVidW50dSwgZ3J1
Yi1ta2NvbmZpZyBpcyBpbnZva2VkIGFzIGEgcG9zdC1pbnN0YWxsYXRpb24gc2NyaXB0Cj4+IGFu
ZCB3b3VsZCBmYWlsLCBjYXVzaW5nIHVwZ3JhZGVzIHRvIGZhaWwgaGFsZndheSB0aHJvdWdoIGFu
ZAo+PiBwdXR0aW5nIHRoZSBwYWNrYWdlIG1hbmFnZXIgaW50byBhbiBpbmNvbnNpc3RlbnQgc3Rh
dGUuCj4gCj4gRldJVywgd2UgZ2V0IG9uZSBidWcgcGVyIDIgd2Vla3MgYmFzaWNhbGx5LCBmb3Ig
YW4gaW50ZXJpbQo+IFVidW50dSByZWxlYXNlIHdoaWNoIGdlbmVyYWxseSBkb2VzIG5vdCByZWNl
aXZlIG11Y2ggdXNhZ2UsCj4gdGhhdCBpcyBhIGhpZ2ggbnVtYmVyLgo+IAo+IFRoZSBwcm9wb3Nh
bCBpcyB0byBwaWNrIHRoaXMgZm9yIDIuMTIgYW5kIGRpcmVjdGx5IGFmdGVyCj4gdGhlIHJlbGVh
c2UgcmVtb3ZlIGl0IGFnYWluLiBUaGVuIHVzZXJzIHdpbGwgaGF2ZSB0aW1lCj4gdG8gZml4IHRo
ZWlyIHNjcmlwdHMgd2l0aG91dCBzeXN0ZW1zIGJyZWFraW5nIGltbWVkaWF0ZWx5LgoKSSBvbmx5
IHJlbW92ZWQgdGhvc2UgYmVjYXVzZSB0aGV5IHdlcmUgbm93IHVudXNlZCBpbnRlcm5hbGx5LCB3
aXRob3V0IApleHBlY3RpbmcgdGhpcyBpbXBhY3QgZm9yIGV4dGVybmFsIHVzZXJzLiBUaGUgZ3Jh
ZHVhbCBkZXByZWNhdGlvbiBwbGFuIApzZWVtcyBiZXR0ZXIgaW5kZWVkLgoKVGhhbmtzLAoKTWF0
aGlldQoKLS0gCk1hdGhpZXUgRGVzbm95ZXJzCkVmZmljaU9TIEluYy4KaHR0cHM6Ly93d3cuZWZm
aWNpb3MuY29tCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
