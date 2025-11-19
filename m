Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC353CF256B
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 08:57:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLdzo-0002KC-Hq; Wed, 19 Nov 2025 03:57:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vLdzm-0002JC-En
 for grub-devel@gnu.org; Wed, 19 Nov 2025 03:56:58 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vLdzk-0005FZ-4o
 for grub-devel@gnu.org; Wed, 19 Nov 2025 03:56:58 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AIHH9FR010088;
 Wed, 19 Nov 2025 08:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=5H4936
 cOrp4z8UoKhuJv31KE0Q+iFeCd3pD7Dd/kWA4=; b=XiI/dResloOjlHF4eJLzdx
 oweyplBqqAIB5B8NzSAk44KN8+a72QBAx4gdaMrMtRge8ymriTd8/kq1SIcx9Cv3
 l5A36r2HePMqr1NH8Yh7bKF2c5RGaQtZV344CDM7sQAwLK7U0Z58TfhrthgARhdC
 JEF33XgiPIytBr5eSRkfs/qoGXj0Di3pbO2BrHWTp8CR97sRlG9aU9KyfG7sDLJW
 WzwL2yw3PG1m23ROUQdxz+Xf2NXnXOisk+GuoLsPewOSt/laO4WG85eshrKgY3CX
 wk+nQkmPZ+Lcya1/nvjOheY7/3l9l1Cj/nocnR2bDxcx6rQuKRmUnLARTnhIKtPA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejjtxpf2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 08:56:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ8PBiJ017326;
 Wed, 19 Nov 2025 08:56:52 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af6j1qe55-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 08:56:51 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJ8uoEw27067020
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 08:56:50 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9489E58054;
 Wed, 19 Nov 2025 08:56:50 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 382845804E;
 Wed, 19 Nov 2025 08:56:50 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 19 Nov 2025 08:56:50 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 19 Nov 2025 14:26:49 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: sudhakar@linux.ibm.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] linux/ofpath: Add missing strdup failure checks
In-Reply-To: <mailman.57.1763485283.27328.grub-devel@gnu.org>
References: <mailman.57.1763485283.27328.grub-devel@gnu.org>
Message-ID: <af4acc714c7c5a9b72f7894d06489ece@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: MD3qAh1-XoTEiLemFnv6AwYwaQXnZeBs
X-Proofpoint-ORIG-GUID: MD3qAh1-XoTEiLemFnv6AwYwaQXnZeBs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX8bH9Rr2+iveU
 08sFayAEnGyNR6HDHprwdOtXmArmlwx7F7sBbhnbAjaxNj9E2Q/0/iJ+MHXrmrIMQdOkMStDWDE
 fWP9eyjUJraG0csDaqP+308U7IDgBeZC6MdJOS7dwMKCecmIqrBotT3U/UhcoF4vSvkr+pW4lGS
 d89E9p4gLmxFpKzniiina1WU06bkCzNWQzfLG0gCIqq0KIsZN80vdsFZxnmw1DVvSrUCPdvNqR1
 E2AtKISRBtHKqubEKXc2Uo6RqGnLlUEIfCyItv5HWIHYr5w4pHfysM7gPh3eWnuorXhdUiPlrC6
 vugtgrLm8oJTMtucDihUcYG2wG8G2qT9/dMYdzdiUC9NMY7g5ndcPKsjPmJIvj1iX8ZQyDM8sTd
 bmuD53BPqh0jZEG9jDTttx61n6GNOA==
X-Authority-Analysis: v=2.4 cv=SvOdKfO0 c=1 sm=1 tr=0 ts=691d8654 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=y_CmPQmiE9ncdu9F8q0A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 clxscore=1015
 suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

T24gMjAyNS0xMS0xOCAyMjozMSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMgo+IERhdGU6IFR1ZSwgMTggTm92IDIwMjUgMTk6NTU6MzkgKzA1MzAKPiBGcm9t
OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gVG86IGdydWIt
ZGV2ZWxAZ251Lm9yZwo+IENjOiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4Lmli
bS5jb20+LCBzc3Jpc2hAbGludXguaWJtLmNvbSwKPiAJc3JpZGhhcm1AbGludXguaWJtLmNvbSwg
c3RlZmFuYkBsaW51eC5pYm0uY29tCj4gU3ViamVjdDogW1BBVENIXSBsaW51eC9vZnBhdGg6IEFk
ZCBtaXNzaW5nIHN0cmR1cCBmYWlsdXJlIGNoZWNrcwo+IE1lc3NhZ2UtSUQ6IDwyMDI1MTExODE0
MjUzOS4zODQ2Ny0xLXN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gCj4gU2VnbWVudGF0aW9uIGZh
dWx0cyBvciB1bmRlZmluZWQgYmVoYXZpb3VyIG1heSByZXN1bHQgZnJvbSBhIG51bGwgCj4gcG9p
bnRlcgo+IGRlcmVmZXJlbmNlIGluIHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyBhbmQgZ3J1Yl91dGls
X2Rldm5hbWVfdG9fb2ZwYXRoIGlmCj4gc3RyZHVwKCkgZmFpbHMuIFRoZXJlZm9yZSwgSSBhZGRl
ZCBhIE5VTEwgY2hlY2sgdG8gZml4IHRoaXMuCj4gCj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICBncnViLWNvcmUvb3Nk
ZXAvbGludXgvb2ZwYXRoLmMgfCAxMSArKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgMTEg
aW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2Zw
YXRoLmMgCj4gYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPiBpbmRleCBhNjE1M2Qz
NTkuLmFkZTUyMjBkYiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRo
LmMKPiArKysgYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPiBAQCAtNjk1LDYgKzY5
NSw5IEBAIHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAoY29uc3QgY2hhciAqcCkKPiAgICBjaGFyICpu
ZXcsICplbmQ7Cj4gCj4gICAgbmV3ID0gc3RyZHVwIChwKTsKPiArICBpZiAobmV3ID09IE5VTEwp
Cj4gKyAgICByZXR1cm4gTlVMTDsKPiArCj4gICAgZW5kID0gbmV3ICsgc3RybGVuKG5ldykgLSAx
Owo+ICAgIHdoaWxlIChlbmQgPj0gbmV3KQo+ICAgICAgewo+IEBAIC03MTUsNyArNzE4LDE1IEBA
IGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAoY29uc3QgY2hhciAKPiAqc3lzX2Rldm5hbWUp
Cj4gCj4gICAgZGV2aWNlID0gZ2V0X2Jhc2VuYW1lIChuYW1lX2J1Zik7Cj4gICAgZGV2bm9kZSA9
IHN0cmlwX3RyYWlsaW5nX2RpZ2l0cyAobmFtZV9idWYpOwo+ICsgIGlmIChkZXZub2RlID09IE5V
TEwpCgpIaSBTdWRoYWthciwKClRoaXMgY2hhbmdlIHdpbGwgbGVhZCB0byBhIG1lbW9yeSBsZWFr
LiBZb3UgbmVlZCB0byBhZGQgImZyZWUgCihuYW1lX2J1Zik7IiBoZXJlIGJlZm9yZSByZXR1bmlu
ZyEKCj4gKyAgICByZXR1cm4gTlVMTDsKPiArCj4gICAgZGV2aWNlbm9kZSA9IHN0cmlwX3RyYWls
aW5nX2RpZ2l0cyAoZGV2aWNlKTsKPiArICBpZiAoZGV2aWNlbm9kZSA9PSBOVUxMKQo+ICsgICAg
ewo+ICsgICAgICBmcmVlIChkZXZub2RlKTsKCkFuZCBoZXJlIHRvbywgImZyZWUgKG5hbWVfYnVm
KTsiLi4uLi4uCgpUaGFuayB5b3UhCgpSZWdhcmRzLApBdm5pc2ggQ2hvdWhhbgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
