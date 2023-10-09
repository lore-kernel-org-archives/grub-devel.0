Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5F41FE95A95
	for <grub-devel@archiver.kernel.org>; Mon,  9 Oct 2023 15:11:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpruG-0008F7-Vw; Mon, 09 Oct 2023 11:10:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qpruF-0008E9-4W
 for grub-devel@gnu.org; Mon, 09 Oct 2023 11:10:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qpruC-0000We-Ta
 for grub-devel@gnu.org; Mon, 09 Oct 2023 11:10:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37666 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2204919AbjJIPI0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 9 Oct 2023 17:08:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 9 Oct 2023 17:08:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: development@efficientek.com, iam@valdikss.org.ru, phcoder@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/2] disk: use maximum number of sectors for LBA
Message-ID: <20231009150821.y2zubyp6w3nr5wzr@tomti.i.net-space.pl>
References: <20231006171142.14846-1-iam@valdikss.org.ru>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231006171142.14846-1-iam@valdikss.org.ru>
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

T24gRnJpLCBPY3QgMDYsIDIwMjMgYXQgMDg6MTA6MTFQTSArMDMwMCwgVmFsZGlrU1MgdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gR1JVQjIgbGltaXRzIG51bWJlciBvZiBzZWN0b3JzIHJlYWQgYXQg
b25jZSBpbiBMQkEgbW9kZSB0byB0aGUKPiBudW1iZXIgcmVwb3J0ZWQgaW4gQ0hTIGRpc2sgZ2Vv
bWV0cnkgYnkgQklPUy4KPiBUaGlzIGlzIHVubmVjZXNzYXJ5LCBhcyBJQk0vTVMgSU5UMTMgRXh0
ZW5zaW9ucyBkb2VzIG5vdCBoYXZlCj4gc3VjaCBsaW1pdCBhbmQgaXQgaXMgc2FmZSB0byByZWFk
IHVwIHRvIDEyNyBzZWN0b3JzIGluIGEgc2luZ2xlIGNhbGwuCj4KPiBUaGlzIGZpeGVzIGdyZWF0
bHkgaW5jcmVhc2VkIGJvb3QgdGltZXMgb24gV1lTRSBDMTBMRSB4ODYgdGhpbgo+IGNsaWVudCB3
aXRoIFBob2VuaXggYmlvcy4KPgo+IFNlZTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1k
ZXZlbC9kNDJhMTFmYS0yYTU5LWI1ZTctMDhiMS1kMmM2MDQ0NGJiOTlAdmFsZGlrc3Mub3JnLnJ1
Lwo+Cj4gVmFsZGlrU1MgKDIpOgo+ICAgZGlzazogcmVhZCB1cCB0byA2MyBzZWN0b3JzIGluIExC
QSBtb2RlCj4gICBkaXNrOiBpbmNyZWFzZSBzZWN0b3Igc2l6ZSB1cCB0byAxMjcgZm9yIExCQSBy
ZWFkcwoKQWZ0ZXIgcmVhZGluZyB3aG9sZSBkaXNjdXNzaW9uIGFib3V0IHRoaXMgcGF0Y2ggc2V0
IEkgdGhpbmsgaXQgaXMgcXVpdGUKc2FmZSB0byB0YWtlIGJvdGggcGF0Y2hlcyBpbnRvIHRoZSBy
ZWxlYXNlLiBJZiB3ZSByZWFseSB3YW50IHRvIGJlIG9uIHRoZQpzYWZlIHNpZGUgd2UgY2FuIGRy
b3AgdGhlIHNlY29uZCBvbmUgYW5kIG1lcmdlIGl0IGFmdGVyIHRoZSByZWxlYXNlLgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
