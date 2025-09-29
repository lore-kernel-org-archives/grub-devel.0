Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3045FCAC5B5
	for <grub-devel@archiver.kernel.org>; Mon, 29 Sep 2025 12:15:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3Clp-0007Ie-Uy; Mon, 29 Sep 2025 08:14:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3Cle-0007Ho-7R
 for grub-devel@gnu.org; Mon, 29 Sep 2025 08:14:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1v3ClL-0004vI-VF
 for grub-devel@gnu.org; Mon, 29 Sep 2025 08:14:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34884 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2277838AblI2MNp (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 29 Sep 2025 14:13:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 29 Sep 2025 14:13:44 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sridhar Markonda <sridharm@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 sudhakar@linux.ibm.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v1] docs/grub.texi: Fix build warnings in libgcrypt and
 blsuki doc
Message-ID: <20250929121344.hibwxnhblancttiq@tomti.i.net-space.pl>
References: <20250917105409.2382-1-sridharm@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250917105409.2382-1-sridharm@linux.ibm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gV2VkLCBTZXAgMTcsIDIwMjUgYXQgMDQ6MjQ6MDlQTSArMDUzMCwgU3JpZGhhciBNYXJrb25k
YSB3cm90ZToKPiBGb2xsb3dpbmcgd2FybmluZ3MgdGhyb3duIGR1cmluZyBidWlsZCBsaWJncmN5
cHQgYW5kIGJsdXNraSBkb2MKPgo+IGdydWIudGV4aTo0NzQ0OiB3YXJuaW5nOiBub2RlIG5leHQg
cG9pbnRlciBmb3IgYGdjcnlfYXJjZm91cl9tb2R1bGUnIGlzIGBnY3J5X2JsYWtlMl9tb2R1bGUn
IGJ1dCBuZXh0IGlzIGBnY3J5X2FyaWFfbW9kdWxlJyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjQ3NDQ6
IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgZ2NyeV9hcmNmb3VyX21vZHVsZScgaXMg
YGdjcnlfYXJpYV9tb2R1bGUnIGJ1dCBwcmV2IGlzIGBmdW5jdGlvbmFsX3Rlc3RfbW9kdWxlJyBp
biBtZW51Cj4gZ3J1Yi50ZXhpOjQ3NTE6IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBg
Z2NyeV9ibGFrZTJfbW9kdWxlJyBpcyBgZ2NyeV9hcmNmb3VyX21vZHVsZScgYnV0IHByZXYgaXMg
YGdjcnlfYXJpYV9tb2R1bGUnIGluIG1lbnUKPiBncnViLnRleGk6ODUzMjogd2FybmluZzogbm9k
ZSBuZXh0IHBvaW50ZXIgZm9yIGB0cnVzdCcgaXMgYHVuc2V0JyBidXQgbmV4dCBpcyBgdWtpJyBp
biBtZW51Cj4gZ3J1Yi50ZXhpOjg1NDk6IHdhcm5pbmc6IG5vZGUgbmV4dCBwb2ludGVyIGZvciBg
dW5zZXQnIGlzIGB1a2knIGJ1dCBuZXh0IGlzIGB2ZXJpZnlfZGV0YWNoZWQnIGluIG1lbnUKPiBn
cnViLnRleGk6ODU0OTogd2FybmluZzogbm9kZSBwcmV2IHBvaW50ZXIgZm9yIGB1bnNldCcgaXMg
YHRydXN0JyBidXQgcHJldiBpcyBgdWtpJyBpbiBtZW51Cj4gZ3J1Yi50ZXhpOjg1NTc6IHdhcm5p
bmc6IG5vZGUgbmV4dCBwb2ludGVyIGZvciBgdWtpJyBpcyBgdmVyaWZ5X2RldGFjaGVkJyBidXQg
bmV4dCBpcyBgdW5zZXQnIGluIG1lbnUKPiBncnViLnRleGk6ODU1Nzogd2FybmluZzogbm9kZSBw
cmV2IHBvaW50ZXIgZm9yIGB1a2knIGlzIGB1bnNldCcgYnV0IHByZXYgaXMgYHRydXN0JyBpbiBt
ZW51Cj4gZ3J1Yi50ZXhpOjg2MDA6IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgdmVy
aWZ5X2RldGFjaGVkJyBpcyBgdWtpJyBidXQgcHJldiBpcyBgdW5zZXQnIGluIG1lbnUKPgo+IEZp
eCBvcmRlciBvZiBnY3J5X2FyaWFfbW9kdWxlIGFuZCB1bnNldCBub2Rlcwo+Cj4gU2lnbmVkLW9m
Zi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGludXguaWJtLmNvbT4KPiBSZXZpZXdl
ZC1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Cj4gUmV2aWV3ZWQtYnk6
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1i
eTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IERh
bmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
