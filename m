Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3AEB9CAC587
	for <grub-devel@archiver.kernel.org>; Thu, 11 Sep 2025 07:00:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwbHy-0001i7-P7; Thu, 11 Sep 2025 03:00:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uwbHt-0001gd-F6
 for grub-devel@gnu.org; Thu, 11 Sep 2025 03:00:09 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uwbHr-0006So-7d
 for grub-devel@gnu.org; Thu, 11 Sep 2025 03:00:08 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58ANohEE024507;
 Thu, 11 Sep 2025 07:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=YWuOnL
 75entgcdhKh/iCKMEDt1QZC+TqHB6yp/6FWsY=; b=gfZxwOg99BB5mzUDZMYqB7
 772wxEfZ+t2UXGNf7kdoEcZ4pII9OURylSs+Re3f8rImDAZwJh3jgEjbM06dHBWo
 gDAQ0YRqsB7wY5CbSRKhY4zQU0bXFihvf4QnC8uvXyPXOLTTZq8JieAAwBLSxkvB
 CzdvUsn9MiW9FHti1oQGYJbrp9t8Q+8Sp2+Dl8f0iUQvCbgtZ9pCXuo0FsGPjsMf
 FI5htFN3gY4US/SIdNu8gcGlRUX7SD9LWrDJ7ZW00K6HHVT3F5C4vJwo2vJq/zYu
 iUjj+H/v+l4yoHAFaV3iIXyPpDqOcboIXh1yPd4DGCx+zHYCE6ZQ2Z+smeRByrLg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acradu4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 07:00:01 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58B701j2020482;
 Thu, 11 Sep 2025 07:00:01 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acradu1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 07:00:01 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58B5faGh007929;
 Thu, 11 Sep 2025 07:00:00 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49109pvgcw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 07:00:00 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58B6xnIS32375176
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 11 Sep 2025 06:59:49 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0ACBD58FE6;
 Thu, 11 Sep 2025 06:59:59 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A774658FE5;
 Thu, 11 Sep 2025 06:59:58 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 11 Sep 2025 06:59:58 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 11 Sep 2025 12:29:58 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: ssrish@linux.ibm.com
Cc: grub-devel@gnu.org, stefanb@linux.ibm.com, sudhakar@linux.ibm.com,
 daniel.kiper@oracle.com, phcoder@gmail.com, nayna@linux.ibm.com,
 sridharm@linux.ibm.com
Subject: Re: [PATCH v2] kern: perform NULL check in unregister paths
 (command/extcmd)
In-Reply-To: <mailman.870.1757509050.1197.grub-devel@gnu.org>
References: <mailman.870.1757509050.1197.grub-devel@gnu.org>
Message-ID: <453ab099b440e6597b6e7642fe488fc3@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: CXh_wiEBMM5K8ypKDH_z_ZInmmvj_SDH
X-Authority-Analysis: v=2.4 cv=Mp1S63ae c=1 sm=1 tr=0 ts=68c27371 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8 a=aKeR1JHRsE9z6caIBbYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: QvDdgIrX_jrQTQ5ZGU1wdmWh0dxyQPb0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAwMCBTYWx0ZWRfX8o7Iqs8Ow4RU
 rbLUQVLu8gCGLPoGzHuHNEnd3Be40p4pkt8K+SH6C6xHrcsNUOrJwzUvhANdfMf5+X9u7C1r6xx
 4B5inLwLfItfO4vIpdBGRejxI6IKtYrl4QQZLtkFd8TRDsrplTeBlMTKcKjvLX10nDhsF1rZcMO
 TGiDYy/sEA1zFhBzIQ5rJ9b5zvE8q023WJ5gXLxzcMjeki9hCHhik8jmUDT85KqHscFsTCWBexE
 7mm0mKo/stdn9rov8quD3jPXiflwLhIOx/qfooW/+zXfkg7rRj8Xy5Jpa3sWkUWisgEJBhlHvVE
 uCBcxo9YObdkimITjEijeXavIpgzYROx3atOdRul/dVI9+01f092GuPmIQQbk+vfiEJVyYABpkv
 AXDU0OBs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-10_04,2025-09-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0
 adultscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060000
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

T24gMjAyNS0wOS0xMCAxODoyNywgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLQo+IAo+IE1lc3NhZ2U6IDEKPiBEYXRlOiBUdWUsIDkgU2VwIDIwMjUgMTE6
MDk6NTUgLTA0MDAKPiBGcm9tOiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+
Cj4gVG86IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4sIFNyaXNo
IFNyaW5pdmFzYW4KPiAJPHNzcmlzaEBsaW51eC5pYm0uY29tPgo+IENjOiBncnViLWRldmVsQGdu
dS5vcmcsIGRhbmllbC5raXBlckBvcmFjbGUuY29tLCBwaGNvZGVyQGdtYWlsLmNvbSwKPiAJbmF5
bmFAbGludXguaWJtLmNvbSwgc3JpZGhhcm1AbGludXguaWJtLmNvbQo+IFN1YmplY3Q6IFJlOiBb
UEFUQ0ggdjJdIGtlcm46IHBlcmZvcm0gTlVMTCBjaGVjayBpbiB1bnJlZ2lzdGVyIHBhdGhzCj4g
CShjb21tYW5kL2V4dGNtZCkKPiBNZXNzYWdlLUlEOiA8NTdlY2VkNmYtNmIxMi00ZDk1LTk1M2Mt
OTgzMjliY2UzYjgyQGxpbnV4LmlibS5jb20+Cj4gQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBj
aGFyc2V0PVVURi04OyBmb3JtYXQ9Zmxvd2VkCj4gCj4gCj4gCj4gT24gOS85LzI1IDQ6MjIgQU0s
IFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPj4gCj4+IAo+Pj4gT24gOSBTZXAgMjAyNSwgYXQg
MTI6MjXigK9QTSwgU3Jpc2ggU3Jpbml2YXNhbiA8c3NyaXNoQGxpbnV4LmlibS5jb20+IAo+Pj4g
d3JvdGU6Cj4+PiAKPj4+IE1hbnkgbW9kdWxlcyBjYWxsIGdydWJfdW5yZWdpc3Rlcl97Y29tbWFu
ZCgpLCBleHRjbWQoKX0gZnJvbQo+Pj4gR1JVQl9NT0RfRklOSSgpIHdpdGhvdXQgY2hlY2tpbmcg
Zm9yIGEgZmFpbHVyZSBpbiByZWdpc3RyYXRpb24uCj4+PiBUaGlzIGNvdWxkIGxlYWQgdG8gYSBO
VUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgaW4gdW5yZWdpc3RyYXRpb24uCj4+PiAKPj4+IFBlcmZv
cm0gZXhwbGljaXQgTlVMTCBjaGVjayBpbiBib3RoIHRoZSB1bnJlZ2lzdGVyIGhlbHBlcnMuCj4+
PiAKPj4+IFNpZ25lZC1vZmYtYnk6IFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5pYm0u
Y29tPgo+PiAKPj4gUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGlu
dXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5p
Ym0uY29tPgo+IAoKSGkgU3Jpc2gsClRoYW5rIHlvdSBzbyBtdWNoIGZvciB0aGUgcGF0Y2ghCgpB
IGZhaWx1cmUgaW4gcmVnaXN0cmF0aW9uIHdpbGwgYW55d2F5cyByZXR1cm5zIE5VTEwuIFJlIGNo
ZWNraW5nIGl0IAptaWdodCBub3QgbWFrZSBhIHNlbnNlLiBEbyB5b3UgaGF2ZSBhbnkgc3BlY2lm
aWMgc2NlbmFyaW8gZm9yIHRoaXM/ClRoYW5rIHlvdSEKCgpSZWdhcmRzLApBdm5pc2ggQ2hvdWhh
bgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
