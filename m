Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72B9EC83F01
	for <grub-devel@archiver.kernel.org>; Wed, 30 Aug 2023 14:26:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qbM9e-0008PH-0w; Wed, 30 Aug 2023 10:26:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbM9X-0008Oi-HQ
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:26:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qbM9V-0002V0-AL
 for grub-devel@gnu.org; Wed, 30 Aug 2023 10:26:39 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45180 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188645AbjH3O0c (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 30 Aug 2023 16:26:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 30 Aug 2023 16:26:31 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
Cc: grub-devel@gnu.org, development@efficientek.com,
 Daan De Meyer <daan.j.demeyer@gmail.com>
Subject: Re: [PATCH v5 00/16] Support searching by PARTUUID and PARTLABEL
Message-ID: <20230830142631.ccwslopiwcl4gjmb@tomti.i.net-space.pl>
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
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

QWRkaW5nIERhYW4gd2hvIHNlbnQgc2ltaWxhciBwYXRjaCBhIGRheSBlYXJsaWVyLi4uCgpPbiBU
dWUsIEF1ZyAyMiwgMjAyMyBhdCAxMTozOTowOFBNICswMjAwLCBWaXRhbHkgS3V6bWljaGV2IHdy
b3RlOgo+IEltcHJvdmUgJ3NlYXJjaCcgZ3J1Yi1zaGVsbCBjb21tYW5kIHdpdGggZnVuY3Rpb25h
bGl0eSB0byBzZWFyY2ggZm9yCj4gYSBwYXJ0aXRpb24gYnkgUEFSVFVVSUQgYW5kIFBBUlRMQUJF
TCBzdHJpbmdzLiBUaGlzIGlzIHVzZWZ1bCBmb3IKPiBlbWJlZGRlZCBzeXN0ZW1zIHdoZXJlIEZT
VVVJRCBpcyBub3QgZ3VhcmFudGVlZCB0byBiZSBjb25zdGFudCwgZS5nLgo+IGl0IGlzIG5vdCBw
cmVzZXJ2ZWQgYmV0d2VlbiBzeXN0ZW0gdXBkYXRlcywgYW5kIG1vZGlmeWluZyBncnViLmNmZwo+
IGlzIHVuZGVzaXJlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IFZpdGFseSBLdXptaWNoZXYgPHZpdGFs
eS5rdXptaWNoZXZAcnRzb2Z0LmRlPgoKVml0YWx5LCBEYWFuLCBzb3JyeSwgdGhpcyBwYXRjaCBz
ZXQgaXMgdG9vIGludHJ1c2l2ZSB0byBnZXQgaXQgaW4gdGhpcwpzdGFnZSBvZiBHUlVCIGRldmVs
b3BtZW50LiBSaWdodCBub3cgd2UgYXJlIGZvY3VzaW5nIG9uIGZpeGluZyB2YXJpb3VzCmlzc3Vl
cyBiZWZvcmUgdGhlIHJlbGVhc2UuIFdlIHN0b3BwZWQgdGFraW5nIG5ldyBmZWF0dXJlcyBiZWZv
cmUgMi4xMn5yYzEKY3V0LiBUaG91Z2ggSSB3b3VsZCBiZSBtb3JlIHRoYW4gaGFwcHkgdG8gcmV2
aWV3IGFuZCB0YWtlIHRoZSBwYXRjaCBzZXQKYWZ0ZXIgdGhlIHJlbGVhc2UuCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
