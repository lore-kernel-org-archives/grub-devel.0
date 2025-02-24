Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D792DC021BB
	for <grub-devel@archiver.kernel.org>; Mon, 24 Feb 2025 15:02:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmZxp-0006TU-Qc; Mon, 24 Feb 2025 10:01:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmZxk-0006SP-9d
 for grub-devel@gnu.org; Mon, 24 Feb 2025 10:01:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmZxh-0002DC-IW
 for grub-devel@gnu.org; Mon, 24 Feb 2025 10:01:40 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57824 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2205551AblBXPBb (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 24 Feb 2025 16:01:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 24 Feb 2025 16:01:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Pascal Hambourg <pascal@plouf.fr.eu.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 RESEND] util/grub.d/30_os-prober.in: Fix
 GRUB_OS_PROBER_SKIP_LIST for non-EFI
Message-ID: <20250224150130.dvcy4sti2cpxqiix@tomti.i.net-space.pl>
References: <e79d1d16-0ebb-4bb0-97be-eb6a9f7deeb8@plouf.fr.eu.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e79d1d16-0ebb-4bb0-97be-eb6a9f7deeb8@plouf.fr.eu.org>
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

T24gRnJpLCBGZWIgMjEsIDIwMjUgYXQgMTI6MjA6MjhQTSArMDEwMCwgUGFzY2FsIEhhbWJvdXJn
IHdyb3RlOgo+IEdSVUIgZG9jdW1lbnRhdGlvbiBzdGF0ZXM6Cj4KPiDigJhHUlVCX09TX1BST0JF
Ul9TS0lQX0xJU1TigJkKPiAgIExpc3Qgb2Ygc3BhY2Utc2VwYXJhdGVkIEZTIFVVSURzIG9mIGZp
bGVzeXN0ZW1zIHRvIGJlIGlnbm9yZWQgZnJvbQo+ICAgb3MtcHJvYmVyIG91dHB1dC4gRm9yIGVm
aSBjaGFpbmxvYWRlcnMgaXTigJlzIDxVVUlEPkA8RUZJIEZJTEU+Cj4KPiBCdXQgdGhlIGFjdHVh
bCBiZWhhdmlvdXIgZG9lcyBub3QgbWF0Y2ggdGhpcyBkZXNjcmlwdGlvbi4KPgo+ICAgR1JVQl9P
U19QUk9CRVJfU0tJUF9MSVNUPSI8VVVJRD4iCj4KPiBkb2VzIG5vdGhpbmcuIEluIG9yZGVyIHRv
IHNraXAgbm9uLUVGSSBib290bG9hZGVycywgeW91IG11c3Qgc2V0Cj4KPiAgIEdSVUJfT1NfUFJP
QkVSX1NLSVBfTElTVD0iPFVVSUQ+QDxERVZJQ0U+Igo+Cj4gd2hpY2ggaXMgYm90aCBhYnN1cmQg
KDxVVUlEPiBhbmQgPERFVklDRT4gYXJlIHJlZHVuZGFudCkgYW5kIHdyb25nCj4gKDxERVZJQ0U+
IHN1Y2ggYXMgL2Rldi9zZCogbWF5IG5vdCBiZSBwZXJzaXN0ZW50IGFjcm9zcyBib290cykuCj4K
PiBBbHNvLCBhbnkgbm9uLXdvcmQgY2hhcmFjdGVyIGlzIGFjY2VwdGVkIGFzIGEgc2VwYXJhdG9y
LCBpbmNsdWRpbmcKPiAnLScgYW5kICdAJyB3aGljaCBtYXkgYmUgcHJlc2VudCBpbiBVVUlEcy4g
VGhpcyBjYW4gY2F1c2UgZmFsc2UKPiBwb3NpdGl2ZXMgYmVjYXVzZSBvZiBwYXJ0aWFsIFVVSUQg
bWF0Y2guCj4KPiBUaGlzIHBhdGNoIGZpeGVzIHRoZXNlIGZsYXdzIHdoaWxlIHJldGFpbmluZyBz
b21lIGJhY2t3YXJkCj4gY29tcGF0aWJpbGl0eSB3aXRoIHByZXZpb3VzIGJlaGF2aW91ciB3aGlj
aCBtYXkgYmUgZXhwZWN0ZWQgYnkKPiBleGlzdGluZyBzZXR1cHM6Cj4gLSBhbHNvIGFjY2VwdCA8
VVVJRD5AL2Rldi8qICh3aXRoIHdhcm5pbmcpIGZvciBub24tRUZJIGJvb3Rsb2FkZXJzCj4gLSBh
bHNvIGFjY2VwdCBjb21tYSBhbmQgc2VtaWNvbG9uIGFzIHNlcGFyYXRvcgo+Cj4gRml4ZXM6IDU1
ZTcwNmM5IChBZGQgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUIHRvIHNlbGVjdGl2ZWx5IHNraXBw
aW5nIHN5c3RlbXMpCj4gU2lnbmVkLW9mZi1ieTogUGFzY2FsIEhhbWJvdXJnIDxwYXNjYWxAcGxv
dWYuZnIuZXUub3JnPgoKUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
