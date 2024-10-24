Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 686FCCE8E9B
	for <grub-devel@archiver.kernel.org>; Thu, 24 Oct 2024 17:27:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t41c1-000715-KC; Thu, 24 Oct 2024 13:27:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t41bx-00070q-6V
 for grub-devel@gnu.org; Thu, 24 Oct 2024 13:27:01 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1t41bv-0006rR-Hd
 for grub-devel@gnu.org; Thu, 24 Oct 2024 13:27:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39042 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2248360AbkJXR05 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Oct 2024 19:26:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Oct 2024 19:26:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Adam Williamson <awilliam@redhat.com>
Cc: grub-devel@gnu.org, benh@kernel.crashing.org, nfrayer@redhat.com
Subject: Re: [PATCH v2] Re-order grub_serial_find to fix default to com0 on
 some platforms
Message-ID: <20241024172655.qupz2dofs2tphtib@tomti.i.net-space.pl>
References: <7b48fa69551a4819c2e174dd5a8da532c70399fe.camel@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7b48fa69551a4819c2e174dd5a8da532c70399fe.camel@redhat.com>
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

T24gV2VkLCBPY3QgMTYsIDIwMjQgYXQgMTA6MDk6MzBBTSAtMDcwMCwgQWRhbSBXaWxsaWFtc29u
IHdyb3RlOgo+IDdiMTkyZWM0YyByZWppZ2dlZCB0aGUgc2VyaWFsIHBvcnQgZGV0ZWN0aW9uIGNv
ZGUgd2hlbiBubyBwb3J0Cj4gaXMgZXhwbGljaXRseSBzcGVjaWZpZWQuIEJlZm9yZSA3YjE5MmVj
NGMgd2UgZGlkCj4gZ3J1Yl9zZXJpYWxfZmluZCAoImNvbTAiKSBpbiB0aGlzIGNhc2UsIHdoaWNo
IG9uICphbnkqIHBsYXRmb3JtCj4gd291bGQgcmV0dXJuIGEgcG9ydCBjYWxsZWQgImNvbTAiIGlm
IG9uZSB3YXMgZm91bmQuIDdiMTkyZWM0Ywo+IGNoYW5nZWQgdGhpcyBzbyB3ZSBkbyBncnViX3Nl
cmlhbF9maW5kICgiYXV0byIpLCBhbmQgYWRkZWQgYQo+IGJsb2NrIHRvIGhhbmRsZSB0aGUgImF1
dG8iIHN0cmluZyB3aGljaCB0cmllcyB0byBkZXRlY3QgYSBwb3J0Cj4gZnJvbSB0aGUgU1BDUiBi
eSBjYWxsaW5nIGdydWJfbnM4MjUwX3NwY3JfaW5pdCAoKSwgdGhlbiBmYWxscwo+IHRocm91Z2gg
dG8gY29tMCBpZiB0aGF0IGRvZXNuJ3Qgd29yay4KPgo+IEhvd2V2ZXIsIHRoYXQgYmxvY2sgd2Fz
IHBsYWNlZCBzdWNoIHRoYXQgaXQgd2FzIHdyYXBwZWQgaW4gdHdvCj4gaWZkZWZzIHRoYXQgbGlt
aXQgaXRzIHNjb3BlLiBUaGlzIG1lYW5zIHRoYXQgd2Ugd291bGQgbm8gbG9uZ2VyCj4gZGVmYXVs
dCB0byBjb20wIHVubGVzcyB0aGUgcmVxdWlyZW1lbnRzIG9mICpib3RoKiBpZmRlZnMgYXJlIG1l
dC4KPgo+IFRvIGZpeCB0aGlzLCBtb3ZlIHRoZSBoYW5kbGluZyBvZiAiYXV0byIgdXAgdG8gaGFw
cGVuIGZpcnN0LAo+IGJlZm9yZSB0aGUgaWZkZWYgYXJvdW5kICJwb3J0IiBoYW5kbGluZyBraWNr
cyBpbi4gSWYgd2UgZG9uJ3QKPiBmaW5kIGFuIFNQQ1IsIGNoYW5nZSB0aGUgbmFtZSB0byAiY29t
MCIsIHNvIGl0IHdpbGwgYmUgaGFuZGxlZAo+IGJ5IHRoZSBleGlzdGluZyAiZXhhY3QgbWF0Y2gg
YnkgbmFtZSIgYmxvY2sgdGhhdCBjb21lcyBuZXh0LAo+IGp1c3QgYXMgaXQgd2FzIGJlZm9yZSA3
YjE5MmVjNGMuIEluIHRoZSBoYW5kbGluZyBvZiAiYXV0byIsIGhhdmUKPiB0aGUgaWZkZWYgdGhh
dCBpcyBtZWFudCB0byBibG9jayBncnViX25zODI1MF9zcGNyX2luaXQgb24KPiBpbmFwcHJvcHJp
YXRlIHBsYXRmb3JtcyAqb25seSogd3JhcCB0aGF0IGNhbGwsIG5vdCAqYWxzbyogd3JhcAo+IHRo
ZSBmYWxsYmFjayB0byBjb20wLgo+Cj4gU2lnbmVkLW9mZi1ieTogQWRhbSBXaWxsaWFtc29uIDxh
d2lsbGlhbUByZWRoYXQuY29tPgoKSXQgc2VlbXMgdG8gbWUgdGhpcyBwYXRjaCBpcyBub3QgYmFz
ZWQgb24gbGF0ZXN0IHVwc3RyZWFtIG1hc3Rlci4KUGxlYXNlIHJlYmFzZSBhbmQgcmVzZW5kLi4u
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
