Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 717FCC54788
	for <grub-devel@archiver.kernel.org>; Thu, 22 Feb 2024 15:21:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rdAsy-0000mC-5R; Thu, 22 Feb 2024 10:21:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAsw-0000lU-RH
 for grub-devel@gnu.org; Thu, 22 Feb 2024 10:21:18 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rdAsv-00079l-BW
 for grub-devel@gnu.org; Thu, 22 Feb 2024 10:21:18 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59200 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S998644AbkBVPVO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Feb 2024 16:21:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Feb 2024 16:21:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: oobitots@cisco.com
Cc: grub-devel@gnu.org
Subject: Re: Failed to build with "-mretpoline"
Message-ID: <20240222152108.2ssco2qqlirv6xuq@tomti.i.net-space.pl>
References: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <PH0PR11MB4902E6AB90F0AEDC7EC55BE6D74B2@PH0PR11MB4902.namprd11.prod.outlook.com>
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

SGksCgpPbiBGcmksIEZlYiAwOSwgMjAyNCBhdCAxMDo0ODoyNEFNICswMDAwLCBPbGVrc2l5IE9i
aXRvdHNreWkgLVggKG9vYml0b3RzIC0gR0xPQkFMTE9HSUMgSU5DIGF0IENpc2NvKSB2aWEgR3J1
Yi1kZXZlbCB3cm90ZToKPiBIaSwKPgo+IFdlIGFyZSBidWxkaW5nIGdydWIgd2l0aCBjbGFuZyB0
aGF0IHVzZSAtbXJldHBvbGluZSBvcHRpb24uIFRoaXMgbGVhZHMgdG8KPiBzeW1ib2xzIF9fbGx2
bV9yZXRwb2xpbmVfW2VheC9lY3gvZWR4LMKgZXRjLl0gZ2VuZXJhdGVkIGludG/CoGJpbmFyaWVz
LiBBbmQKPiBjYXVzZWTCoCBkdXBsaWNhdGVzIGVycm9yIGR1cmluZyBtb2RkZXAubHN0IGNyZWF0
aW9uLgo+IEknbSBub3Qgc3VyZSBpZiB0aGlzIGZpeCB3aWxsIGJlIGEgYml0IHByb2plY3Qgc3Bl
Y2lmaWM/Cj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2dlbm1vZGRlcC5hd2sgYi9ncnViLWNv
cmUvZ2VubW9kZGVwLmF3awo+IGluZGV4IDI0NzQzNjMuLmY4NTk4NTQgMTAwNjQ0Cj4gLS0twqBh
L2dydWItY29yZS9nZW5tb2RkZXAuYXdrCj4gKysrwqBiL2dydWItY29yZS9nZW5tb2RkZXAuYXdr
Cj4gQEAgLTE4LDcgKzE4LDcgQEAgQkVHSU4gewo+IHsKPiBpZiAoJDEgPT0gImRlZmluZWQiKSB7
Cj4gLSBpZiAoJDMgIX4gL15cLnJlZnB0clwuLyAmJsKgJDMgaW7CoHN5bXRhYikgewo+ICsgaWYg
KCQzICF+IC9fX2xsdm1fcmV0cG9saW5lXy4qLyAmJsKgJDMgIX4gL15cLnJlZnB0clwuLyAmJsKg
JDMgaW7CoHN5bXRhYikgewo+IHByaW50ZiAiJXMgaW4gJXMgaXMgZHVwbGljYXRlZCBpbiAlc1xu
IizCoCQzLMKgJDIswqBzeW10YWJbJDNdID4iL2Rldi9zdGRlcnIiOwo+IGVycm9yKys7Cj4gfQoK
Q291bGQgeW91IGV4cGxhaW4gd2h5IGRvIHlvdSB1c2UgLW1yZXRwb2xpbmUgdG8gY29tcGlsZSBH
UlVCPwpXaGF0IGlzIHlvdXIgdXNlIGNhc2U/CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
