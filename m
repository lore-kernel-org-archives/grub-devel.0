Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6FEA8C54E90
	for <grub-devel@archiver.kernel.org>; Thu, 22 May 2025 18:23:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIAa6-0004tm-8q; Thu, 22 May 2025 14:23:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uIAa2-0004tU-9b
 for grub-devel@gnu.org; Thu, 22 May 2025 14:23:46 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1uIAa0-0007Fg-Nc
 for grub-devel@gnu.org; Thu, 22 May 2025 14:23:46 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42372 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998344AblEVSXl (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 May 2025 20:23:41 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 May 2025 20:23:40 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com
Subject: Re: [PATCH v2 04/21] dl: provide a fake grub_dl_set_persistent for
 the emu target
Message-ID: <20250522182340.33722fwknw7vrsyr@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-5-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250326193242.703506-5-sudhakar@linux.ibm.com>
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDE6MDI6MjVBTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IEZyb206IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+Cj4gVHJ5
aW5nIHRvIHN0YXJ0IGdydWItZW11IHdpdGggYSBtb2R1bGUgdGhhdCBjYWxscyBncnViX2RsX3Nl
dF9wZXJzaXN0ZW50Cj4gd2lsbCBjcmFzaCBiZWNhdXNlIGdydWItZW11IGZha2VzIG1vZHVsZXMg
YW5kIHBhc3NlcyBOVUxMIHRvIHRoZSBtb2R1bGUKPiBpbml0IGZ1bmN0aW9uLgo+Cj4gUHJvdmlk
ZSBhbiBlbXB0eSBmdW5jdGlvbiBmb3IgdGhlIGVtdSBjYXNlLgo+Cj4gRml4ZXM6IGVlNzgwOGUy
MTk3YyAoZGw6IEFkZCBzdXBwb3J0IGZvciBwZXJzaXN0ZW50IG1vZHVsZXMpCj4gU2lnbmVkLW9m
Zi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBT
dGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IEF2bmlz
aCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgaW5jbHVkZS9ncnViL2Rs
LmggfCAxMSArKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKQo+
Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9kbC5oIGIvaW5jbHVkZS9ncnViL2RsLmgKPiBp
bmRleCA4NDUwOWM1YzEuLjQzZTQxMWZlZiAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvZGwu
aAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9kbC5oCj4gQEAgLTI0MiwxMSArMjQyLDIyIEBAIGdydWJf
ZGxfZ2V0IChjb25zdCBjaGFyICpuYW1lKQo+ICAgIHJldHVybiAwOwo+ICB9Cj4KPiArI2lmZGVm
IEdSVUJfTUFDSElORV9FTVUKPiArLyoKPiArICogVW5kZXIgZ3J1Yi1lbXUsIG1vZHVsZXMgYXJl
IGZha2VkIGFuZCBOVUxMIGlzIHBhc3NlZCB0byBHUlVCX01PRF9JTklULgo+ICsgKiBTbyB3ZSBm
YWtlIHRoaXMgb3V0IHRvIGF2b2lkIGEgTlVMTCBkZXJlZi4KPiArICovCj4gK3N0YXRpYyBpbmxp
bmUgdm9pZAo+ICtncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kIF9fYXR0cmli
dXRlX18oKHVudXNlZCkpKQo+ICt7Cj4gK30KPiArI2Vsc2UKPiAgc3RhdGljIGlubGluZSB2b2lk
Cj4gIGdydWJfZGxfc2V0X3BlcnNpc3RlbnQgKGdydWJfZGxfdCBtb2QpCj4gIHsKPiAgICBtb2Qt
PnBlcnNpc3RlbnQgPSAxOwo+ICB9Cj4gKyNlbmRpZgo+Cj4gIHN0YXRpYyBpbmxpbmUgaW50Cj4g
IGdydWJfZGxfaXNfcGVyc2lzdGVudCAoZ3J1Yl9kbF90IG1vZCkKCllvdSB3aWxsIGhhdmUgdGhl
IHNhbWUgcHJvYmxlbSB3aXRoIHRoaXMgZnVuY3Rpb24uLi4KCkRhbmllbAoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
