Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2AE41C8303C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 20:47:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZFBE-0004Ow-Ob; Tue, 08 Jul 2025 16:44:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZDnE-00048m-6Y
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:16:02 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZDn1-00078X-Bt
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:15:47 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5688Ph1t026048;
 Tue, 8 Jul 2025 16:05:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=XEUpn0
 BQa4sxGy5gjxK/t4HHTxZ6K6tUBKTONzkJ0+M=; b=l5H0uMhx7qvVMnrWcQwoTr
 WedhQyufoZbdKZy16RaO0iU82w7U44/2/iMupGTUG91lVQcoGeqG3pvLQP8cmU0X
 dQRX+KNtNl5V6V6K52qDGKQLU6HqmS91HDUCYiNu3l2qEDXsjZKSXMcDmegCmPSF
 CjJJqGAu9qYS26QrUBCU+cDrb+sjhGqwkZvYlAuSjV/Wmy+1DNnuV82BuRySfI7B
 x2slbVrDxpeLh1pAyE4oiE6d7y5lUVnx+1WUWN7caoMxGReu0xhPE/NXTPD8xe9j
 hqNhdfqBhPjumGjm9kaSVQIKQD/rt6Qiq668JZc9dK6iYpM1pC7FysZxWL0aqY/Q
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47pur70yrr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Jul 2025 16:05:13 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 568E5vus010851;
 Tue, 8 Jul 2025 16:05:12 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47qes03vmv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Jul 2025 16:05:12 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 568G5BA264356672
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Jul 2025 16:05:11 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7D0E058056;
 Tue,  8 Jul 2025 16:05:11 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3494F5805A;
 Tue,  8 Jul 2025 16:05:11 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Jul 2025 16:05:11 +0000 (GMT)
Message-ID: <d7a82ce1-2333-4e3e-8eca-31229b04e344@linux.ibm.com>
Date: Tue, 8 Jul 2025 12:05:10 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/7] tss2: Introduce grub_tcg2_cap_pcr()
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-3-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250708083135.14809-3-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA4MDEzMyBTYWx0ZWRfX4xTXoaVjAqoL
 Hnu5BJ92dduX7YhO9hBcFmyWwhE07GgrTsfmoLuxWiMISKC7Ga4tgN3Fu/k1igydfQo8fDGiYBY
 nzomuz5WIl1W2ZEYgLZhG3uugKwxUzGdWalAWw2FPxD3UBQpVR12NcJrj5s32R8CIvmXv2TARov
 ITghf/I4Lc04ITuomait4qp8rI2XEDI+/fuUyZjtSmR9W2c9z4riVM6d55s6E4d3c52Fcvt1pPN
 7CgA48hu8/+RnR2F5xSWwZIk6pO6D40A6P2EL2X1rSenYINqV2XsHzMd82wTNwNakSX9gpyx4r6
 wVGRq/vfX80WLs/4MOVYiSmAAoraynNLoHSeXndYfhy7U8HcRP7yzBr+EXmC9JZSgw4TugCa0Hw
 MvqX3VKwv+iHw4Z8oBJFxzJchvltMFkL96PoQVMg8zTX3vECVW6bCnBBFTiwkyIJU4Qgzaw3
X-Proofpoint-GUID: cKw0OLkdcPdhG4egDxQ4f0j69cvnnbrg
X-Proofpoint-ORIG-GUID: cKw0OLkdcPdhG4egDxQ4f0j69cvnnbrg
X-Authority-Analysis: v=2.4 cv=W/M4VQWk c=1 sm=1 tr=0 ts=686d41b9 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=KeEkWHEjE8y1zgy1CMwA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-08_04,2025-07-07_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0
 mlxscore=0 priorityscore=1501 adultscore=0 clxscore=1015 suspectscore=0
 spamscore=0 lowpriorityscore=0 mlxlogscore=999 bulkscore=0 impostorscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507080133
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiA3LzgvMjUgNDozMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gVGhpcyBjb21taXQgaW50cm9k
dWNlcyB0aGUgZGVmaW5pdGlvbiBvZiBncnViX3RjZzJfY2FwX3BjcigpLCBhIG5ldwo+IGZ1bmN0
aW9uIGRlc2lnbmVkIHRvIGVuaGFuY2UgdGhlIHNlY3VyaXR5IG9mIHNlYWxlZCBrZXlzLiBJdHMg
cHJpbWFyeQo+IHB1cnBvc2UgaXMgdG8gImNhcCIgYSBzcGVjaWZpYyBQQ1IgYnkgZXh0ZW5kaW5n
IGl0IHdpdGggYSBTRVBBUkFUT1IKPiBldmVudC4gVGhpcyBhY3Rpb24gY3J5cHRvZ3JhcGhpY2Fs
bHkgYWx0ZXJzIHRoZSBQQ1IgdmFsdWUsIG1ha2luZyBpdAo+IGltcG9zc2libGUgdG8gdW5zZWFs
IGFueSBrZXkgdGhhdCB3YXMgcHJldmlvdXNseSBzZWFsZWQgdG8gdGhlIG9yaWdpbmFsCj4gUENS
IHN0YXRlLiBDb25zZXF1ZW50bHksIHRoZSBzZWFsZWQga2V5IHJlbWFpbnMgcHJvdGVjdGVkIGFn
YWluc3QKPiB1bmF1dGhvcml6ZWQgdW5zZWFsaW5nIGF0dGVtcHRzIHVudGlsIHRoZSBhc3NvY2lh
dGVkIFBDUnMgYXJlIHJlc2V0IHRvCj4gdGhlaXIgaW5pdGlhbCBjb25maWd1cmF0aW9uLCB0eXBp
Y2FsbHkgb2NjdXJyaW5nIGR1cmluZyBhIHN1YnNlcXVlbnQKPiBzeXN0ZW0gYm9vdC4KPiAKPiBT
aWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAtLS0KPiAgIGdydWItY29y
ZS9saWIvdHNzMi90Y2cyLmggfCA1ICsrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRp
b25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvdHNzMi90Y2cyLmggYi9ncnVi
LWNvcmUvbGliL3RzczIvdGNnMi5oCj4gaW5kZXggM2QyNjM3M2RkLi5jN2U4MGQzNTUgMTAwNjQ0
Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIuaAo+ICsrKyBiL2dydWItY29yZS9saWIv
dHNzMi90Y2cyLmgKPiBAQCAtMjMsNiArMjMsOCBAQAo+ICAgI2luY2x1ZGUgPGdydWIvZXJyLmg+
Cj4gICAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgo+ICAgCj4gKyNkZWZpbmUgRVZfU0VQQVJBVE9S
IDB4MDQKPiArCj4gICBleHRlcm4gZ3J1Yl9lcnJfdAo+ICAgZ3J1Yl90Y2cyX2dldF9tYXhfb3V0
cHV0X3NpemUgKGdydWJfc2l6ZV90ICpzaXplKTsKPiAgIAo+IEBAIC0zMiw0ICszNCw3IEBAIGdy
dWJfdGNnMl9zdWJtaXRfY29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwKPiAgIAkJCSAg
Z3J1Yl9zaXplX3Qgb3V0cHV0X3NpemUsCj4gICAJCQkgIGdydWJfdWludDhfdCAqb3V0cHV0KTsK
PiAgIAo+ICtleHRlcm4gZ3J1Yl9lcnJfdAo+ICtncnViX3RjZzJfY2FwX3BjciAoZ3J1Yl91aW50
OF90IHBjcik7Cj4gKwo+ICAgI2VuZGlmIC8qICEgR1JVQl9UUE0yX1RDRzJfSEVBREVSICovCgpS
ZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
