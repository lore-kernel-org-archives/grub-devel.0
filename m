Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94C11D1BDDA
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 18:21:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t81hR-0007Fc-Dm; Mon, 04 Nov 2024 13:21:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t81h7-00076x-F2
 for grub-devel@gnu.org; Mon, 04 Nov 2024 13:20:54 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t81h5-0005iW-Hy
 for grub-devel@gnu.org; Mon, 04 Nov 2024 13:20:53 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A4IAQ6v010106;
 Mon, 4 Nov 2024 18:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=FcFth5
 7BX0X14+Nv9Y1slOGrFu06hwH4BgqI3/KcuyU=; b=VEMS7MPBatdh1d1TWixoMY
 FWw1OU/3JRSemzmx9VQyj6/A5kQh7pC+OBGhrpMSXiNxrvuIkhe3pQe3tzDKsZX8
 0Qe+R27VDzWVjujnoqFbBChBr3DAd0IuuHV+tHzwzVWA8VPNdBGgZEiBkxi3nQS4
 ZfLMkxxtJhyjbRDouNPIKKP1Vz1WpW0MBZ2Ujl8W1tXJFqmhT3RK42kql+dbcP2a
 GDGdLbf4NmNaYLTISzEca0VohmRp0hemKpO32GLoqv1vSI+TwzHpgy5qntRsItgT
 K4eskN4cQqirubN/fJwt8Smi06Xdu7He9exfVsdbUWedZKJ5V1rc7khOn9Pej9kA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42q3a7r13a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Nov 2024 18:20:49 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4A4IIHR4024641;
 Mon, 4 Nov 2024 18:20:48 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42q3a7r138-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Nov 2024 18:20:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A4AFePY019503;
 Mon, 4 Nov 2024 18:20:47 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 42p0mj2has-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 04 Nov 2024 18:20:47 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A4IKkRJ43844104
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 4 Nov 2024 18:20:47 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BACB558056;
 Mon,  4 Nov 2024 18:20:46 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CE56B58052;
 Mon,  4 Nov 2024 18:20:45 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  4 Nov 2024 18:20:45 +0000 (GMT)
Message-ID: <5935e470-6983-4f09-8c3a-921e3cdf25c0@linux.ibm.com>
Date: Mon, 4 Nov 2024 13:20:45 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v21 21/33] tss2: Add TPM2 types and Marshal/Unmarshal
 functions
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20241104073208.8692-1-glin@suse.com>
 <20241104073208.8692-22-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241104073208.8692-22-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: xk5RfMSsuus9DlJehMvTAnfyDS8DNU6x
X-Proofpoint-GUID: CfoP5o8r5vZcT-3z-XvUO1MlEpQ2nHkw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 clxscore=1015 adultscore=0
 malwarescore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411040149
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

CgpPbiAxMS80LzI0IDI6MzEgQU0sIEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+IFRo
aXMgY29tbWl0IGFkZHMgdGhlIG5lY2Vzc2FyeSBUUE0yIHR5cGVzIGFuZCBzdHJ1Y3RzIGFzIHRo
ZSBwcmVwYXJhdGlvbgo+IGZvciB0aGUgVFBNMiBTb2Z0d2FyZSBTdGFjayAoVFNTMikgc3VwcG9y
dC4gVGhlIE1hcnNoYWwvVW5tYXJzaGFsCj4gZnVuY3Rpb25zIGFyZSBhbHNvIGFkZGVkIHRvIGhh
bmRsZSB0aGUgZGF0YSBzdHJ1Y3R1cmUgdG8gYmUgc3VibWl0dGVkIHRvCj4gVFBNMiBjb21tYW5k
cyBhbmQgdG8gYmUgcmVjZWl2ZWQgZnJvbSB0aGUgcmVzcG9uc2UuCj4gCj4gQ2M6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBIZXJuYW4gR2F0
dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lw
ZXJAb3JhY2xlLmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9saWIvdHNzMi90c3MyX211LmMgICAg
ICB8IDExNzQgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgIGdydWItY29yZS9saWIv
dHNzMi90c3MyX211LmggICAgICB8ICAzOTcgKysrKysrKysrKwo+ICAgZ3J1Yi1jb3JlL2xpYi90
c3MyL3RzczJfc3RydWN0cy5oIHwgIDc5NiArKysrKysrKysrKysrKysrKysrCj4gICBncnViLWNv
cmUvbGliL3RzczIvdHNzMl90eXBlcy5oICAgfCAgNDA0ICsrKysrKysrKysKPiAgIDQgZmlsZXMg
Y2hhbmdlZCwgMjc3MSBpbnNlcnRpb25zKCspCj4gICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1j
b3JlL2xpYi90c3MyL3RzczJfbXUuYwo+ICAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9s
aWIvdHNzMi90c3MyX211LmgKPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3Rz
czIvdHNzMl9zdHJ1Y3RzLmgKPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL3Rz
czIvdHNzMl90eXBlcy5oCj4gCgo+ICsKPiArLyogQnVmZmVyIFNpemUgQ29uc3RhbnRzICovCj4g
KyNkZWZpbmUgVFBNX01BWF9QQ1JTICAgICAgICAgICAgICAgICAgICAgIDMyCgpUaGlzIHNob3Vs
ZCBiZSAyNCBhbmQgaXQgc2VlbXMgdGhhdCBpdCBjYW4gYmUgY2hhbmdlZCBlYXNpbHkuCgpSZXZp
ZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
