Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FE35CAC5B0
	for <grub-devel@archiver.kernel.org>; Tue,  7 Oct 2025 05:24:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v60BZ-0003Z3-Tj; Tue, 07 Oct 2025 01:24:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v60BY-0003Yk-AR
 for grub-devel@gnu.org; Tue, 07 Oct 2025 01:24:28 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v60BW-0000sP-RU
 for grub-devel@gnu.org; Tue, 07 Oct 2025 01:24:28 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 596JtmfP026825;
 Tue, 7 Oct 2025 05:24:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=vTjEM0
 Gxj2mHxF4hesx8dMynM+29/lkVkEpvyransMc=; b=e8cSw5CDryM/AlFvyZwDGE
 o4D2v/KqlO9SFm9l2pUDEqfCz69ELZf1ogC28G9IB9hMXfdG4ShsLjWwQydk7p1O
 zK64prH6P/ChCcPLwFAWyF4hZKZdzuOXJNoD5IvQms/8Pl3OJ5eEw8Ky6VrpCIEp
 3vhSpVNGAyt+7V3VR8mTtbggVwcpYoDIrp3RY3JEgiASjh82S2l/hGFsnyFdQ6iz
 Kgpfh65RLjqdPmX9TnigzzBN/65nx23C2HKdo2dfCF3qVbo7RJybjqqQq4OZ3Js4
 1DLKpZLBLJtYQH0cBY5JLty8R8WgXMINVeJBDhhNxYQ0IwjD8DYphnH7pL64MrcA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49jt0pctb2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 07 Oct 2025 05:24:25 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5975MauM016244;
 Tue, 7 Oct 2025 05:24:25 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49jt0pctb0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 07 Oct 2025 05:24:25 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5971lp0F013221;
 Tue, 7 Oct 2025 05:24:24 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49kg4jhg57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 07 Oct 2025 05:24:24 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5975ONDu56689048
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 7 Oct 2025 05:24:23 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A26BD5805B;
 Tue,  7 Oct 2025 05:24:23 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 255C358055;
 Tue,  7 Oct 2025 05:24:23 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  7 Oct 2025 05:24:23 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 07 Oct 2025 10:54:22 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, ngompa13@gmail.com, mlewando@redhat.com,
 daniel.kiper@oracle.com
Subject: Re: [PATCH v2 2/9] util/grub-editenv: add fs_envblk open helper
In-Reply-To: <yrzgozxv2zc63day3zucg4y5am6nidgn4pk3cfkjtweaauhlz2@idbcvdndmk4j>
References: <mailman.4306.1757927367.1200.grub-devel@gnu.org>
 <87c0dd8f4b1f0f2841099548ebc8863a@linux.ibm.com>
 <yrzgozxv2zc63day3zucg4y5am6nidgn4pk3cfkjtweaauhlz2@idbcvdndmk4j>
Message-ID: <29dbc31ee0551a951abe6a2279098782@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=XvT3+FF9 c=1 sm=1 tr=0 ts=68e4a409 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=c_YkP-LDfglL52T2pPYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: 5ZNK182mPbWxLs9lsxpwRqq-czzlT4mj
X-Proofpoint-GUID: X4q_cF-mTpIxcQ6-zPmPcNAFWIV04MD7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDA0MDAwOSBTYWx0ZWRfX5XwljvZMiwgv
 V46Fx18DR+sRKj0z9UX8Te+e97PfCbRl/LsSA/5Qz6wjY8VVz450Cdj7xpfrbCKRJJC0IdIAZlW
 jvh31fg8Pfjt0GnZ5DrrtrM7yiGlcAErv6cEpmOHl42RgkvpvOJrpDHiujA6vM9+x0mclbrnW4e
 HniuYSztnyTG2yEC3V5WoviZyC8XqSiPxLQ8i/51UwPo+PaJZGl8IfKCgQJL9FhoXeeNRyfJnNO
 9M6KvC25OqzHUqzSLeMrz68bouOd0J9SRzHi3xMJNeVtdcQbF4YLLkkyS2HGUgwBf527bzpH0op
 ttIccwXR2WHrfTTTiFYHzxEQkmYKNdqTExYVrGXWovmARXpFrxJD112HO0e8DcpbrTMmUPG8tQL
 VP+T8yoVlXboek7wv81Gue8xLHaPVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-06_07,2025-10-06_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 phishscore=0 priorityscore=1501 clxscore=1015 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2510040009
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

T24gMjAyNS0xMC0wMiAxMToxNCwgTWljaGFlbCBDaGFuZyB3cm90ZToKPiBIaSBBdm5pc2gsCj4g
Cj4gU29ycnkgZm9yIHRoZSBsYXRlIHJlcGx5LiBQbGVhc2UgY2hlY2sgbXkgY29tbWVudHMgYmVs
b3c6Cj4gCj4gT24gV2VkLCBTZXAgMTcsIDIwMjUgYXQgMDQ6MTM6MjFQTSArMDUzMCwgQXZuaXNo
IENob3VoYW4gd3JvdGU6Cj4+IE9uIDIwMjUtMDktMTUgMTQ6MzksIGdydWItZGV2ZWwtcmVxdWVz
dEBnbnUub3JnIHdyb3RlOgo+PiA+IE1lc3NhZ2U6IDMKPj4gPiBEYXRlOiBNb24sIDE1IFNlcCAy
MDI1IDE3OjA4OjQxICswODAwCj4+ID4gRnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2Uu
Y29tPgo+PiA+IFRvOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxAZ251
Lm9yZz4KPj4gPiBDYzogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPiwJTWFydGEgTGV3
YW5kb3dza2EKPj4gPiAJPG1sZXdhbmRvQHJlZGhhdC5jb20+Cj4+ID4gU3ViamVjdDogW1BBVENI
IHYyIDIvOV0gdXRpbC9ncnViLWVkaXRlbnY6IGFkZCBmc19lbnZibGsgb3BlbiBoZWxwZXIKPj4g
PiBNZXNzYWdlLUlEOiA8MjAyNTA5MTUwOTA4NDguMTMxOTM3LTMtbWNoYW5nQHN1c2UuY29tPgo+
PiA+Cj4+ID4gVGhpcyBwYXRjaCBhZGRzIHRoZSBsb2dpYyB0byBsb2NhdGUgYW5kIG9wZW4gYW4g
ZW52aXJvbm1lbnQgYmxvY2sgdGhhdAo+PiA+IGlzIHN0b3JlZCBpbiBhIHJlc2VydmVkIGFyZWEg
b24gdGhlIGRldmljZS4gSXQgaW50cm9kdWNlcyB0aGUgZnVuY3Rpb24KPj4gPiBmc19lbnZibGtf
b3BlbiB0b2dldGhlciB3aXRoIGhlbHBlciByb3V0aW5lcyB0byByZWFkIHRoZSBibG9jayBwb2lu
dGVkCj4+ID4gdG8gYnkgdGhlIGVudl9ibG9jayB2YXJpYWJsZSwgYW5kIHRvIGNyZWF0ZSB0aGUg
YmxvY2sgb24gZGlzayB3aGVuIGl0Cj4+ID4gZG9lcyBub3QgeWV0IGV4aXN0LiBXaGVuIGEgYmxv
Y2sgaXMgY3JlYXRlZCwgdGhlIGNvZGUgcmVjb3JkcyBpdHMKPj4gPiBsb2NhdGlvbiBpbnNpZGUg
dGhlIGZpbGUgYmFzZWQgZW52YmxrIGJ5IHNldHRpbmcgZW52X2Jsb2NrIGluIGJsb2NrIGxpc3QK
Pj4gPiBzeW50YXggb2Ygb2Zmc2V0IHBsdXMgc2l6ZSBpbiBzZWN0b3JzLgo+PiA+Cj4+ID4gVGhl
IGVudl9ibG9jayB2YXJpYWJsZSBhY3RzIGFzIGEgbGluayBmcm9tIHRoZSBmaWxlIGVudmJsayB0
byB0aGUgcmF3Cj4+ID4gZGlzayByZWdpb24gc28gdGhhdCBsYXRlciBydW5zIG9mIGdydWIgZWRp
dGVudiBjYW4gZm9sbG93IGl0IGFuZCBhY2Nlc3MKPj4gPiB0aGUgZXh0ZXJuYWwgYmxvY2suIFRo
ZSBoZWxwZXIgaXMgZXhwb3NlZCB0aHJvdWdoIGEgc21hbGwgb3BzIHRhYmxlCj4+ID4gYXR0YWNo
ZWQgdG8gZnNfZW52YmxrIHNvIHRoYXQgbGF0ZXIgcGF0Y2hlcyBjYW4gY2FsbAo+PiA+IGZzX2Vu
dmJsay0+b3BzLT5vcGVuIHdpdGhvdXQgdG91Y2hpbmcgY29yZSBjb2RlIGFnYWluLiBBdCB0aGlz
IHN0YWdlCj4+ID4gdmFyaWFibGVzIGFyZSBzdGlsbCBzdG9yZWQgaW4gdGhlIGZpbGUgZW52Ymxr
IGFuZCBubyByZWRpcmVjdGlvbiBoYXMKPj4gPiBiZWVuIGFwcGxpZWQuCj4+ID4KPj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+CgpSZXZpZXdlZC1ieTrC
oEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
