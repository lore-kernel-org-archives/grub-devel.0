Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BABAAD6B6A6
	for <grub-devel@archiver.kernel.org>; Wed, 30 Oct 2024 16:23:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6BSv-0004T7-Ny; Wed, 30 Oct 2024 12:22:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6BSu-0004Sy-7f
 for grub-devel@gnu.org; Wed, 30 Oct 2024 12:22:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t6BSs-0003CU-HH
 for grub-devel@gnu.org; Wed, 30 Oct 2024 12:22:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53410 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2174555AbkJ3QWb (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Oct 2024 17:22:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Oct 2024 17:22:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com
Subject: Re: default entry different from timeout entry
Message-ID: <20241030162230.fk4o4ffbdc2mm44l@tomti.i.net-space.pl>
References: <Zww3kqWiZpr_nj_d@begin>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <Zww3kqWiZpr_nj_d@begin>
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

SGV5LAoKQ0MtaW5nIFZsYWRpbWlyLi4uCgpPbiBTdW4sIE9jdCAxMywgMjAyNCBhdCAxMToxMTo0
NlBNICswMjAwLCBTYW11ZWwgVGhpYmF1bHQgd3JvdGU6Cj4gSGVsbG8sCj4KPiBGb3IgdGhlIGRl
YmlhbiBpbnN0YWxsYXRpb24gQ0QsIHdoZW4gdXNpbmcgc3lzbGludXggd2UgY2FuIHNldCBhbgo+
IG9uLXRpbWVvdXQgZW50cnkgd2hpY2ggaXMgZGlmZmVyZW50IGZyb20gdGhlIGRlZmF1bHQgZW50
cnkuIFRoaXMgaXMKPiBxdWl0ZSBpbXBvcnRhbnQgYmVjYXVzZSB3ZSB3YW50IHNpZ2h0ZWQgcGVv
cGxlIHRvIGJlIGFibGUgdG8ganVzdCBwcmVzcwo+IGVudGVyIHRvIGdldCB0aGUgc2lnaHRlZCBp
bnN0YWxsZXIsIGFuZCBub24tc2lnaHRlZCBwZW9wbGUgdG8gcG9zc2libHkKPiBqdXN0IGhhdmUg
dG8gd2FpdCBiZWZvcmUgZ2V0dGluZyBhIHNlbGYtc3BlYWtpbmcgaW5zdGFsbGVyLgo+Cj4gV291
bGQgaXQgYmUgb2sgdG8gaW1wbGVtZW50IHRoaXMgaW4gZ3J1Yj8KCkkgY2Fubm90IHNlZSBhbnkg
cHJvYmxlbSB3aXRoIHRoYXQuIEdvIGFoZWFkLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
