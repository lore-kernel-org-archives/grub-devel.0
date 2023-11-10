Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51762C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 13:09:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1RFv-0004XK-8X; Fri, 10 Nov 2023 08:09:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RFu-0004Wh-3C
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:09:02 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RFs-00071D-Di
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:09:01 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AACgQ2Q031946; Fri, 10 Nov 2023 13:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : from : subject : to : cc : references : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=O+MSkkoTUHqmATR5ExN7eW27hJxqGCPa8FXqVMY11Tc=;
 b=RawqWI5xx11fDGC71cQCjRiHZS3V7i21kq42pLh33tpzB2u7EV2C6SPIQpRlzDO7uMpT
 o56/aJNwb199seV/m0mbUTQSyq5VsM5EFkr6ErCl3hMOWP0dE6xsf7am/qTymv+BIsMH
 Jym/Yq6lMjlrkRHAR45W9caqZm6iV+juNV13XCVUnkpZRGPybl6fggDHtuuD92p68bfJ
 kHvbRmnLxVNxkcZRe9KZCuZSwb8quyKNmzgAe3IH6PqQhYs1tqevsivNpTx2HQBMDMHb
 5/CCtXTUSo+Xn9oY3L3mjGUjGXNw9+6G5m4M1+pyv6+CNPPOpqDvqHKS0glDjL/zAv5h 0w== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9mrp0rh5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:08:55 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAAuewt014332; Fri, 10 Nov 2023 13:07:31 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22ayud-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:07:31 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAD7Pen10027592
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 13:07:25 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C4D052004E;
 Fri, 10 Nov 2023 13:07:25 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1B04720049;
 Fri, 10 Nov 2023 13:07:24 +0000 (GMT)
Received: from [9.43.122.177] (unknown [9.43.122.177])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 13:07:23 +0000 (GMT)
Message-ID: <8d4af3ee-e406-67c8-6a52-4fcedf22a7ec@linux.ibm.com>
Date: Fri, 10 Nov 2023 18:37:23 +0530
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
From: Hari Bathini <hbathini@linux.ibm.com>
Subject: Re: [PATCH 3/9] kern/ieee1275/init: ppc64: Return allocated address
 and len using context
To: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-4-stefanb@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20231031175031.370824-4-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: K3sWe6M3Qp-7NxPv94JlFYqD4NFZfHFR
X-Proofpoint-GUID: K3sWe6M3Qp-7NxPv94JlFYqD4NFZfHFR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_09,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 spamscore=0 suspectscore=0 impostorscore=0 mlxscore=0 bulkscore=0
 mlxlogscore=846 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100108
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=hbathini@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-3.265,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

CgpPbiAzMS8xMC8yMyAxMToyMCBwbSwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBSZXR1cm4gdGhl
IGFsbG9jYXRlZCBhZGRyZXNzIGFuZCB0aGUgbGVuZ3RoIG9mIHRoZSBtZW1vcnkgYmxvY2sgaW4g
dGhlCj4gcmVxdWVzdCBzdHJ1Y3R1cmUgaWYgYSBtZW1vcnkgYWxsb2NhdGlvbiB3YXMgYWN0dWFs
bHkgZG9uZS4gTGVhdmUgdGhlCj4gYWRkcmVzcyB1bnRvdWNoZWQgb3RoZXJ3aXNlLiBUaGlzIGVu
YWJsZXMgYSBjYWxsZXIgd2hvIHdhbnRzIHRvIHVzZSB0aGUKPiBhbGxvY2F0ZWQgbWVtb3J5IGRp
cmVjdGx5IChyYXRoZXIgdGhhbiBhZGRpbmcgdGhlIG1lbW9yeSB0byB0aGUgaGVhcCkgdG8KPiBz
ZWUgd2hlcmUgbWVtb3J5IHdhcyBhbGxvY2F0ZWQuIE5vbmUgb2YgdGhlIGN1cnJlbnQgY2FsbGVy
cyBuZWVkcyB0aGlzCgpzL2NhbGxlcnMgbmVlZHMgdGhpcy9jYWxsZXJzIG5lZWQgdGhpcy8KClRo
YW5rcwpIYXJpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
