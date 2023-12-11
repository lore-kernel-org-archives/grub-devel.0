Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F339AC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 18:46:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rClHk-0006Vb-LT; Mon, 11 Dec 2023 13:45:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rClHG-0006Tu-HV
 for grub-devel@gnu.org; Mon, 11 Dec 2023 13:45:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rClHC-0001KN-6S
 for grub-devel@gnu.org; Mon, 11 Dec 2023 13:45:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58622 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2210987AbjLKSpG (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 Dec 2023 19:45:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 Dec 2023 19:45:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org, Bernhard Wiedemann <bwiedemann@suse.com>
Subject: Re: Improving grub-mkstandalone for reproducible build
Message-ID: <20231211184505.jut4pil5psdflfbs@tomti.i.net-space.pl>
References: <20231206040517.13234-1-mchang@suse.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231206040517.13234-1-mchang@suse.com>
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

T24gV2VkLCBEZWMgMDYsIDIwMjMgYXQgMTE6NDI6MDJBTSArMDgwMCwgTWljaGFlbCBDaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBFbmNsb3NlZCBpcyB0aGUgZGVzY3JpcHRpb24gZnJvbSBv
cGVuU1VTRSBidWd6aWxsYSBlbnRyeToKPgo+IFdoaWxlIHdvcmtpbmcgb24gcmVwcm9kdWNpYmxl
IGJ1aWxkcyBmb3Igb3BlblNVU0UsIEkgZm91bmQgdGhhdCBvdXIKPiBncnViMiBwYWNrYWdlJ3Mg
L3Vzci9zaGFyZS9ncnViMi94ODZfNjQteGVuL2dydWIueGVuIHZhcmllcyBhY3Jvc3MKPiBidWls
ZHMuCj4KPiBJIGlkZW50aWZpZWQgMiBpc3N1ZXM6IFRoZSB0YXIgY29udGFpbnMgY2hhbmdpbmcg
KG9jdGFsKSBtdGltZSB2YWx1ZXMuCj4gVGhlIHRhciBzdG9yZXMgZmlsZXMgaW4gcmFuZG9tIGZp
bGVzeXN0ZW0gcmVhZGRpciBvcmRlci4KPgo+IFRoZSBmaXJzdCBpc3N1ZSBwcm9kdWNlcyBzdWNo
IGRpZmZzOgo+IC0tLSBvbGQgL3Vzci9zaGFyZS9ncnViMi94ODZfNjQteGVuL2dydWIueGVuIChv
YmpkdW1wKQo+ICsrKyBuZXcgL3Vzci9zaGFyZS9ncnViMi94ODZfNjQteGVuL2dydWIueGVuIChv
YmpkdW1wKQo+IEBAIC00ODk2LDcgKzQ4OTYsNyBAQAo+ICAgMDEzMTlmIDAwMDAwMDAwIDMwMzAz
MDMwIDM2MzAzMDAwIDMwMzAzMDMxICAuLi4uMDAwMDYwMC4wMDAxCj4gICAwMTMxYWYgMzczNTMw
MDAgMzAzMDMwMzEgMzczNTMwMDAgMzAzMDMwMzAgIDc1MC4wMDAxNzUwLjAwMDAKPiAgIDAxMzFi
ZiAzMDMwMzAzMyAzNDM1MzAwMCAzMTM0MzUzMyAzMTMyMzAzNSAgMDAwMzQ1MC4xNDUzMTIwNQo+
IC0gMDEzMWNmIDM1MzAzMzAwIDMwMzAzMTM1IDMwMzEzMzIwIDMwMDAwMDAwICA1MDMuMDAxNTAx
MyAwLi4uCj4gKyAwMTMxY2YgMzYzMTMyMDAgMzAzMDMxMzUgMzAzMTM0MjAgMzAwMDAwMDAgIDYx
Mi4wMDE1MDE0IDAuLi4KPiAgIDAxMzFkZiAwMDAwMDAwMCAwMDAwMDAwMCAwMDAwMDAwMCAwMDAw
MDAwMCAgLi4uLi4uLi4uLi4uLi4uLgo+ICAgMDEzMWVmIDAwMDAwMDAwIDAwMDAwMDAwIDAwMDAw
MDAwIDAwMDAwMDAwICAuLi4uLi4uLi4uLi4uLi4uCj4KPgo+IGFuZCB0aGUgc2Vjb25kIGlzc3Vl
IHByb2R1Y2VkIHRoaXMgZGlmZjoKPiAgIDAxMzExZiAwMDAwMDAwMCAwMDAwMDAwMCAwMTAwMDAw
MCAwMDAwMDAwMCAgLi4uLi4uLi4uLi4uLi4uLgo+ICAgMDEzMTJmIDAwMDAwMDAwIDAwMDAwMDAw
IDAxMDAwMDAwIDA4YjQyNjAwICAuLi4uLi4uLi4uLi4uLiYuCj4gICAwMTMxM2YgNjI2ZjZmNzQg
MmY2NzcyNzUgNjIyZjc4MzggMzY1ZjM2MzQgIGJvb3QvZ3J1Yi94ODZfNjQKPiAtIDAxMzE0ZiAy
ZDc4NjU2ZSAyZjY0Njk3MyA2YjJlNmQ2ZiA2NDAwMDAwMCAgLXhlbi9kaXNrLm1vZC4uLgo+ICsg
MDEzMTRmIDJkNzg2NTZlIDJmNmM3Mzc4IDY1NmUyZTZkIDZmNjQwMDAwICAteGVuL2xzeGVuLm1v
ZC4uCj4gICAwMTMxNWYgMDAwMDAwMDAgMDAwMDAwMDAgMDAwMDAwMDAgMDAwMDAwMDAgIC4uLi4u
Li4uLi4uLi4uLi4KPgo+IFRoZSBzZWNvbmQgaXNzdWUgcHJvYmFibHkgY29tZXMgZnJvbSBncnVi
X3V0aWxfZmRfcmVhZGRpciB0aGF0IHdvdWxkCj4gbmVlZCB0byBjb2xsZWN0K3NvcnQgZW50cmll
cyBiZWZvcmUgZnVydGhlciBwcm9jZXNzaW5nLgo+Cj4gRnVydGhlcm1vcmUsIGJvdGggcGF0Y2hl
cyB3ZXJlIGRldmVsb3BlZCB0byBhZGRyZXNzIHRoZSBhZm9yZW1lbnRpb25lZAo+IGlzc3VlcyBp
bmRpdmlkdWFsbHkuIFdlIGhvcGUgdG8gY29udHJpYnV0ZSB0aGVtIHRvIHVwc3RyZWFtIGlmIHRo
ZQo+IGVuaGFuY2VtZW50IHNvdW5kcyBhcHBlYWxpbmcgdG8gb3RoZXJzIGFzIHdlbGwuCj4KPiBU
aGFua3MuCj4KPiBNaWNoYWVsIENoYW5nICgyKToKPiAgIG1rc3RhbmRhbG9uZTogZW5zdXJlIHN0
YWJsZSB0aW1lc3RhbXBzIGZvciBnZW5lcmF0ZWQgaW1hZ2VzCj4gICBta3N0YW5kYWxvbmU6IGVu
c3VyZSBkZXRlcm1pbmlzdGljIHRhciBmaWxlIGNyZWF0aW9uIGJ5IHNvcnRpbmcKPiAgICAgY29u
dGVudHMKCkZvciBib3RoIHBhdGNoZXMgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+Li4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
