Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 60CACCCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 14:59:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vITMN-0004Ex-Aw; Mon, 10 Nov 2025 09:59:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITMK-00049a-CX
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:59:08 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vITMI-0001Iq-TI
 for grub-devel@gnu.org; Mon, 10 Nov 2025 09:59:08 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAAF94I018111;
 Mon, 10 Nov 2025 14:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=5QlIXbBc2KbHKHKOr
 iL36/NmIWPt/2exa94Zjhcyxkc=; b=p12gcTl7xlDg2HyK1LGYXhTyn1QgpLqzc
 24Bi/Pc+cjQ93j00hXv4GTs8lKUS7Czhhlemq46+UGLCNXyZV7U7f6jpQ8H8Hq3J
 6bV6Xhi2zMid5SZb6oALBR/0RdiDYCXQaDvapPseQ+m2d7t94Ko1Qko8Txkc2DVz
 WFzhF4Tl2VrXigDcaTKhsptW3iTcV0LBoPqSFCbmIsohtTLbGQ9/QxcaEGPjc4Uo
 1x5gqrycaLKZIXFze5dOwk0dLOewyJK8AbXquqUDwZ3lBqlBFgwVakV7qDQzpXkT
 8VH7s2hvjTMF+KagdAiFR5Zr4qv4+ngtzUqzdYqwsIFw2cFfc7uHA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aa5chyhgf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:59:05 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAD0AYU014853;
 Mon, 10 Nov 2025 14:59:04 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aahpjx2vn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 14:59:04 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AAEx0tR30474720
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 14:59:00 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 278AC20040;
 Mon, 10 Nov 2025 14:59:00 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 33B0020043;
 Mon, 10 Nov 2025 14:58:59 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.108.22])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Nov 2025 14:58:58 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH 3/4] kern/mips/arc: add missing grub_strdup failure check
Date: Mon, 10 Nov 2025 20:27:21 +0530
Message-ID: <20251110145722.55123-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20251110145722.55123-1-avnish@linux.ibm.com>
References: <20251110145722.55123-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Ss+dKfO0 c=1 sm=1 tr=0 ts=6911fdb9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=OpuFmvoY3QZ_QVlPhpUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDA5NSBTYWx0ZWRfX1my0Kshkn+44
 Q+Cy0IFH8EG87kxjB7lP/Yxma+B9RtVbj1fJVUSxI0//W17S4gD3N2d261DtpVm1uW+iPCjboV2
 gjSM3iBMIM+nm2R9avb2J9U/PW2AGxiaAVmVwnlI8chyqSSJCEQ4WF3RpTPaLU/8IAxiQQ1dGZp
 mkcuDFUglI2V+GUWdks6oEfqvOpbVliEHvdZZdp1Kb7gHwJnHgcUeX/rSR1eqFj6TFbOutaN+IU
 BduPmQl9Fy22j8/EKhBXIyPr8JRISnQUErgk5+rBFpL+Buuzfc2Q+w0nHujdu4gmmuf11dld6Bt
 DJXfT73aX2r+Q1ceaBdG9yu+ofwWLRevgaExw3QMIxQcDA+VkW3Y3xnr9UyHV/TOh6JneTv4noX
 42LxFtAWdNy/vNllBblH2yiFnYllhw==
X-Proofpoint-GUID: iyfNhb1VG2suEvyl-xnc-h7RD71nMNJQ
X-Proofpoint-ORIG-GUID: iyfNhb1VG2suEvyl-xnc-h7RD71nMNJQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080095
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

QWRkaW5nIGEgZmFpbHVyZSBjaGVjayBpbiBncnViX3N0cmR1cC4gSWYgZ3J1Yl9zdHJkdXAoKSBm
YWlscywKaXQgcmV0dXJucyBOVUxMIGFuZCBjYW4gbGVhZCB0byBzZWdtZW50YXRpb24gZmF1bHRz
IG9yIHVuZGVmaW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxh
dm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9taXBzL2FyYy9pbml0LmMg
fCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9rZXJuL21pcHMvYXJjL2luaXQuYyBiL2dydWItY29yZS9rZXJuL21pcHMvYXJjL2lu
aXQuYwppbmRleCAyZWQzZmYzLi4yYjc2OTg4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9t
aXBzL2FyYy9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbWlwcy9hcmMvaW5pdC5jCkBAIC00
MDMsNiArNDAzLDkgQEAgZ3J1Yl9tYWNoaW5lX2dldF9ib290bG9jYXRpb24gKGNoYXIgKipkZXZp
Y2UsIGNoYXIgKipwYXRoKQogICAgICAgaWYgKCFzeXNwYXJ0KQogCXJldHVybjsKICAgICAgIGxv
YWRkZXYgPSBncnViX3N0cmR1cCAoc3lzcGFydCk7CisgICAgICBpZiAobG9hZGRldiA9PSBOVUxM
KQorICAgICAgICByZXR1cm47CisKICAgICB9CiAKICAgcGFydHB0ciA9IGdldF9wYXJ0IChsb2Fk
ZGV2KTsKLS0gCjIuNDcuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
