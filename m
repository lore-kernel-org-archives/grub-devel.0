Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C02D1FA3757
	for <grub-devel@archiver.kernel.org>; Fri, 13 Sep 2024 14:33:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sp7Ly-0007Uj-Nu; Fri, 13 Sep 2024 10:32:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sp7Lw-0007Mh-EW
 for grub-devel@gnu.org; Fri, 13 Sep 2024 10:32:52 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1sp7Lt-0002uw-Ty
 for grub-devel@gnu.org; Fri, 13 Sep 2024 10:32:52 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48DA6ax7015231;
 Fri, 13 Sep 2024 14:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=pp1; bh=
 9MZ8zG1ndtXOjLEK6n8nqbOmao0pSJ/xxxpco+Vy8Ts=; b=YFYNZPF961frmeRG
 QaIE0ABV+zGSfGiARQAWREZ365XJz89V97k4nDLHmctxZA9jNicBSY7lCKvCyk1O
 YUKqyHCkD0XHpAr7aSsVPEtEXWPsMkU6aAhgrkzKsSubzJCgqQLcRKgM1pVzvjbK
 K0AT/wmmOMuaAJGMwP5YMIbbzi4sE45Lsvhjyqk2WAfGlwmyWlzGBK+ChAxOtYEl
 L49CdA/XZL8cxNK9NKUbU0AHvhDE9F1YgMbZNqRY6XouN/2fK0bYWABQKDryP2gc
 Zo+8v6xg3JNOdtEFDB9+j1QR/BFTr9ZZ9QWlUwDRJqlikJPW2ZXIpCMLXo+2gmAt
 bUN/sA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gegxank5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 14:32:45 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48DEWjQb030654;
 Fri, 13 Sep 2024 14:32:45 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gegxanjv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 14:32:45 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48DCJQ1P019912;
 Fri, 13 Sep 2024 14:32:41 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41h25qeqkn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 14:32:41 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48DEWfAb28115684
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Sep 2024 14:32:41 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0DF4058059;
 Fri, 13 Sep 2024 14:32:41 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1442358043;
 Fri, 13 Sep 2024 14:32:40 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Sep 2024 14:32:39 +0000 (GMT)
Message-ID: <8ba5075b-2089-43ff-bb19-9c2d8a7af873@linux.ibm.com>
Date: Fri, 13 Sep 2024 10:32:39 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20240906091125.11570-1-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: gwESgaDXjmCc5ymqcNYPhjg6Go6w2rWI
X-Proofpoint-ORIG-GUID: n1yVu76jldOIMzBDCIJbTbe8oKpSMRJ-
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-13_11,2024-09-13_02,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 mlxlogscore=999
 lowpriorityscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 adultscore=0 impostorscore=0 clxscore=1015 malwarescore=0 mlxscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409130102
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

CgpPbiA5LzYvMjQgNToxMCBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gR0lUIHJlcG8gZm9yIHYxOTog
aHR0cHM6Ly9naXRodWIuY29tL2xjcC9ncnViMi90cmVlL3RwbTItdW5sb2NrLXYxOQo+IAo+IFRo
aXMgcGF0Y2ggc2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERpc2sgVW5sb2NrIigq
MSkgcG9zdGVkIGJ5Cj4gSGVybmFuIEdhdHRhIHRvIGludHJvZHVjZSB0aGUga2V5IHByb3RlY3Rv
ciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPiB0byBHUlVCMiwgYW5kIHRoaXMgY291bGQgYmUg
YSB1c2VmdWwgZmVhdHVyZSBmb3IgdGhlIHN5c3RlbXMgdG8KPiBpbXBsZW1lbnQgZnVsbCBkaXNr
IGVuY3J5cHRpb24uCj4gCj4gVG8gc3VwcG9ydCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCgqMiks
IHBhdGNoIDF+Nyw5LTE2IGFyZSBncmFiYmVkIGZyb20KPiBEYW5pZWwgQXh0ZW5zJ3MgImFwcGVu
ZGVkIHNpZ25hdHVyZSBzZWN1cmUgYm9vdCBzdXBwb3J0IiAoKjMpIHRvIGltcG9ydAo+IGxpYnRh
c24xIGludG8gZ3J1YjIuIEJlc2lkZXMsIHRoZSBsaWJ0YXNuMSB2ZXJzaW9uIGlzIHVwZ3JhZGVk
IHRvCj4gNC4xOS4wIGluc3RlYWQgb2YgNC4xNi4wIGluIHRoZSBvcmlnaW5hbCBwYXRjaC4KCgpJ
IHdhcyBnb2luZyB0byB0cnkgaXQgb3V0IG5vdyAob24gYSBwcGM2NCBtYWNoaW5lKSBidXQgZmFp
bCB0byBjb25maWd1cmUgCml0LiBUaGUgY29uZmlndXJlIGFuZCBidWlsZCB3b3JrIG9uIHRpcCBv
ZiBtYXN0ZXIuCgogPiBnaXQgY2xlYW4gLXhkZiA7IC4vYm9vdHN0cmFwICYmIC4vY29uZmlndXJl
IC0tcHJlZml4PS91c3IKWy4uLl0KVXNpbmcgcHl0aG9uMy4uLgpJbXBvcnRpbmcgdW5pY29kZS4u
LgpJbXBvcnRpbmcgbGliZ2NyeXB0Li4uCkltcG9ydGluZyBsaWJ0YXNuMS4uLgpjcDogY2Fubm90
IHN0YXQgJ2dydWItY29yZS9saWIvbGlidGFzbjEvbGliLyouW2NoXSc6IE5vIHN1Y2ggZmlsZSBv
ciAKZGlyZWN0b3J5CnJ1bm5pbmc6IEFVVE9QT0lOVD10cnVlIExJQlRPT0xJWkU9dHJ1ZSBhdXRv
cmVjb25mIC0tdmVyYm9zZSAtLWluc3RhbGwgCi0tZm9yY2UgLUkgbTQgIC0tbm8tcmVjdXJzaXZl
CmF1dG9yZWNvbmY6IEVudGVyaW5nIGRpcmVjdG9yeSBgLicKYXV0b3JlY29uZjogcnVubmluZzog
dHJ1ZSAtLWZvcmNlCmF1dG9yZWNvbmY6IHJ1bm5pbmc6IGFjbG9jYWwgLUkgbTQgLS1mb3JjZSAt
SSBtNAphdXRvcmVjb25mOiBjb25maWd1cmUuYWM6IHRyYWNpbmcKYXV0b3JlY29uZjogY29uZmln
dXJlLmFjOiBub3QgdXNpbmcgTGlidG9vbAphdXRvcmVjb25mOiBydW5uaW5nOiAvdXNyL2Jpbi9h
dXRvY29uZiAtLWluY2x1ZGU9bTQgLS1mb3JjZQphdXRvcmVjb25mOiBydW5uaW5nOiAvdXNyL2Jp
bi9hdXRvaGVhZGVyIC0taW5jbHVkZT1tNCAtLWZvcmNlCmF1dG9yZWNvbmY6IHJ1bm5pbmc6IGF1
dG9tYWtlIC0tYWRkLW1pc3NpbmcgLS1jb3B5IC0tZm9yY2UtbWlzc2luZwpjb25maWd1cmUuYWM6
NTA6IGluc3RhbGxpbmcgJ2J1aWxkLWF1eC9jb25maWcuZ3Vlc3MnCmNvbmZpZ3VyZS5hYzo1MDog
aW5zdGFsbGluZyAnYnVpbGQtYXV4L2NvbmZpZy5zdWInCmNvbmZpZ3VyZS5hYzo1NjogaW5zdGFs
bGluZyAnYnVpbGQtYXV4L2luc3RhbGwtc2gnCmNvbmZpZ3VyZS5hYzo1NjogaW5zdGFsbGluZyAn
YnVpbGQtYXV4L21pc3NpbmcnCmF1dG9tYWtlOiBlcnJvcjogY2Fubm90IG9wZW4gPCBNYWtlZmls
ZS51dGlsLmFtOiBObyBzdWNoIGZpbGUgb3IgZGlyZWN0b3J5CmF1dG9yZWNvbmY6IGF1dG9tYWtl
IGZhaWxlZCB3aXRoIGV4aXQgc3RhdHVzOiAxCi4vYm9vdHN0cmFwOiBhdXRvcmVjb25mIGZhaWxl
ZAoKCgpCaXNlY3RpbmcgdGhlIHNlcmllcyBvZiBwYXRjaGVzIHdpdGggdGhlIGFib3ZlIGNvbW1h
bmQgbGluZSBydW4gYXQgZWFjaCAKc3RlcCBsZWFkcyB0bzoKCjcwZmZmMWYwZDA0ZjU3NjkyMTYx
OWZkZGFmMDY2ZDFmMmM3MzI1NWMgaXMgdGhlIGZpcnN0IGJhZCBjb21taXQKY29tbWl0IDcwZmZm
MWYwZDA0ZjU3NjkyMTYxOWZkZGFmMDY2ZDFmMmM3MzI1NWMKQXV0aG9yOiBEYW5pZWwgQXh0ZW5z
IDxkamFAYXh0ZW5zLm5ldD4KRGF0ZTogICBGcmkgU2VwIDYgMTc6MTE6MDcgMjAyNCArMDgwMAoK
ICAgICBsaWJ0YXNuMTogY29tcGlsZSBpbnRvIGFzbjEgbW9kdWxlCgogICAgIENyZWF0ZSBhIHdy
YXBwZXIgZmlsZSB0aGF0IHNwZWNpZmllcyB0aGUgbW9kdWxlIGxpY2Vuc2UuCiAgICAgU2V0IHVw
IHRoZSBtYWtlZmlsZSBzbyBpdCBpcyBidWlsdC4KCiAgICAgU2lnbmVkLW9mZi1ieTogRGFuaWVs
IEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CiAgICAgU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGds
aW5Ac3VzZS5jb20+CiAgICAgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+CgogIGF1dG9nZW4uc2ggICAgICAgICAgICAgICAgICAgICAgICAgfCAxOSAr
KysrKysrKysrKysrKysrKysrCiAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgICAgICB8
IDE1ICsrKysrKysrKysrKysrKwogIGdydWItY29yZS9saWIvbGlidGFzbjFfd3JhcC93cmFwLmMg
fCAyNyArKysrKysrKysrKysrKysrKysrKysrKysrKysKICAzIGZpbGVzIGNoYW5nZWQsIDYxIGlu
c2VydGlvbnMoKykKICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMV93
cmFwL3dyYXAuYwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
