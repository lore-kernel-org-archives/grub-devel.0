Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95D85D65555
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 20:41:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tG2Ll-0001yp-PP; Tue, 26 Nov 2024 15:39:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lk-0001xx-59
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:56 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Li-0000ak-OV
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:55 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQIiuRh027823;
 Tue, 26 Nov 2024 20:39:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=/KesnYbnSfjWs9Ffn
 cQES00Ci/DbQiuEWby4seIGuUA=; b=m6Smc6rXaoOHWKEsAFEtVdS+6/JsidaTV
 beqdqAxAsbGVGaAj/0PLO49fyy7Or6BmoRbxFKJlDNhSd4IYRtnSFX+ihDoHpSrR
 XcS0vVnUh3yQlTC6L3dEngYBMsebgs957HiWmCiy6Yl3iRIIZvJHNFoGECHzHxxG
 KIFNs+ibFZkAUaESEaVCI6/NqbPqQwK16xI9MHsHYDUsOV6BMzXGTlOS4nOrBNbX
 1ki16CrcXGV+Zyu/5gyFXseVRgslqSs4gWRnCq+KvgMRk2UCQLLm24GUQFFENwC+
 jz19wtnLqsl/GHk2g/NxLZQxLlJmfkDDpAChZ2CdH9BOli/OfxTgA==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4350rhnptm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQHKC8m005727;
 Tue, 26 Nov 2024 20:39:51 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 433ukj5313-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:51 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQKdoCa35914022
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 20:39:50 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5EDB158061;
 Tue, 26 Nov 2024 20:39:50 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BEADB58043;
 Tue, 26 Nov 2024 20:39:49 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 20:39:49 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 2/7] ieee1275/serial: Cast 0 to proper type
Date: Tue, 26 Nov 2024 15:39:41 -0500
Message-ID: <20241126203946.1555449-3-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: uJmL9cB9Mo4E7JC-zk_JX8BSdaTt5_st
X-Proofpoint-ORIG-GUID: uJmL9cB9Mo4E7JC-zk_JX8BSdaTt5_st
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0
 priorityscore=1501 lowpriorityscore=0 mlxlogscore=926 bulkscore=0
 spamscore=0 impostorscore=0 mlxscore=0 suspectscore=0 malwarescore=0
 adultscore=0 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411260163
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.931, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

Q2FzdCAwIHRvIHByb3BlciB0eXBlIGdydWJfaWVlZTEyNzVfaWhhbmRsZV90LiBUaGlzIHR5cGUg
aXMgdXNlZCBmb3IKc3RydWN0IGdydWJfc2VyaWFsX3BvcnQncyBoYW5kbGUgdGhhdCBhc3NpZ25z
IG9yIGNvbXBhcmVzIHdpdGgKSUVFRTEyNzVfSUhBTkRMRV9JTlZBTElELgoKU2lnbmVkLW9mZi1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS90
ZXJtL2llZWUxMjc1L3NlcmlhbC5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUv
c2VyaWFsLmMgYi9ncnViLWNvcmUvdGVybS9pZWVlMTI3NS9zZXJpYWwuYwppbmRleCAwZTRjYWM0
YzQuLjliYzQ0YjMwNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFs
LmMKKysrIGIvZ3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMKQEAgLTI1LDcgKzI1LDcg
QEAKICNpbmNsdWRlIDxncnViL2kxOG4uaD4KICNpbmNsdWRlIDxncnViL2llZWUxMjc1L2NvbnNv
bGUuaD4KIAotI2RlZmluZSBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQgICgoZ3J1Yl9pZWVlMTI3
NV9jZWxsX3QpIDApCisjZGVmaW5lIElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRCAgKChncnViX2ll
ZWUxMjc1X2loYW5kbGVfdCkgMCkKIAogc3RydWN0IG9mc2VyaWFsX2hhc2hfZW50CiB7Ci0tIAoy
LjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
