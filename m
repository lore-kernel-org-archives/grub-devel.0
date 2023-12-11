Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92B08C4332F
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 19:51:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCmId-0000go-Bg; Mon, 11 Dec 2023 14:50:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rCmIY-0000fA-Sk
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:50:41 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rCmIV-00046B-M8
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:50:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58664 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2207062AbjLKTub (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 Dec 2023 20:50:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 Dec 2023 20:50:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Qiumiao Zhang <zhangqiumiao1@huawei.com>
Cc: grub-devel@gnu.org, fengtao40@huawei.com, yanan@huawei.com
Subject: Re: [PATCH] commands/acpi: Fix furthering address the tables based
 upon the Entry field of XSDT
Message-ID: <20231211195030.uhp52iwm2uflje5h@tomti.i.net-space.pl>
References: <20231211092025.1672-1-zhangqiumiao1@huawei.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231211092025.1672-1-zhangqiumiao1@huawei.com>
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

T24gTW9uLCBEZWMgMTEsIDIwMjMgYXQgMDU6MjA6MjVQTSArMDgwMCwgUWl1bWlhbyBaaGFuZyB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBY2NvcmRpbmcgdG8gdGhlIEFDUEkgc3BlY2lmaWNhdGlv
biwgdGhlIEVudHJ5IGZpZWxkIG9mIFhTRFQgY29udGFpbnN0cyBhbgo+IGFycmF5IG9mIDY0LWJp
dCBwaHlzaWNhbCBhZGRyZXNzZXMgdGhhdCBwb2ludCB0byBvdGhlciBERVNDUklQVElPTl9IRUFE
RVJzLgo+IEJ1dCBlbnRyeV9wdHIgaXMgZGVmaW5lZCBhcyBhIDMyLWJpdCBwb2ludGVyLCB3aGlj
aCByZXN1bHQgaW4gbWlzdGFrZW5seQo+IHRyZWF0aW5nIGVhY2ggNjQtYml0IGxlbmd0aCBhZGRy
ZXNzIGFzIHR3byAzMi1iaXQgbGVuZ3RoIGFkZHJlc3NlcyB3aGVuCj4gaXRlcmF0aW5nIHRocm91
Z2ggdGhlIEVudHJ5IGZpZWxkIG9mIFhTRFQuCj4KPiBGaXggdGhlIGlzc3VlIGJ5IHVzaW5nIHRo
ZSBjb3JyZWN0IGFkZHJlc3MgbGVuZ3RoIGR1cmluZyB0aGUgaXRlcmF0aW9uIHByb2Nlc3MuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBRaXVtaWFvIFpoYW5nIDx6aGFuZ3FpdW1pYW8xQGh1YXdlaS5jb20+
CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4gYnV0
IEkgd2lsbCBmaXggc29tZQptaW5vciB0aGluZ3MgYmVmb3JlIHB1c2guIFRoaXMgaXMgYW4gZXhj
ZXB0aW9uIGJlY2F1c2UgaXQgd291bGQgYmUgbmljZQp0byBoYXZlIHRoaXMgcGF0Y2ggaW4gdGhl
IHJlbGVhc2UgYW5kIHdlIGFyZSBiZWhpbmQgdGhlIHNjaGVkdWxlLiBOZXh0CnRpbWUgSSB3aWxs
IGFzayB5b3UgdG8gZG8gdGhhdC4uLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
