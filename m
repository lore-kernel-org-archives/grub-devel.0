Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D75DFE71D4F
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 16:52:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoRZQ-0004vl-MQ; Thu, 05 Oct 2023 12:51:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoRZO-0004vC-GC
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:51:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qoRZM-0005rZ-RE
 for grub-devel@gnu.org; Thu, 05 Oct 2023 12:51:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34080 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2203640AbjJEQvW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 5 Oct 2023 18:51:22 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 5 Oct 2023 18:51:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Fabian Vogt <fvogt@suse.de>
Cc: grub-devel@gnu.org, Qu Wenruo <wqu@suse.de>, Michael Chang <mchang@suse.de>
Subject: Re: [PATCH] fs/btrfs: Zero file data not backed by extents
Message-ID: <20231005165121.4mpktf2um754i4rm@tomti.i.net-space.pl>
References: <3258858.44csPzL39Z@linux-e202.suse.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <3258858.44csPzL39Z@linux-e202.suse.de>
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

T24gVGh1LCBPY3QgMDUsIDIwMjMgYXQgMDM6NTc6NDRQTSArMDIwMCwgRmFiaWFuIFZvZ3Qgd3Jv
dGU6Cj4gSW1wbGljaXQgaG9sZXMgaW4gZmlsZSBkYXRhIG5lZWQgdG8gYmUgemVyb2VkIGV4cGxp
Y2l0bHksIGluc3RlYWQgb2YKPiBqdXN0IGxlYXZpbmcgdGhlIGRhdGEgaW4gdGhlIGJ1ZmZlciB1
bmluaXRpYWxpemVkLgo+Cj4gVGhpcyBsZWQgdG8ga2VybmVscyByYW5kb21seSBmYWlsaW5nIHRv
IGJvb3QgaW4gImZ1biIgd2F5cyB3aGVuIGxvYWRlZAo+IGZyb20gYnRyZnMgd2l0aCB0aGUgbm9f
aG9sZXMgZmVhdHVyZSBlbmFibGVkLCBiZWNhdXNlIGxhcmdlIGJsb2NrcyBvZgo+IHplcm9zIGlu
IHRoZSBrZXJuZWwgZmlsZSBjb250YWluZWQgcmFuZG9tIGRhdGEgaW5zdGVhZC4KPgo+IFNpZ25l
ZC1vZmYtYnk6IEZhYmlhbiBWb2d0IDxmdm9ndEBzdXNlLmRlPgoKUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
