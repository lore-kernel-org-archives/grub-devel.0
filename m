Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4169D41D55
	for <grub-devel@archiver.kernel.org>; Tue, 12 Nov 2024 06:07:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAk3K-0002Y7-Fq; Tue, 12 Nov 2024 01:07:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tAk3I-0002Xs-5v; Tue, 12 Nov 2024 01:07:00 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tAk3G-0008H6-EN; Tue, 12 Nov 2024 01:06:59 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AC5YFFn023330;
 Tue, 12 Nov 2024 06:06:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=OqQOf8
 P4YdNB2qyyXmRWkww9FT3BgZyLdZ49frdtzR0=; b=S2tmy+JFoq8AeAOVwwdHeB
 a0YsYk6x6D2tAKaMjHU3eN3hYwL59eVFjz5I4k5M+9ILe087U8wSpW7d5ccmKDeM
 kfpfpCFv/hf4ByXS0bffTKukILtJbJ7N2+615coSnvapZeIbDKv9ZLxZOPZewjmN
 MaNjuNwwlOniTB/BmGOte0/rsxGJZN+s/edOnad8amkCFcdC4wO6Yx94CYDA5bVv
 OrAda+9Gqwvq/vYAodFlu5F8FqqUWrDP89QKzmtrutwKVZZLkTT+Z0LNi3xNqSrd
 NJ2rsbC7fOn/XjxL2zD+Y2EweZf0RgFXHfLi9XoO0Xgg8WU4aP1th2kCpmOJZppg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42v0ynr3rt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Nov 2024 06:06:56 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AC5n0s2008333;
 Tue, 12 Nov 2024 06:06:55 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42tjeye8q8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 12 Nov 2024 06:06:54 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AC66rOH49217940
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Nov 2024 06:06:54 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D672D5805A;
 Tue, 12 Nov 2024 06:06:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 83E3758054;
 Tue, 12 Nov 2024 06:06:53 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 12 Nov 2024 06:06:53 +0000 (GMT)
Date: Tue, 12 Nov 2024 11:36:53 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: grub-devel-request@gnu.org, lsandova@redhat.com
Subject: Re: [PATCH v3 02/16] term/terminfo: for ppc, reset console display
 attr when clear screen
In-Reply-To: <mailman.5684.1728596634.1206.grub-devel@gnu.org>
References: <mailman.5684.1728596634.1206.grub-devel@gnu.org>
Message-ID: <b85b1461496d7231b2829b52a1bdc1ce@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: KDhUUZVX8lWxj_VbKZNGWXOm6Ggu-Ta6
X-Proofpoint-GUID: KDhUUZVX8lWxj_VbKZNGWXOm6Ggu-Ta6
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 mlxlogscore=999 suspectscore=0 clxscore=1011 mlxscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 impostorscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411120048
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBNZXNzYWdlOiA0Cj4gRGF0ZTogVGh1LCAxMCBPY3QgMjAyNCAxNTo0MzoyMCAtMDYwMAo+IEZy
b206IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KPiBUbzogZ3J1Yi1kZXZlbEBn
bnUub3JnCj4gU3ViamVjdDogW1BBVENIIHYzIDAyLzE2XSB0ZXJtL3Rlcm1pbmZvOiBmb3IgcHBj
LCByZXNldCBjb25zb2xlCj4gCWRpc3BsYXkgYXR0ciB3aGVuIGNsZWFyIHNjcmVlbgo+IE1lc3Nh
Z2UtSUQ6IDwyMDI0MTAxMDIxNDMzNC4xNzQ5MTY3LTMtbHNhbmRvdmFAcmVkaGF0LmNvbT4KPiBD
b250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9IlVTLUFTQ0lJIjsgeC1kZWZhdWx0PXRy
dWUKPiAKPiBGcm9tOiBQYXVsbyBGbGFiaWFubyBTbW9yaWdvIDxwZnNtb3JpZ29AYnIuaWJtLmNv
bT4KPiAKPiB2MjogQWxzbyB1c2UgXHgwYyBpbnN0ZWFkIG9mIGEgbGl0ZXJhbCBeTCB0byBtYWtl
IGZ1dHVyZSBwYXRjaGVzIGxlc3MKPiBhd2t3YXJkLgo+IAo+IFRoaXMgc2hvdWxkIGZpeCB0aGlz
IGJ1Z3ppbGxhOgo+IGh0dHBzOi8vYnVnemlsbGEucmVkaGF0LmNvbS9zaG93X2J1Zy5jZ2k/aWQ9
OTA4NTE5Cj4gCj4gU2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29t
Pgo+IFNpZ25lZC1vZmYtYnk6IFBhdWxvIEZsYWJpYW5vIFNtb3JpZ28gPHBmc21vcmlnb0Bici5p
Ym0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxyaGFyd29vZEByZWRoYXQu
Y29tPgo+IC0tLQo+ICBncnViLWNvcmUvdGVybS90ZXJtaW5mby5jIHwgMiArLQo+ICAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL3Rlcm0vdGVybWluZm8uYyBiL2dydWItY29yZS90ZXJtL3Rlcm1pbmZvLmMKPiBp
bmRleCA0ZTUzNGM2ODMuLjNkYmU4OGU4OSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvdGVybS90
ZXJtaW5mby5jCj4gKysrIGIvZ3J1Yi1jb3JlL3Rlcm0vdGVybWluZm8uYwo+IEBAIC0xNTEsNyAr
MTUxLDcgQEAgZ3J1Yl90ZXJtaW5mb19zZXRfY3VycmVudCAoc3RydWN0IGdydWJfdGVybV9vdXRw
dXQgCj4gKnRlcm0sCj4gICAgICAgIC8qIENsZWFyIHRoZSBzY3JlZW4uICBVc2luZyBzZXJpYWwg
Y29uc29sZSwgc2NyZWVuKDEpIG9ubHkgCj4gcmVjb2duaXplcyB0aGUKPiAgICAgICAgICogQU5T
SSBlc2NhcGUgc2VxdWVuY2UuICBVc2luZyB2aWRlbyBjb25zb2xlLCBBcHBsZSBPcGVuIAo+IEZp
cm13YXJlCj4gICAgICAgICAqICh2ZXJzaW9uIDMuMS4xKSBvbmx5IHJlY29nbml6ZXMgdGhlIGxp
dGVyYWwgXkwuICBTbyB1c2UgYm90aC4gCj4gICovCj4gLSAgICAgIGRhdGEtPmNscyAgICAgICAg
ICAgICAgID0gZ3J1Yl9zdHJkdXAgKCIMXGVbMkoiKTsKPiArICAgICAgZGF0YS0+Y2xzICAgICAg
ICAgICAgICAgPSBncnViX3N0cmR1cCAoIlx4MGNcZVsySlxlW20iKTsKPiAgICAgICAgZGF0YS0+
cmV2ZXJzZV92aWRlb19vbiAgPSBncnViX3N0cmR1cCAoIlxlWzdtIik7Cj4gICAgICAgIGRhdGEt
PnJldmVyc2VfdmlkZW9fb2ZmID0gZ3J1Yl9zdHJkdXAgKCJcZVttIik7Cj4gICAgICAgIGlmIChn
cnViX3N0cmNtcCAoImllZWUxMjc1Iiwgc3RyKSA9PSAwKQo+IC0tCj4gMi40Ni4yCj4gCj4gCj4g
Cj4gCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCgoKUmV2aWV3ZWQtYnk6wqBBdm5p
c2jCoENob3VoYW7CoDxhdm5pc2hAbGludXguaWJtLmNvbT4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
