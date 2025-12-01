Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46112D111A8
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 06:53:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vPxm3-000094-Iv; Mon, 01 Dec 2025 01:52:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vPxm1-00008d-BK
 for grub-devel@gnu.org; Mon, 01 Dec 2025 01:52:37 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vPxlz-0004RD-PF
 for grub-devel@gnu.org; Mon, 01 Dec 2025 01:52:37 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AUKikeM013911;
 Mon, 1 Dec 2025 06:52:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=XFAhPfs32F2htZ/+EyxRskn07k1EaMwSN+1G8CR9o
 /U=; b=p1LUgAHwdENGzsDehjkK6kiNbTRhXFAIQE89ZxEVAV8rHhYaX5UtUXSA5
 S384ukKbyjcAItL0j0SaEoigm487/l8FypqwjzYPyhlrZ2BFb6vZ7chLp2+n4Ghw
 IKg0OXeUHgla8FC/AF89ZcrxqN8gtq4z6lX04OgU67EGRKptnGB2FSdsIOy0/rnk
 JWF0sVYYwcDHTth6o7ZLTJz60GpiErTkUD8dbJHiPIxSaGh7HYBgsxrmzpfRjAna
 UCspIX9XUYy50GxsrAPFLnLJT9qiv8sqv5tZ60kduOEfXiGJKdTM5SjKlev3izFA
 CZwmorvl2cq9a11GW4n8MywMlJQsQ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqq8udks1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 06:52:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B16ZMpe029338;
 Mon, 1 Dec 2025 06:52:30 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ardv14knc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 01 Dec 2025 06:52:30 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B16qQ6j55706050
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 1 Dec 2025 06:52:26 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B4CFF20043;
 Mon,  1 Dec 2025 06:52:26 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E8AAF20040;
 Mon,  1 Dec 2025 06:52:25 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.180])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  1 Dec 2025 06:52:25 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] ieee1275 : Add a check for invalid partition number
Date: Mon,  1 Dec 2025 12:22:03 +0530
Message-ID: <20251201065203.15736-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: F4Y4usIcEwhsgtNgCXZg79F3_wRgU_Ny
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAwOCBTYWx0ZWRfX+tarB7gqRSOw
 8DMWQx07m5PnPZp8c7BJfij2+tI7okUdYlIpYVkNscKOCbNgqLG9ZgyQ1uI1FgkPLMYtcrY0KaJ
 dr80oY3PXwSWZdAnr0fkmfdtug5RId1E5+iMvlhQfaiapKAQWQm/Y9hqeOtBbntHlG57RTJPKQM
 dSJ4eCtLFRQCQRTjF1IwF1B0Pnbk/JOvdraRkGjIcctUAXLh+N4ThAFc0YKSQfX5C8R5VshK+Ml
 bHCMLfpyG99DxRU6bH+wVteC3ahyoUl3u870V4vV+M/tsJQxliptpf/VDPLpZUMPGDgqg47q8Es
 l2KuGZsXDZZq0JtT35GqJnVhCd7n0NFTLCFCuQx7QGQg/p6eJF9wlbUlfFAqZC5yAejp/J19Hf4
 TN4lkBxhIpa3DEJ4OmpdHFbcnui+Jg==
X-Authority-Analysis: v=2.4 cv=Scz6t/Ru c=1 sm=1 tr=0 ts=692d3b2f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=lZJVplnpze-bnxUKx6QA:9
X-Proofpoint-GUID: F4Y4usIcEwhsgtNgCXZg79F3_wRgU_Ny
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511290008
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

QWRkaW5nIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1Yl9zdHJ0b3Vs
KCkgY2FuIGZhaWwKaW4gc2V2ZXJhbCBzY2VuYXJpb3MgbGlrZSBpbnZhbGlkIGlucHV0LCBvdmVy
ZmxvdywgZXRjIHdpbGwgcmVzdWx0IGluCmFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGlj
aCBjb3VsZCBsZWFkIHRvIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2
bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9vcGVuZncuYyB8IDEwICsrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNl
cnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMg
Yi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwppbmRleCAzYjQ5MmRkLi4yOWJkYjcy
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYworKysgYi9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwpAQCAtNTEyLDggKzUxMiwxOCBAQCBncnViX2ll
ZWUxMjc1X2VuY29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQogICAgIH0KICAgaWYgKHBh
cnRpdGlvbiAmJiBwYXJ0aXRpb25bMF0pCiAgICAgeworICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJf
RVJSX05PTkU7CiAgICAgICB1bnNpZ25lZCBpbnQgcGFydG5vID0gZ3J1Yl9zdHJ0b3VsIChwYXJ0
aXRpb24sIDAsIDApOwogCisgICAgICBpZiAoZ3J1Yl9lcnJubyAhPSBHUlVCX0VSUl9OT05FKQor
ICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9mcmVlIChwYXJ0aXRpb24pOworICAgICAgICAgIGdy
dWJfZnJlZSAoZGV2aWNlKTsKKyAgICAgICAgICBncnViX2ZyZWUgKGVuY29kaW5nKTsKKyAgICAg
ICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJpbnZhbGlkIHBhcnRp
dGlvbiBudW1iZXIiKSk7CisgICAgICAgICAgcmV0dXJuIE5VTEw7CisgICAgICAgIH0KKwogICAg
ICAgKm9wdHIrKyA9ICcsJzsKIAogICAgICAgaWYgKGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChH
UlVCX0lFRUUxMjc1X0ZMQUdfMF9CQVNFRF9QQVJUSVRJT05TKSkKLS0gCjIuNTIuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
