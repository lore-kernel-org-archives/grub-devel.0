Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D4E26CCD195
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 09:00:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBUhP-00076Z-6R; Wed, 22 Oct 2025 05:00:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vBUhM-00075j-KR
 for grub-devel@gnu.org; Wed, 22 Oct 2025 05:00:00 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vBUhK-0008VS-RM
 for grub-devel@gnu.org; Wed, 22 Oct 2025 05:00:00 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59M8ffrP014261;
 Wed, 22 Oct 2025 08:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=+N9jFF
 KzNcG5UpNPr1tt956h8nbL9wn4clKnJJd6lOQ=; b=MQ+KqVw5GW7+DH+FEnMxFj
 yb9tfdcpIaQTS867/rOkGFc9ozViPuomIRa+IvYE9aQ1WeZg89X0GRDHhbodfNl7
 G20xVNZZTs94umjyTiWn/BGW839tty8+fzLCTuH1kMJnkZbVTaEek3y42C0sfYf7
 e3YdAv1vUU4SUUvWOuiLWVO6ZDUj/qKRyr1cR6ryzseiLh9GYfQ93k5fbLI5jymV
 Kc0NOO2eWudluUoKoioQtTnFfPi4MQTaw/Gp73tI1oVjkmrqM6Et1JM5+x38yx5Z
 3nlycPMjhIGcVY+cd8nSF3z2cNJzGypjmndPGErqtVjNPKPF2LIZfhwiec0vTYgg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49v31caddf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 22 Oct 2025 08:59:28 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 59M8dn2B003744;
 Wed, 22 Oct 2025 08:59:28 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49v31caddd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 22 Oct 2025 08:59:28 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59M7FJaH024953;
 Wed, 22 Oct 2025 08:59:27 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49vpqjybe4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 22 Oct 2025 08:59:27 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59M8xQc933751738
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 22 Oct 2025 08:59:27 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C0C5758059;
 Wed, 22 Oct 2025 08:59:26 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2BB2958055;
 Wed, 22 Oct 2025 08:59:26 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 22 Oct 2025 08:59:26 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 22 Oct 2025 14:29:25 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Logan Gunthorpe <logang@deltatee.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, Alex
 Burmashev <alexander.burmashev@oracle.com>, "Vladimir 'phcoder' Serbinenko"
 <phcoder@gmail.com>, =?UTF-8?Q?Nagy_Elem=C3=A9r_K=C3=A1roly?=
 <nagy.elemer.karoly@gmail.com>
Subject: Re: [PATCH v3 1/4] io: Implement zstdio decompression
In-Reply-To: <20251021155628.19445-2-logang@deltatee.com>
References: <20251021155628.19445-1-logang@deltatee.com>
 <20251021155628.19445-2-logang@deltatee.com>
Message-ID: <bc6c428c48123f319e4ab8cbb6863351@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: u4F_8UYUG3W8t-nvgpU6lyPAAgsSTTQf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDE4MDAyMiBTYWx0ZWRfX+JZj9fXwKkHr
 OJBa3BJplo7/oSgwJvRb9a9prpItN3KFh3WoHswhzOJCTxVLsvnt2rcdKoI5DLpFnUwVQ3rUl9V
 xn/ceZoKeMM6mX99577URORiQVL+oECd2rTObdrIJJ37bMKSwumnbIuNqeUVAahCHOqZ5xu0tGs
 GVDZeQTImZ+Nm8t7v+CQkXuh0EL6W/KkBS6G3A+OPDLO7ciarVQco01Y/uvIoj9bxThcVLRLjKD
 hc2ZMTwPhMhYqvlXV4epEIoaWjEkREKcaaVPjlcmcw9uJBCyQY4kSxpraLXyt5k94GP3clVS38H
 fCR/KszNAIhr+fMNMBepKlgdWcva/14bBOTw+9Sxpk2kO/yYpY9DbBQ/lQl4bvnwEU249/dRgwb
 zlV9K1OXfPVLjAt5r6KTuIsV2hHvBw==
X-Proofpoint-GUID: LJWdiMevWSjiQR6FaXcEAFtfdwm1TW9B
X-Authority-Analysis: v=2.4 cv=SKNPlevH c=1 sm=1 tr=0 ts=68f89cf0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=gXLdhW2jAAAA:8 a=VnNF1IyMAAAA:8 a=ExvH6Fw-6kum9GAJ4u8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=0lgtpPvCYYIA:10 a=Dn9eIPSr_RzuO0KTJioD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-22_03,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501
 spamscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510180022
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

T24gMjAyNS0xMC0yMSAyMToyNiwgTG9nYW4gR3VudGhvcnBlIHdyb3RlOgo+IEFkZCB6c3RkIGJh
c2VkIGlvIGRlY29tcHJlc3Npb24uCj4gCj4gQmFzZWQgbGFyZ2VseSBvbiB0aGUgZXhpc3Rpbmcg
eHppbywgaW1wbGVtZW50IHRoZSBzYW1lIGZlYXR1cmVzIHVzaW5nCj4gdGhlIHpzdGQgbGlicmFy
eSBhbHJlYWR5IGluY2x1ZGVkIGluIHRoZSBwcm9qZWN0Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IExv
Z2FuIEd1bnRob3JwZSA8bG9nYW5nQGRlbHRhdGVlLmNvbT4KClJldmlld2VkLWJ5OsKgQXZuaXNo
wqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
