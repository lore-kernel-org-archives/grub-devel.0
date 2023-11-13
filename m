Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 772E9C4332F
	for <grub-devel@archiver.kernel.org>; Mon, 13 Nov 2023 23:27:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2gKJ-0007c7-K3; Mon, 13 Nov 2023 18:26:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r2gKH-0007bp-0p
 for grub-devel@gnu.org; Mon, 13 Nov 2023 18:26:41 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r2gKF-000321-3D
 for grub-devel@gnu.org; Mon, 13 Nov 2023 18:26:40 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ADNAFCe005477; Mon, 13 Nov 2023 23:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=PaVm0igk/c7rB9l8jMBkAOPAaCxdgVvdp253g7mdugM=;
 b=cDaFIhAgOpNQSFNMgSYNF0GRlJYQGt2g0tVnnl+HTF9r3iyqSpWGml7Cnsgh9orITq0E
 qWeBQh8gz326YE9Gr4O/IOyu0BBP+XDs3fO8a/DoLGne7ksC2nv+0+sS58QL8qAu8z44
 yIp5uxDea3W5mLTI2iTdw7Hi+WoEme4OjfThXEsLzgIV8XbDZDNq9llQZHlv6utCc2jD
 aJhHtDawnKDwP9TprNMt5/G2/g3mCg4NBLa3tw3ypXiyFnUCqVF2uKEG3mmVCSVXLtpV
 yjvE+ZEasgdReRhhhaEpl3ucgx2pmricA0a4BDzqwTh3XSGh+Ot5csdpLKPBZkBDs3i3 ug== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ubw7y0avy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Nov 2023 23:26:31 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ADMsOir013148; Mon, 13 Nov 2023 23:26:30 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3uap5jumea-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 13 Nov 2023 23:26:30 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ADNQRxU26673832
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 13 Nov 2023 23:26:28 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D8F7C58055;
 Mon, 13 Nov 2023 23:26:27 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EF8125804B;
 Mon, 13 Nov 2023 23:26:26 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 13 Nov 2023 23:26:26 +0000 (GMT)
Message-ID: <39803a8a-75c2-48e2-aeae-de83ef1283ad@linux.ibm.com>
Date: Mon, 13 Nov 2023 18:26:26 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/10] kern/ieee1275/cmain: ppc64: Introduce flags to
 identify Power VM and KVM
Content-Language: en-US
To: Michael Ellerman <mpe@ellerman.id.au>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 cpscherr@us.ibm.com, mahesh@linux.ibm.com, sourabhjain@linux.ibm.com,
 avnish.chouhan@ibm.com, Daniel Kiper <daniel.kiper@oracle.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
 <20231110160953.3918186-7-stefanb@linux.ibm.com> <8734xa8a9f.fsf@mail.lhotse>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <8734xa8a9f.fsf@mail.lhotse>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Zz5fusrUoEf-Ph4_nvaun5dLfsee_lDO
X-Proofpoint-GUID: Zz5fusrUoEf-Ph4_nvaun5dLfsee_lDO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-13_12,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0
 priorityscore=1501 clxscore=1015 mlxlogscore=548 bulkscore=0 mlxscore=0
 suspectscore=0 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311130183
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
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

CgpPbiAxMS8xMy8yMyAwMDo1OCwgTWljaGFlbCBFbGxlcm1hbiB3cm90ZToKPiBTdGVmYW4gQmVy
Z2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+IHdyaXRlczoKPj4gSW50cm9kdWNlIGZsYWdzIHRv
IGlkZW50aWZ5IFBvd2VyVk0gYW5kIFBvd2VyS1ZNIGFuZCBzZXQgdGhlbSB3aGVyZQo+PiBlYWNo
IHR5cGUgb2YgaG9zdCBoYXMgYmVlbiBkZXRlY3RlZC4KPiAKPiBNaW5vciBuaXQsICJQb3dlcktW
TSIgd2FzIHRoZSBuYW1lIG9mIGEgcHJvZHVjdGlzZWQgdmVyc2lvbiBvZiBLVk0gb24KPiBQb3dl
ciwgYnV0IGl0IHdhcyBkaXNjb250aW51ZWQgbWFueSB5ZWFycyBhZ28uCgpJIHdpbGwgcmVwbGFj
ZSBhbGwgb2NjdXJyZW5jZXMgb2YgUG93ZXJLVk0gd2l0aCBLVk0gb24gUG93ZXIgaW4gdGhlIApw
YXRjaCBkZXNjcmlwdGlvbnMuCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
