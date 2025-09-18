Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1B3DCAC59A
	for <grub-devel@archiver.kernel.org>; Thu, 18 Sep 2025 06:25:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uz85M-0003m2-SI; Thu, 18 Sep 2025 02:25:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz85H-0003ke-PF
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:25:36 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz85F-0007yM-Hh
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:25:35 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58HHwrRY012571;
 Thu, 18 Sep 2025 06:25:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=yf76AW
 Uu1jucKNXQCN2LULU9GlRQvvRe/2Pj9yBHJ+E=; b=QbMd9vDZoVfth6CjqBe9uu
 DUW9mPm/S0wIg1z8pPyqXQLm/NcR5EFAL3Nh26HH7Xu9vP40ulZhLIjNacBa+vJF
 9sSL+9iFceSnwXiFoy3J3DaidL06JNneqP4D/BcDB5ARDCEZHwb44L9Bg5mMsK56
 7JZGQmI6/gap8HZySiXmUO30sXNoG4zf/HkKkERWpgg16IhSZWZpo/IrvFbQhsJd
 k7NQAya29u+wMuTU3x4SdlLb5YhgHvM9e1XCPBW2X1Lg0S6Wo0FO2mgc/NXMQVn7
 wEC8VaoTMAIpcm3lkPmNQGe15gZt3rgNuF2ZaCA8NDvM4Qk88RHfjrjxn5XRI1/w
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4j8dws-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:25:29 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58I60K5t027308;
 Thu, 18 Sep 2025 06:25:28 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495mend5gj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:25:28 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58I6PQYo27722244
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 18 Sep 2025 06:25:26 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 752C05805E;
 Thu, 18 Sep 2025 06:25:26 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5528A58060;
 Thu, 18 Sep 2025 06:25:25 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 18 Sep 2025 06:25:25 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 18 Sep 2025 11:55:24 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v11 15/22] appended signatures: GRUB commands to manage
 the certificates
In-Reply-To: <20250915110129.20898-16-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
 <20250915110129.20898-16-sudhakar@linux.ibm.com>
Message-ID: <bd8f661b2a9e90b950163c3653dc23a6@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Qf5mvtbv c=1 sm=1 tr=0 ts=68cba5d9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=Z9imRYKuucme30DnF2AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: 2u1ee0XvxQ_1vR-_kO4GMBgHNxpcPsg7
X-Proofpoint-GUID: 2u1ee0XvxQ_1vR-_kO4GMBgHNxpcPsg7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfXzMD4uVNdW98p
 P18vSVRlLur0ZqfkJ5ttng+2IOZx6owmE5uT7sgxOAXXzAx+haS8NsJao4Xu161mgX7ONKbAYHL
 HlUdTGUyXWA/Z2/MG0gKxaQiM5zng9/4o6mvStmWOr02UIPQHx7g4Scr4/yLzQgwXmudyY3ptpK
 SwG5h91wYaIH5LjQB+/h7iGczATTLRJ5ZN5v3Sjy4WOjyyniF3+nu+KGXJnhaGPWVkvjc/h/8yp
 KK75q4HOmfgpR1l23EtRy4rAieR4JZPLHiDnyvXgZKZP02y172Y46cLGpc3OTlyL3zTiKNqsEC0
 eeE7emDlI3L82aSQs0f9/4XMPVLqYS+NYtxa9c+PxGUo/ts6JGTcM0F2V4kcEjf86PAK6Ou1wws
 nizu9MHp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-18_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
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

T24gMjAyNS0wOS0xNSAxNjozMSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+IEludHJvZHVj
aW5nIHRoZSBmb2xsb3dpbmcgR1JVQiBjb21tYW5kcyB0byBtYW5hZ2UgdGhlIGNlcnRpZmljYXRl
cy4KPiAKPiAgMS4gYXBwZW5kX2xpc3RfZGI6Cj4gICAgICAgU2hvdyB0aGUgbGlzdCBvZiB0cnVz
dGVkIGNlcnRpZmljYXRlcyBmcm9tIHRoZSBkYiBsaXN0Cj4gIDIuIGFwcGVuZF9hZGRfZGJfY2Vy
dDoKPiAgICAgICBBZGQgdGhlIHRydXN0ZWQgY2VydGlmaWNhdGUgdG8gdGhlIGRiIGxpc3QKPiAg
My4gYXBwZW5kX2FkZF9kYnhfY2VydDoKPiAgICAgICBBZGQgdGhlIGRpc3RydXN0ZWQgY2VydGlm
aWNhdGUgdG8gdGhlIGRieCBsaXN0Cj4gIDQuIGFwcGVuZF92ZXJpZnk6Cj4gICAgICAgVmVyaWZ5
IHRoZSBzaWduZWQgZmlsZSB1c2luZyBkYiBsaXN0Cj4gCj4gTm90ZSB0aGF0IGlmIHNpZ25hdHVy
ZSB2ZXJpZmljYXRpb24gKGNoZWNrX2FwcGVuZGVkX3NpZ25hdHVyZSkgaXMgc2V0Cj4gdG8gZW5m
b3JjZSwKPiB0aGUgYXBwZW5kX2FkZF9kYl9jZXJ0IGFuZCBhcHBlbmRfYWRkX2RieF9jZXJ0IGNv
bW1hbmRzIG9ubHkgYWNjZXB0IHRoZQo+IGZpbGUg4oCYWDUwOV9jZXJ0aWZpY2F0ZeKAmSB0aGF0
IGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZS4KPiAKPiBTaWduZWQtb2ZmLWJ5
OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWth
ciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTrCoEF2bmlzaMKg
Q2hvdWhhbsKgPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
