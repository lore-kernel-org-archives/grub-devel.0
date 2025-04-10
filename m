Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 891ADC3601E
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 14:44:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2t8c-0007qi-7Z; Thu, 10 Apr 2025 10:44:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u2t8a-0007qO-3k
 for grub-devel@gnu.org; Thu, 10 Apr 2025 10:44:16 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1u2t8S-0000UG-6b
 for grub-devel@gnu.org; Thu, 10 Apr 2025 10:44:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45010 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2268551AblDJOoA (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 10 Apr 2025 16:44:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 10 Apr 2025 16:43:57 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Add convenience TARGET_CROSS
Message-ID: <20250410144357.pzy2gciqqpppodhb@tomti.i.net-space.pl>
References: <20250327163212.299327-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250327163212.299327-1-phcoder@gmail.com>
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

T24gVGh1LCBNYXIgMjcsIDIwMjUgYXQgMDc6MzI6MDRQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBTZXR0aW5nIGFsbCBUQVJHRVRfKiB2YXJpYWJsZXMgaXMgY3VtYmVyc29t
ZS4gVGhpcyBjb252ZW5pZW5jZSBtYWNybyBhbGxvd3MKPiB0byBzZXQgdGhlbSBhbGwgaW4gb25l
IGdvCgpJIHRoaW5rIFRBUkdFVF9DUk9TUyBzaG91bGQgYmUgZG9jdW1lbnRlZCBpbiB0aGUgSU5T
VEFMTCBmaWxlLgoKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KPiAtLS0KPiAgY29uZmlndXJlLmFjIHwgMTAgKysrKystLS0tLQo+ICAxIGZp
bGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2NvbmZpZ3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwo+IGluZGV4IGFkMWU3YmVhNS4uMzRmNGY5
NDE1IDEwMDY0NAo+IC0tLSBhL2NvbmZpZ3VyZS5hYwo+ICsrKyBiL2NvbmZpZ3VyZS5hYwo+IEBA
IC01NDAsMTIgKzU0MCwxMiBAQCBpZiB0ZXN0ICJ4JHRhcmdldF9hbGlhcyIgIT0geCAmJiB0ZXN0
ICJ4JGhvc3RfYWxpYXMiICE9ICJ4JHRhcmdldF9hbGlhcyI7IHRoZW4KPiAgICB0bXBfYWNfdG9v
bF9wcmVmaXg9IiRhY190b29sX3ByZWZpeCIKPiAgICBhY190b29sX3ByZWZpeD0kdGFyZ2V0X2Fs
aWFzLQo+Cj4gLSAgQUNfQ0hFQ0tfVE9PTFMoVEFSR0VUX0NDLCBbZ2NjIGVnY3MgY2NdLAo+ICsg
IEFDX0NIRUNLX1RPT0xTKFRBUkdFVF9DQywgWyR7VEFSR0VUX0NST1NTfWdjYyAke1RBUkdFVF9D
Uk9TU31lZ2NzICR7VEFSR0VUX0NST1NTfWNjXSwKPiAgICAgICAgICAgICAgICAgICBbQUNfTVNH
X0VSUk9SKFtub25lIG9mIGdjYywgZWdjcyBhbmQgY2MgaXMgZm91bmQuIHNldCBUQVJHRVRfQ0Mg
bWFudWFsbHkuXSldKQo+IC0gIEFDX0NIRUNLX1RPT0woVEFSR0VUX09CSkNPUFksIG9iamNvcHkp
Cj4gLSAgQUNfQ0hFQ0tfVE9PTChUQVJHRVRfU1RSSVAsIHN0cmlwKQo+IC0gIEFDX0NIRUNLX1RP
T0woVEFSR0VUX05NLCBubSkKPiAtICBBQ19DSEVDS19UT09MKFRBUkdFVF9SQU5MSUIsIHJhbmxp
YikKPiArICBBQ19DSEVDS19UT09MKFRBUkdFVF9PQkpDT1BZLCAke1RBUkdFVF9DUk9TU31vYmpj
b3B5KQo+ICsgIEFDX0NIRUNLX1RPT0woVEFSR0VUX1NUUklQLCAke1RBUkdFVF9DUk9TU31zdHJp
cCkKPiArICBBQ19DSEVDS19UT09MKFRBUkdFVF9OTSwgJHtUQVJHRVRfQ1JPU1N9bm0pCj4gKyAg
QUNfQ0hFQ0tfVE9PTChUQVJHRVRfUkFOTElCLCAke1RBUkdFVF9DUk9TU31yYW5saWIpCgpBQ19D
SEVDS19UT09MKFRBUkdFVF9SQU5MSUIsIHJhbmxpYiwgZmFsc2UsICR7VEFSR0VUX0NST1NTfSk/
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
