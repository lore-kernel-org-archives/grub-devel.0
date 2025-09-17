Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55D00CAC598
	for <grub-devel@archiver.kernel.org>; Wed, 17 Sep 2025 10:54:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uypnu-0000zz-BH; Wed, 17 Sep 2025 06:54:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1uypnr-0000yj-Qm
 for grub-devel@gnu.org; Wed, 17 Sep 2025 06:54:24 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1uypnp-0000ht-IU
 for grub-devel@gnu.org; Wed, 17 Sep 2025 06:54:23 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58H9W9gn020631;
 Wed, 17 Sep 2025 10:54:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=OcIBphEN+WUTv5dOpr7g0DJpVUaztwZ4S8kvyI12f
 w8=; b=j8kM3EY/iEAeMObbgAqKklREBTvGOkVgf3tAPtApsZ96f9i7Hq9X/jb+T
 K4v3VpwujST5csW79IxIhoGRkKseJYOFJgT6BAIqDXwL2hRXVT1bZH+jisX52LXy
 1rvVd51hxZosCF33DD1N99b9Cru71U+JwlyP2E7b0H30RTYqF57GRRPNu8LqZ7g4
 9WQJj3e6mzNNIUDQ94x85yHii9GXzqKJXeWRlMHsEUC7MXk815XGIcqqH4wNqhQd
 uMraJ3D3hYFvBfQYD4EuYigQvbNCp8P7xTiJBohPDJQ8IRoOEtqPYwBlmzENZvWZ
 amZXLGHGomxIbWvU4QUMcJFXVcVNw==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4m2y5c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 10:54:18 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58HAmsfv030572;
 Wed, 17 Sep 2025 10:54:18 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4m2y59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 10:54:18 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58H9co4Q006385;
 Wed, 17 Sep 2025 10:54:17 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 495jxu91tb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 10:54:17 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58HAsDuW57278826
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 17 Sep 2025 10:54:13 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 82C3C2004B;
 Wed, 17 Sep 2025 10:54:13 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2128920049;
 Wed, 17 Sep 2025 10:54:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.79.193.20])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 17 Sep 2025 10:54:10 +0000 (GMT)
From: Sridhar Markonda <sridharm@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, sridharm@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: [PATCH v1] docs/grub.texi: Fix build warnings in libgcrypt and blsuki
 doc
Date: Wed, 17 Sep 2025 16:24:09 +0530
Message-Id: <20250917105409.2382-1-sridharm@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: wj9gbmGRoZG4-qjidt5wiOnJZkGdfasK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfX6WO7YNC1Uuw1
 DZzqAzxCSvRRBRJqiEms4Lp28qkGImdI4Lp5kXH1EBgsA7Rx39r/oqoQf50ULqSiOSpGz4E4U99
 mL4qSCuPVvnS+zIA2mO2f9vWDNL/pH3T56JSC8i2BQmAcGI06FRvKhv6wdvHO2ihR5FgZUd6muE
 tKXHFjAAYuYKxFDOly5gNvDW8ji6Cr+uqlSHuMvUSL8Z7/zu8lG2UPF8xfoS0oWzV71D57+JTRV
 +bOTS2qWKHocR/JrL8g62skFZlqrlOfd/CIrxHIEw4J+a2iz3RozVHvzXOHWnvBfyr4FG5T+73Z
 avrHvg+DkWTed3XFv7+jfbThXttdq+Gt/pvDAbOThYD6Ng8JE/TcLKrOxxEq7Jv9ozoMm5PLLM9
 mNPnN5py
X-Proofpoint-ORIG-GUID: xPoKbSXrsmfQATjhof3Beh_ENfpuipMy
X-Authority-Analysis: v=2.4 cv=QrNe3Uyd c=1 sm=1 tr=0 ts=68ca935b cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=yJojWOMRYYMA:10 a=nv23E9fyAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8
 a=xvrZpl5vpL7BJgw3gwAA:9 a=ehkDpipTsgk7cDPTKqUC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-17_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sridharm@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

Rm9sbG93aW5nIHdhcm5pbmdzIHRocm93biBkdXJpbmcgYnVpbGQgbGliZ3JjeXB0IGFuZCBibHVz
a2kgZG9jCgpncnViLnRleGk6NDc0NDogd2FybmluZzogbm9kZSBuZXh0IHBvaW50ZXIgZm9yIGBn
Y3J5X2FyY2ZvdXJfbW9kdWxlJyBpcyBgZ2NyeV9ibGFrZTJfbW9kdWxlJyBidXQgbmV4dCBpcyBg
Z2NyeV9hcmlhX21vZHVsZScgaW4gbWVudQpncnViLnRleGk6NDc0NDogd2FybmluZzogbm9kZSBw
cmV2IHBvaW50ZXIgZm9yIGBnY3J5X2FyY2ZvdXJfbW9kdWxlJyBpcyBgZ2NyeV9hcmlhX21vZHVs
ZScgYnV0IHByZXYgaXMgYGZ1bmN0aW9uYWxfdGVzdF9tb2R1bGUnIGluIG1lbnUKZ3J1Yi50ZXhp
OjQ3NTE6IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgZ2NyeV9ibGFrZTJfbW9kdWxl
JyBpcyBgZ2NyeV9hcmNmb3VyX21vZHVsZScgYnV0IHByZXYgaXMgYGdjcnlfYXJpYV9tb2R1bGUn
IGluIG1lbnUKZ3J1Yi50ZXhpOjg1MzI6IHdhcm5pbmc6IG5vZGUgbmV4dCBwb2ludGVyIGZvciBg
dHJ1c3QnIGlzIGB1bnNldCcgYnV0IG5leHQgaXMgYHVraScgaW4gbWVudQpncnViLnRleGk6ODU0
OTogd2FybmluZzogbm9kZSBuZXh0IHBvaW50ZXIgZm9yIGB1bnNldCcgaXMgYHVraScgYnV0IG5l
eHQgaXMgYHZlcmlmeV9kZXRhY2hlZCcgaW4gbWVudQpncnViLnRleGk6ODU0OTogd2FybmluZzog
bm9kZSBwcmV2IHBvaW50ZXIgZm9yIGB1bnNldCcgaXMgYHRydXN0JyBidXQgcHJldiBpcyBgdWtp
JyBpbiBtZW51CmdydWIudGV4aTo4NTU3OiB3YXJuaW5nOiBub2RlIG5leHQgcG9pbnRlciBmb3Ig
YHVraScgaXMgYHZlcmlmeV9kZXRhY2hlZCcgYnV0IG5leHQgaXMgYHVuc2V0JyBpbiBtZW51Cmdy
dWIudGV4aTo4NTU3OiB3YXJuaW5nOiBub2RlIHByZXYgcG9pbnRlciBmb3IgYHVraScgaXMgYHVu
c2V0JyBidXQgcHJldiBpcyBgdHJ1c3QnIGluIG1lbnUKZ3J1Yi50ZXhpOjg2MDA6IHdhcm5pbmc6
IG5vZGUgcHJldiBwb2ludGVyIGZvciBgdmVyaWZ5X2RldGFjaGVkJyBpcyBgdWtpJyBidXQgcHJl
diBpcyBgdW5zZXQnIGluIG1lbnUKCkZpeCBvcmRlciBvZiBnY3J5X2FyaWFfbW9kdWxlIGFuZCB1
bnNldCBub2RlcwoKU2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGlu
dXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwu
Y29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgot
LS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMjYgKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0KIDEgZmls
ZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IGI4MWViMWQ5My4uZDY3YWVi
ODg2IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAt
NDcxMCwxMSArNDcxMCw2IEBAIFRoaXMgbW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZnVuY3Rpb25z
IChoZWxwZXIgZnVuY3Rpb25zKSBmb3IgZmlsZSBzeXN0ZW1zLgogVGhpcyBtb2R1bGUgcHJvdmlk
ZXMgc3VwcG9ydCBmb3IgcnVubmluZyB0aGUgR1JVQiBmdW5jdGlvbmFsIHRlc3RzIHVzaW5nCiBj
b21tYW5kcyBAY29tbWFuZHtmdW5jdGlvbmFsX3Rlc3R9IGFuZCBAY29tbWFuZHthbGxfZnVuY3Rp
b25hbF90ZXN0fS4KIAotQG5vZGUgZ2NyeV9hcmlhX21vZHVsZQotQHNlY3Rpb24gZ2NyeV9hcmlh
Ci1UaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciB0aGUgQVJJQSBjaXBoZXIuCi1UaGlz
IEdSVUIgbW9kdWxlIGlzIGJhc2VkIG9uIGxpYmdjcnlwdC4KLQogQG5vZGUgZ2NyeV9hcmNmb3Vy
X21vZHVsZQogQHNlY3Rpb24gZ2NyeV9hcmNmb3VyCiBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBw
b3J0IGZvciB0aGUgYXJjZm91ciBzdHJlYW0gY2lwaGVyIGFsc28ga25vd24gYXMgUkM0LgpAQCAt
NDcyMiw2ICs0NzE3LDExIEBAIElmIHNlY3VyaXR5IGlzIGEgY29uY2VybiwgUkM0IC8gYXJjZm91
ciBjaXBoZXIgaXMgY29uc2lkZXIgYnJva2VuIChtdWx0aXBsZQoga25vd24gdnVsbmVyYWJpbGl0
aWVzIG1ha2UgdGhpcyBpbnNlY3VyZSkuCiBUaGlzIEdSVUIgbW9kdWxlIGlzIGJhc2VkIG9uIGxp
YmdjcnlwdC4KIAorQG5vZGUgZ2NyeV9hcmlhX21vZHVsZQorQHNlY3Rpb24gZ2NyeV9hcmlhCitU
aGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciB0aGUgQVJJQSBjaXBoZXIuCitUaGlzIEdS
VUIgbW9kdWxlIGlzIGJhc2VkIG9uIGxpYmdjcnlwdC4KKwogQG5vZGUgZ2NyeV9ibGFrZTJfbW9k
dWxlCiBAc2VjdGlvbiBnY3J5X2JsYWtlMgogVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBm
b3IgdGhlIEJMQUtFMmIgYW5kIEJMQUtFMnMgbWVzc2FnZSBkaWdlc3RzLgpAQCAtODM3MiwxNCAr
ODM3Miw2IEBAIGluZm9ybWF0aW9uLgogQGVuZCBkZWZmbgogCiAKLUBub2RlIHVuc2V0Ci1Ac3Vi
c2VjdGlvbiB1bnNldAotCi1AZGVmZm4gQ29tbWFuZCB1bnNldCBlbnZ2YXIKLVVuc2V0IHRoZSBl
bnZpcm9ubWVudCB2YXJpYWJsZSBAdmFye2VudnZhcn0uCi1AZW5kIGRlZmZuCi0KLQogQG5vZGUg
dWtpCiBAc3Vic2VjdGlvbiB1a2kKIApAQCAtODQxMiw2ICs4NDA0LDE0IEBAIHdpbGwgYmUgYWRk
ZWQgdG8gdGhlIEdSVUIgbWVudS4KIEZvciBtb3JlIGluZm9ybWF0aW9uIG9uIFVLSSwgc2VlOiBA
dXJlZntodHRwczovL3VhcGktZ3JvdXAub3JnL3NwZWNpZmljYXRpb25zL3NwZWNzL3VuaWZpZWRf
a2VybmVsX2ltYWdlLywgVGhlIFVuaWZpZWQgS2VybmVsIEltYWdlIFNwZWNpZmljYXRpb259CiBA
ZW5kIGRlZmZuCiAKK0Bub2RlIHVuc2V0CitAc3Vic2VjdGlvbiB1bnNldAorCitAZGVmZm4gQ29t
bWFuZCB1bnNldCBlbnZ2YXIKK1Vuc2V0IHRoZSBlbnZpcm9ubWVudCB2YXJpYWJsZSBAdmFye2Vu
dnZhcn0uCitAZW5kIGRlZmZuCisKKwogQGlnbm9yZQogQG5vZGUgdmJlaW5mbwogQHN1YnNlY3Rp
b24gdmJlaW5mbwotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
