Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78E37C71157
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 17:02:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRwAl-0004XP-J0; Wed, 18 Jun 2025 13:02:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRwAY-0004Sx-4Y
 for grub-devel@gnu.org; Wed, 18 Jun 2025 13:01:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRwAW-0001V4-I6
 for grub-devel@gnu.org; Wed, 18 Jun 2025 13:01:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50000 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1919687AblFRRBp (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Jun 2025 19:01:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Jun 2025 19:01:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 msuchanek@suse.com, mlewando@redhat.com, glin@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v3 07/25] PGP: renames the OBJ_TYPE_PUBKEY
Message-ID: <20250618170144.gf67yhziofj7npey@tomti.i.net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250610155100.440044-8-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250610155100.440044-8-sudhakar@linux.ibm.com>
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDk6MjA6NDFQTSArMDUzMCwgU3VkaGFrYXIgd3JvdGU6
Cj4gcmVuYW1lcyB0aGUgT0JKX1RZUEVfUFVCS0VZIHRvIE9CSl9UWVBFX0dQR19QVUJLRVkKCk1p
c3NpbmcgYW4gZXhwbGFuYXRpb24gd2h5IHRoaXMgcGF0Y2ggaXMgbmVlZGVkLi4uCgo+IFNpZ25l
ZC1vZmYtYnk6IEFsYXN0YWlyIEQnU2lsdmEgPGFsYXN0YWlyQGQtc2lsdmEub3JnPgo+IFNpZ25l
ZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBB
dm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpZb3Ugc2hvdWxkIG5vdCByZXRh
aW4gYXQgbGVhc3QgUkJzIGhlcmUuIEFGQUlDVCB0aGlzIHBhdGNoIGhhcyBub3QgYmVlbgpyZXZp
ZXdlZCBvbiB0aGUgbWFpbGluZyBsaXN0LiBTT0JzIGFyZSBsZXNzIHF1ZXN0aW9uYWJsZSBoZXJl
IGJ1dC4uLgoKQW55d2F5LCB5b3UgY2FuIGFkZCBteSBSQiBpZiB5b3UgZXhwYW5kIHRoZSBjb21t
aXQgbWVzc2FnZSBhbmQgcmVtb3ZlClN0ZWZhbidzIGFuZCBBdm5pc2gncyBSQnMuCgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
