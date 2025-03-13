Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1BE5AC282DE
	for <grub-devel@archiver.kernel.org>; Thu, 13 Mar 2025 14:00:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tsj5v-0003N6-W7; Thu, 13 Mar 2025 09:59:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsj5q-0003L4-2J
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:59:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tsj5n-0004h6-Np
 for grub-devel@gnu.org; Thu, 13 Mar 2025 09:59:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57522 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2240908AblCMN7U (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Mar 2025 14:59:20 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Mar 2025 14:59:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com
Subject: Re: [PATCH v3 06/10] tpm2_key_protector: Unseal key from a buffer
Message-ID: <20250313135918.fx447s46yzvuwscm@tomti.i.net-space.pl>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-7-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250113030713.2119-7-glin@suse.com>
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

T24gTW9uLCBKYW4gMTMsIDIwMjUgYXQgMTE6MDc6MDlBTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gRXh0cmFjdCB0aGUgbG9naWMgdG8gaGFuZGxlIHRoZSBmaWxlIGJ1
ZmZlciBmcm9tIHRoZSBTUksgcmVjb3Zlcgo+IGZ1bmN0aW9uIHRvIHByZXBhcmUgdG8gbG9hZCB0
aGUgc2VhbGVkIGtleSBmcm9tIHRoZSBOViBpbmRleCBoYW5kbGUuCj4gVGhlIFNSSyByZWNvdmVy
IGZ1bmN0aW9uIG5vdyBvbmx5IHJlYWRzIHRoZSBmaWxlIGFuZCBzZW5kcyB0aGUgZmlsZQo+IGJ1
ZmZlciB0byB0aGUgbmV3IGZ1bmN0aW9uLiBCZXNpZGVzIHRoaXMsIHRoZSBmaWxlIGZvcm1hdCBp
cyBkZXRlY3RlZAo+IGF1dG9tYXRpY2FsbHkgYmVmb3JlIHVubWFyc2hhbGxpbmcgdGhlIGRhdGEs
IHNvIHRoZXJlIGlzIG5vIG5lZWQgdG8gdXNlCj4gdGhlIGNvbW1hbmQgb3B0aW9uIHRvIHNwZWNp
ZnkgdGhlIGZpbGUgZm9ybWF0IGFueW1vcmUuIEluIG90aGVyIHdvcmRzLAo+ICctLXRwbTJrZXkn
IGFuZCAnLS1rZXlmaWxlJyBhcmUgdGhlIHNhbWUgbm93LgoKU2hvdWxkIG5vdCB5b3UgdXBkYXRl
IHRoZSBkb2NzIHRoZW4/CgpBZGRpdGlvbmFsbHksIEkgdGhpbmsgY29tbWl0IG1lc3NhZ2UgbWlz
c2VzIGV4cGxhbmF0aW9uIHdoeSB0aGlzIHBhdGNoCmlzIG5lZWRlZC4KCkRhbmllbAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
