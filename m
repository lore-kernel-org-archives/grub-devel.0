Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 560A3CCD1BF
	for <grub-devel@archiver.kernel.org>; Tue, 28 Oct 2025 16:44:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vDmeV-00088j-Jg; Tue, 28 Oct 2025 12:34:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmeF-00083l-JO
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:34:17 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vDmeB-0003ZR-BZ
 for grub-devel@gnu.org; Tue, 28 Oct 2025 12:34:14 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59SCVmdH022311;
 Tue, 28 Oct 2025 16:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=H/sKukmshq0JVg5rF
 19Eroejfv01fZC5j8yWtZUwYeM=; b=o6QuFB4LkrAny3STfzSIpcxIr6yW9ANic
 DxXKhBloifDMNLC84U+oeqjpscT7/l1ph+wQRjnR9o8cA/rNhvnU8eCM+A6YrqNt
 DCvzBVCQt7Bteb/1ASVSS5HxUvlH4boqTLY67G7/weZxUQq7Mc2eLcqFBOxqCQga
 l8LLq6pEM7xSyyrR/hyZRdkO4iepaLR/F4IBHJhB0USVMFxuYIX+4TFNsV3f7IO9
 P6xFd6tp5D5gBzm1CnCnosTD1g9D1ydjV6r8A1/AZLvX0gKUuscGEv9ojqxf6PFI
 o7TUm0I+dCj+tJilWfTQuhF/ITlqudImm5mfuk4otg/cp/7e/ug6g==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a0kytdhbv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:34:03 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59SFdiU0009455;
 Tue, 28 Oct 2025 16:34:03 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a1b3j3s70-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 28 Oct 2025 16:34:02 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59SGXxR152035888
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 28 Oct 2025 16:33:59 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7A22420043;
 Tue, 28 Oct 2025 16:33:59 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6B5A620040;
 Tue, 28 Oct 2025 16:33:58 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.4.5])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 28 Oct 2025 16:33:58 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 4/4] Adding a grub_malloc failure check in legacy_parse.c
Date: Tue, 28 Oct 2025 22:02:02 +0530
Message-ID: <20251028163202.63905-5-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251028163202.63905-1-avnish@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: FB0eaLiH0wtUWcjCx1FMdtHDGlIYhIOp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDI1MDAwMSBTYWx0ZWRfXxs46N4p8T9PB
 yLCQ2L8cPjWpxO5TTydaStIgjgYZm/gPKnBErSHZPfCkl57jNXM0CgLDFtpnkZKZ0ms5JWCehPF
 ARe02driQQ4k+Ai3zMB2WsfM9XHpKYIaWvxE7LkJ4cxEMVYa4yF7PJburj+XOxJPc6DBdO2skBm
 WnJYQTmpxk/oQy7FzHDcggATvDr6e2GNfc1Ga84+oT2Yd3j2w7uBj+HNpwaVjfzV0YfBn/5E4QO
 J2/1lpE8qcy6TXLhyCJBTw7vqjatVKLFFhvvRW36sk8eTX0ymzkk3wO81XnJ/ygnTlA75twi2jK
 fFQ1GZ0i3gBrWG4SScm8AUger4yXUGIuU17cyq7Teubuerdqlmx7zFN3PPS9Jny1D9zQp4FerK+
 O0gsNHzTvvKQd3J84Mhja8Iib0rYaA==
X-Proofpoint-GUID: FB0eaLiH0wtUWcjCx1FMdtHDGlIYhIOp
X-Authority-Analysis: v=2.4 cv=FaE6BZ+6 c=1 sm=1 tr=0 ts=6900f07b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=SnpM7rZ7eE7YboH5WQcA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-28_06,2025-10-22_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510250001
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBhZnRlciBjYWxsaW5nIGdydWJfbWFsbG9jKCkgYXMgaXQg
Y2FuIGxlYWQgdG8KdW5kZWZpbmVkIGJlaGF2aW9yLiBJZiB0aGUgYWxsb2NhdGlvbiBmYWlscyBh
bmQgcmV0dXJucyBOVUxMLCBzdWJzZXF1ZW50CmRlcmVmZXJlbmNpbmcgb3Igd3JpdGluZyB0byB0
aGUgcG9pbnRlciB3aWxsIGxpa2VseSByZXN1bHQgaW4gYSBydW50aW1lCmVycm9yIHN1Y2ggYXMg
YSBzZWdtZW50YXRpb24gZmF1bHQuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZu
aXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi9sZWdhY3lfcGFyc2UuYyB8IDMg
KysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xpYi9sZWdhY3lfcGFyc2UuYyBiL2dydWItY29yZS9saWIvbGVnYWN5X3BhcnNlLmMKaW5k
ZXggZmEwMTMxYS4uODk5NTMwOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9sZWdhY3lfcGFy
c2UuYworKysgYi9ncnViLWNvcmUvbGliL2xlZ2FjeV9wYXJzZS5jCkBAIC01MDgsNiArNTA4LDkg
QEAgZ3J1Yl9sZWdhY3lfcGFyc2UgKGNvbnN0IGNoYXIgKmJ1ZiwgY2hhciAqKmVudHJ5bmFtZSwg
Y2hhciAqKnN1ZmZpeCkKICAgICAgIGNoYXIgKnJldDsKICAgICAgIGludCBsZW4gPSBncnViX3N0
cmxlbiAoYnVmKTsKICAgICAgIHJldCA9IGdydWJfbWFsbG9jIChsZW4gKyAyKTsKKyAgICAgIGlm
IChyZXQgPT0gTlVMTCkKKyAgICAgICAgcmV0dXJuIE5VTEw7CisKICAgICAgIGdydWJfbWVtY3B5
IChyZXQsIGJ1ZiwgbGVuKTsKICAgICAgIGlmIChsZW4gJiYgcmV0W2xlbiAtIDFdID09ICdcbicp
CiAJcmV0W2xlbl0gPSAwOwotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
