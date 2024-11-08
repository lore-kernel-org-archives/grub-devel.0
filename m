Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5B893D5E15A
	for <grub-devel@archiver.kernel.org>; Fri,  8 Nov 2024 11:13:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t9MvF-00078D-4p; Fri, 08 Nov 2024 06:13:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1t9MvD-00077u-Mq
 for grub-devel@gnu.org; Fri, 08 Nov 2024 06:12:59 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1t9MvC-00011v-3C
 for grub-devel@gnu.org; Fri, 08 Nov 2024 06:12:59 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A8BAEQe025793;
 Fri, 8 Nov 2024 11:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=Y0WGcCtVVyouWSNc/Nx0JCGFG7Fc4A1N6YRVI2zlD
 x4=; b=gaJioleOBySRAY6BwR/Sad93uikTesDneuIvktHiWFjyDOm8HO8z4l+dK
 1hFcCUQMfng7XyjDU+u+w3+z/sal0om1e3EuniNfhTEODySMmA54ClJPLU+XZKhn
 vTIeR0iDPgIj1LQdoZSaR8J7PvK1O5OqcJzqHDA2IJtLyl7DUyUciThqxXx1U7Vd
 Mdn/SheOhOfoIwbFebnz3C9NpukLA3tbqDZlsE7mBqexMN+Rtqw9sxq5wcWvCmNw
 dIT/H3lC/55RuoD1UKRe8Q2w0uEs26TAW3nUUbYzlRjbnE5CGhPZsM43fjvBYnHc
 3vvDYC9cEbPKUeq1VX/+PacD8sLIQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42shhar0f1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 08 Nov 2024 11:12:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A8Avwcm019096;
 Fri, 8 Nov 2024 11:12:53 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 42p0mja0wr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 08 Nov 2024 11:12:53 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A8BClmG57737588
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 8 Nov 2024 11:12:47 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3538C20049;
 Fri,  8 Nov 2024 11:12:47 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 82BBA20040;
 Fri,  8 Nov 2024 11:12:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.61.242.166])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  8 Nov 2024 11:12:43 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 msuchanek@suse.com, mchang@suse.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] Mandatory install device check for PowerPC
Date: Fri,  8 Nov 2024 16:41:18 +0530
Message-ID: <20241108111118.37697-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: beQknITOOi1v3rdn9OhWQrTrF2Oc-O3V
X-Proofpoint-GUID: beQknITOOi1v3rdn9OhWQrTrF2Oc-O3V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 mlxscore=0
 phishscore=0 bulkscore=0 malwarescore=0 clxscore=1011 suspectscore=0
 impostorscore=0 priorityscore=1501 spamscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411080091
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
bGwgCm9wZXJhdGlvbi4gUnVubmluZyBncnViMi1pbnN0YWxsIG9uIFBvd2VyUEMgd2l0aG91dCB0
aGUgaW5zdGFsbF9kZXZpY2UgbWF5IApyZXN1bHQgaW4gYm9vdGxpc3QgY29ycnVwdGlvbi4gV2hl
biBubyBpbnN0YWxsIGRldmljZSBpcyBzcGVjaWZpZWQsIGl0IGF0dGVtcHRzIAp0byBsb2FkIGlt
YWdlcyBmcm9tIHRoZSBmaWxlc3lzdGVtLCB3aGljaCBsZWFkcyB0byBudnJhbSBib290bGlzdCBj
b3JydXB0aW9uLiAKVGhlIGlkZWEgaXMgdG8gZmFpbCB0aGUgb3BlcmF0aW9uIGFuZCBhdm9pZCBj
cmVhdGluZyB0aGUgaW52YWxpZCBib290IGVudHJ5LgoKU2lnbmVkLW9mZi1ieTogQXZuaXNoIENo
b3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdydWItaW5zdGFsbC5jIHwgMTEgKysr
KysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEv
dXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggN2RjNTY1Ny4u
YTA0OWY1MyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dydWIt
aW5zdGFsbC5jCkBAIC0xMjg5LDYgKzEyODksMTcgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFy
Z3ZbXSkKIAkgICAgICBpc19wcmVwID0gMDsKIAkgICAgfQogCX0KKyAgICAgIGVsc2UKKyAgICAg
ICAgeworICAgICAgICAgLyoKKwkgICAqIEFzIHRoZSBtYWNoaW5lIGhhcyBiZWVuIGRldGVjdGVk
IGFzIFBvd2VyUEMgYW5kIG5vdCB0aGUgUG93ZXJNYWMuIFdlIG5lZWQgdG8gY2hlY2sKKwkgICAq
IHdoZXRoZXIgdGhlIGluc3RhbGxfZGV2aWNlIGhhcyBiZWVuIG1lbnRpb25lZCB3aGlsZSBpbnN0
YWxsaW5nLiBJZiBubyBkZXZpY2UgaGFzIGJlZW4KKwkgICAqIG1lbnRpb25lZCwgd2UgbmVlZCB0
byBleGl0IGFuZCBtYXJrIGl0IGFzIGFuIGVycm9yIGFzIHRoZSBpbnN0YWxsX2RldmljZSBpcyBy
ZXF1aXJlZCBmb3IKKwkgICAqIFBvd2VyUEMgaW5zdGFsbGF0aW9uLiBBbiBpbnN0YWxsYXRpb24g
d2l0aCBubyBkZXZpY2UgbWVudGlvbmVkIG1heSBsZWFkIHRvIGNvcnJ1cHRpb25zLgorCSAgICov
CisgICAgICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCisgICAgICAgICAgICAgZ3J1Yl91dGls
X2Vycm9yICgiJXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVjaWZpZWQgcmVxdWlyZWQg
Zm9yIFBvd2VyUEMiKSk7CisgICAgICAgIH0KICAgICB9CiAKICAgc2l6ZV90IG5kZXYgPSAwOwot
LSAKMi4zOS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
