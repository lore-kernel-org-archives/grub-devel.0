Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01985D6ACEF
	for <grub-devel@archiver.kernel.org>; Wed, 27 Nov 2024 15:56:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tGKOy-0005T4-4c; Wed, 27 Nov 2024 10:56:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tGKOw-0005Sb-2J
 for grub-devel@gnu.org; Wed, 27 Nov 2024 10:56:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tGKOu-0000kx-K0
 for grub-devel@gnu.org; Wed, 27 Nov 2024 10:56:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48816 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2252243AbkK0P4S (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 27 Nov 2024 16:56:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Nov 2024 16:56:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, glin@suse.com, avnish@linux.ibm.com
Subject: Re: [PATCH v3 0/7] Enable Automatic Disk Unlock with TPM2 on ieee1275
Message-ID: <20241127155617.qb52mfmw3bd5itg2@tomti.i.net-space.pl>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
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

T24gVHVlLCBOb3YgMjYsIDIwMjQgYXQgMDM6Mzk6MzlQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGVuYWJsZXMgdGhlICdBdXRvbWF0aWMgRGlz
ayBVbmxvY2sgd2l0aCBUUE0yJwo+IHN1cHBvcnQgZm9yIGllZWUxMjc1IFBvd2VyUEMgcGxhdGZv
cm1zLiBJdCBhZGRzIGEgVENHMiBkcml2ZXIgZm9yIHRoaXMKPiBwbGF0Zm9ybSwgd2hpY2ggaGFz
IHRoZSBzYW1lIEFQSSBhcyB0aGUgb25lIGZvciBFRkkuIEZ1cnRoZXIsIGl0IGFkanVzdHMKPiB0
aGUgZGVmaW5pdGlvbiBvZiBUUE0gMiByZWxhdGVkIGJpdCBmaWVsZHMgZm9yIGJpZyBlbmRpYW4g
dGFyZ2V0cy4KPgo+IFJlZ2FyZHMsCj4gICAgU3RlZmFuCj4KPiB2MzoKPiAgLSBBcHBsaWVkIERh
bmllbCdzIFItYiB0YWdzCj4gIC0gQWRkZWQgcGF0Y2hlcyAyICYgMy83IGZvciBjbGVhbmluZyB1
cCBvZiBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQKPiAgLSBVc2luZyBib29scyBpbnN0ZWFkIG9m
IGludHMKPiAgLSBGaXhlZCBjb21taXQgbWVzc2FnZXMKPgo+IHYyOgo+ICAtIEFwcGxpZWQgR2Fy
eSdzIFItYiB0YWcgdG8gMS81Cj4gIC0gU3BsaXQgdjEgMi8yIGludG8gNCBwYXRjaGVzCj4gIC0g
UmVmYWN0b3Jpbmcgb2YgZ3J1Yl9pZWVlMTI3NV90cG1faW5pdAo+Cj4KPiBTdGVmYW4gQmVyZ2Vy
ICg3KToKPiAgIHRzczI6IEFkanVzdCBiaXQgZmllbGRzIGZvciBiaWcgZW5kaWFuIHRhcmdldHMK
PiAgIGllZWUxMjc1L3NlcmlhbDogQ2FzdCAwIHRvIHByb3BlciB0eXBlCj4gICBpZWVlMTI3NTog
Q29uc29saWRhdGUgcmVwZWF0ZWQgZGVmaW5pdGlvbnMgb2YgSUVFRTEyNzVfSUhBTkRMRV9JTlZB
TElECj4gICBpZWVlMTI3NS9pYm12cG06IE1vdmUgVFBNIGluaXRpYWxpemF0b24gZnVuY3Rpb25z
IHRvIG93biBmaWxlCj4gICBpZWVlMTI3NS90Y2cyOiBSZWZhY3RvciBncnViX2llZWUxMjc1X3Rw
bV9pbml0Cj4gICBpZWVlMTI3NS90Y2cyOiBBZGQgVENHMiBkcml2ZXIgZm9yIGllZWUxMjc1IFBv
d2VyUEMgZmlybXdhcmUKPiAgIHRwbTJfa2V5X3Byb3RlY3RvcjogRW5hYmxlIGJ1aWxkIGZvciBw
b3dlcnBjX2llZWUxMjc1CgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4gZm9yIGFsbCBwYXRjaGVzLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
