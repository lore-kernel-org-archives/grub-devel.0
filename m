Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE699D31A0E
	for <grub-devel@archiver.kernel.org>; Wed, 14 Jan 2026 04:56:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vfsvo-0001DH-TS; Tue, 13 Jan 2026 23:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1vfsvn-0001Cu-B9
 for grub-devel@gnu.org; Tue, 13 Jan 2026 23:56:31 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1vfsvl-0006t2-P8
 for grub-devel@gnu.org; Tue, 13 Jan 2026 23:56:31 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60DNjngD004230;
 Wed, 14 Jan 2026 04:56:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=J2/Nmz
 Do/LkpOgRAFCEU37y+iWdMIimgF8TABrdBBr8=; b=AKllLikk4KyhH87wiayMRo
 O6mlfhT8pKOU91whwbrAZ1Jk3/iOoPlcLD7zs9UJ/8+iAZOTwtEek01dEQG48QSj
 z94RGcDrIxpjTPio8//qK5ioOXtMLzhwD/8R5r7ljYOVXtg/2HSlkb5BgfL2Jsae
 okxKqvqbgXt1/REbA1VKlJR9S8DjPBIge7cyenXLojN2sf1zzddI/elatvGNdEzW
 SnBO3ctULohFUDPp7aTpZGMU7eeX+olxJccffP9yhPmRH+CPq0JO0H9jvBKd67ls
 WTQ+y5hJQdZwcO9gBQ397h+qizsAUpTARpRYDmcXpbtILWDqX9fR9t9UH5Nc0RHw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bke92yqvd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Jan 2026 04:56:25 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 60E4uOlt024242;
 Wed, 14 Jan 2026 04:56:24 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bke92yqvb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Jan 2026 04:56:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60E2sEqn025503;
 Wed, 14 Jan 2026 04:56:23 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4bm23n86mq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Jan 2026 04:56:23 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60E4u4Ih25035416
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jan 2026 04:56:05 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CB15358052;
 Wed, 14 Jan 2026 04:56:22 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9A43858056;
 Wed, 14 Jan 2026 04:56:20 +0000 (GMT)
Received: from [9.98.107.249] (unknown [9.98.107.249])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 14 Jan 2026 04:56:20 +0000 (GMT)
Message-ID: <d96cbe33-9ff2-4e27-8ee9-05e554f4de58@linux.ibm.com>
Date: Wed, 14 Jan 2026 10:26:19 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] build: Add grub-core/tests/crypto_cipher_mode_vectors.h
 file to EXTRA_DIST
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 development@efficientek.com, phcoder@gmail.com,
 ross.philipson@oracle.com, sudhakar@linux.ibm.com
References: <20260113180058.15314-1-daniel.kiper@oracle.com>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <20260113180058.15314-1-daniel.kiper@oracle.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Ey_2acqtL-ShEGb0ELrDMdD9lMsJ4Mqy
X-Authority-Analysis: v=2.4 cv=dYyNHHXe c=1 sm=1 tr=0 ts=696721f9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=0J5ieRw3AazL-tcug6YA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTE0MDAzNCBTYWx0ZWRfX3/ggag2ryO00
 ukBWGEzv9CoE9p4x7/kKt2bgJ2lKkIwVgeVEifK+MbLUOwrCaphEiNtM57mIhDNt42paOIYe5T/
 /Syrkb8B+xPKl6E46ZfPWLtKKQK8rYpf2Worc41esJ6eaPtS1mCSJV+VgjRjCsaIECivddMazQB
 jXTrjplUoSPRRclxn98dRz5E2Z1L7GwPLlxKBKbgfZ97wk6AQsvsqe63I1QMW+IDS/9Qn7ieEme
 3xXe8vMd9iu0ZCJkD1UGF6LVguUQy3Xql3BrSUPEtcZNwUkK1tmmJRrpXsADhfgeDkJNbyhleab
 JlTmPekkae0zZuKC+K7hfVwPQMMcoS+ZeOKswiL6T9VnmiOkZAbHZ/I6rjbdpmJGP4+0y0WKWt2
 Jr5T0HWXMMWNsZyFyy5AgAi3GU95j2KO01MDT6v0/XxPgl1ncexrFAOVst/TiOm1EvL82dlroBC
 qYgMrLq7+4a2nulCZ0A==
X-Proofpoint-GUID: LS4mkTQtrB_Be0ZdD2eEakFuoGwGDhOv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-14_01,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 clxscore=1011 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2601140034
Received-SPF: pass client-ip=148.163.156.1; envelope-from=ssrish@linux.ibm.com;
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

Ck9uIDEvMTMvMjYgMTE6MzAgUE0sIERhbmllbCBLaXBlciB2aWEgR3J1Yi1kZXZlbCB3cm90ZToK
PiBUaGlzIGZpbGUgd2FzIG5vdCBhZGRlZCB0byBFWFRSQV9ESVNUIGR1cmluZyB0ZXN0IGNyZWF0
aW9uLgo+Cj4gRml4ZXM6IDUxZWJjNmY2NyAodGVzdHM6IEFkZCBmdW5jdGlvbmFsIHRlc3RzIGZv
ciBlY2IvY2JjIGhlbHBlcnMpCj4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgo+IC0tLQo+ICAgY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IHwg
MSArCj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9j
b25mL01ha2VmaWxlLmV4dHJhLWRpc3QgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKPiBpbmRl
eCAyODhiYTFmODcuLmQyMmI2Yzg2MiAxMDA2NDQKPiAtLS0gYS9jb25mL01ha2VmaWxlLmV4dHJh
LWRpc3QKPiArKysgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKPiBAQCAtNzIsNiArNzIsNyBA
QCBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEKPiAgIEVYVFJBX0RJU1QgKz0g
JChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvaW5jbHVkZSAtbmFtZSAnKi5oJykKPiAgIEVYVFJB
X0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL2xpYiAtbmFtZSAn
Ki5oJykKPiAgIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2VmaWVtdS9ydW50aW1lL2NvbmZpZy5o
Cj4gK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL3Rlc3RzL2NyeXB0b19jaXBoZXJfbW9kZV92ZWN0
b3JzLmgKPiAgIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvYXNuMV90ZXN0LmgK
PiAgIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlL3Rl
c3RzL2FzbjEvdGVzdHMgLW5hbWUgJyouaCcpCj4gICBFWFRSQV9ESVNUICs9ICQoc2hlbGwgZmlu
ZCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tleV9wcm90ZWN0b3IgLW5h
bWUgJyouaCcpCgoKUmV2aWV3ZWQtYnk6IFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5p
Ym0uY29tPgoKVGhhbmsgWW91LApTcmlzaC4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
