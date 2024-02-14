Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 99A58C48BC3
	for <grub-devel@archiver.kernel.org>; Wed, 14 Feb 2024 15:06:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1raGpY-0002nh-5j; Wed, 14 Feb 2024 10:05:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1raGpQ-0002fu-E5
 for grub-devel@gnu.org; Wed, 14 Feb 2024 10:05:40 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1raGpN-0005lK-LT
 for grub-devel@gnu.org; Wed, 14 Feb 2024 10:05:39 -0500
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 41EF3khA018626; Wed, 14 Feb 2024 15:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=CeWIc3tsvuGNbQMQPabhNdxglxncXGnsxQCemVPcmHU=;
 b=dWjVUOSLPbsT8iG9ZsZs4OHYzn7dQfNfohZhuFfAU/Tq8Bi5UTTgk5OPdFxweh91/TtL
 b4pn/zmkdYqiXJvM1Cast3Wuvrrd5tK5pHeYlYZ1yfOgQ5IB08PUQsi2sPNF5xlwWbjp
 JNg9s9sDs4DR17y5PXt3TI464gIF1w5ucrAGdtHfswKUMPv+6oYskBhC/Bo4r+tKuqGG
 8fKf3v9g6e7T+whjI+aWjw9RzezjZkxRWIHuXIDFc8sdutaziBbg7q0i8LoD3ZJDL9Mc
 5V60wGPUDn3t8Rbfd/CN984bcsK/YC8oMHICvqpydC+pG6lR72J11DlablP9jbrYKiF5 RA== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3w8ytv027c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Feb 2024 15:05:31 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 41ED6h3N024975; Wed, 14 Feb 2024 15:05:30 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3w6mfpejdr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Feb 2024 15:05:30 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 41EF5Rat17564284
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Feb 2024 15:05:29 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6864E5805D;
 Wed, 14 Feb 2024 15:05:27 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 12FEE58043;
 Wed, 14 Feb 2024 15:05:24 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 14 Feb 2024 15:05:23 +0000 (GMT)
Message-ID: <4910224b-81e4-4ca8-8ae1-0c0c1a0d63e1@linux.ibm.com>
Date: Wed, 14 Feb 2024 10:05:23 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: OpenStack boot regressions caused by "ppc64: Restrict memory
 allocations for kernel and initrd"
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Mate Kukri <mate.kukri@canonical.com>
Cc: Daniel Kiper <dkiper@net-space.pl>
References: <CAAfJHtruj=C2YK3+tfz=no8agesS-qr1vyFND7G47Uof_zY6aQ@mail.gmail.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <CAAfJHtruj=C2YK3+tfz=no8agesS-qr1vyFND7G47Uof_zY6aQ@mail.gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Cqp2ON6ptTWJ4mzoWBGfv8q7HZpLOU0a
X-Proofpoint-GUID: Cqp2ON6ptTWJ4mzoWBGfv8q7HZpLOU0a
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-02-14_08,2024-02-14_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1011 mlxscore=0 malwarescore=0 phishscore=0 bulkscore=0
 mlxlogscore=999 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2311290000 definitions=main-2402140116
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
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

CgpPbiAyLzE0LzI0IDA5OjMxLCBNYXRlIEt1a3JpIHdyb3RlOgo+IEhlbGxvLAo+IAo+IFdlIGhh
dmUgZGlzY292ZXJlZCBhIGJvb3QgcmVncmVzc2lvbiBvbiB2aXJ0dWFsIG1hY2hpbmVzIGluCj4g
Q2Fub25pY2FsJ3MgT3BlblN0YWNrIGNsb3VkIHdoZW4gdXBncmFkaW5nIGZyb20gMi4xMi1yYzEg
dG8gMi4xMiBvbgo+IHBwYzY0Lgo+IAo+IEl0IHdhcyB0cmFja2VkIGRvd24gdG8gdGhlIGZvbGxv
d2luZyBwYXRjaHNldDoKPiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWIt
ZGV2ZWwvMjAyMy0xMS9tc2cwMDE4OC5odG1sCj4gCj4gVGhlIGJvb3QgcmVncmVzc2lvbnMgc2Vl
bSB0byBiZSByZWxhdGVkIHRvIEdSVUIgcnVubmluZyBvdXQgb2YgbWVtb3J5Cj4gd2hlbiBsb2Fk
aW5nIGluaXRyZHM6Cj4gaHR0cHM6Ly9vYmplY3RzdG9yYWdlLnByb2RzdGFjazUuY2Fub25pY2Fs
LmNvbS9zd2lmdC92MS9BVVRIXzBmOWFhZTkxOGQ1YjQ3NDRiZjdiODI3NjcxYzg2ODQyL2F1dG9w
a2d0ZXN0LW5vYmxlL25vYmxlL3BwYzY0ZWwvei96c3lzLzIwMjQwMjEzXzIxNDAyNF9iZjZhZkAv
bG9nLmd6Cj4gCj4gQXMgYSB0ZW1wb3Jhcnkgc29sdXRpb24sIEkgaGF2ZSByZXZlcnRlZCB0aGUg
cGF0Y2hzZXQgaW4gVWJ1bnR1LCBidXQgSQo+IHdvbmRlciBpZiBhbnl0aGluZyBlbHNlIGlzIGVm
ZmVjdGVkIGJ5IHRoaXMuCgpJIGRvbid0IHRoaW5rIGl0J3MgYSBzb2x1dGlvbiB0byByZXZlcnQg
dGhpcyBjaGFuZ2Ugc2luY2UgZ3J1YiBpcyBub3QgCnN1cHBvc2VkIHRvIHVzZSB0aGUgbWVtb3J5
IGRlc2NyaWJlZCBpbiB0aGUgY292ZXIgbGV0dGVyLiBDYW4geW91IHRyeSB0byAKZ2l2ZSBtb3Jl
IG1lbW9yeSB0byBhIFZNPyBIb3cgbXVjaCBtZW1vcnkgZG8gdGhlIFZNcyBoYXZlPyBXaGF0IApo
eXBlcnZpc29yIGlzIHRoaXMsIEtWTSBvciBQb3dlclZNPwoKPiAKPiBNYXRlIEt1a3JpCj4gCj4g
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRl
dmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
