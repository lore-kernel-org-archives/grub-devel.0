Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C3C9C36010
	for <grub-devel@archiver.kernel.org>; Fri,  4 Apr 2025 16:27:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0jsb-00008z-UW; Fri, 04 Apr 2025 12:26:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0jsU-00006Z-79
 for grub-devel@gnu.org; Fri, 04 Apr 2025 12:26:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u0jsL-0006Q3-SJ
 for grub-devel@gnu.org; Fri, 04 Apr 2025 12:26:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35056 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2252594AblDDQ0b (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Apr 2025 18:26:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Apr 2025 18:26:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Colp <patrick.colp@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/1] include/grub/i386/linux: Update
 linux_kernel_params to match upstream
Message-ID: <20250404162629.2ohpenus3whzurv6@tomti.i.net-space.pl>
References: <20250403210545.203176-1-patrick.colp@oracle.com>
 <20250403210545.203176-2-patrick.colp@oracle.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250403210545.203176-2-patrick.colp@oracle.com>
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

T24gVGh1LCBBcHIgMDMsIDIwMjUgYXQgMDI6MDQ6MTFQTSAtMDcwMCwgUGF0cmljayBDb2xwIHZp
YSBHcnViLWRldmVsIHdyb3RlOgo+IFVwZGF0ZSBsaW51eF9rZXJuZWxfcGFyYW1zIHRvIG1hdGNo
IHRoZSBsYXRlc3QgdXBzdHJlYW0gKHY2LjEzLjc3KQoKcy83Ny83LwoKPiB2ZXJzaW9uIG9mIGJv
b3RfcGFyYW1zLiBSZWZhY3RvciBtb3N0IHRoaW5ncyBvdXQgaW50byBzdHJ1Y3RzLCBhcyB0aGUK
PiBMaW51eCBrZXJuZWwgZG9lcy4KPgo+ICJlZGlkX2luZm8iIHNob3VsZCBiZSBhIHN0cnVjdCB3
aXRoICJ1bnNpZ25lZCBjaGFyIGR1bW15WzEyOF0iIGFuZAo+ICJlZmlfaW5mbyIgc2hvdWxkIGJl
IGEgc3RydWN0IGFzIHdlbGwsIHN0YXJ0aW5nIGF0IDB4MWMwLiBIb3dldmVyLCBmb3IKPiBiYWNr
d2FyZHMgY29tcGF0aWJpbGl0eSwgR1JVQiBjYW4gaGF2ZSAiZWZpX3N5c3RlbV90YWJsZSIgYXQg
MHgxYjggYW5kCgpzL2VmaV9zeXN0ZW1fdGFibGUvZWZpX3N5c3RhYi8KCj4gcGFkZGluZyBhdCAw
eDFiYyAob3IgcGFkZGluZyBhdCBib3RoIHNwb3RzKS4gVGhpcyBjdXRzIGludG8gdGhlIGVuZCBv
Zgo+IGVkaWRfaW5mby4gTWFrZSAiZWRpZF9pbmZvIiBpbmxpbmUgYW5kIG9ubHkgbWFrZSBpdCBn
byB1cCB0byAweDFiOC4KPgo+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5j
b2xwQG9yYWNsZS5jb20+CgpPdGhlcndpc2UgcGF0Y2ggTEdUTS4uLgoKUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpJIHdpbGwgZml4IHRoZSBtaW5v
ciBpc3N1ZXMgZm9yIHlvdSBiZWZvcmUgcHVzaC4uLgoKVGhhbmsgeW91IGZvciBtYWtpbmcgdGhp
cyBsb25nIGF3YWl0ZWQgdXBkYXRlIQoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
