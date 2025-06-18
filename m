Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15766C7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 17:10:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRwIA-0006P3-5l; Wed, 18 Jun 2025 13:09:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRwI8-0006On-P8
 for grub-devel@gnu.org; Wed, 18 Jun 2025 13:09:40 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uRwI7-0004pl-8I
 for grub-devel@gnu.org; Wed, 18 Jun 2025 13:09:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50058 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1919696AblFRRJi (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 18 Jun 2025 19:09:38 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 18 Jun 2025 19:09:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 msuchanek@suse.com, mlewando@redhat.com, glin@suse.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: Re: [PATCH v3 09/25] appended signatures: import GNUTLS's ASN.1
 description files
Message-ID: <20250618170937.bedjfd3iakgrfsdo@tomti.i.net-space.pl>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
 <20250610155100.440044-10-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250610155100.440044-10-sudhakar@linux.ibm.com>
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

T24gVHVlLCBKdW4gMTAsIDIwMjUgYXQgMDk6MjA6NDNQTSArMDUzMCwgU3VkaGFrYXIgd3JvdGU6
Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4KPiBJbiBvcmRlciB0byBw
YXJzZSBQS0NTIzcgbWVzc2FnZXMgYW5kIFguNTA5IGNlcnRpZmljYXRlcyB3aXRoIGxpYnRhc24x
LAo+IHdlIG5lZWQgc29tZSBpbmZvcm1hdGlvbiBhYm91dCBob3cgdGhleSBhcmUgZW5jb2RlZC4K
Pgo+IFdlIGdldCB0aGVzZSBmcm9tIEdOVVRMUywgd2hpY2ggaGFzIHRoZSBiZW5lZml0IHRoYXQg
dGhleSBzdXBwb3J0IHRoZQo+IGZlYXR1cmVzIHdlIG5lZWQgYW5kIGFyZSB3ZWxsIHRlc3RlZC4K
Pgo+IFRoZSBHTlVUTFMgZmlsZXMgYXJlIGZyb206Cj4KPiAtIGh0dHBzOi8vZ2l0aHViLmNvbS9n
bnV0bHMvZ251dGxzL2Jsb2IvbWFzdGVyL2xpYi9nbnV0bHMuYXNuCj4gLSBodHRwczovL2dpdGh1
Yi5jb20vZ251dGxzL2dudXRscy9ibG9iL21hc3Rlci9saWIvcGtpeC5hc24KPgo+IFRoZSBHTlVU
TFMgbGljZW5zZSBpcyBMR1BMdjIuMSssIHdoaWNoIGlzIEdQTHYzIGNvbXBhdGlibGUsIGFsbG93
aW5nCj4gdXMgdG8gaW1wb3J0IGl0IHdpdGhvdXQgaXNzdWUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBE
YW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBL
dXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogQXZuaXNoIENob3Vo
YW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFu
aWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
