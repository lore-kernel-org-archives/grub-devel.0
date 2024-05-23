Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 20861C25B75
	for <grub-devel@archiver.kernel.org>; Thu, 23 May 2024 13:14:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sA8H9-0005f5-Sh; Thu, 23 May 2024 09:14:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sA8H7-0005eV-4i
 for grub-devel@gnu.org; Thu, 23 May 2024 09:14:29 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sA8H2-0007C6-6k
 for grub-devel@gnu.org; Thu, 23 May 2024 09:14:28 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44NDCgtS031843; Thu, 23 May 2024 13:13:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=HpEltsaYh1K8ZB0A0Qt9V01KGQXlyYBQbFuGydjLAaw=;
 b=eqbqEork9u2lAnHW9EQDrcjzNbUMb+XcqW3qoOxm23oXqTTzli+nafEGUHjSq3D96q1c
 9MtK+YBF0a0RQ1xPZ3h/kAHfeh9mcezMtmZyXN5Mz3AzqsMg6S87UDCx9U1MgiR8dDUC
 epEzAmW0XPVkPKe2OxtG0SEslFVb0s3vcQDbegjbpWibYJXn0qA2MwBuxQmwHS+xQ/+P
 jO4wRMNYzZgNjbyz1+sJir2D+V9Q3j9XkD+a8XW5GCbBVZwZ7HM+CMJeQ4jzvF6xwpT7
 KXJVsvrKmAV+UTjah3/ZpRvOtq95kU15tpO2AcMTwGYQ1Pb8kDTH1dvyw7/s4555g5ye tQ== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ya5rtr4j1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 23 May 2024 13:13:51 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44NAjQc8023469; Thu, 23 May 2024 13:13:51 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3y77npj5ve-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 23 May 2024 13:13:51 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44NDDeQ250463066
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 23 May 2024 13:13:43 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D6BF320067;
 Thu, 23 May 2024 13:13:40 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A8B5B20043;
 Thu, 23 May 2024 13:13:38 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.94.239]) by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 23 May 2024 13:13:38 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v2] ieee1275 radix support added for KVM on power
Date: Thu, 23 May 2024 18:43:14 +0530
Message-Id: <20240523131314.44612-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 1C15_HHUGkGA4HD2qdvj_1XcMUOrYaYN
X-Proofpoint-ORIG-GUID: 1C15_HHUGkGA4HD2qdvj_1XcMUOrYaYN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.12.28.16
 definitions=2024-05-23_07,2024-05-23_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0
 adultscore=0 mlxscore=0 clxscore=1011 mlxlogscore=999 impostorscore=0
 bulkscore=0 phishscore=0 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2405010000
 definitions=main-2405230091
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

VGhpcyBwYXRjaCBhZGRzIHN1cHBvcnQgZm9yIFJhZGl4LCBYaXZlIGFuZCBSYWRpeF9ndHNlIGlu
IE9wdGlvbnMKdmVjdG9yNSB3aGljaCBpcyByZXF1aXJlZCBmb3IgS1ZNIExQQVJzLiBLVk0gTFBB
UnMgT05MWSBzdXBwb3J0IApSYWRpeCBhbmQgbm90IHRoZSBIYXNoLiBOb3QgZW5hYmxpbmcgUmFk
aXggb24gYW55IFBvd2VyVk0gS1ZNIExQQVJzIAp3aWxsIHJlc3VsdCBpbiBib290IGZhaWx1cmUu
CgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+ClJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdy
dWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDY0ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA2MyBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCmluZGV4IGZi
N2QxYTMuLmU0MjY5YjUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKQEAgLTExMyw2ICsxMTMsMTcg
QEAgZ3J1Yl9hZGRyX3QgZ3J1Yl9pZWVlMTI3NV9vcmlnaW5hbF9zdGFjazsKICNkZWZpbmUgRFJD
X0lORk8gICAgICAgICAgICAweDQwCiAjZGVmaW5lIEJZVEUyMiAgICAgICAgICAgICAgKERZX01F
TV9WMiB8IERSQ19JTkZPKQogCisvKiBGb3IgaWJtLGFyY2gtdmVjLTUtcGxhdGZvcm0tc3VwcG9y
dCAqLworCisjZGVmaW5lIFhJVkVfSU5ERVggICAgICAgICAgIDB4MTcKKyNkZWZpbmUgTU1VX0lO
REVYICAgICAgICAgICAgMHgxOAorI2RlZmluZSBSQURJWF9HVFNFX0lOREVYICAgICAweDFhCisj
ZGVmaW5lIFJBRElYX0VOQUJMRUQgICAgICAgIDB4NDAKKyNkZWZpbmUgWElWRV9FTkFCTEVEICAg
ICAgICAgMHg0MAorI2RlZmluZSBIQVNIX0VOQUJMRUQgICAgICAgICAweDAwCisjZGVmaW5lIE1B
WF9TVVBQT1JURUQgICAgICAgIDB4QzAKKyNkZWZpbmUgUkFESVhfR1RTRV9FTkFCTEVEICAgMHg0
MAorCiB2b2lkCiBncnViX2V4aXQgKHZvaWQpCiB7CkBAIC03MzcsNiArNzQ4LDEwIEBAIHN0cnVj
dCBvcHRpb25fdmVjdG9yNQogICBncnViX3VpbnQzMl90IHBsYXRmb3JtX2ZhY2lsaXRpZXM7CiAg
IGdydWJfdWludDhfdCBzdWJfcHJvY2Vzc29yczsKICAgZ3J1Yl91aW50OF90IGJ5dGUyMjsKKyAg
Z3J1Yl91aW50OF90IHhpdmU7CisgIGdydWJfdWludDhfdCBtbXU7CisgIGdydWJfdWludDhfdCBo
cHRfZXh0OworICBncnViX3VpbnQ4X3QgcmFkaXhfZ3RzZTsKIH0gR1JVQl9QQUNLRUQ7CiAKIHN0
cnVjdCBwdnJfZW50cnkKQEAgLTc3NSw2ICs3OTAsMTMgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2Fz
ICh2b2lkKQogewogICBpbnQgcmM7CiAgIGdydWJfaWVlZTEyNzVfaWhhbmRsZV90IHJvb3Q7Cisg
IGdydWJfdWludDhfdCBpYm1fYXJjaF9wbGF0Zm9ybV9zdXBwb3J0WzhdOworICBncnViX3NzaXpl
X3QgYWN0dWFsOworICBncnViX3VpbnQ4X3QgeGl2ZV9zdXBwb3J0ID0gMDsKKyAgZ3J1Yl91aW50
OF90IG1tdV9zdXBwb3J0ID0gMDsKKyAgZ3J1Yl91aW50OF90IHJhZGl4X2d0c2Vfc3VwcG9ydCA9
IDA7CisgIGludCBpID0gMDsKKyAgaW50IHByb3BfbGVuID0gODsKICAgc3RydWN0IGNhc19hcmdz
CiAgIHsKICAgICBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9jb21tb25faGRyIGNvbW1vbjsKQEAgLTc4
Myw2ICs4MDUsNDYgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICh2b2lkKQogICAgIGdydWJfaWVl
ZTEyNzVfY2VsbF90IGNhc19hZGRyOwogICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJlc3VsdDsK
ICAgfSBhcmdzOworCisgIGdydWJfaWVlZTEyNzVfZ2V0X2ludGVnZXJfcHJvcGVydHkgKGdydWJf
aWVlZTEyNzVfY2hvc2VuLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAi
aWJtLGFyY2gtdmVjLTUtcGxhdGZvcm0tc3VwcG9ydCIsCisgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIChncnViX3VpbnQzMl90ICopIGlibV9hcmNoX3BsYXRmb3JtX3N1cHBv
cnQsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVvZiAoaWJtX2Fy
Y2hfcGxhdGZvcm1fc3VwcG9ydCksCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICZhY3R1YWwpOworCisgIGZvciAoaSA9IDA7IGkgPCBwcm9wX2xlbjsgaSsrKQorICAgIHsK
KyAgICAgIHN3aXRjaCAoaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9ydFtpXSkKKyAgICAgICAgewor
ICAgICAgICAgIGNhc2UgWElWRV9JTkRFWDoKKyAgICAgICAgICAgIGlmIChpYm1fYXJjaF9wbGF0
Zm9ybV9zdXBwb3J0W2kgKyAxXSAmIE1BWF9TVVBQT1JURUQpCisgICAgICAgICAgICAgIHhpdmVf
c3VwcG9ydCA9IFhJVkVfRU5BQkxFRDsKKyAgICAgICAgICAgIGVsc2UKKyAgICAgICAgICAgICAg
eGl2ZV9zdXBwb3J0ID0gMDsKKyAgICAgICAgICAgIGJyZWFrOworCisgICAgICAgICAgY2FzZSBN
TVVfSU5ERVg6CisgICAgICAgICAgICBpZiAoaWJtX2FyY2hfcGxhdGZvcm1fc3VwcG9ydFtpICsg
MV0gJiBNQVhfU1VQUE9SVEVEKQorICAgICAgICAgICAgICBtbXVfc3VwcG9ydCA9IFJBRElYX0VO
QUJMRUQ7CisgICAgICAgICAgICBlbHNlCisgICAgICAgICAgICAgIG1tdV9zdXBwb3J0ID0gSEFT
SF9FTkFCTEVEOworICAgICAgICAgICAgYnJlYWs7CisKKyAgICAgICAgICBjYXNlIFJBRElYX0dU
U0VfSU5ERVg6CisgICAgICAgICAgICBpZiAobW11X3N1cHBvcnQgPT0gUkFESVhfRU5BQkxFRCkK
KyAgICAgICAgICAgICAgcmFkaXhfZ3RzZV9zdXBwb3J0ID0gaWJtX2FyY2hfcGxhdGZvcm1fc3Vw
cG9ydFtpICsgMV0gJiBSQURJWF9HVFNFX0VOQUJMRUQ7CisgICAgICAgICAgICBlbHNlCisgICAg
ICAgICAgICAgIHJhZGl4X2d0c2Vfc3VwcG9ydCA9IDA7CisgICAgICAgICAgICBicmVhazsKKwor
ICAgICAgICAgIGRlZmF1bHQ6CisgICAgICAgICAgICAvKiBJZ25vcmluZyB0aGUgb3RoZXIgaW5k
ZXhlcyBvZiBpYm0sYXJjaC12ZWMtNS1wbGF0Zm9ybS1zdXBwb3J0ICovCisgICAgICAgICAgICBi
cmVhazsKKyAgICAgICAgfQorICAgICAgLyogU2tpcHBpbmcgdGhlIHByb3BlcnR5IHZhbHVlICov
CisgICAgICBpKys7CisgICAgfQorCiAgIHN0cnVjdCBjYXNfdmVjdG9yIHZlY3RvciA9CiAgIHsK
ICAgICAucHZyX2xpc3QgPSB7IHsgMHgwMDAwMDAwMCwgMHhmZmZmZmZmZiB9IH0sIC8qIGFueSBw
cm9jZXNzb3IgKi8KQEAgLTc5OSw3ICs4NjEsNyBAQCBncnViX2llZWUxMjc1X2libV9jYXMgKHZv
aWQpCiAgICAgLnZlYzQgPSAweDAwMDEsIC8qIHNldCByZXF1aXJlZCBtaW5pbXVtIGNhcGFjaXR5
ICUgdG8gdGhlIGxvd2VzdCB2YWx1ZSAqLwogICAgIC52ZWM1X3NpemUgPSAxICsgc2l6ZW9mIChz
dHJ1Y3Qgb3B0aW9uX3ZlY3RvcjUpIC0gMiwKICAgICAudmVjNSA9IHsKLSAgICAgIDAsIEJZVEUy
LCAwLCBDTU8sIEFTU09DSUFUSVZJVFksIEJJTl9PUFRTLCAwLCAwLCBNQVhfQ1BVLCAwLCAwLCBQ
TEFURk9STV9GQUNJTElUSUVTLCBTVUJfUFJPQ0VTU09SUywgQllURTIyCisgICAgICAwLCBCWVRF
MiwgMCwgQ01PLCBBU1NPQ0lBVElWSVRZLCBCSU5fT1BUUywgMCwgMCwgTUFYX0NQVSwgMCwgMCwg
UExBVEZPUk1fRkFDSUxJVElFUywgU1VCX1BST0NFU1NPUlMsIEJZVEUyMiwgeGl2ZV9zdXBwb3J0
LCBtbXVfc3VwcG9ydCwgMCwgcmFkaXhfZ3RzZV9zdXBwb3J0CiAgICAgfQogICB9OwogCi0tIAoy
LjM5LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
