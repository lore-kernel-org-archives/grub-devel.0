Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2A405EF48DC
	for <grub-devel@archiver.kernel.org>; Fri, 13 Feb 2026 08:04:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqo9w-0005Fd-C5; Fri, 13 Feb 2026 03:04:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vqo9t-0005EZ-Mq
 for grub-devel@gnu.org; Fri, 13 Feb 2026 03:04:13 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vqo9s-0000LY-7L
 for grub-devel@gnu.org; Fri, 13 Feb 2026 03:04:13 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61CMO3SV3125577
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 08:04:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Ow/SX0
 OxTlzPHqKBFmyvw8RhkEa3Tx/E3+uRwx/ZpEA=; b=DHFtVAnG4B/df4tmk/8zyU
 D7Fptyg52ImnCrq5jpCIzcaq3dygrsuInqluWKbPW2GgqsAyx6VfjNbInt2DGCif
 otarpLqSqE5qqudOE4Z++92G7sVjP+iruoMMvHg0XXQmYs1+h97YkmseGyhnpd5N
 HmsNAhxeWmE9XbBZDlFE7iU1EJqLdiYtqYm3YjwajwJLfCHRhuQrBd8wmlA8FxSE
 anfwlFHGdkApuyPy3sshwEc0MagQPIvyqZple5ASNeBLDzd/TFaLByunqeODSe0i
 FjVMiivrRjzBeJVcePRCrITZL75gpxI/qSEyw2/w8vz5+IRs8rIqHAf7b4k4plmg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4c696x73yx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 08:04:08 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61D31YXx019277
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 08:04:08 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4c6hxkdtwj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 08:04:08 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61D846wx4194952
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Feb 2026 08:04:06 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3E1DC5803F;
 Fri, 13 Feb 2026 08:04:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DEDBB58056;
 Fri, 13 Feb 2026 08:04:05 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Feb 2026 08:04:05 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 13 Feb 2026 13:34:05 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Srish Srinivasan <ssrish@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Sudhakar Kuppusamy
 <sudhakar@linux.ibm.com>, Sridhar Markonda <sridharm@linux.ibm.com>
Subject: Re: [PATCH v6 0/6] NVMeoFC support on Grub
In-Reply-To: <bb9b0910-e9b1-41ac-ad0b-8a06f098ba72@linux.ibm.com>
References: <20250730053405.41417-1-avnish@linux.ibm.com>
 <bb9b0910-e9b1-41ac-ad0b-8a06f098ba72@linux.ibm.com>
Message-ID: <dc71829a18576a62d35f7f86bacdbafe@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=WZYBqkhX c=1 sm=1 tr=0 ts=698edaf8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=ZLP7ezuht-58YnR-dIMA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: tFwhq4FxhmdxoG-Z67vrag_4_Xx-UwH-
X-Proofpoint-ORIG-GUID: tFwhq4FxhmdxoG-Z67vrag_4_Xx-UwH-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjEzMDA1OSBTYWx0ZWRfXz003MwD4S5w/
 pHimwv8g0p9qjaL5ZYQo5e8/82fq67ktlZMebaYSI7ata7e6MzVw+XudCY8vR2dokLsicQ49nAr
 ngqnwm/wF++ZUjD8JobCZe7Di3RlAoJ7pAMtpsG8ICRg4/677GuvdcD7hOyAuz7Z7fh8DYDhpXx
 hsKhfLaPB/VeZNL8FBp2Qq907MqqZJhZ91GGMIa8gbPiVxEb3mVpIYBnyQgPIy05+qetAkXdjpZ
 Im1N3VmKYlr6bgxMu/zq7P9aR6Mcs+RxeGmrJs4x8p/u07w0R1lOrxvr8uAKTUbh3A2aNM9LXJn
 xpIoMv6NfW2RauteHA4afu81X618SevN+3Tl2747MTbhIPspeXb058m97+IPUet7xn7wRfjHObd
 KNjgAo7GPIlYnVdgMWYmgbBhoY14T5+htOWkgPOrNTMLSz+ziUpIIJTidC8FMMzUZSHI4t4TerB
 WAcRaJvpY1429MTdYgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-13_01,2026-02-12_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2601150000
 definitions=main-2602130059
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

T24gMjAyNi0wMi0xMyAwNDoyMSwgU3Jpc2ggU3Jpbml2YXNhbiB3cm90ZToKPiBIaSBBdm5pc2gs
Cj4gCj4gTm90aWNlZCB0aGUgZm9sbG93aW5nIGJ1aWxkIGVycm9yIG9uIHRoZSBwb3dlcnBjLWll
ZWUxMjc1IHBsYXRmb3JtLgoKSGkgU3Jpc2gsCgpUaGFua3MgZm9yIG5vdGlmeWluZy4gSSdsbCBy
ZWJhc2UgdGhlIHBhdGNoZXMgaW4gbmV4dCB2ZXJzaW9uIQoKUmVnYXJkcywKQXZuaXNoIENob3Vo
YW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
