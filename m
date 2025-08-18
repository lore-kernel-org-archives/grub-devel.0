Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46796CA0EE4
	for <grub-devel@archiver.kernel.org>; Mon, 18 Aug 2025 15:52:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uo2A8-0006xZ-O3; Mon, 18 Aug 2025 11:52:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uo2A7-0006xQ-AX
 for grub-devel@gnu.org; Mon, 18 Aug 2025 11:52:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uo2A5-0006mB-NY
 for grub-devel@gnu.org; Mon, 18 Aug 2025 11:52:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52762 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2270817AblHRPwj (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Aug 2025 17:52:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Aug 2025 17:52:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: arraybolt3@gmail.com
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v5 3/3] kern/xen: Add Xen command line parsing
Message-ID: <20250818155237.rj6alei6vydwjfyp@tomti.i.net-space.pl>
References: <20250814013645.2488043-1-arraybolt3@gmail.com>
 <20250814013645.2488043-4-arraybolt3@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250814013645.2488043-4-arraybolt3@gmail.com>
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

T24gV2VkLCBBdWcgMTMsIDIwMjUgYXQgMDg6MzY6NDVQTSAtMDUwMCwgYXJyYXlib2x0M0BnbWFp
bC5jb20gd3JvdGU6Cj4gRnJvbTogQWFyb24gUmFpbmJvbHQgPGFycmF5Ym9sdDNAZ21haWwuY29t
Pgo+Cj4gWGVuIHRyYWRpdGlvbmFsbHkgYWxsb3dzIGN1c3RvbWl6aW5nIGd1ZXN0IGJlaGF2aW9y
IGJ5IHBhc3NpbmcgYXJndW1lbnRzCj4gdG8gdGhlIFZNIGtlcm5lbCB2aWEgdGhlIGtlcm5lbCBj
b21tYW5kIGxpbmUuIFRoaXMgaXMgbm8gbG9uZ2VyIHBvc3NpYmxlCj4gd2hlbiB1c2luZyBHUlVC
IHdpdGggWGVuLCBhcyB0aGUga2VybmVsIGNvbW1hbmQgbGluZSBpcyBkZWNpZGVkIGJ5IHRoZQo+
IEdSVUIgY29uZmlndXJhdGlvbiBmaWxlIHdpdGhpbiB0aGUgZ3Vlc3QsIG5vdCBkYXRhIHBhc3Nl
ZCB0byB0aGUgZ3Vlc3QKPiBieSBYZW4uCj4KPiBUbyB3b3JrIGFyb3VuZCB0aGlzIGxpbWl0YXRp
b24sIGVuYWJsZSBHUlVCIHRvIHBhcnNlIGEgY29tbWFuZCBsaW5lCj4gcGFzc2VkIHRvIGl0IGJ5
IFhlbiwgYW5kIGV4cG9zZSBkYXRhIGZyb20gdGhlIGNvbW1hbmQgbGluZSB0byB0aGUgR1JVQgo+
IGNvbmZpZ3VyYXRpb24gYXMgZW52aXJvbm1lbnQgdmFyaWFibGVzLiBUaGVzZSB2YXJpYWJsZXMg
Y2FuIGJlIHVzZWQgaW4KPiB0aGUgR1JVQiBjb25maWd1cmF0aW9uIGZvciBhbnkgZGVzaXJlZCBw
dXJwb3NlLCBzdWNoIGFzIGV4dGVuZGluZyB0aGUKPiBrZXJuZWwgY29tbWFuZCBsaW5lIHBhc3Nl
ZCB0byB0aGUgZ3Vlc3QuIFRoZSBjb21tYW5kIGxpbmUgZm9ybWF0IGlzCj4gaW5zcGlyZWQgYnkg
dGhlIExpbnV4IGtlcm5lbCdzIGNvbW1hbmQgbGluZSBmb3JtYXQuCj4KPiBUbyByZWR1Y2UgdGhl
IHJpc2sgb2YgbWlzdXNlLCBhYnVzZSwgb3IgYWNjaWRlbnRzIGluIHByb2R1Y3Rpb24sIHRoZQo+
IGNvbW1hbmQgbGluZSB3aWxsIG9ubHkgYmUgcGFyc2VkIGlmIGl0IGNvbnNpc3RzIGVudGlyZWx5
IG9mIDctYml0IEFTQ0lJCj4gY2hhcmFjdGVycywgb25seSBhbHBoYWJldGljYWwgY2hhcmFjdGVy
cyBhbmQgdW5kZXJzY29yZXMgYXJlIHBlcm1pdHRlZAo+IGluIHZhcmlhYmxlIG5hbWVzLCBhbmQg
YWxsIHZhcmlhYmxlIG5hbWVzIG11c3Qgc3RhcnQgd2l0aCB0aGUgc3RyaW5nCj4gInhlbl9ncnVi
X2Vudl8iLiBUaGlzIGFsc28gYWxsb3dzIHJvb20gZm9yIGV4cGFuZGluZyB0aGUgY29tbWFuZCBs
aW5lCj4gYXJndW1lbnRzIGFjY2VwdGVkIGJ5IEdSVUIgaW4gdGhlIGZ1dHVyZSwgc2hvdWxkIG90
aGVyIGFyZ3VtZW50cyBlbmQgdXAKPiBiZWNvbWluZyBkZXNpcmFibGUgaW4gdGhlIGZ1dHVyZS4K
Pgo+IFNpZ25lZC1vZmYtYnk6IEFhcm9uIFJhaW5ib2x0IDxhcnJheWJvbHQzQGdtYWlsLmNvbT4K
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKLi4u
IGJ1dCB0d28gbml0cyBiZWxvdy4uLgoKPiArICAgICAgZWxzZSBpZiAoaXNfa2V5X3NhZmUgKHBz
LmN1cnJlbnRfd29yZCwgcHMuY3VycmVudF93b3JkX2xlbiAtIDEpID09IHRydWUpCj4gKyAgICAg
ICAgewo+ICsgICAgICAgICAgcGFyYW1fZGljdF9wb3MgPSBwYXJhbV9kaWN0X2xlbisrOwo+ICsg
ICAgICAgICAgcGFyYW1fa2V5c1twYXJhbV9kaWN0X3Bvc10gPSBncnViX21hbGxvYyAocHMuY3Vy
cmVudF93b3JkX2xlbik7Cj4gKyAgICAgICAgICBpZiAocGFyYW1fa2V5cyA9PSBOVUxMKQo+ICsg
ICAgICAgICAgICBnb3RvIGNsZWFudXBfbWFpbjsKPiArICAgICAgICAgIHBhcmFtX3ZhbHNbcGFy
YW1fZGljdF9wb3NdID0gZ3J1Yl9tYWxsb2MgKDIpOwoKZ3J1Yl96YWxsb2MoKQoKPiArICAgICAg
ICAgIGlmIChwYXJhbV92YWxzID09IE5VTEwpCj4gKyAgICAgICAgICAgIGdvdG8gY2xlYW51cF9t
YWluOwo+ICsKPiArICAgICAgICAgIGdydWJfc3RybmNweSAocGFyYW1fa2V5c1twYXJhbV9kaWN0
X3Bvc10sIHBzLmN1cnJlbnRfd29yZCwKPiArCQkJcHMuY3VycmVudF93b3JkX2xlbik7Cj4gKyAg
ICAgICAgICBpZiAocGFyYW1fa2V5c1twYXJhbV9kaWN0X3Bvc11bcHMuY3VycmVudF93b3JkX2xl
biAtIDFdICE9ICdcMCcgKQo+ICsgICAgICAgICAgICBncnViX2ZhdGFsICgiTlVMIHRlcm1pbmF0
b3IgbWlzc2luZyBmcm9tIGtleSBkdXJpbmcgWGVuIGNtZGxpbmUgcGFyc2luZyIpOwo+ICsgICAg
ICAgICAgZ3J1Yl9zdHJjcHkgKHBhcmFtX3ZhbHNbcGFyYW1fZGljdF9wb3NdLCAiMSIpOwoKKnBh
cmFtX3ZhbHNbcGFyYW1fZGljdF9wb3NdID0gJzEnOwoKSSBjYW4gZml4IHRoZXNlIHR3byBpc3N1
ZXMgZm9yIHlvdSBiZWZvcmUgcHVzaC4uLgoKSWYgSSBkbyBub3QgaGVhciBhbnkgb2JqZWN0aW9u
cyBmcm9tIFhlbiBjb21tdW5pdHkgaW4gYSB3ZWVrIG9yCnNvIEkgd2lsbCBwdXNoIHRoaXMgcGF0
Y2ggaW50byBHUlVCIHVwc3RyZWFtIGdpdCByZXBvLgoKQW55d2F5LCB0aGFuayB5b3UgZm9yIGRv
aW5nIHRoaXMgd29yayEKCkRhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
