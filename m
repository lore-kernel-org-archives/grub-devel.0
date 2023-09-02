Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5354C83F2C
	for <grub-devel@archiver.kernel.org>; Sat,  2 Sep 2023 18:34:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qcVS8-00059C-Ai; Sat, 02 Sep 2023 14:34:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVS6-00058k-Ds
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:34:34 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qcVS4-0004Zc-Fu
 for grub-devel@gnu.org; Sat, 02 Sep 2023 14:34:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49988 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2200384AbjIBSeT (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 2 Sep 2023 20:34:19 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 2 Sep 2023 20:34:17 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-install-common: Print usable grub-mkimage
 command
Message-ID: <20230902183417.4xwqeatkf4v6wnth@tomti.i.net-space.pl>
References: <20230902043303.3528342-1-development@efficientek.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230902043303.3528342-1-development@efficientek.com>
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

T24gRnJpLCBTZXAgMDEsIDIwMjMgYXQgMTE6MzM6MDNQTSAtMDUwMCwgR2xlbm4gV2FzaGJ1cm4g
d3JvdGU6Cj4gV2hlbiBncnViLWluc3RhbGwgaXMgcnVuIHdpdGggdGhlIHZlcmJvc2Ugb3B0aW9u
LCBpdCB3aWxsIHByaW50IGEgbG9nCj4gbWVzc2FnZSBpbmRpY2F0aW5nIHRoZSBncnViLW1raW1h
Z2UgY29tbWFuZCBhbmQgYXJndW1lbnRzIHVzZWQuCj4gR1JVQiBubyBsb25nZXIgY2FsbHMgdGhl
IGdydWItbWtpbWFnZSBiaW5hcnkgaW50ZXJuYWxseSwgaG93ZXZlciB0aGUKPiBjb21tYW5kIGxv
Z2dlZCBpcyBhIGNvbW1hbmQgdGhhdCBpZiBydW4gc2hvdWxkIGVmZmVjdGl2ZWx5IGJlIHdoYXQK
PiBncnViLWluc3RhbGwgdXNlZC4gSG93ZXZlciwgYXMgdGhpcyBoYXMgY2hhbmdlZCBzb21lIG9m
IHRoZSBuZXdlcgo+IG9wdGlvbnMgaGF2ZSBiZWVuIGluY29ycmVjdGx5IGFkZGVkIHNvIHRoYXQg
dGhlIHByaW50ZWQgY29tbWFuZCBmYWlscwo+IHdoZW4gcnVuIHNlcGVyYXRlbHkuIFRoaXMgY2hh
bmdlIG1ha2VzIHRoZSBvdXRwdXQgY29tbWFuZCBydW4gYXMKPiBpbnRlbmRlZC4gV2hpbGUgaGVy
ZSwgaW1wcm92ZSB0aGUgc3RyaW5nIGFsbG9jYXRpb24gY29kZSB0byBiZSBtb3JlCj4gcHJlY2lz
ZS4KClBsZWFzZSBzcGxpdCB0aGlzIHBhdGNoIGludG8gdHdvLiBUaGVyZSBpcyB0b28gbXVjaCBj
bHV0dGVyIGZvciBtZS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
