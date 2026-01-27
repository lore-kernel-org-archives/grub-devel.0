Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2CEDED2F031
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 13:51:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vkjRI-0000d8-Kf; Tue, 27 Jan 2026 08:49:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vkjQx-00006O-Ff
 for grub-devel@gnu.org; Tue, 27 Jan 2026 08:48:43 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vkjQv-0002p8-Mu
 for grub-devel@gnu.org; Tue, 27 Jan 2026 08:48:43 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60R8Hh6M021454;
 Tue, 27 Jan 2026 13:48:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=10gXalOENJAIo7qJF1RwghWUCS0/PX9JOqT4Tv21Q
 cs=; b=VJoatRP7+Uk8J7bDaunMdmrFGMaA1PWP7KD8nVbzVC+cB04sdNv+toFyn
 yxF2DXKIOb/OYxkMGhWYgDMaV4emeG6pYq+NpPNfjI0Zd99qfAT8EiFxNY0NZoh6
 0J5wMJjemVit+ZoeLTq30bmfeF6yUnrOM6y0BydMCMGVnQxjQ4AN9TWFT+RKyYzH
 LqUkW6aP8b6HPd7Bm8gXwdXuYZwy6k5+XdliOUBrL4oEKsVpEKn1f2CvfhdpUWzR
 my+45/PxkWI/KiXNwlhHXU34c8EgIY0+iapW1SqQXZKWk29NyCpQJd2jF5+vl502
 JyE12hYbkTsNSSQn/49CbgJjpGXkA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bvnk6wpbn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 Jan 2026 13:48:38 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 60RDh2uH006342;
 Tue, 27 Jan 2026 13:48:37 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bvnk6wpbk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 Jan 2026 13:48:37 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60RD0BGI006711;
 Tue, 27 Jan 2026 13:48:36 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4bw8sy8x5p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 Jan 2026 13:48:36 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60RDmYqZ26673424
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 27 Jan 2026 13:48:34 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5E99C2004B;
 Tue, 27 Jan 2026 13:48:34 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 937A820040;
 Tue, 27 Jan 2026 13:48:32 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.76.12])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 27 Jan 2026 13:48:32 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, mchang@suse.com,
 msuchanek@suse.com, glaubitz@physik.fu-berlin.de,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v4] Mandatory install device check for PowerPC
Date: Tue, 27 Jan 2026 19:18:14 +0530
Message-ID: <20260127134814.2312-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: DPIyQ4T7Zr01lM0x5bSy6JoVHL8ODMrR
X-Proofpoint-ORIG-GUID: 0fE1F1TYw6E-oSYsYugM4G2_E0HCE-Ay
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTI3MDExMyBTYWx0ZWRfX67W+Q7PfAEBJ
 g8wrtzK92AcRocFIebrq9HsnblVWGQF+kvVnHQfeX8q81wEd6nVnIgYaGz2aQ7fTb3NfxJaShtf
 g8trd5RmuPQ7dMpX+mulO1PpZ/5z9w5C9fLoePe1HxI7s6aEt97S7+yd3j3m5OgxcSgHXSiGM0e
 cGb40Nm2i6K7xKhOGdf4Uh3ShVZq1gGVX/5ic9wuyPwVQpqhYEltBgAUmGTxROJtXuqQPSmzMN6
 9wAFtJc5gVTJTozuxHPp1DT5kz//d8G5+5kU/Pt/ggWBjKzO9krBLuCwt5uU56eIgoy1mMKB7MH
 8T8rBoXuZuu2W34C9PGd1FQ3S+M3BBgEffZtU6goNYZ1HzXAJRPSEclg0LmaVleQtElkfQtSc6+
 WyLbRsnacyDybOuEE4IXPv664NCrBfBhLqLOqfq+VcysxNyjJNl9WgYfqNL2HTMFGGJNnRTl4we
 wO2YpQPpPIXLbclUwZg==
X-Authority-Analysis: v=2.4 cv=AMiVTGgp c=1 sm=1 tr=0 ts=6978c236 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=vOZuHjzKXen9nx8uHusA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-01-27_03,2026-01-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1011 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2601150000
 definitions=main-2601270113
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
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

VGhpcyBwYXRjaCBhZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZpY2Ugd2hpbGUgaW5zdGFsbGlu
ZyBncnViIGZvciBQb3dlclBDLgpJZiBpbnN0YWxsX2RldmljZSBpcyBub3QgbWVudGlvbmVkIGlu
IGdydWIyLWluc3RhbGwgYW5kIG1hY2hpbmUgaXMgZGV0ZWN0ZWQKYXMgUG93ZXJQQywgdGhlIGVy
cm9yIHdpbGwgYmUgdGhyb3duIGFuZCBpdCB3aWxsIHRlcm1pbmF0ZXMgdGhlIGdydWIyLWluc3Rh
bGwKb3BlcmF0aW9uLiBSdW5uaW5nIGdydWIyLWluc3RhbGwgb24gUG93ZXJQQyB3aXRob3V0IHRo
ZSBpbnN0YWxsX2RldmljZSBtYXkKcmVzdWx0IGluIGJvb3RsaXN0IGNvcnJ1cHRpb24uIFdoZW4g
bm8gaW5zdGFsbCBkZXZpY2UgaXMgc3BlY2lmaWVkLCBpdCBhdHRlbXB0cwp0byBsb2FkIGltYWdl
cyBmcm9tIHRoZSBmaWxlc3lzdGVtLCB3aGljaCBsZWFkcyB0byBudnJhbSBib290bGlzdCBjb3Jy
dXB0aW9uLgpUaGUgaWRlYSBpcyB0byBmYWlsIHRoZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNyZWF0
aW5nIHRoZSBpbnZhbGlkIGJvb3QgZW50cnkuCgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhh
biA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogdXRpbC9ncnViLWluc3RhbGwuYyB8IDEzICsr
KysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0
IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggMDYwMjQ2
NS4uZjczODliMyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dy
dWItaW5zdGFsbC5jCkBAIC0xMjg5LDYgKzEyODksMTkgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIg
KmFyZ3ZbXSkKIAkgICAgICBpc19wcmVwID0gMDsKIAkgICAgfQogCX0KKyNpZiBkZWZpbmVkKF9f
cG93ZXJwY19fKQorICAgICBlbHNlCisgICAgICAgeworICAgICAgICAgLyoKKwkgICAqIEFzIHRo
ZSBtYWNoaW5lIGhhcyBiZWVuIGRldGVjdGVkIGFzIFBvd2VyUEMgYW5kIG5vdCBhIFBvd2VyTWFj
LiBXZSBuZWVkIHRvIGNoZWNrCisJICAgKiB3aGV0aGVyIHRoZSBpbnN0YWxsX2RldmljZSBoYXMg
YmVlbiBtZW50aW9uZWQgd2hpbGUgaW5zdGFsbGluZy4gSWYgbm8gZGV2aWNlIGhhcyBiZWVuCisJ
ICAgKiBtZW50aW9uZWQsIHdlIG5lZWQgdG8gZXhpdCBhbmQgbWFyayBpdCBhcyBhbiBlcnJvciBh
cyB0aGUgaW5zdGFsbF9kZXZpY2UgaXMgcmVxdWlyZWQgZm9yCisJICAgKiBQb3dlclBDIGluc3Rh
bGxhdGlvbi4gQW4gaW5zdGFsbGF0aW9uIHdpdGggbm8gZGV2aWNlIG1lbnRpb25lZCBtYXkgbGVh
ZCB0byBjb3JydXB0aW9ucy4KKwkgICAqLworICAgICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2Up
CisgICAgICAgICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImluc3RhbGwgZGV2aWNlIGlz
bid0IHNwZWNpZmllZCwgcmVxdWlyZWQgZm9yIFBvd2VyUEMiKSk7CisgICAgICAgfQorI2VuZGlm
IC8qIF9fcG93ZXJwY19fICovCiAgICAgfQogCiAgIHNpemVfdCBuZGV2ID0gMDsKLS0gCjIuNTAu
MSAoQXBwbGUgR2l0LTE1NSkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
