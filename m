Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C22BDD29C39
	for <grub-devel@archiver.kernel.org>; Mon, 19 Jan 2026 15:16:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vhqs7-0001Ee-3W; Mon, 19 Jan 2026 10:08:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vhqru-00011H-Vk
 for grub-devel@gnu.org; Mon, 19 Jan 2026 10:08:42 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vhqrt-0004LD-F3
 for grub-devel@gnu.org; Mon, 19 Jan 2026 10:08:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39356 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281322AbmASPIc (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 19 Jan 2026 16:08:32 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 19 Jan 2026 16:08:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nine-ball@tutanota.com, Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org, list@eworm.de,
	Mike Gilbert <floppym@gentoo.org>
Subject: Re: [PATCH v2 1/1] Check linker for --image-base support
Message-ID: <20260119150830.vob662ugki75lzos@tomti.i.net-space.pl>
References: <OjG1w2f--F-9@tutanota.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <OjG1w2f--F-9@tutanota.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

SGksCgpBZGRpbmcgTmljaG9sYXMgYW5kIE1pa2UuLi4KCk9uIFN1biwgSmFuIDE4LCAyMDI2IGF0
IDAxOjIxOjE0UE0gKzAxMDAsIEh1c3RsZXIgT25lIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IEkg
aGFkIHRvIHJldmVydCB0aGUgY29tbWl0IHdoZW4gdXBkYXRpbmcgR1JVQiB0byAyLjE0IG9uIFtu
aXhwa2dzXShodHRwczovLwo+IGdpdGh1Yi5jb20vTml4T1Mvbml4cGtncy9wdWxsLzQ4MTExMiku
Cj4KPiBBbHNvLCBMZWFoIFJvd2UgaGFzIGFsc28gZG9uZSB0aGUgc2FtZSBvbiBbTGlicmVib290
XShodHRwczovL2NvZGViZXJnLm9yZy8KPiBsaWJyZWJvb3QvbGJtay9zcmMvYnJhbmNoL21hc3Rl
ci9jb25maWcvZ3J1Yi9udm1lL3BhdGNoZXMvMDAxMC1SZXZlcnQtCj4gY29uZmlndXJlLUNoZWNr
LWxpbmtlci1mb3ItaW1hZ2UtYmFzZS1zdXBwb3J0LnBhdGNoCj4gKS4KPgo+IEZvciBtZSwgYXQg
bGVhc3QsIGJlaGF2aW9yIHdhcyB1bml2ZXJzYWxseSBicm9rZW4gb24gYm90aCBjbGFuZyAoTExW
TTIxKSBhbmQKPiBHQ0MuCgpJdCBsb29rcyBpdCBpcyByZWxhdGVkIHRvIG5ld2VyIGxpbmtlciB2
ZXJzaW9ucy4gT2xkZXIgb25lcyB3b3JrIHdpdGhvdXQKYW55IGlzc3VlLiBBbnl3YXksIHNvcnJ5
IGZvciB0aGUgaXNzdWVzLi4uCgpOaWNob2xhcywgbWF5IEkgYXNrIHlvdSB0byBpbnZlc3RpZ2F0
ZSB0aGlzIGJyZWFrYWdlIGFuZCBwb3N0IGEgZml4PwoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
