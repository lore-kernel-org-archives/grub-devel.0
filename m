Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2712DCE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 17:48:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL3Kg-0003R3-KH; Mon, 17 Nov 2025 12:48:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL3Ke-0003OG-Qp
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:48:04 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vL3Kd-0004WV-GZ
 for grub-devel@gnu.org; Mon, 17 Nov 2025 12:48:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33332 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2281185AblKQRsC (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Nov 2025 18:48:02 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Nov 2025 18:48:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH] util/grub-mkrescue: Fix copy/paste issue referencing mdadm
Message-ID: <20251117174801.4bwfnii3cqg4hand@tomti.i.net-space.pl>
References: <20251117065308.887948-1-development@efficientek.com>
 <3194A17D-3E74-4AD6-99A5-62F5498C6BFB@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3194A17D-3E74-4AD6-99A5-62F5498C6BFB@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gTW9uLCBOb3YgMTcsIDIwMjUgYXQgMDU6MTY6MDZQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+ID4gT24gMTcgTm92IDIwMjUsIGF0IDEyOjIz4oCvUE0sIEdsZW5uIFdhc2hi
dXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+ID4KPiA+IFRoZSBjaGVj
a194b3JyaXNvKCkgZnVuY3Rpb24gYXBwZWFycyB0byBoYXZlIGJlZW4gY29weS9wYXN0ZWQgZnJv
bQo+ID4gc29tZXdoZXJlIHRoYXQgd2FzIG9yaWdpbmFsbHkgY2hlY2tpbmcgdGhlIG1kYWRtIGNv
bW1hbmQuIFNvIHRoZSBmaWxlCj4gPiBoYW5kbGUgdG8gdGhlIG91dHB1dCBvZiB0aGUgeG9ycmlz
byBjb21tYW5kIGlzIG5hbWVkICdtZGFkbScuIEluc3RlYWQKPiA+IHJlbmFtZSBpdCB0byB0aGUg
bW9yZSBnZW5lcmljICdmb3V0Jy4gQWxzbyBjaGFuZ2UgYSBjb21tZW50IHJlZmVyZW5jaW5nCj4g
PiBtZGFkbSB0byByZWZlcmVuY2UgeG9ycmlzby4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+Cj4gUmV2aWV3ZWQtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClJldmlld2VkLWJ5
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
