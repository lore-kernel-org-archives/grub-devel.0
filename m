Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A59BFC77B7C
	for <grub-devel@archiver.kernel.org>; Wed,  2 Jul 2025 14:15:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uWyEt-0003d0-B2; Wed, 02 Jul 2025 10:15:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uWyEr-0003c4-4p
 for grub-devel@gnu.org; Wed, 02 Jul 2025 10:15:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uWyEj-0005Vj-BK
 for grub-devel@gnu.org; Wed, 02 Jul 2025 10:15:04 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60560 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1920579AblGBOOv (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Jul 2025 16:14:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Jul 2025 16:14:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, msuchanek@suse.com,
 mlewando@redhat.com, glin@suse.com, stefanb@linux.ibm.com
Subject: Re: [PATCH v3 17/25] ieee1275: Platform Keystore (PKS) Support
Message-ID: <20250702141450.jwns335bhictfk5w@tomti.i.net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250610155100.440044-18-sudhakar@linux.ibm.com>
 <20250630152838.ktkgqtamgufpiybw@tomti.i.net-space.pl>
 <89A01B5A-018F-4BA1-BCB6-AC20A55C5E82@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <89A01B5A-018F-4BA1-BCB6-AC20A55C5E82@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

Rmlyc3Qgb2YgYWxsLCBwbGVhc2UgdHVybiBvZmYgSFRNTCBmb3JtYXR0aW5nLi4uCgpPbiBUdWUs
IEp1bCAwMSwgMjAyNSBhdCAxMDoxMTo0OFBNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3Jv
dGU6CgpbLi4uXQoKPiAgICAgIFdoZXJlIGFyZSB0aGVzZSBmdW5jdGlvbnMgdXNlZD8gV2l0aG91
dCB0aGF0IGtub3dsZWRnZSBpdCBpcwo+ICAgICAgZGlmZmljdWx0Cj4gICAgICB0byBzYXkgdGhl
eSBhcmUgY29ycmVjdCBvciBub3QgaW5jbHVkaW5nIHJldHVybiB2YWx1ZXMgdHlwZXMuIEkgdGhp
bmsKPiAgICAgIHRoaXMgcGF0Y2ggc2hvdWxkIGJlIG1lcmdlZCB3aXRoIHBhdGNoIHdoaWNoIGNh
bGwgdGhpcyBmdW5jdGlvbnMuCj4KPiBUaGVzZSBmdW5jdGlvbnMgdXNlZCBieSBQYXRjaCAtMTgg
KFtQQVRDSCB2MyAxOC8yNV0gaWVlZTEyNzU6IFJlYWQgdGhlIERCIGFuZAo+IERCWCBzZWN1cmUg
Ym9vdCB2YXJpYWJsZXMpCj4gU3RpbGwgZG8geW91IHRoaW5rIGl0IHNob3VsZCBiZSBtZXJnZWQg
d2l0aCBQYXRjaCAtMTguCgpZZXMsIHBsZWFzZS4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
