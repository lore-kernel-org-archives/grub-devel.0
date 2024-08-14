Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54DAEC3DA4A
	for <grub-devel@archiver.kernel.org>; Wed, 14 Aug 2024 11:51:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seCWa-0005qS-AT; Wed, 14 Aug 2024 07:50:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seCWZ-0005mG-7u
 for grub-devel@gnu.org; Wed, 14 Aug 2024 07:50:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1seCWW-0002Wt-Rm
 for grub-devel@gnu.org; Wed, 14 Aug 2024 07:50:42 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33068 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2136093AbkHNLug (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 14 Aug 2024 13:50:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 14 Aug 2024 13:50:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
Message-ID: <20240814115034.wnzql2iuohb6uxfa@tomti.i.net-space.pl>
References: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
 <185630397967478553@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <185630397967478553@scdbackup.webframe.org>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gVHVlLCBBdWcgMTMsIDIwMjQgYXQgMDU6MTE6MzRQTSArMDIwMCwgVGhvbWFzIFNjaG1pdHQg
d3JvdGU6Cj4gSGksCj4KPiBpIHdyb3RlOgo+ID4gPiBGdXJ0aGVyIGRlbGV0ZSBlYWNoIGNyZWF0
ZWQgZGlyZWN0b3J5IGFzIHNvb24gYXMgdGhlIGNvbW1hbmQgb2YgaXRzCj4gPiA+IHRlc3QgY2Fz
ZSBpcyBmaW5pc2hlZC4KPiA+ID4gWy4uLl0KPiA+ID4gICAgICBta2RpciAtcCAiJFRNUERJUiIK
PiA+ID4KPiA+ID4gICAgICBvdXRwdXQ9YCIkQCIgMj4mMWAgfHwgcmVzPSQ/Cj4gPiA+ICsKPiA+
ID4gKyAgICBybWRpciAiJFRNUERJUiIKPgo+IERhbmllbCBLaXBlciB3cm90ZToKPiA+IHMvcm1k
aXIvcm0gLXJmLz8KPgo+IFRoaXMgaXMgZXF1aXZhbGVudCB0byB0aGUgcXVlc3Rpb24gd2hldGhl
ciByZW1haW5pbmcgY29udGVudCBzaGFsbCBiZQo+IHJlbW92ZWQgc2lsZW50bHkuIEluIG15IGNh
c2UgdGhlIGRpcmVjdG9yaWVzIHdlcmUgYWxsIGVtcHR5Lgo+Cj4gVGhlIHdvcmtlciBpbiBUTVBE
SVIgaXMgIEBidWlsZGRpckAvZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciAgd2hpY2ggc3RlbXMKPiBm
cm9tICB0ZXN0cy91dGlsL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIuaW4gLiBJdCBzaG93cyBvd24g
ZWZmb3J0IHRvIGxlYXZlCj4gYSBjbGVhbiBUTVBESVI6Cj4KPiAgIGNsZWFudXAoKSB7Cj4gICAg
ICAgLi4uCj4gICAgICAgaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgIiR7UkVUOi0xfSIgLWVxIDAg
XTsgdGhlbgo+ICAgICAgICAgICBybSAtcmYgIiRsdWtzdGVzdGRpciIgfHwgOgo+ICAgICAgIGZp
Cj4gICB9Cj4gICB0cmFwIGNsZWFudXAgRVhJVCBJTlQgVEVSTSBLSUxMIFFVSVQKPiAgIC4uLgo+
ICAgbHVrc3Rlc3RkaXI9ImBta3RlbXAgLWQgIiR7VE1QRElSOi0vdG1wfS8kKGJhc2VuYW1lICIk
MCIpLlhYWFhYWFhYWFgiYCIgfHwgZXhpdCAyMAo+Cj4gU2VlaW5nIHRoZSBjb25kaXRpb24gYmVm
b3JlICJybSAtcmYiLCBpIGd1ZXNzIHRlc3RzL2dydWJfY21kX2NyeXB0b21vdW50Cj4gc2hvdWxk
IHJhdGhlciBub3QgcmVtb3ZlIHRoZSBkaXJlY3RvcnkgaWYgaXQgaXMgbm90IGVtcHR5LiBBIHNt
YXJ0ZXIgd2F5Cj4gdGhhbiBsZXR0aW5nIHJtZGlyIGxvdWRseSBmYWlsIHNlZW1zIGFwcHJvcHJp
YXRlLCB0aG91Z2guCj4KPiBJZiB5b3UgYWdyZWUgdG8gbXkgYXNzZXNzbWVudCBpIHdpbGwgdHJ5
IHRvIHByb3Bvc2Ugb25lIGluIHYyLgoKT0suLi4KCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiBTZWxmIGNy
aXRpY2lzbToKPgo+IEkgaGF2ZSByZWNvZ25pemVkIG1lYW53aGlsZSB0aGF0IHRoZSBwcm9wb3Nl
ZCBnZXN0dXJlCj4KPiA+ID4gKyAgICA6ICR7VE1QRElSOj0vdG1wfQo+Cj4gc3RlbXMgZnJvbSB0
aGUgZ251bGliIHN1YmRpcmVjdG9yeSBhbmQgaXMgbm90IHRyYWRpdGlvbiBpbiB0aGUgcmVzdAo+
IG9mIHRoZSBHUlVCIGdpdCByZXBvLgo+IEdSVUIgdGVzdCB0cmFkaXRpb24gc2VlbXMgdG8gYmUg
dGVtcG9yYXJ5IGRlZmF1bHRpbmcgb2YgVE1QRElSIGxpa2UgaW4KPiBsaW5lIDE3NCBvZiB0ZXN0
cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbiA6Cj4KPiAgIGNzc2NyaXB0PWBta3RlbXAgIiR7VE1Q
RElSOi0vdG1wfS90bXAuWFhYWFhYWFhYWCJgIHx8IGV4aXQgOTkKPgo+IEluZGVlZCB0aGUgcGF0
Y2ggd291bGQgYmUgbGVzcyBuZWVkeSBvZiBhIGxlbmd0aHkgY29tbWVudCBpZiBpIHByb3Bvc2UK
PiBzb21ldGhpbmcgbGlrZSB0aGlzIHlldCB1bnRlc3RlZCBjaGFuZ2UgaW5zdGVhZDoKPgo+IC0g
ICAgVE1QRElSPSRUTVBESVIvYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiRMT0dQUkVGSVgiIHwgc2Vk
IC1lICdzLFsgL10sXyxnJyAtZSAncyw6JCwsZydgCj4gKyAgICBUTVBESVI9IiR7VE1QRElSOi0v
dG1wfSIvYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiRMT0dQUkVGSVgiIHwgc2VkIC1lICdzLFsgL10s
XyxnJyAtZSAncyw6JCwsZydgCj4KPiBJZiB5b3UgYWdyZWUgdG8gbXkgYXNzZXNzbWVudCwgaSB3
aWxsIHByb3Bvc2UgdGhpcyBpbiBwYXRjaCB2Mi4KPiAoVGVzdGVkLCBvZiBjb3Vyc2UuKQoKT0su
Li4KCkRhbmllbAoKUFMgSSBoYXZlIGZpeGVkIEdsZW5uJ3MgZW1haWwgYWRkcmVzcy4uLgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
