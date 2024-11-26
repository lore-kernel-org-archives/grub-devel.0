Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93D37D65554
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 20:41:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tG2Lk-0001y4-FA; Tue, 26 Nov 2024 15:39:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lj-0001xo-GN
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:55 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lh-0000aU-W8
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:55 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQI712R026549;
 Tue, 26 Nov 2024 20:39:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=/Nxv26PWHfoeFgot7gpNPZKYWNd1t4trCgXCfDpU2
 Ec=; b=h/pe18ompeCxSh6/iyufjSxSdJdYSwdLpZUo5rNuNyaQDzjkLuOR/ZbDu
 NGEHkoEA+FLG9S1UCoIRyQLTB1yM5pZyOCPaP+4qkZvLXCEmnyetRscwzZ11rdGn
 eU0e5Zl6m5VKLq16gpCEjmtFNQKBOlZWeExkolmt+kFGw2hLdGK5H2WoqN8H69Tl
 LYmKO7JQFCUPvh6685qn2uCreaVTpABpo2cwIAWhd5EbqlbuedJlzfE1uhDJYZ4E
 Nq7Ttv1Ec5rCTHTvdRhc2nWYoNLLFRVijmlndjc43/hm49RJqwosdtvY0oqcCHu+
 JZBJc+GyRZhXAiHRaUcixVhxPoJyg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4350rhnpt9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:50 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQK2xVU025312;
 Tue, 26 Nov 2024 20:39:49 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 433tvkecq2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:49 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQKdm1u16974536
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 20:39:49 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CBF5158059;
 Tue, 26 Nov 2024 20:39:48 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 426EE58043;
 Tue, 26 Nov 2024 20:39:48 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 20:39:48 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 0/7] Enable Automatic Disk Unlock with TPM2 on ieee1275
Date: Tue, 26 Nov 2024 15:39:39 -0500
Message-ID: <20241126203946.1555449-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 8tYCPRIIfIA8p_IgD1SZ-ZqxnASmvZMJ
X-Proofpoint-ORIG-GUID: 8tYCPRIIfIA8p_IgD1SZ-ZqxnASmvZMJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0
 priorityscore=1501 lowpriorityscore=0 mlxlogscore=911 bulkscore=0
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBlbmFibGVzIHRoZSAnQXV0b21hdGljIERpc2sgVW5sb2Nr
IHdpdGggVFBNMicKc3VwcG9ydCBmb3IgaWVlZTEyNzUgUG93ZXJQQyBwbGF0Zm9ybXMuIEl0IGFk
ZHMgYSBUQ0cyIGRyaXZlciBmb3IgdGhpcwpwbGF0Zm9ybSwgd2hpY2ggaGFzIHRoZSBzYW1lIEFQ
SSBhcyB0aGUgb25lIGZvciBFRkkuIEZ1cnRoZXIsIGl0IGFkanVzdHMKdGhlIGRlZmluaXRpb24g
b2YgVFBNIDIgcmVsYXRlZCBiaXQgZmllbGRzIGZvciBiaWcgZW5kaWFuIHRhcmdldHMuCgpSZWdh
cmRzLAogICBTdGVmYW4KCnYzOgogLSBBcHBsaWVkIERhbmllbCdzIFItYiB0YWdzCiAtIEFkZGVk
IHBhdGNoZXMgMiAmIDMvNyBmb3IgY2xlYW5pbmcgdXAgb2YgSUVFRTEyNzVfSUhBTkRMRV9JTlZB
TElECiAtIFVzaW5nIGJvb2xzIGluc3RlYWQgb2YgaW50cwogLSBGaXhlZCBjb21taXQgbWVzc2Fn
ZXMKCnYyOgogLSBBcHBsaWVkIEdhcnkncyBSLWIgdGFnIHRvIDEvNQogLSBTcGxpdCB2MSAyLzIg
aW50byA0IHBhdGNoZXMKIC0gUmVmYWN0b3Jpbmcgb2YgZ3J1Yl9pZWVlMTI3NV90cG1faW5pdCAK
CgpTdGVmYW4gQmVyZ2VyICg3KToKICB0c3MyOiBBZGp1c3QgYml0IGZpZWxkcyBmb3IgYmlnIGVu
ZGlhbiB0YXJnZXRzCiAgaWVlZTEyNzUvc2VyaWFsOiBDYXN0IDAgdG8gcHJvcGVyIHR5cGUKICBp
ZWVlMTI3NTogQ29uc29saWRhdGUgcmVwZWF0ZWQgZGVmaW5pdGlvbnMgb2YgSUVFRTEyNzVfSUhB
TkRMRV9JTlZBTElECiAgaWVlZTEyNzUvaWJtdnBtOiBNb3ZlIFRQTSBpbml0aWFsaXphdG9uIGZ1
bmN0aW9ucyB0byBvd24gZmlsZQogIGllZWUxMjc1L3RjZzI6IFJlZmFjdG9yIGdydWJfaWVlZTEy
NzVfdHBtX2luaXQKICBpZWVlMTI3NS90Y2cyOiBBZGQgVENHMiBkcml2ZXIgZm9yIGllZWUxMjc1
IFBvd2VyUEMgZmlybXdhcmUKICB0cG0yX2tleV9wcm90ZWN0b3I6IEVuYWJsZSBidWlsZCBmb3Ig
cG93ZXJwY19pZWVlMTI3NQoKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICAg
fCAgIDMgKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYyB8ICA0NiArLS0t
LS0tLQogZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgICAgICAgICB8IDE1OSArKysrKysr
KysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oICAg
ICB8ICAzOCArKysrKysKIGdydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jICAgICAgfCAg
IDggKy0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oICAgICAgfCAgIDEgKwogaW5j
bHVkZS9ncnViL2llZWUxMjc1L3RwbS5oICAgICAgICAgICB8ICAzMCArKysrKwogNyBmaWxlcyBj
aGFuZ2VkLCAyMzggaW5zZXJ0aW9ucygrKSwgNDcgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAx
MDA2NDQgZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBp
bmNsdWRlL2dydWIvaWVlZTEyNzUvdHBtLmgKCi0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
