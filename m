Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E456CCFA1A
	for <grub-devel@archiver.kernel.org>; Wed, 12 Nov 2025 10:31:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJ88f-00040o-B3; Wed, 12 Nov 2025 05:31:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ88e-0003zk-0j
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:31:44 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJ88a-0003nK-Qu
 for grub-devel@gnu.org; Wed, 12 Nov 2025 05:31:43 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AC8I43d024315;
 Wed, 12 Nov 2025 10:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=w4dhAB
 wJS/tKdgxYX2KMGBrE4EJKk/5vRP02hBskstM=; b=TxYcI4A4y5kWKzGebLc8og
 WPDT7a7BQESsDvrOXpVXRO38LBJURFgQol62c1JX2T3USggX43eAbvFsM/WkTa+0
 BuIx3zFN/5N7VB+q/TpFPHntLuOHrq+W74zogqjX8FVJJ6s/dYDWPZLvV5QxWGVM
 DC5S1tS2pHTRgjynTSdmKwPD17CqN9hP5WWKABi43nKa8BbExlGozdAJDrtSELWj
 0QsuS1iCzad8HVOHydZ2Q1/Fp97Jz+LiAA1v7muUlT9RH9wV5Bg142pnUd27tEaH
 0jHkilJLYX1YwEqlP0kin2XbGY8L8TgvLl6G3qGGGIrSo9hNH9ARTrk69Tt6R3Ow
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aa5cj8pwq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:31:39 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AC9nASF004735;
 Wed, 12 Nov 2025 10:31:38 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aagjxyqtr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 12 Nov 2025 10:31:38 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5ACAVYZu7209382
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 12 Nov 2025 10:31:34 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 415782004B;
 Wed, 12 Nov 2025 10:31:34 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6650520043;
 Wed, 12 Nov 2025 10:31:33 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.218.51])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 12 Nov 2025 10:31:33 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 2/4] script/execute: add missing grub_strdup failure check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251110145722.55123-3-avnish@linux.ibm.com>
Date: Wed, 12 Nov 2025 16:01:21 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <C230F626-C335-4A8F-986C-C8CB124448E3@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
 <20251110145722.55123-3-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Ss+dKfO0 c=1 sm=1 tr=0 ts=6914620b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDA5NSBTYWx0ZWRfX2TaTQvNy+2Tm
 NmOufuJwOLoz2gNN2TufjrJpswfzU+dtHKnFXBNJB22e4v99SRwpwiV38dulUnVm8HurIKRvUXz
 Y5II9jj9h8IiexmVEku/6C7gtGMY39jqLaQKdGLDwRCAwmexOCpHQrY2txp0JuWS38t5T1nDDH/
 2E2NQFjxyIEEbKJsIYa8ttDETHcMkZMaojLe6lrDVisxhQ1tUcsRRgeosjj9K2BKlD2q7uStuVW
 5yU3xQQKHHpWiPa9FCjR6yopEpzEJRv0tKLXAWZpTsazWMZNIDnCz6dyAGiLhU2HLVWD9hQEnOp
 vWf28F17i8qCCzHTYiWdDZM8njHb21P7d3EQqgA7NRRaBqK7uJOVtWOH4z+RBvSv0FeG+UAE2L2
 RxuUKnAkf+0pcj/asei1xtAT6TiQhw==
X-Proofpoint-GUID: Iz-hTfjnzXyb-Tdi2ETPhLjKbBN0bdvp
X-Proofpoint-ORIG-GUID: Iz-hTfjnzXyb-Tdi2ETPhLjKbBN0bdvp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-12_03,2025-11-11_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080095
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDEwIE5vdiAyMDI1LCBhdCA4OjI34oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnVi
X3N0cmR1cCgpLiBJZiBncnViX3N0cmR1cCBmYWlscwo+IChlLmcuLCBkdWUgdG8gbWVtb3J5IGFs
bG9jYXRpb24gZmFpbHVyZSksIGl0IHJldHVybnMgTlVMTC4KPiBUaGVuLCBwYXNzaW5nIGFzc2ln
biAod2hpY2ggd291bGQgYmUgTlVMTCkgdG8gZ3J1Yl9zdHJjaHIoKSAKPiB3aWxsIHJlc3VsdCBp
biBhIG51bGwgcG9pbnRlciBkZXJlZmVyZW5jZSwgd2hpY2ggY2FuCj4gY2F1c2UgdW5kZWZpbmVk
IGJlaGF2aW9yLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGlu
dXguaWJtLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxp
bnV4LmlibS5jb20+CgpUaGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUvc2NyaXB0
L2V4ZWN1dGUuYyB8IDMgKysrCj4gMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQo+IAo+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvc2NyaXB0L2V4ZWN1dGUuYyBiL2dydWItY29yZS9zY3Jp
cHQvZXhlY3V0ZS5jCj4gaW5kZXggZGE5OWRmYS4uNjJhZmNkYyAxMDA2NDQKPiAtLS0gYS9ncnVi
LWNvcmUvc2NyaXB0L2V4ZWN1dGUuYwo+ICsrKyBiL2dydWItY29yZS9zY3JpcHQvZXhlY3V0ZS5j
Cj4gQEAgLTEwMTUsNiArMTAxNSw5IEBAIGdydWJfc2NyaXB0X2V4ZWN1dGVfY21kbGluZSAoc3Ry
dWN0IGdydWJfc2NyaXB0X2NtZCAqY21kKQo+IHsKPiAgLyogQXMgYSBsYXN0IHJlc29ydCwgdHJ5
IGlmIGl0IGlzIGFuIGFzc2lnbm1lbnQuICAqLwo+ICBjaGFyICphc3NpZ24gPSBncnViX3N0cmR1
cCAoY21kbmFtZSk7Cj4gKyAgICAgICAgICBpZiAoYXNzaWduID09IE5VTEwpCj4gKyAgICAgICAg
ICAgIHJldHVybiBncnViX2Vycm5vOwo+ICsKPiAgY2hhciAqZXEgPSBncnViX3N0cmNociAoYXNz
aWduLCAnPScpOwo+IAo+ICBpZiAoZXEpCj4gLS0gCj4gMi40Ny4xCj4gCj4gCj4gX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
