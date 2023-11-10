Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E6F4C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 13:08:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1REH-0003aU-Kp; Fri, 10 Nov 2023 08:07:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1REF-0003aM-Lc
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:07:19 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hbathini@linux.ibm.com>)
 id 1r1RED-0006eL-GC
 for grub-devel@gnu.org; Fri, 10 Nov 2023 08:07:19 -0500
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AACil6j008451; Fri, 10 Nov 2023 13:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : from : subject : to : cc : references : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=sF4jYBDVJTwGCfgRARSTpA+zxt4NrWg8WPEN4HLeA8g=;
 b=eVLOJaTKJkJ/zV4nZw12GyM9WlFkFWsbJi/Yh+aj7oW+0To0nBAyWS1nv3YBsoONdUXx
 VMxOXPMrqDe1RzK800xCR34xu5+ncqZiewWh0QBeFlzVIc0CnnzBAVvvzAfhMnUBPuRO
 vKXPvpBN95ivnnb53hKTLhhPhc5LBBK7FEfoijZQOZIlMC5CCsALaajKG+c3gZSGRNjq
 Ocorv+wPZt9bk+SZujJ2BOOvsAXTK8ARW284JXM/LlnnKKSQT95f47Cxi2Gn6Ts3SWac
 Vgwb9DoP3ycmU4b+VQGgoXE1BJLGJ/f8eLEZOpSiFV2oEKUj0XjaVipSOP7+JhbtUVDs TA== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9mpb949y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:07:06 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAB3pbA028283; Fri, 10 Nov 2023 13:07:05 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22txnm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 13:07:05 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAD6ww146400206
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 13:06:58 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4149F20049;
 Fri, 10 Nov 2023 13:06:58 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A765720040;
 Fri, 10 Nov 2023 13:06:56 +0000 (GMT)
Received: from [9.43.122.177] (unknown [9.43.122.177])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 13:06:56 +0000 (GMT)
Message-ID: <2a2875dc-2f8e-28ef-4371-4d7b5ca33e08@linux.ibm.com>
Date: Fri, 10 Nov 2023 18:36:55 +0530
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
From: Hari Bathini <hbathini@linux.ibm.com>
Subject: Re: [PATCH 1/9] kern/ieee1275/init: ppc64: Introduce a request for
 regions_claim
To: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-2-stefanb@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <20231031175031.370824-2-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: oidPWnwPD8gTl2nGxgEW5a9EgZsZ6yDl
X-Proofpoint-ORIG-GUID: oidPWnwPD8gTl2nGxgEW5a9EgZsZ6yDl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_09,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 adultscore=0
 mlxlogscore=794 clxscore=1011 lowpriorityscore=0 malwarescore=0
 bulkscore=0 phishscore=0 suspectscore=0 priorityscore=1501 impostorscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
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

CgpPbiAzMS8xMC8yMyAxMToyMCBwbSwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBUaGUgcmVnaW9u
c19jbGFpbSgpIGZ1bmN0aW9uIGxpbWl0cyB0aGUgYWxsb2NhdGlvbiBvZiBtZW1vcnkgcmVnaW9u
cwo+IGJ5IGV4Y2x1ZGluZyBjZXJ0YWluIG1lbW9yeSBhcmVhcyBmcm9tIGJlaW5nIHVzZWQgYnkg
Z3J1Yi4gVGhpcyBmb3IKPiBleGFtcGxlIGluY2x1ZGVzIGEgZ2FwIGJldHdlZW4gNjQwTUIgYW5k
IDc2OE1CIGFzIHdlbGwgYXMgYW4gdXBwZXIKPiBsaW1pdCBiZXlvbmQgd2hpY2ggbm8gbWVtb3J5
IG1heSBiZSB1c2VkIHdoZW4gYW4gZmFkdW1wIGlzIHByZXNlbnQuCj4gSG93ZXZlciwgdGhlIGll
ZWUxMjc1IGxvYWRlciBmb3Iga2VybmVsIGFuZCBpbml0cmQgY3VycmVudGx5IGRvZXMgbm90Cj4g
Y3VycmVudCB1c2UgcmVnaW9uc19jbGFpbSgpIGZvciBtZW1vcnkgYWxsb2NhdGlvbiBvbiBQb3dl
clZNIGFuZAoKcy9jdXJyZW50bHkgZG9lcyBub3QgY3VycmVudCB1c2UvY3VycmVudGx5IGRvZXMg
bm90IHVzZS8KClRoYW5rcwpIYXJpCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
