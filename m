Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 160E9C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:57:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SwM-00033J-Kv; Fri, 10 Nov 2023 09:57:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SwG-000326-F3
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:56:52 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SwD-0003oQ-Kd
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:56:52 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAEQZYq032423; Fri, 10 Nov 2023 14:56:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : from : to : cc : reply-to : references : in-reply-to :
 content-type : content-transfer-encoding : mime-version; s=pp1;
 bh=378UsFSS6Ynv1stJP6vNBMchFYcIsZls+jGad9UxmFk=;
 b=pu2n900aev6QFyveGOe2oo/q55g+EJnSGtzrrGqz403jbkYFLCdaWYnDXB2rZnhwauNa
 G1mbWHWOy5vPx/UIGk9KnYv04JjBN/4BVvaxVV3m2CJYxHJX8ga+4F32+Zy/G8kb5+OD
 zOwCEiuF0ZZYTR09FfQpdDMoDEBngYu1VFqSEGpqtfW23YxizfQGsV08ZYYX92wviroy
 6DbEiARfV+ZrqIzE5ulFYLU0fAafoEiZ8S6GgZk/TrlvPPrCoVMbBFdLciVgCo5Wo3Tv
 4wD9A/HMNTM8GMz1pVhYVF01BNRw9BHEs/KfAWwjONAjl0uLKjVkBa8/GxYQo6B5GxPa Gw== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9p9jgwmj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:56:41 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADemPc000700; Fri, 10 Nov 2023 14:56:40 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w23bhtq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:56:40 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEuc5p14615046
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:56:38 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7850958052;
 Fri, 10 Nov 2023 14:56:38 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 012BC5805A;
 Fri, 10 Nov 2023 14:56:38 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 10 Nov 2023 14:56:37 +0000 (GMT)
Message-ID: <7bf0e110-9611-4dbd-bdeb-fc4d0bae585f@linux.ibm.com>
Date: Fri, 10 Nov 2023 09:56:37 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
To: Hari Bathini <hbathini@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-6-stefanb@linux.ibm.com>
 <35aaf2cb-cd55-9cac-30c3-5e53778b0c42@linux.ibm.com>
 <c685dd2e-6129-45ee-b82f-d110dc0a2d3c@linux.ibm.com>
In-Reply-To: <c685dd2e-6129-45ee-b82f-d110dc0a2d3c@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: bqOajo08SA9GAOz9TTWv9QmJd_peu-KF
X-Proofpoint-ORIG-GUID: bqOajo08SA9GAOz9TTWv9QmJd_peu-KF
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_12,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 suspectscore=0 adultscore=0 mlxscore=0
 phishscore=0 bulkscore=0 clxscore=1015 mlxlogscore=999 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311100123
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

CgpPbiAxMS8xMC8yMyAwOToyMywgU3RlZmFuIEJlcmdlciB3cm90ZToKPiAKPiAKPiBPbiAxMS8x
MC8yMyAwODowOSwgSGFyaSBCYXRoaW5pIHdyb3RlOgo+Pgo+Pgo+PiBPbiAzMS8xMC8yMyAxMToy
MCBwbSwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4+IEFkZCBzdXBwb3J0IGZvciBtZW1vcnkgYWxp
Z25tZW50IHJlcXVpcmVtZW50cyBhbmQgYWRqdXN0IGEgY2FuZGlkYXRlCj4+PiBhZGRyZXNzIHRv
IGl0IGJlZm9yZSBjaGVja2luZyB3aGV0aGVyIHRoZSBibG9jayBpcyBsYXJnZSBlbm91Z2guIFRo
aXMKPj4+IG11c3QgYmUgZG9uZSBpbiB0aGlzIG9yZGVyIHNpbmNlIHRoZSBhbGlnbm1lbnQgYWRq
dXN0bWVudCBjYW4gbWFrZSBhCj4+PiBibG9jayBzbWFsbGVyIHRoYW4gd2hhdCB3YXMgcmVxdWVz
dGVkLgo+Pj4KPj4+IE5vbmUgb2YgdGhlIGN1cnJlbnQgY2FsbGVycyBoYXMgbWVtb3J5IGFsaWdu
bWVudCByZXF1aXJlbWVudHMgYnV0IHRoZQo+Pj4gaWVlZTEyNzUgbG9hZGVyIGZvciBrZXJuZWwg
YW5kIGluaXRyZCB3aWxsIHVzZSBpdCB0byBjb252ZXkgdGhlbS4KPj4+Cj4+PiBTaWduZWQtb2Zm
LWJ5OiBzdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4+PiBDYzogSGFyaSBC
YXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgo+Pj4gQ2M6IFBhdml0aHJhIFByYWthc2gg
PHBhdnJhbXB1QGluLmlibS5jb20+Cj4+PiBDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVy
bWFuLmlkLmF1Pgo+Pj4gQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+
Cj4+PiBDYzogTWFoZXNoIFNhbGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgo+Pj4gQ2M6
IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5AbGludXguaWJtLmNvbT4KPj4+IC0tLQo+Pj4gwqAg
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jwqDCoMKgwqDCoMKgwqAgfCAxNCArKysrKysr
KysrKysrKwo+Pj4gwqAgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCB8wqAg
MSArCj4+PiDCoCAyIGZpbGVzIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKPj4+Cj4+PiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIAo+Pj4gYi9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKPj4+IGluZGV4IGEwY2U5ZDU1ZS4uNTQyYTRjNTk1IDEwMDY0
NAo+Pj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4+PiArKysgYi9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPj4+IEBAIC01MDYsNiArNTA2LDIwIEBAIHJlZ2lv
bnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCAKPj4+IGxlbiwgZ3J1
Yl9tZW1vcnlfdHlwZV90IHR5cGUsCj4+PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB9Cj4+
PiDCoMKgwqDCoMKgwqDCoMKgwqAgfQo+Pj4gwqDCoMKgwqDCoCB9Cj4+PiArCj4+PiArwqAgLyog
SG9ub3IgYWxpZ25tZW50IHJlc3RyaWN0aW9ucyBvbiBjYW5kaWRhdGUgYWRkciAqLwo+Pj4gK8Kg
IGlmIChyY3ItPmFsaWduKQo+Pj4gK8KgwqDCoCB7Cj4+PiArwqDCoMKgwqDCoCBncnViX3VpbnQ2
NF90IGFsaWduX2FkZHIgPSBBTElHTl9VUCAoYWRkciwgcmNyLT5hbGlnbik7Cj4+PiArwqDCoMKg
wqDCoCBncnViX3VpbnQ2NF90IGQgPSBhbGlnbl9hZGRyIC0gYWRkcjsKPj4+ICsKPj4+ICvCoMKg
wqDCoMKgIGlmIChkID4gbGVuKQo+Pj4gK8KgwqDCoMKgwqDCoMKgIHJldHVybiAwOwo+Pj4gKwo+
Pgo+Pj4gK8KgwqDCoMKgwqAgbGVuIC09IGQ7Cj4+Cj4+IEN1cmlvdXMuLiBJcyAnbGVuJyBoZXJl
IGxlbmd0aCBvZiB0aGUgcmVnaW9uIG9yIHRoZSBjbGFpbSByZXF1ZXN0IHNpemU/Cj4gCj4gbGVu
IGlzIHRoZSBsZW5ndGggb2YgdGhlIHJlcXVlc3RlZCBzaXplIG9mIGEgbWVtb3J5IHJlZ2lvbgoK
QWN0dWFsbHksIHRoZSBhYm92ZSBzdGF0ZW1lbnQgd2FzIG5vdCBjb3JyZWN0LiBJdCBpcyB0aGUg
bGVuZ3RoIG9mIGEgCmZyZWUgbWVtb3J5IHJlZ2lvbiB0aGF0IHN0YXJ0cyBhdCBhZGRyIHdpdGgg
bGVuZ3RoIGxlbi4gSWYgYWRkciBpcyBub3cgCmFsaWduZWQtdXAgdGhlIG1lbW9yeSByZWdpb24g
dGhhdCB3ZSBjYW4gdXNlIGJlY29tZXMgc21hbGxlciBieSB0aGUgCm51bWJlciBvZiBieXRlcyB0
aGF0IHdlIGxvc3QgYnkgdGhlIHRoZSBhbGlnbm1lbnQgKGFsaWduLXVwISksIG90IGFuIApleHRl
bnQgdGhhdCB0aGUgcmVzdWx0aW5nIGFkZHJlc3MgY2FuIGV2ZW4gYmVjb21lIHVudXNhYmxlICgg
aWYgKGQgPiAKbGVuKSApIGlmIGl0IGlzIGJleW9uZCB0aGF0IGZyZWUgcmVnaW9uLiBGaW5hbGx5
LCB3ZSBoYXZlIHRvIGRlY3JlYXNlIAp0aGUgc2l6ZSBvZiB0aGUgbGVuZ3RoIG9mIHRoZSBtZW1v
cnkgcmVnaW9uIGJ5ICdkJy4KCj4gCj4+IElmIGxhdHRlciwgd2h5IHNob3VsZCAnbGVuJyBoYXZl
IGFueSBpbXBhY3QgaGVyZT8/Cj4+Cj4+IFRoYW5rcwo+PiBIYXJpCj4gCj4gX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
