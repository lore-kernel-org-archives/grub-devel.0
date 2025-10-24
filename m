Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B042CCD1BF
	for <grub-devel@archiver.kernel.org>; Fri, 24 Oct 2025 16:52:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vCL1G-0007ug-4v; Fri, 24 Oct 2025 12:52:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vCL1D-0007uL-Gb
 for grub-devel@gnu.org; Fri, 24 Oct 2025 12:52:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1vCL1A-0004wd-3U
 for grub-devel@gnu.org; Fri, 24 Oct 2025 12:51:58 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42510 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998669AblJXQvw (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 24 Oct 2025 18:51:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 24 Oct 2025 18:51:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 daniel.kiper@oracle.com, Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] net/tftp: Fix NULL pointer dereference in
 grub_net_udp_close()
Message-ID: <20251024165151.u2vhtgpfzpilosex@tomti.i.net-space.pl>
References: <20251017183559.3165194-1-lidong.chen@oracle.com>
 <48ADE3A5-3605-4FFA-A999-AABE6891432E@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <48ADE3A5-3605-4FFA-A999-AABE6891432E@linux.ibm.com>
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

T24gRnJpLCBPY3QgMjQsIDIwMjUgYXQgMDc6NDM6MzBQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+Cj4KPiA+IE9uIDE4IE9jdCAyMDI1LCBhdCAxMjowNeKAr0FNLCBMaWRvbmcg
Q2hlbiB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPiA+Cj4gPiBB
IE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSBjYW4gb2NjdXIgaW4gZ3J1Yl9uZXRfdWRwX2Nsb3Nl
KGRhdGEtPnNvY2spCj4gPiB3aGVuIGhhbmRsaW5nIGEgbWFsZm9ybWVkIFRGVFAgT0FDSyBwYWNr
ZXQuCj4gPgo+ID4gVGhpcyBpc3N1ZSB3YXMgZGlzY292ZXJlZCB2aWEgZnV6emluZy4gV2hlbiBh
IG1hbGZvcm1lZCBPQUNLIHBhY2tldAo+ID4gY29udGFpbnMgYW4gaW52YWxpZCBmaWxlIHNpemUg
KCJ0c2l6ZSIpIHZhbHVlLCB0ZnRwX3JlY2VpdmUoKSBkZXRlY3RzCj4gPiB0aGUgZXJyb3IgYW5k
IHNhdmVzIGl0IHZpYSBncnViX2Vycm9yX3NhdmUgKCZkYXRhLT5zYXZlX2VycikuIExhdGVyLAo+
ID4gdGZ0cF9vcGVuKCkgcmVzdG9yZXMgdGhpcyBlcnJvciBhbmQgY2FsbHMgZ3J1Yl9uZXRfdWRw
X2Nsb3NlKGRhdGEtPnNvY2spLAo+ID4gYXNzdW1pbmcgdGhlIHNvY2tldCBpcyBzdGlsbCB2YWxp
ZC4KPiA+Cj4gPiBIb3dldmVyLCB0aGUgc29ja2V0IG1heSBoYXZlIGFscmVhZHkgYmVlbiBjbG9z
ZWQgYW5kIHNldCB0byBOVUxMIGFmdGVyCj4gPiBwcm9jZXNzaW5nIHRoZSBmaW5hbCBkYXRhIGJs
b2NrIGluIHRmdHBfcmVjZWl2ZSgpLCBsZWFkaW5nIHRvIGEgTlVMTAo+ID4gcG9pbnRlciBkZXJl
ZmVyZW5jaW5nIHdoZW4gYXR0ZW1wdGluZyB0byBjbG9zZSBpdCBhZ2Fpbi4KPiA+Cj4gPiBGaXgg
YnkgY2hlY2tpbmcgaWYgdGhlIHNvY2tldCBpcyBub24tTlVMTCBiZWZvcmUgY2xvc2luZy4KPiA+
Cj4gPiBTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4K
Pgo+IFJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4KPiBOaXQ6IGJlbG93IG9uZQo+Cj4gPiAtLS0KPiA+IGdydWItY29yZS9uZXQvdGZ0cC5j
IHwgNiArKysrKy0KPiA+IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25ldC90ZnRwLmMgYi9ncnViLWNv
cmUvbmV0L3RmdHAuYwo+ID4gaW5kZXggMzM2Yjc4NjkxLi42Mzk1M2JjMTkgMTAwNjQ0Cj4gPiAt
LS0gYS9ncnViLWNvcmUvbmV0L3RmdHAuYwo+ID4gKysrIGIvZ3J1Yi1jb3JlL25ldC90ZnRwLmMK
PiA+IEBAIC00MTIsNyArNDEyLDExIEBAIHRmdHBfb3BlbiAoc3RydWN0IGdydWJfZmlsZSAqZmls
ZSwgY29uc3QgY2hhciAqZmlsZW5hbWUpCj4gPiAgICAgZ3J1Yl9lcnJvcl9sb2FkICgmZGF0YS0+
c2F2ZV9lcnIpOwo+ID4gICBpZiAoZ3J1Yl9lcnJubykKPiA+ICAgICB7Cj4gPiAtICAgICAgZ3J1
Yl9uZXRfdWRwX2Nsb3NlIChkYXRhLT5zb2NrKTsKPiA+ICsgICAgICBpZiAoZGF0YS0+c29jayAh
PSBOVUxMKQo+ID4gKyAgICAgICB7Cj4gPiArICAgICAgICAgZ3J1Yl9uZXRfdWRwX2Nsb3NlIChk
YXRhLT5zb2NrKTsKPiA+ICsgICAgICAgICBkYXRhLT5zb2NrID0gTlVMTDsKPiA+ICsgICAgICAg
fQo+Cj4gQ29ycmVjdCB0aGUgaW5kZW50YXRpb24gbGlrZQoKVGhlIGluZGVudGlvbnMsIHdpdGgg
dGFicywgYXJlIGNvcnJlY3QgYnV0IGNhbiBiZSByZW5kZXJlZCBpbmNvcnJlY3RseSBpbgp5b3Vy
IGVtYWlsIHJlYWRlci4uLgoKQW55d2F5LCB0aGFuayB5b3UgZm9yIHJldmlldy4uLgoKRGFuaWVs
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
