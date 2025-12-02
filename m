Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8341FCFD376
	for <grub-devel@archiver.kernel.org>; Tue,  2 Dec 2025 08:34:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQLpr-00049r-4d; Tue, 02 Dec 2025 03:34:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vQLpo-000452-UK
 for grub-devel@gnu.org; Tue, 02 Dec 2025 03:34:09 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vQLpm-0007Yi-Sg
 for grub-devel@gnu.org; Tue, 02 Dec 2025 03:34:08 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B1LMrwA004776;
 Tue, 2 Dec 2025 08:34:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2fPs7H
 f/K5EamwlSKMkJE1NPmsGM3n8ogWG8q8YIpHg=; b=Nzp8nAiMmp8qrL6uF0mVDw
 B5SS0wULWGjKoatbcr4jtjUYNCujLLC6qI1/pTjEqB7yx7/FZFdVvNOAq5Ow72xp
 ATBvWdbQprbg28GlpWzT5XIgkHCLe0gEU7YBhqd9XwhjbQyVZihJsCkNeyJO8psm
 zC/OqUSrUKIrbeIlAnPGSs96zTtM98omEIuspfMAoij0z2FOCLZgm+IaKcRrkVQL
 PVU9lhtoyUnsGAgnd8fUXj/aJNzpsaJFs0iBtZLFafN9ZPZCw64k7uNxelAsIPrP
 esQu3mVYSHfIoj4Ts5x8Pzxd7mNeNQASvEBv1KdEwPsoeUK/qlaqDXzFX3Jc2xVw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrbg40m0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 08:34:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B27pkuc003864;
 Tue, 2 Dec 2025 08:34:01 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ardcjk14h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 08:34:01 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B28Y1Sf13763100
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 2 Dec 2025 08:34:01 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0334958060;
 Tue,  2 Dec 2025 08:34:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BDEE05805A;
 Tue,  2 Dec 2025 08:34:00 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  2 Dec 2025 08:34:00 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 02 Dec 2025 14:04:00 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH] ieee1275 : Add a check for invalid partition number
In-Reply-To: <CH3PR10MB6834D62E7514C11A64DAB3A7BCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251201065203.15736-1-avnish@linux.ibm.com>
 <CH3PR10MB6834D62E7514C11A64DAB3A7BCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
Message-ID: <e9d67614086a6182b44a4d0fcc9fdc6a@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: RDZXilgTMISEugvjVuis1eZYvwWImdvC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAxNiBTYWx0ZWRfX+UAvFKLKOFvC
 +i9HTE9+p+XwWSztcb7yFBQirCAdSS5TI+NzgPLUM55G6WTW0/MWZN3twvT1KFn3eQUiipzWqVY
 nEI+fQ7ZPo80l0IJr8NqqAt1yA7Wtx3nOTTJ+6Ge8Ph5CYJYRt/k6BVKq5kv3nl+jqV5mEsfxlD
 Dmda21hZQA2IX2KkZmNUnxzDHUijz0GCQUKa+uQE41PVH2h6KshYSyxeACxfjvDe+GZwkDNW6iR
 TMwnZ9G4+Gd+KIrXYjQkLlqXb3lzMt+B6flBIRNaEPOwOyvrffwdm343jIxmjoIxswI7tc3R4Hn
 mMJTb3JJfJn7f3aBHYKeiawfdUuB//DYLT5z+rSGDL55dtNGZvi10VW9uRK/Rn8VIwhfu7APZhh
 CBkP+efQQymT1SnKueZvUhyWEvZ7BA==
X-Authority-Analysis: v=2.4 cv=UO7Q3Sfy c=1 sm=1 tr=0 ts=692ea47a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=IPkvv6335zt_iIjR0ZgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: RDZXilgTMISEugvjVuis1eZYvwWImdvC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511290016
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

T24gMjAyNS0xMi0wMiAwNDowMSwgQWxlYyBCcm93biB3cm90ZToKPiBPbiBNb24sIERlYyAxLCAy
MDI1IGF0IDE6NTIgQU0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4gCj4g
d3JvdGU6Cj4+IEFkZGluZyBhIGNoZWNrIGZvciBpbnZhbGlkIHBhcnRpdGlvbiBudW1iZXIuIGdy
dWJfc3RydG91bCgpIGNhbiBmYWlsCj4+IGluIHNldmVyYWwgc2NlbmFyaW9zIGxpa2UgaW52YWxp
ZCBpbnB1dCwgb3ZlcmZsb3csIGV0YyB3aWxsIHJlc3VsdCBpbgo+PiBhbiBpbnZhbGlkIHBhcnRp
dGlvbiBudW1iZXIgd2hpY2ggY291bGQgbGVhZCB0byBhbiB1bmRlZmluZWQgYmVoYXZpb3IuCj4+
IAo+PiBTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+
Cj4+IC0tLQo+PiAgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMgfCAxMCArKysrKysr
KysrCj4+ICAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQo+PiAKPj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jIAo+PiBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L29wZW5mdy5jCj4+IGluZGV4IDNiNDkyZGQuLjI5YmRiNzIgMTAwNjQ0Cj4+IC0t
LSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCj4+ICsrKyBiL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L29wZW5mdy5jCj4+IEBAIC01MTIsOCArNTEyLDE4IEBAIGdydWJfaWVlZTEy
NzVfZW5jb2RlX2Rldm5hbWUgKGNvbnN0IGNoYXIgKnBhdGgpCj4+ICAgICAgfQo+PiAgICBpZiAo
cGFydGl0aW9uICYmIHBhcnRpdGlvblswXSkKPj4gICAgICB7Cj4+ICsgICAgICBncnViX2Vycm5v
ID0gR1JVQl9FUlJfTk9ORTsKPj4gICAgICAgIHVuc2lnbmVkIGludCBwYXJ0bm8gPSBncnViX3N0
cnRvdWwgKHBhcnRpdGlvbiwgMCwgMCk7Cj4+IAo+PiArICAgICAgaWYgKGdydWJfZXJybm8gIT0g
R1JVQl9FUlJfTk9ORSkKPiAKPiBUaGlzIGNoZWNrIGlzbid0IHJlbGlhYmxlLiBQbGVhc2Ugc2Vl
IGhvdyBncnViX3N0cnRvdWwoKSBpcyBoYW5kbGVkIGluIAo+IGNvbW1pdAo+IGFjOGEzN2RkYSAo
bmV0L2h0dHA6IEFsbG93IHVzZSBvZiBub24tc3RhbmRhcmQgVENQL0lQIHBvcnRzKS4gRXZlbiBp
ZiAKPiBpdCBpcwo+IHJldmVydGVkLCB0aGUgY29kZSBhcm91bmQgZ3J1Yl9zdHJ0b3VsKCkgaXMg
ZnVsbHkgY29ycmVjdC4KPiAKPiBBbGVjIEJyb3duCgpIaSBBbGVjLApUaGFuayB5b3Ugc28gbXVj
aCEKCkknbGwgc3VybHkgYWRkIHNvbWV0aGluZyBzaW1pbGFyIGJhc2VkIG9uIGNvbW1pdCBhYzhh
MzdkZGEuCgpSZWdhcmRzLApBdm5pc2ggQ2hvdWhhbgoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
