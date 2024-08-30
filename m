Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CF7BCA0FE1
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 11:43:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk024-0000C9-6G; Fri, 30 Aug 2024 07:43:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sk01u-0008W6-G9
 for grub-devel@gnu.org; Fri, 30 Aug 2024 07:43:02 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sk01s-0001KX-7i
 for grub-devel@gnu.org; Fri, 30 Aug 2024 07:43:02 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 47UBOFTs011464;
 Fri, 30 Aug 2024 11:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=pp1; bh=iRJ+NIIrfplD2
 lILofaZH1iTz2E+sx1N0fThg3rZWsw=; b=oIuQQf+uibSvUj8h+ZoWYBWfr0KXn
 +WjifW//9xiZl2WzD+T0Lrj08NVA6tvizMxbwOyfxnnj9Qs7OtPxqME7JYUHehKK
 6eRXE845hrDRjEn+nAB1MDel3F8bYcRceJ/2L0U/AKH8kt41IllS7+K9taWLy5S2
 nz7CJTo2xWXjl8mxfBu1G6LupxYk/4+1OmAqMJ5q9+IcaPf9vNTsKsASCUkpoq6I
 hSR+iGXZAzUJeBONQcGdm9J5an1zLBTDC6eTA9S/jIDKhlKweJCXS/HAmw+PtSIo
 2qZVNHwlJ7GGimvynavtz8ws16Aqxnw70N3QNl0uC/7sJkJn0FUo8f4Dg==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 419q8ueq18-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Aug 2024 11:42:59 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 47UBgwEl020217;
 Fri, 30 Aug 2024 11:42:58 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 419q8ueq15-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Aug 2024 11:42:58 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 47U97t0J024673;
 Fri, 30 Aug 2024 11:42:57 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 417vj3u4xr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Aug 2024 11:42:57 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 47UBgl1u9306580
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 30 Aug 2024 11:42:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6AC1A20043;
 Fri, 30 Aug 2024 11:42:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 84FB720040;
 Fri, 30 Aug 2024 11:42:45 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.43.112.141])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 30 Aug 2024 11:42:45 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchang@suse.com, phcoder@gmail.com, Avnish Chouhan <avnish@linux.ibm.com>,
 Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v4 3/5] ieee1275: change the logic of ieee1275_get_devargs()
Date: Fri, 30 Aug 2024 17:11:02 +0530
Message-ID: <20240830114104.32234-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20240830114104.32234-1-avnish@linux.ibm.com>
References: <20240830114104.32234-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: wkeOEMfF2QAT9dtnNhd8SRU2dGSzKzX6
X-Proofpoint-ORIG-GUID: 9DcpWVEfSJ7QhZlP33KygJCCNpR9D9gE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-08-30_06,2024-08-30_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0 mlxscore=0
 malwarescore=0 mlxlogscore=999 spamscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2407110000 definitions=main-2408300087
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

VXN1YWxseSBncnViIHdpbGwgcGFyc2UgdGhlIFBGVyBhcmd1bWVudHMgYnkgc2VhcmNoaW5nIGZv
ciB0aGUgZmlyc3Qgb2NjdXJlbmNlIG9mIHRoZSBjaGFyYWN0ZXIgJzonLgpIb3dldmVyLCB3ZSBj
YW4gaGF2ZSB0aGlzIGNoYXIgbW9yZSB0aGFuIG9uY2Ugb24gTlFOLgpUaGlzIHBhdGNoIGNoYW5n
ZXMgdGhlIGxvZ2ljIHRvIGZpbmQgdGhlIGxhc3Qgb2NjdXJlbmNlIG9mIHRoaXMgY2hhciBzbyB3
ZSBjYW4gZ2V0IHRoZSBwcm9wZXIgdmFsdWVzCmZvciBOVk1lb0ZDCgpTaWduZWQtb2ZmLWJ5OiBE
aWVnbyBEb21pbmdvcyA8ZGllZ29kb0Bici5pYm0uY29tPgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2gg
Q2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvb3BlbmZ3LmMgfCAxOSArKysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTcg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9vcGVuZncuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCmlu
ZGV4IDAyNzgwNTQuLmI5NzEwNGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L29wZW5mdy5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCkBAIC0zMjQs
NyArMzI0LDcgQEAgZ3J1Yl9jbGFpbW1hcCAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qg
c2l6ZSkKIHN0YXRpYyBjaGFyICoKIGdydWJfaWVlZTEyNzVfZ2V0X2RldmFyZ3MgKGNvbnN0IGNo
YXIgKnBhdGgpCiB7Ci0gIGNoYXIgKmNvbG9uID0gZ3J1Yl9zdHJjaHIgKHBhdGgsICc6Jyk7Cisg
IGNoYXIgKmNvbG9uID0gZ3J1Yl9zdHJyY2hyIChwYXRoLCAnOicpOwogCiAgIGlmICghIGNvbG9u
KQogICAgIHJldHVybiAwOwpAQCAtMzM5LDYgKzMzOSwyMSBAQCBncnViX2llZWUxMjc1X2dldF9k
ZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQogICBjaGFyICpjb2xvbiA9IGdydWJfc3RyY2hyIChw
YXRoLCAnOicpOwogICBpbnQgcGF0aGxlbiA9IGdydWJfc3RybGVuIChwYXRoKTsKICAgc3RydWN0
IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMgY3VyYWxpYXM7CisKKyAgLyogQ2hlY2sgc29tZSBzcGVj
aWFsIGNhc2VzICovCisgIGlmIChncnViX3N0cnN0ciAocGF0aCwgIm52bWUtb2YiKSkKKyAgICB7
CisgICAgICBjaGFyICpuYW1lc3BhY2Vfc3BsaXQgPSBncnViX3N0cnN0ciAocGF0aCwgIi9uYW1l
c3BhY2VAIik7CisgICAgICBpZiAobmFtZXNwYWNlX3NwbGl0KQorICAgICAgICB7CisgICAgICAg
ICAgY29sb24gPSBncnViX3N0cmNociAobmFtZXNwYWNlX3NwbGl0LCAnOicpOworICAgICAgICB9
CisgICAgICBlbHNlCisgICAgICAgIHsKKyAgICAgICAgICBjb2xvbiA9IE5VTEw7CisgICAgICAg
IH0KKyAgICB9CisKICAgaWYgKGNvbG9uKQogICAgIHBhdGhsZW4gPSAoaW50KShjb2xvbiAtIHBh
dGgpOwogCkBAIC01NzksNyArNTk0LDcgQEAgZ3J1Yl9pZWVlMTI3NV9nZXRfYm9vdF9kZXYgKHZv
aWQpCiAgICAgICByZXR1cm4gTlVMTDsKICAgICB9CiAKLSAgYm9vdHBhdGggPSAoY2hhciAqKSBn
cnViX21hbGxvYyAoKGdydWJfc2l6ZV90KSBib290cGF0aF9zaXplICsgNjQpOworICBib290cGF0
aCA9IChjaGFyICopIGdydWJfbWFsbG9jICgoZ3J1Yl9zaXplX3QpIGJvb3RwYXRoX3NpemUgKyA2
NCArIDI1Nik7CiAgIGlmICghIGJvb3RwYXRoKQogICAgIHsKICAgICAgIGdydWJfcHJpbnRfZXJy
b3IgKCk7Ci0tIAoyLjMxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
