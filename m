Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A15DCFD2F6
	for <grub-devel@archiver.kernel.org>; Tue,  2 Dec 2025 07:02:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQKOo-0000u2-N9; Tue, 02 Dec 2025 02:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1vQKOi-0000tH-Ca
 for grub-devel@gnu.org; Tue, 02 Dec 2025 02:02:05 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1vQKOg-0007Sa-Fx
 for grub-devel@gnu.org; Tue, 02 Dec 2025 02:02:04 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B1KlE7E031757;
 Tue, 2 Dec 2025 07:01:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=b6q8BfsRHpzmCJQREEATCqrjzdinK5tEGa8+ArWbT
 wE=; b=NE9hjWHHEBb9LtnyIQRe7PJaK4GPHi+TbPEpyI0IirGM0mWfdoF9GKuq7
 hPCOBELON9REI999s0n60tYLwhtlyg/EPmrS7FlVyxKfF44Yx2rJ0Al84u+R0ojm
 cT3LMHofmZF2GscYvyByd92HbMjicPPa5SPeDTe/wMKZq89YbWjJg5PyeMP71GCD
 QxAfTH/fMNq4boypMD4roNbI+JQoXe7YThXLhiwIEBQnqXI/0qGzERiOtHCG2I4p
 Ez0b+ZgrVaEJ6AmrBNXIB1bS6MlRb67ip3yAaBycfmVI5voZvGf3kQe4YcuH9xUK
 AnMrbRbdjmNXf0Sz9idQo9GgilKWA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrbg3msq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 07:01:57 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5B26wVRQ002768;
 Tue, 2 Dec 2025 07:01:57 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrbg3msk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 07:01:57 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B23FJf9008558;
 Tue, 2 Dec 2025 07:01:56 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4arc5mtuv6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 07:01:56 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B271qkf44958186
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 2 Dec 2025 07:01:52 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 13A312004D;
 Tue,  2 Dec 2025 07:01:52 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3234C20049;
 Tue,  2 Dec 2025 07:01:50 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.30.184])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  2 Dec 2025 07:01:49 +0000 (GMT)
From: Sridhar Markonda <sridharm@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: [PATCH v2] normal/menu_entry: Add grub_calloc failure check
Date: Tue,  2 Dec 2025 12:31:48 +0530
Message-ID: <20251202070148.35202-1-sridharm@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: fedLn3gHRda7xau2bE9VpB0S97sJk5Ea
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAxNiBTYWx0ZWRfX8p23kZt4Ucto
 U7wzFfBIb2qZxKKViLkI2sYUk533nHJRqlaiISFdLOWl19dFUlxkZozgNHpMXkZgBWcJU7nT39U
 R8z1BxRrBJ7ovSXWZVQhIfGPBN0BmHHkkVEVzersNgwbiZUJus54DXCo7oTTuiQ3VubnYyiGBSP
 68gsIszyynWjTqikW9jOjpydyW2xbZLpX9TTCV+t9EHnroySELomtlhAwMo2v1U56iV6CTlbuJj
 G6+r91t9Q+YMjSYbdUDqOMcpAcp5Sc0tdTPVEuRpxe82QQiHBGs7oxkNq+iwZ8X09NqgKTx/yNE
 OQBCPDw50Y7AamNpw9ryAd9tn67rQzgj8JafWvR0vzMbWtr7C6OfzamN7DPIBrySig50o/j8AVx
 sQsf+QUhRpXHInagvNfPmoEqijgI5w==
X-Authority-Analysis: v=2.4 cv=UO7Q3Sfy c=1 sm=1 tr=0 ts=692e8ee5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=DI39pH5gmexm9FDRPbUA:9
X-Proofpoint-GUID: 0tcFkNkmECsNZzzIDzKMxneCqBBOMIgm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511290016
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sridharm@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

QWRkIGEgTlVMTCBjaGVjayB0byBwcmV2ZW50IGZhaWx1cmUgZnJvbSBncnViX2NhbGxvYyBpbiB1
cGRhdGVfc2NyZWVuLgpUaGlzIHN0b3BzIHBvc3NpYmxlIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5j
ZSBhbmQgYXZvaWRzIHVuZXhwZWN0ZWQgYmVoYXZpb3IuCgpTaWduZWQtb2ZmLWJ5OiBTcmlkaGFy
IE1hcmtvbmRhIDxzcmlkaGFybUBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9ub3JtYWwv
bWVudV9lbnRyeS5jIHwgOCArKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbm9ybWFsL21lbnVfZW50
cnkuYyBiL2dydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jCmluZGV4IDhiMGQxN2UzZi4uNDEx
YjBhZDUzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYworKysgYi9n
cnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYwpAQCAtMjk1LDggKzI5NSwxMiBAQCB1cGRhdGVf
c2NyZWVuIChzdHJ1Y3Qgc2NyZWVuICpzY3JlZW4sIHN0cnVjdCBwZXJfdGVybV9zY3JlZW4gKnRl
cm1fc2NyZWVuLAogCiAJICBwb3MgPSBsaW5lcC0+cG9zICsgKHRlcm1fc2NyZWVuIC0gc2NyZWVu
LT50ZXJtcyk7CiAKLQkgIGlmICghKnBvcykKLQkgICAgKnBvcyA9IGdydWJfY2FsbG9jIChsaW5l
cC0+bGVuICsgMSwgc2l6ZW9mICgqKnBvcykpOworCSAgaWYgKCpwb3MgPT0gTlVMTCkKKwkgICAg
eworCSAgICAgICpwb3MgPSBncnViX2NhbGxvYyAobGluZXAtPmxlbiArIDEsIHNpemVvZiAoKipw
b3MpKTsKKwkgICAgICBpZiAoKnBvcyA9PSBOVUxMKQorCQlyZXR1cm47CisJICAgIH0KIAogCSAg
aWYgKGkgPT0gcmVnaW9uX3N0YXJ0IHx8IGxpbmVwID09IHNjcmVlbi0+bGluZXMgKyBzY3JlZW4t
PmxpbmUKIAkgICAgICB8fCAoaSA+IHJlZ2lvbl9zdGFydCAmJiBtb2RlID09IEFMTF9MSU5FUykp
Ci0tIAoyLjQ3LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
