Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D7A70FC5913
	for <grub-devel@archiver.kernel.org>; Thu, 26 Feb 2026 09:53:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvY37-000822-6L; Thu, 26 Feb 2026 04:52:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <linux_oss@crudebyte.com>)
 id 1vvY31-00081W-I4
 for grub-devel@gnu.org; Thu, 26 Feb 2026 04:52:44 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <linux_oss@crudebyte.com>)
 id 1vvY2z-0007Q6-Ah
 for grub-devel@gnu.org; Thu, 26 Feb 2026 04:52:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=EMOBbDSFEcGoJh3ny5Utya3mbm2VosoUBHtxYZVn+ys=; b=DwIwDcpCYjl3rkyZqeeEuYAaVb
 YdVS8FTJF7fKyBKur9bEDEmdrEUyy41TkPhK6puZA4U4FTxRXZEc4cyveQSWfFswGgyXxDLkedm4g
 22JxZdP2tataZQsP/3lyGlbI1DLoohYSqnXgzYDOKQrRe3ajM3VlB1qeoS6RM96LBIydKrSMozNLZ
 ci2rzmJ2mjDeEIcImGDxh8YYZSDvwoiMDb/WyT8//x/KSv+zklNJKiSv9Tkbce+fTmvWoUN2vwDG6
 R41lNH3KNYUacmMLwApDluwpEU7t+PvnZHotrm8j39VgMXWJ99E4cwY8mO5avQs06BDpVG1avpxuc
 2mRG4zl4ZZDpl58bhXgzMaIw0P1AyzME1nDmWWqLwIMdLR9KgA0x+pNbQxmYMyAkZEtldwdp2t2a9
 uaHQU1JN0OfFHn7P1zg22yHfCLfqoqAkTJer0+qbK9qpq2KysoPLFUB+ReTeT9Am8SLtZVZGL1RMZ
 fzuQVVTJgtmoVscgS0+sgjjRV6pZXNLmt4UVG2tqDKIM4iVXm2x7Vh+a8z6IGLVyUKWF0ATCQEOJJ
 piuqKGSipPx0NTZ97ixHOqcAkgHmknnW673I/FSa2isVfQT0U3+byx+dH0VGzxwKpK1A1BFLEMfdz
 rcv+x1JicLP8BP3Q2JkeBhyeQ3CCtGJmigpKtIrcc=;
To: grub-devel@gnu.org
Subject: Re: [PATCH] zfs: fix root dataset detection on encrypted pools
Date: Thu, 26 Feb 2026 10:52:34 +0100
Message-ID: <6242898.lOV4Wx5bFT@weasel>
In-Reply-To: <5049910.GXAFRqVoOG@weasel>
References: <E1vpWhC-001CMr-4m@kylie.crudebyte.com> <5049910.GXAFRqVoOG@weasel>
MIME-Version: 1.0
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=linux_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.734, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.78,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Christian Schoenebeck via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkbmVzZGF5LCAxOCBGZWJydWFyeSAyMDI2IDExOjI4OjE4IENFVCBDaHJpc3RpYW4gU2No
b2VuZWJlY2sgd3JvdGU6Cj4gT24gTW9uZGF5LCA5IEZlYnJ1YXJ5IDIwMjYgMTk6NTY6MDAgQ0VU
IENocmlzdGlhbiBTY2hvZW5lYmVjayB3cm90ZToKPiA+IGdydWItcHJvYmUgZmFpbHMgb24gZW5j
cnlwdGVkIHpmcyBwb29scywgY2F1c2luZyAkcnBvb2wgdmFyaWFibGUKPiA+IHRvIGJlIGVtcHR5
LiBUaGVyZWZvcmUgY2hlY2sgdmFyaWFibGVzICRycG9vbCBhbmQgJGJvb3RmcyB0bwo+ID4gYmUg
Ym90aCBub24tZW1wdHkgc3RyaW5ncyBiZWZvcmUgYXNzZW1ibGluZyBMSU5VWF9ST09UX0RFVklD
RS4KPiA+IAo+ID4gSWYgb25lIG9mIHRoZSB0d28gdmFyaWFibGVzIGlzIGVtcHR5LCB1c2UgInpm
cyBsaXN0IiBhcyBmYWxsYmFjawo+ID4gZm9yIGRldGVjdGluZyB0aGUgemZzIHJvb3QgZGF0YXNl
dCBpbnN0ZWFkLgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHJpc3RpYW4gU2Nob2VuZWJlY2sg
PGxpbnV4X29zc0BjcnVkZWJ5dGUuY29tPgo+ID4gLS0tCj4gPiAKPiA+ICB1dGlsL2dydWIuZC8x
MF9saW51eC5pbiB8IDggKysrKysrKy0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpQaW5nCgo+IFBpbmcsIGFueW9uZT8KPiAKPiAvQ2hyaXN0aWFu
Cj4gCj4gPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gYi91dGlsL2dydWIu
ZC8xMF9saW51eC5pbgo+ID4gaW5kZXggMDc2NDljZDNiLi5hY2JkMmFiNjQgMTAwNjQ0Cj4gPiAt
LS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgo+ID4gKysrIGIvdXRpbC9ncnViLmQvMTBfbGlu
dXguaW4KPiA+IEBAIC03NSw3ICs3NSwxMyBAQCBjYXNlIHgiJEdSVUJfRlMiIGluCj4gPiAgICAg
IHh6ZnMpCj4gPiAgICAgICAgIHJwb29sPWAke2dydWJfcHJvYmV9IC0tZGV2aWNlICR7R1JVQl9E
RVZJQ0V9IC0tdGFyZ2V0PWZzX2xhYmVsIDI+L2Rldi9udWxsIHx8IHpkYiAtbCAke0dSVUJfREVW
SUNFfSB8IGF3ayAtRiBcJyAnLyBuYW1lLyB7IHByaW50ICQyIH0nYAo+ID4gICAgICAgICBib290
ZnM9ImBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290IC8gfCBzZWQgLWUgInMs
QCQsLCJgIgo+ID4gLSAgICAgICBMSU5VWF9ST09UX0RFVklDRT0iWkZTPSR7cnBvb2x9JHtib290
ZnMlL30iCj4gPiArICAgICAgICMgZ3J1Yi1wcm9iZSBmYWlscyBvbiBlbmNyeXB0ZWQgemZzIHBv
b2xzLCB1c2UgemZzIGxpc3QgYXMgZmFsbGJhY2sKPiA+ICsgICAgICAgaWYgWyAtbiAiJHJwb29s
IiBdICYmIFsgLW4gIiRib290ZnMiIF07IHRoZW4KPiA+ICsgICAgICAgICAgIExJTlVYX1JPT1Rf
REVWSUNFPSJaRlM9JHtycG9vbH0ke2Jvb3RmcyUvfSIKPiA+ICsgICAgICAgZWxzZQo+ID4gKyAg
ICAgICAgICAgcm9vdF9kYXRhc2V0PWB6ZnMgbGlzdCAtSG8gbW91bnRwb2ludCxuYW1lIHwgZ3Jl
cCAnXi9bWzpzcGFjZTpdXScgfCB0YWlsIC1uMSB8IGN1dCAtZiAyIDI+L2Rldi9udWxsIHx8IHRy
dWVgCj4gPiArICAgICAgICAgICBMSU5VWF9ST09UX0RFVklDRT0iWkZTPSR7cm9vdF9kYXRhc2V0
fSIKPiA+ICsgICAgICAgZmkKPiA+ICAgICAgICAgOzsKPiA+ICBlc2FjCj4gPiAgCj4gPiAtLSAK
PiA+IDIuNDcuMwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
