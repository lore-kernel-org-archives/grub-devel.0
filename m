Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3483CDB465
	for <grub-devel@archiver.kernel.org>; Mon, 16 Oct 2023 17:50:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qsRj0-0005Of-K4; Mon, 16 Oct 2023 13:49:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qsRiy-0005N6-CZ
 for grub-devel@gnu.org; Mon, 16 Oct 2023 13:49:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qsRiw-0006UP-TO
 for grub-devel@gnu.org; Mon, 16 Oct 2023 13:49:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58904 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205469AbjJPRte (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 16 Oct 2023 19:49:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 16 Oct 2023 19:49:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jon DeVree <nuxi@vault24.org>
Cc: grub-devel@gnu.org, Lidong Chen <lidong.chen@oracle.com>,
 Marta Lewandowska <mlewando@redhat.com>
Subject: Re: [PATCH v3] Fix XFS directory extent parsing
Message-ID: <20231016174930.7ogcxi5y4pf7dzgo@tomti.i.net-space.pl>
References: <20230928004354.32685-1-nuxi@vault24.org>
 <59FC632B-0DF7-46A5-86BB-36FCF64D2DA3@ORACLE.COM>
 <ZSCC_cQqQkqKWhya@feynman.vault24.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZSCC_cQqQkqKWhya@feynman.vault24.org>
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

T24gRnJpLCBPY3QgMDYsIDIwMjMgYXQgMDU6NTg6MjFQTSAtMDQwMCwgSm9uIERlVnJlZSB3cm90
ZToKPiBPbiBXZWQsIE9jdCAwNCwgMjAyMyBhdCAwMDo0MzoxOCArMDAwMCwgTGlkb25nIENoZW4g
d3JvdGU6Cj4gPiAtIGlmIChmaWxlbmFtZSArIGRpcmVudHJ5LT5sZW4gLSAxID4gKGNoYXIgKikg
dGFpbCkKPiA+ICsgaWYgKGZpbGVuYW1lICsgZGlyZW50cnktPmxlbiArIDEgPiAoY2hhciAqKSBl
bmQpCj4gPiAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgImludmFsaWQgWEZT
IGRpcmVjdG9yeSBlbnRyeSIpOwo+ID4KPiA+IFRoZXJlIHdlcmUgdGhlc2UgbGluZXMgaW4gdGhl
IHNvdXJjZSBhZnRlciB0aGUgZGlmZjoKPiA+Cj4gPiAgICAvKiBUaGUgYnl0ZSBhZnRlciB0aGUg
ZmlsZW5hbWUgaXMgZm9yIHRoZSBmaWxldHlwZSwgcGFkZGluZywgb3IKPiA+ICAgICAgIHRhZywg
d2hpY2ggaXMgbm90IHVzZWQgYnkgR1JVQi4gIFNvIGl0IGNhbiBiZSBvdmVyd3JpdHRlbi4gKi8K
PiA+ICAgICAgIGZpbGVuYW1lW2RpcmVudHJ5LT5sZW5dID0gJ1ww4oCZOwo+ID4KPiA+IEkgd29u
ZGVyIGlmICDigJxmaWxlbmFtZSArIGRpcmVudHJ5LT5sZW4gKyAxID4gKGNoYXIgKikgZW5k4oCd
ICBjb3VsZAo+ID4gcmVzdWx0IGluIGEgZmFpbHVyZSBvbiB0aGUgdmFsaWQgZmlsZXN5c3RlbS4K
PiA+Cj4KPiBBY2NvcmRpbmcgdG8gbXkgcmVhZGluZyBvZiB0aGUgWEZTIHNwZWNpZmljYXRpb25z
LCBhbGwgdmFsaWQgZmlsZXN5c3RlbXMKPiB3aWxsIGhhdmUgZWl0aGVyIDIgb3IgMyBieXRlcyBp
biB0aGUgc3RydWN0dXJlIGFmdGVyIHRoZSBmaWxlbmFtZS4gT2xkZXIKPiBmaWxlc3lzdGVtcyAo
ZnR5cG9lPTApIHdpbGwgaGF2ZSAyIGJ5dGVzIGFuZCBuZXdlciBmaWxlc3lzdGVtcyAoZnR5cGU9
MSkKPiB3aWxsIGhhdmUgMyBieXRlcy4KCk9LIGJ1dCB0aGVuIHRoaXMgY2hhbmdlIHJlcXVpcmVz
IGRlc2NyaXB0aW9uIGluIHRoZSBjb21taXQgbWVzc2FnZSBvcgpzZXBhcmF0ZSBwYXRjaC4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
