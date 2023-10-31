Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27A77C4167B
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 17:51:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxst3-00059R-8L; Tue, 31 Oct 2023 13:50:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst2-00059H-47
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:44 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1qxst0-00026X-FN
 for grub-devel@gnu.org; Tue, 31 Oct 2023 13:50:43 -0400
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VHjqpl028610; Tue, 31 Oct 2023 17:50:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=mvQu4EroNKKLqpmCFI17xsDbELfA7MDhvhY37x6M2Ek=;
 b=Qv8PdA8PTbUVANQh3yyurAaF37u2cYNC4DKeRZC9vINa96MIUfpQUUb31LZzok83Hkce
 brVj80SmYSC7+5nFQp7mVADP9X13QVyFoDsI2iFg8SVo8kjcY/BX2kG5NbeMTG38RMgl
 IieXo1COPipwh7BglJan7+LWgDuqQut8MmrX/ZoydZiCCdB7+gQ1jJDUyi7QjFao1yn6
 24s7zVyTR2dPB3UlWAu5IsUExzZLjz+QoHggNjG2luSOMj+nLgph3rq/v27jp1uaDjQR
 E4T9lQd2UPx87+Xg1sCmZd/I87c09aPywPFk6eCc29+gsRSO3FUkuC4YclBROUd1GD9B NA== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u368vr4fw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:41 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 39VG0dcf011597; Tue, 31 Oct 2023 17:50:40 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u1e4kt7js-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 31 Oct 2023 17:50:40 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 39VHodeK55771526
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 31 Oct 2023 17:50:39 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4F78C58056;
 Tue, 31 Oct 2023 17:50:39 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1296058052;
 Tue, 31 Oct 2023 17:50:39 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 31 Oct 2023 17:50:38 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH 7/9] kern/ieee1275/cmain: ppc64: Introduce flags to identify
 Power VM and KVM
Date: Tue, 31 Oct 2023 13:50:29 -0400
Message-ID: <20231031175031.370824-8-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231031175031.370824-1-stefanb@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: dfwOPKz7G75SzSPTXoo4ToVmJP4KQ_sV
X-Proofpoint-GUID: dfwOPKz7G75SzSPTXoo4ToVmJP4KQ_sV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-10-31_04,2023-10-31_03,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0
 impostorscore=0 mlxlogscore=567 spamscore=0 priorityscore=1501 mlxscore=0
 adultscore=0 bulkscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2310240000
 definitions=main-2310310142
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW50cm9kdWNlIGZsYWdzIHRvIGlkZW50aWZ5IFBvd2VyVk0gYW5kIFBvd2VyS1ZNIGFuZCBzZXQg
dGhlbSB3aGVyZQplYWNoIHR5cGUgb2YgaG9zdCBoYXMgYmVlbiBkZXRlY3RlZC4KClNpZ25lZC1v
ZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jICB8IDYgKysrKystCiBpbmNsdWRlL2dydWIvaWVlZTEy
NzUvaWVlZTEyNzUuaCB8IDQgKysrKwogMiBmaWxlcyBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFp
bi5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYwppbmRleCA0MDBkODVkMjguLmNj
N2MzMjg3MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYworKysg
Yi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jCkBAIC0xMjYsNyArMTI2LDEwIEBAIGdy
dWJfaWVlZTEyNzVfZmluZF9vcHRpb25zICh2b2lkKQogCiAjaWYgZGVmaW5lZChfX3Bvd2VycGNf
XykKICAgICAgIGlmIChncnViX3N0cm5jbXAgKHRtcCwgIklCTSwiLCA0KSA9PSAwKQotCWdydWJf
aWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9S
RV9NRU1PUlkpOworCXsKKwkgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVf
RkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1PUlkpOworCSAgZ3J1Yl9pZWVlMTI3NV9zZXRf
ZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNKTsKKwl9CiAjZW5kaWYKICAgICB9CiAK
QEAgLTE5Myw2ICsxOTYsNyBAQCBncnViX2llZWUxMjc1X2ZpbmRfb3B0aW9ucyAodm9pZCkKICAg
ICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVFRTEyNzVfRkxBR19OT19QUkUxXzVN
X0NMQUlNKTsKIAogICAgICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9G
TEFHX0hBU19DVVJTT1JPTk9GRik7CisgICAgICBncnViX2llZWUxMjc1X3NldF9mbGFnIChHUlVC
X0lFRUUxMjc1X0ZMQUdfUE9XRVJfS1ZNKTsKICAgICB9CiB9CiAKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUx
Mjc1LmgKaW5kZXggOWY2NjlmYmVlLi41YjdhMzZhZDggMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3
NS5oCkBAIC0xNDAsNiArMTQwLDEwIEBAIGVudW0gZ3J1Yl9pZWVlMTI3NV9mbGFnCiAgICAqIG9u
bHkgMjU2TUIgaW4gc2l6ZSwgdHJ5IGFza2luZyBmb3IgbW9yZSB3aXRoIENBUy4KICAgICovCiAg
IEdSVUJfSUVFRTEyNzVfRkxBR19DQU5fVFJZX0NBU19GT1JfTU9SRV9NRU1PUlksCisKKyAgR1JV
Ql9JRUVFMTI3NV9GTEFHX1BPV0VSX1ZNLAorCisgIEdSVUJfSUVFRTEyNzVfRkxBR19QT1dFUl9L
Vk0sCiAjZW5kaWYKIH07CiAKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
