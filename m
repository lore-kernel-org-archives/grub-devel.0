Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47B59D2A52F
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 16:20:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t16kO-0002Mh-34; Wed, 16 Oct 2024 12:19:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t16kM-0002MS-ED
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:19:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t16kK-0006Ur-Tm
 for grub-devel@gnu.org; Wed, 16 Oct 2024 12:19:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49268 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2247094AbkJPQTe (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 16 Oct 2024 18:19:34 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 16 Oct 2024 18:19:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Gary Lin <glin@suse.com>
Cc: grub-devel@gnu.org, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>, Fabian Vogt <fvogt@suse.com>
Subject: Re: [PATCH v19 29/33] diskfilter: look up cryptodisk devices first
Message-ID: <20241016161933.gq35j72pzxiqvvtq@tomti.i.net-space.pl>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-30-glin@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240906091125.11570-30-glin@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

T24gRnJpLCBTZXAgMDYsIDIwMjQgYXQgMDU6MTE6MjFQTSArMDgwMCwgR2FyeSBMaW4gdmlhIEdy
dWItZGV2ZWwgd3JvdGU6Cj4gV2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBN
IDIuMCwgdGhlIHR5cGljYWwgZ3J1Yi5jZmcgbWF5Cj4gbG9vayBsaWtlIHRoaXM6Cj4KPiAgIHRw
bTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tdHBtMmtleT0oaGQwLGdwdDEpL2Jvb3QvZ3J1YjIvc2Vh
bGVkLnRwbQoKcy9ncnViMi9ncnViLwoKPiAgIGNyeXB0b21vdW50IC11IDxQQVJULVVVSUQ+IC1Q
IHRwbTIKPiAgIHNlYXJjaCAtLWZzLXV1aWQgLS1zZXQ9cm9vdCA8RlMtVVVJRD4KPgo+IFNpbmNl
IHRoZSBkaXNrIHNlYXJjaCBvcmRlciBpcyBiYXNlZCBvbiB0aGUgb3JkZXIgb2YgbW9kdWxlIGxv
YWRpbmcsIHRoZQo+IGF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGgg
dGhlIHNhbWUgRlMtVVVJRCByb290IHRvCj4gdHJpY2sgZ3J1YjIgdG8gYm9vdCBpbnRvIHRoZSBt
YWxpY2lvdXMgcm9vdCBhbmQgZnVydGhlciBkdW1wIG1lbW9yeSB0bwoKcy9ncnViMi9HUlVCLyBh
bmQgYmVsb3cgcGxlYXNlLi4uCgo+IHN0ZWFsIHRoZSB1bnNlYWxlZCBrZXkuCj4KPiBEbyBkZWZl
bmQgYWdhaW5zdCBzdWNoIGFuIGF0dGFjaywgd2UgY2FuIHNwZWNpZnkgdGhlIGhpbnQgcHJvdmlk
ZWQgYnkKPiAnZ3J1Yi1wcm9iZScgdG8gc2VhcmNoIHRoZSBlbmNyeXB0ZWQgcGFydGl0aW9uIGZp
cnN0Ogo+Cj4gc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IC0taGludD0nY3J5cHRvdXVpZC88
UEFSVC1VVUlEPicgPEZTLVVVSUQ+Cj4KPiBIb3dldmVyLCBmb3IgTFZNIG9uIGFuIGVuY3J5cHRl
ZCBwYXJ0aXRpb24sIHRoZSBzZWFyY2ggaGludCBwcm92aWRlZCBieQo+ICdncnViLXByb2JlJyBp
czoKPgo+ICAgLS1oaW50PSdsdm1pZC88VkctVVVJRD4vPExWLVVVSUQ+Jwo+Cj4gSXQgZG9lc24n
dCBndWFyYW50ZWUgdG8gbG9vayB1cCB0aGUgbG9naWNhbCB2b2x1bWUgZnJvbSB0aGUgZW5jcnlw
dGVkCj4gcGFydGl0aW9uLCBzbyB0aGUgYXR0YWNrZXIgbWF5IGhhdmUgdGhlIGNoYW5jZSB0byBm
b29sIGdydWIyIHRvIGJvb3QKPiBpbnRvIHRoZSBtYWxpY2lvdXMgZGlzay4KPgo+IFRvIG1pbmlt
aXplIHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmlj
ZSBzZWFyY2gKPiBpbiBkaXNrZmlsdGVyIHRvIGxvb2sgdXAgY3J5cHRvZGlzayBkZXZpY2VzIGZp
cnN0IGFuZCB0aGVuIG90aGVycywgc28KPiB0aGF0IHRoZSBhdXRvLXVubG9ja2VkIGRpc2sgd2ls
bCBiZSBmb3VuZCBmaXJzdCwgbm90IHRoZSBhdHRhY2tlcidzIGRpc2suCj4KPiBDYzogRmFiaWFu
IFZvZ3QgPGZ2b2d0QHN1c2UuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1
c2UuY29tPgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5j
b20+CgpPdGhlcndpc2UgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
