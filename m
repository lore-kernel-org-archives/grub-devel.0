Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D7E6C0755A
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 12:41:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7av7-0005c6-Jo; Mon, 27 Nov 2023 07:41:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1r7aun-0005bD-A3
 for grub-devel@gnu.org; Mon, 27 Nov 2023 07:40:42 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1r7auk-0002Ak-Uf
 for grub-devel@gnu.org; Mon, 27 Nov 2023 07:40:40 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARCX4uk007835
 for <grub-devel@gnu.org>; Mon, 27 Nov 2023 12:40:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=fo77belp5PONUBUTHEZE5qqJXTA4DoqUm0SoUQKMjJ0=;
 b=DD8+ZluBihCxUCYJp8H45ODG7V+RSbu5vdyTnpT8xvfCym+hBT07N4artDVsXdtNjMDn
 baY9Y+jzWhdQqpU8j5X63FdhbpBkFD+bubNi7UGA5OHzmNvFrlcqPG6zoojEki4u/3iM
 R6/vfndjBCB5Mk3Wz6JjBGoWzdARlpUoTcASW7Z9fN1Nrzil7uSYtW44Gw9pX+xbxSUq
 fqURQQ0vsW4eEQGWyabTNj9DyxC+DCF7S3c4XdQfxMO9ONeYM6dlyVXjIsWjxh+uNqdX
 hw3mAA3J5CNfXmUlx3AP6oK/oE862HDcVbgLv6Wf0P7JUnnCRM9JMY0UkTB8zXlLHHsR mg== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3umm07amyg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 27 Nov 2023 12:40:36 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBYhHJ016249
 for <grub-devel@gnu.org>; Mon, 27 Nov 2023 12:40:34 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukv8n8m1u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 27 Nov 2023 12:40:34 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARCeVnt44040796
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 12:40:31 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8BEAF20040;
 Mon, 27 Nov 2023 12:40:31 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4573120049;
 Mon, 27 Nov 2023 12:40:30 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.79.183.238]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 12:40:30 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Subject: [PATCH V2] ieee1275/ofdisk: vscsi lun handling on lun len
Date: Mon, 27 Nov 2023 18:07:42 +0530
Message-ID: <20231127123740.109635-3-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: BwM1lefIn-DLpcYF0O5hp217hORfyFkh
X-Proofpoint-GUID: BwM1lefIn-DLpcYF0O5hp217hORfyFkh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_09,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 mlxscore=0
 clxscore=1015 malwarescore=0 adultscore=0 suspectscore=0 mlxlogscore=936
 impostorscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311270086
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGluZm9ybWF0aW9uIGFib3V0ICJ2c2NzaS1yZXBvcnQtbHVucyIgZGF0YSBpcyBhIGxpc3Qg
b2YgZGlzayBkZXRhaWxzCndpdGggcGFpcnMgb2YgbWVtb3J5IGFkZHJlc3NlcyBhbmQgbGVuZ3Ro
cy4KCiAgICAgICAgICAgICAgICAgIDggYnl0ZXMgICAgIDggYnl0ZXMKbHVuLWFkZHIgIC0tLT4g
ICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgICAgIDggYnl0ZXMKICAgICAgICBe
ICAgICAgICB8ICBidWYtYWRkciB8ICBidWYtbGVuIHwgLS0tLS0tLS0+IC0tLS0tLS0tLS0tLS0K
ICAgICAgICB8ICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgIHwgICBs
dW4gICAgIHwKICAgICAgICB8ICAgICAgICB8ICBidWYtYWRkciB8ICBidWYtbGVuIHwgLS0tLXwg
ICAgIC0tLS0tLS0tLS0tLS0KICAgICAibGVuIiAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0gICAgIHwgICAgIHwgIC4uLiAgICAgIHwKICAgICAgICB8ICAgICAgICB8ICAgIC4uLiAgICAg
ICAgICAgICAgIHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KICAgICAgICB8ICAgICAgICAtLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwgICAgIHwgICBsdW4gICAgIHwKICAgICAgICB8ICAg
ICAgICB8ICBidWYtYWRkciB8ICBidWYtbGVuIHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KICAg
ICAgICBWICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwtLS0+IC0tLS0tLS0tLS0tLS0KICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4g
ICAgIHwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IC0tLS0tLS0tLS0tLS0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgIC4uLiAgICAgIHwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4gICAgIHwKICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KVGhlIHdh
eSB0aGUgZXhwcmVzc2lvbiAiKGFyZ3MudGFibGUgKyA0ICsgOCAqIGkpIiBpcyB1c2VkIGlzIGlu
Y29ycmVjdCBhbmQKY2FuIGJlIGNvbmZ1c2luZy4gVGhlIGxpc3Qgb2YgTFVOcyBkb2Vzbid0IGVu
ZCB3aXRoIE5VTEwsIGluZGljYXRlZCBieQoid2hpbGUgKCpwdHIpIi4gVXN1YWxseSwgdGhpcyBs
b29wIGRvZXNuJ3QgcHJvY2VzcyBhbnkgTFVOcyBiZWNhdXNlIGl0IGVuZHMKYmVmb3JlIGNoZWNr
aW5nIGFueSBhcyBmaXJzdCByZXBvcnRlZCBMVU4gaXMgbGlrZWx5IHRvIGJlICIwIi4gVGhlIGxp
c3Qgb2YKTFVOcyBlbmRzIGJhc2VkIG9uIGl0cyBsZW5ndGgsIG5vdCBieSBhIE5VTEwgdmFsdWUu
CgpTaWduZWQtb2ZmLWJ5OiBNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YSA8bWNoYXVyYXNAbGludXgu
aWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDExICsrKysr
KysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIGIvZ3J1Yi1jb3Jl
L2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKaW5kZXggYzZjYmEwYzhhLi45Y2Q4ODk4ZjEgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCisrKyBiL2dydWItY29yZS9k
aXNrL2llZWUxMjc1L29mZGlzay5jCkBAIC0yMjIsOCArMjIyLDEyIEBAIGRldl9pdGVyYXRlIChj
b25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyAqYWxpYXMpCiAJZ3J1Yl9pZWVlMTI3
NV9jZWxsX3QgdGFibGU7CiAgICAgICB9CiAgICAgICBhcmdzOworICAgICAgc3RydWN0IGx1bl9i
dWYgeworCWdydWJfdWludDY0X3QgKmJ1Zl9hZGRyOworCWdydWJfdWludDY0X3QgYnVmX2xlbjsK
KyAgICAgIH0gKnRibDsKICAgICAgIGNoYXIgKmJ1ZiwgKmJ1ZnB0cjsKLSAgICAgIHVuc2lnbmVk
IGk7CisgICAgICB1bnNpZ25lZCBpbnQgaSwgajsKIAogICAgICAgaWYgKGdydWJfaWVlZTEyNzVf
b3BlbiAoYWxpYXMtPnBhdGgsICZpaGFuZGxlKSkKIAlyZXR1cm47CkBAIC0yNDgsMTIgKzI1Miwx
MyBAQCBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMgKmFs
aWFzKQogCXJldHVybjsKICAgICAgIGJ1ZnB0ciA9IGdydWJfc3RwY3B5IChidWYsIGFsaWFzLT5w
YXRoKTsKIAorICAgICAgdGJsID0gKHN0cnVjdCBsdW5fbGVuICopIGFyZ3MudGFibGU7CiAgICAg
ICBmb3IgKGkgPSAwOyBpIDwgYXJncy5uZW50cmllczsgaSsrKQogCXsKIAkgIGdydWJfdWludDY0
X3QgKnB0cjsKIAotCSAgcHRyID0gKihncnViX3VpbnQ2NF90ICoqKSAoYXJncy50YWJsZSArIDQg
KyA4ICogaSk7Ci0JICB3aGlsZSAoKnB0cikKKwkgIHB0ciA9IChncnViX3VpbnQ2NF90ICopKGdy
dWJfYWRkcl90KSB0YmxbaV0uYnVmX2FkZHI7CisJICBmb3IgKGogPSAwOyBqIDwgdGJsW2ldLmJ1
Zl9sZW47IGorKykKIAkgICAgewogCSAgICAgIGdydWJfc25wcmludGYgKGJ1ZnB0ciwgMzIsICIv
ZGlza0AlIiBQUkl4R1JVQl9VSU5UNjRfVCwgKnB0cisrKTsKIAkgICAgICBkZXZfaXRlcmF0ZV9y
ZWFsIChidWYsIGJ1Zik7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
