Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 76BB3CE8E7A
	for <grub-devel@archiver.kernel.org>; Thu, 24 Oct 2024 13:53:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3yGS-0005JW-73; Thu, 24 Oct 2024 09:52:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t3yGM-0005JC-NV
 for grub-devel@gnu.org; Thu, 24 Oct 2024 09:52:31 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t3yGK-0002ky-A3
 for grub-devel@gnu.org; Thu, 24 Oct 2024 09:52:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38748 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248310AbkJXNwY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Oct 2024 15:52:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Oct 2024 15:52:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com, pjones@redhat.com
Subject: Re: [PATCH v4 0/2] Secure Boot Advanced Targeting (SBAT) support on
 powerpc
Message-ID: <20241024135221.7qz5z2q4c264y4kt@tomti.i.net-space.pl>
References: <20241023122433.1442948-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241023122433.1442948-1-sudhakar@linux.ibm.com>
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

T24gV2VkLCBPY3QgMjMsIDIwMjQgYXQgMDU6NTQ6MzFQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEluIHBvd2VycGMsIFBFIGZvcm1hdCBCaW5hcnkgYXJlIG5vdCBzdXBwb3J0
ZWQgYW5kIGNhbid0IHVzZSBzaGltIChodHRwczovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxv
Yi9tYWluL1NCQVQubWQpLgo+IEhvd2V2ZXIsIEVMRiBiaW5hcnkgYXJlIHN1cHBvcnRlZC4gU28s
IHdlIGNyZWF0ZWQgbmV3IEVMRiBub3RlIGZvciBTQkFUIGluIEVMRiBiaW5hcnkgd2hpY2ggc3Rv
cmUgdGhlIFNCQVQgZGF0YSBhbmQKPiBTQkFUIHZlcmlmaWVyIHdpbGwgYmUgdGhlcmUgaW4gZmly
bXdhcmUgdG8gcmVhZCBTQkFUIGRhdGEgZnJvbSBFTEYgbm90ZSBhbmQgdmFsaWRhdGUgaXQuCj4K
PiB0aGlzIHBhdGNoIHNlcmllcyBjb25zaXN0cyBvZiAyIHBhcnRzOgo+Cj4gIDEpIFBhdGNoIDE6
IGNyZWF0ZSBuZXcgRUxGIE5vdGUgZm9yIFNCQVQKPgo+ICAgICBJbiBvcmRlciB0byBzdG9yZSB0
aGUgU0JBVCBkYXRhLCB3ZSBjcmVhdGUgYSBuZXcgRUxGIG5vdGUuIFRoZSBzdHJpbmcgIi5zYmF0
IiwKPiAgICAgemVyby1wYWRkZWQgdG8gNCBieXRlIGFsaWdubWVudCwgc2hhbGwgYmUgZW50ZXJl
ZCBpbiB0aGUgbmFtZSBmaWVsZC4KPiAgICAgVGhlIHN0cmluZyAiU0JBVCIncyBBU0NJSSB2YWx1
ZXMsIDB4NTM0MjQxNTQsIHNob3VsZCBiZSBlbnRlcmVkIGluIHRoZSB0eXBlIGZpZWxkLgo+Cj4g
IDIpIFBhdGNoIDI6IGFkZGluZyBzYmF0IG1ldGFkYXRhIGludG8gc2JhdCBFTEYgTm90ZQo+Cj4g
ICAgIFRoZSBTQkFUIG1ldGFkYXRhLCB3aGljaCBpcyByZWFkIGZyb20gLmNzdiBmaWxlIGFuZCB0
cmFuc2Zvcm1lZCBpbnRvIGFuIEVMRgo+ICAgICBub3RlLGlzIG1hZGUgaW50byBhbiBpbWFnZSB1
c2luZyB0aGUgLXMgb3B0aW9uLgoKRm9yIGJvdGggcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVs
IEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4uLi4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
