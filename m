Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54DABCCF9EE
	for <grub-devel@archiver.kernel.org>; Fri, 31 Oct 2025 06:57:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vEj2z-0001kq-6G; Fri, 31 Oct 2025 02:55:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vEj2Z-0001ZA-5x
 for grub-devel@gnu.org; Fri, 31 Oct 2025 02:55:16 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vEj2L-0004fL-1X
 for grub-devel@gnu.org; Fri, 31 Oct 2025 02:55:14 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59UL2dXM025645;
 Fri, 31 Oct 2025 06:54:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=T0dr93
 sjDdSZSpum5u+NIeC/IIsYx0iQWOOCtXnaGck=; b=S5aiQ2T+wBYYrBRs6/C39D
 AJKFRnY1XQXHUX2MQHMOR7zsFzhgC4RrSYr1d3XpCAKxNiOxysoSyJmjrs0V5eoW
 z+qHugPdazCUe64OxymPn2kOZcagifhzh6YG44K2inFsbEqWCern/LyGFc1WMjNW
 Ci7D4ZxktGW5LZKYklRE4ex8gkvn0y5RfAiEiukdcuokKhS0TS/vzhTaV3xJK7dd
 FryX7CdlEfRn+DpzStnBTX2IBHfsGyEfGnkgIkmDUFEEg85fkND7lRraMOgXXxNn
 SG6KXu1o1ZENRFqy/2guZYavfJX9SAWgimd8o6BU1HWzbYagFkEFJrR81305ilqg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a34acvjy3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 31 Oct 2025 06:54:51 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 59V6pe5i028290;
 Fri, 31 Oct 2025 06:54:50 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a34acvjy2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 31 Oct 2025 06:54:50 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59V41k79027440;
 Fri, 31 Oct 2025 06:54:49 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a33w2vyub-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 31 Oct 2025 06:54:49 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59V6snc816974368
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 31 Oct 2025 06:54:49 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3E8375805A;
 Fri, 31 Oct 2025 06:54:49 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D67F858054;
 Fri, 31 Oct 2025 06:54:48 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 31 Oct 2025 06:54:48 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 31 Oct 2025 12:24:48 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: polynomial-c@gmx.de
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] configure.ac: avoid bashisms
In-Reply-To: <mailman.20754.1761826895.1109.grub-devel@gnu.org>
References: <mailman.20754.1761826895.1109.grub-devel@gnu.org>
Message-ID: <6c29de1c648ca88ef5ca538c810f86a2@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=XbuEDY55 c=1 sm=1 tr=0 ts=69045d3b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=CFbwx5PQLvM4SD3IMxsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: fbKaDEl_Vwm3s1b33MDruGYmd5tP0OS8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI4MDE2NiBTYWx0ZWRfXwPSOR2TZK3DD
 hiweLqXeQHc3jEME2/3cQJNcqGeg+DR9HfXkCX2skOzl1HIXS8KMxGBJdjj8JPclLMq1MzElYcz
 jRKCXmijxHnTQd3o+FajqZRHoUZiYA3SHf1FCOSi1zpOF0yWa1lxJjs3Pm7M91sjjGPS3jVzKXr
 IpSgqHnbxM9KBkBe71YlPh64Pj/pECiNHTPxpsb8tSIg2W4hMY8iuTIaCU5fowBIDMFsp5M8N1d
 +YfRKys8W+ZwizEM05wUMefPe+nizclUg6JUgM5xvL3S7uC9x+FNsJT1vXGIWOEm9LgGI3elpSs
 txCy7zccxPe92Ohw3nzd/Kkyjjt2N8LGJsjsPcv7EwNEJtacQZz8skRHXkg2bQ0wJ3GCpRD6D9P
 M0XobPn585h5pQBX29Ma8uywOLWbnQ==
X-Proofpoint-GUID: YFPie6UgRr7tOPp2kM3nEFXMP33bzBdf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-10-31_01,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2510280166
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gMjAyNS0xMC0zMCAxNzo1MSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMgo+IERhdGU6IFRodSwgMzAgT2N0IDIwMjUgMDc6MzE6NTkgKzAxMDAKPiBGcm9t
OiBMYXJzIFdlbmRsZXIgPHBvbHlub21pYWwtY0BnbXguZGU+Cj4gVG86IGdydWItZGV2ZWxAZ251
Lm9yZwo+IENjOiBMYXJzIFdlbmRsZXIgPHBvbHlub21pYWwtY0BnbXguZGU+Cj4gU3ViamVjdDog
W1BBVENIXSBjb25maWd1cmUuYWM6IGF2b2lkIGJhc2hpc21zCj4gTWVzc2FnZS1JRDogPDIwMjUx
MDMwMDYzMTU5LjExMTc3LTEtcG9seW5vbWlhbC1jQGdteC5kZT4KPiBDb250ZW50LVR5cGU6IHRl
eHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKPiAKPiBvciBlbHNlIGNvbmZpZ3VyZSBjaGVjayBkb2Vz
bid0IHN1Y2NlZWQgd2l0aCBub24tYmFzaCBzaGVsbCAoZS5nLiAKPiBkYXNoKToKPiAKPiAgIGNo
ZWNraW5nIHdoZXRoZXIgdG8gZW5hYmxlIEFNRDY0IGFzKDEpIGZlYXR1cmUgZGV0ZWN0aW9uLi4u
Cj4gL3Zhci90bXAvcG9ydGFnZS9zeXMtYm9vdC9ncnViLTIuMTRfcmMxL3dvcmsvZ3J1Yi0yLjE0
fnJjMS9jb25maWd1cmU6Cj4gMzkxNzY6IHRlc3Q6IHh4ODZfNjQ6IHVuZXhwZWN0ZWQgb3BlcmF0
b3IKPiAgIG5vCj4gCj4gYW5kIGxhdGVyIGJ1aWxkIGZhaWxzIHdpdGgKPiAKPiAKPiAvdmFyL3Rt
cC9wb3J0YWdlL3N5cy1ib290L2dydWItMi4xNF9yYzEvd29yay9ncnViLTIuMTR+cmMxL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjL2h3Zi14ODYuYzoKPiBJbiBmdW5jdGlvbiDigJhk
ZXRlY3RfeDg2X2dudWPigJk6Cj4gCj4gL3Zhci90bXAvcG9ydGFnZS9zeXMtYm9vdC9ncnViLTIu
MTRfcmMxL3dvcmsvZ3J1Yi0yLjE0fnJjMS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL3Ny
Yy9od2YteDg2LmM6MjUyOjE3Ogo+IGVycm9yOiDigJhIV0ZfSU5URUxfQ1BV4oCZIHVuZGVjbGFy
ZWQgKGZpcnN0IHVzZSBpbiB0aGlzIGZ1bmN0aW9uKQo+ICAgICAyNTIgfCAgICAgICByZXN1bHQg
fD0gSFdGX0lOVEVMX0NQVTsKPiAgICAgICAgIHwgICAgICAgICAgICAgICAgIF5+fn5+fn5+fn5+
fn4KPiAKPiBhbmQgb3RoZXIgY29ycmVzcG9uZGluZyBIV0ZfSU5URUxfKiBkZWZpbml0aW9ucyBi
ZWNhdXNlIAo+IEhBVkVfQ1BVX0FSQ0hfWDg2IHdhcwo+IGVycm9uZW91c2x5IG5vdCBkZWZpbmVk
IGJ5IGNvbmZpZ3VyZSBzY3JpcHQuCj4gCj4gU2lnbmVkLW9mZi1ieTogTGFycyBXZW5kbGVyIDxw
b2x5bm9taWFsLWNAZ214LmRlPgo+IC0tLQoKUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3VoYW7C
oDxhdm5pc2hAbGludXguaWJtLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
