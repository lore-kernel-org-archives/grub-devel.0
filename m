Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D698AC71130
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 16:59:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYpAn-0000qw-U0; Mon, 07 Jul 2025 12:58:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uYp6v-0005ks-TP
 for grub-devel@gnu.org; Mon, 07 Jul 2025 12:54:33 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uYp6u-0007b9-EE
 for grub-devel@gnu.org; Mon, 07 Jul 2025 12:54:33 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43988 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S26234AblGGQy1 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 7 Jul 2025 18:54:27 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 7 Jul 2025 18:54:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 msuchanek@suse.com, mlewando@redhat.com, glin@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: Re: [PATCH v3 00/25] Appended Signature Secure Boot Support for
 PowerPC
Message-ID: <20250707165425.wfzozlvmzaytw7xg@tomti.i.net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDk6MjA6MzRQTSArMDUzMCwgU3VkaGFrYXIgd3JvdGU6
Cj4gVGhpcyBwYXRjaCBzZXQgY29udGFpbnMgdjMgb2YgdGhlIGNvbnNvbGlkYXRlZCB2ZXJzaW9u
IG9mIHRoZSBwYXRjaAo+IHNldHMgZm9yIHNlY3VyZSBib290IHVzaW5nIGFwcGVuZGVkIHNpZ25h
dHVyZXMgb24gcG93ZXJwYywKPiByZWJhc2VkIG9uIHRvcCBvZiBnaXQgSEVBRC4KCllvdXIgcGF0
Y2ggc2V0IGJyZWFrcyBhdCBsZWFzdCB0aGlzIHRhcmdldC9wbGF0Zm9ybSBwYWlyIGJ1aWxkOgoK
ICAuL2NvbmZpZ3VyZSAtLXRhcmdldD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1pZWVlMTI3NSAuLi4K
ICBtYWtlCgogIGtlcm4vaWVlZTEyNzUvaW5pdC5jOiBJbiBmdW5jdGlvbiDigJhncnViX2dldF9p
ZWVlMTI3NV9zZWN1cmVfYm9vdOKAmToKICBrZXJuL2llZWUxMjc1L2luaXQuYzoxMDM0OjEzOiBl
cnJvcjogaW1wbGljaXQgZGVjbGFyYXRpb24gb2YgZnVuY3Rpb24g4oCYZ3J1Yl9wa3Nfa2V5c3Rv
cmVfaW5pdOKAmSBbLVdlcnJvcj1pbXBsaWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbl0KICAgICAg
ICAgZXJyID0gZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdCAoKTsKICAgICAgICAgICAgICAgXn5+fn5+
fn5+fn5+fn5+fn5+fn5+fgogIGtlcm4vaWVlZTEyNzUvaW5pdC5jOjEwMzQ6NzogZXJyb3I6IG5l
c3RlZCBleHRlcm4gZGVjbGFyYXRpb24gb2Yg4oCYZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdOKAmSBb
LVdlcnJvcj1uZXN0ZWQtZXh0ZXJuc10KICAgICAgICAgZXJyID0gZ3J1Yl9wa3Nfa2V5c3RvcmVf
aW5pdCAoKTsKICAgICAgICAgXn5+CiAgY2MxOiBhbGwgd2FybmluZ3MgYmVpbmcgdHJlYXRlZCBh
cyBlcnJvcnMKClBsZWFzZSBmaXggdGhpcyBpc3N1ZS4KCkRhbmllbAoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
