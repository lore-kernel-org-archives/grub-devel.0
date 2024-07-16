Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70BF4C3DA49
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jul 2024 08:48:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sTdr1-0004Nq-GC; Tue, 16 Jul 2024 04:48:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1sTdqz-0004Ea-9P
 for grub-devel@gnu.org; Tue, 16 Jul 2024 04:48:09 -0400
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1sTdqv-0006Bg-Sn
 for grub-devel@gnu.org; Tue, 16 Jul 2024 04:48:09 -0400
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>)
 id 1sTdqp-0004CZ-4k; Tue, 16 Jul 2024 10:47:59 +0200
Message-ID: <f343b726-c30f-4199-80d6-9b43a3fd3257@plouf.fr.eu.org>
Date: Tue, 16 Jul 2024 10:47:57 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: EFI El Torito image on ISO9660 (was: [PATCH] bli: Fix crash in
 get_part_uuid)
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
References: <20240716065500.17142-1-mchang@suse.com>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <20240716065500.17142-1-mchang@suse.com>
Received-SPF: permerror client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, KHOP_HELO_FCRDNS=0.26,
 SPF_HELO_NONE=0.001, T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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

T24gMTYvMDcvMjAyNCBhdCAwODo1NSwgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCB3cm90
ZToKPiAKPiA0LiBXaGVuIGJvb3RpbmcgZnJvbSBhbiBJU08sIHRoZSBFU1AgaXMgdHJlYXRlZCBh
cyBhbiBFbCBUb3JpdG8gaW1hZ2UgaW4KPiAgICAgdGhlIGJvb3QgY2F0YWxvZy4gSXQgaXMgdGhl
cmVmb3JlIHByZXNlbnRlZCBieSBmaXJtd2FyZSBhbmQKPiAgICAgaW50ZXJwcmV0ZWQgYnkgZ3J1
YiBhcyBhIGRpc2sgKGNkMCkuCgpJbiBteSBsaW1pdGVkIGV4cGVyaWVuY2UsIChjZDApIGlzIHRo
ZSB3aG9sZSBDRC9EVkQvQkQgYW5kIEdSVUIgZG9lcyBub3QgCnNob3cgdGhlIEVGSSBFbCBUb3Jp
dG8gaW1hZ2UgYXMgc3VjaC4KClRlc3RlZCB3aXRoIGRlYmlhbi0xMi42LjAtYW1kNjQtbmV0aW5z
dC5pc28gb24gUUVNVStPVk1GIGFuZCByZWFsIGhhcmR3YXJlOgoKZ3J1Yj4gZWNobyAkY21kcGF0
aAooY2QwKS9FRkkvQk9PVAoKZ3J1Yj4gbHMKKHByb2MpIChtZW1kaXNrKSAoY2QwKSAoY2QwLGFw
cGxlMikgKGNkMCxhcHBsZTEpIChjZDAsbXNkb3MyKQoKZ3J1Yj4gbHMgKGNkMCkKRGV2aWNlIGNk
MDogRmlsZXN5c3RlbSB0eXBlIGlzbzk2NjAgLSBMYWJlbCAnRGViaWFuIDEyLjYuMCBhbWQ2NCBu
JyAuLi4KCmdydWI+IGxzIChjZDApLwovYm9vdCAvY3NzIC9kZWJpYW4gL2Rpc3RzIC9kb2MgL0VG
SSAuLi4KClRoZSAvRUZJIGRpcmVjdG9yeSBpbiB0aGUgSVNPOTY2MCBmaWxlc3lzdGVtIGNvbnRh
aW5zIGEgY29weSBvZiB0aGUgRUZJIApFbCBUb3JpdG8gaW1hZ2UgY29udGVudHMgc28gdGhhdCBH
UlVCIGNhbiBmaW5kIGl0cyBjb25maWcgZmlsZSAKKGNkMCkvRUZJL2RlYmlhbi9ncnViLmNmZy4K
ClRoZSBBcHBsZSBhbmQgTVNET1MgcGFydGl0aW9ucyBhcmUgY2F1c2VkIGJ5IHRoZSBoeWJyaWQg
c3RydWN0dXJlIG9mIHRoZSAKRGViaWFuIGluc3RhbGxhdGlvbiBpbWFnZS4gUGFydGl0aW9uIChj
ZDAsYXBwbGUyKSBtYXRjaGVzIHRoZSBwb3NpdGlvbiAKb2YgdGhlIEVGSSBFbCBUb3JpdG8gaW1h
Z2UgYnV0IHdvdWxkIG5vdCBleGlzdCBvbiBhICJwdXJlIiBJU085NjYwIGltYWdlLgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
