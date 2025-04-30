Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8555CC3ABAA
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 06:05:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uA0YQ-0001iI-JN; Wed, 30 Apr 2025 02:04:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uA0YO-0001ht-HI
 for grub-devel@gnu.org; Wed, 30 Apr 2025 02:04:20 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uA0YM-0001or-U5
 for grub-devel@gnu.org; Wed, 30 Apr 2025 02:04:20 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53TNkWHQ027733;
 Wed, 30 Apr 2025 06:04:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=iRJ+NIIrfplD2lILo
 faZH1iTz2E+sx1N0fThg3rZWsw=; b=gNnGe4em9MiAb1Q00aZ0EpXj7OXNT6G8S
 ieLtiTfnqXqx7b8KmaFwOr/C0NHfoVAlKSDYtJntBBN35ccVixxFcm5cDeu0/JeA
 Ow0/d4cEajxwqbn4dfMR/Vhmc3hGhs4yuM1KqAASi0UjOGtY3LPFDEVX3IJnfC3A
 tIBr0FpSGqucY51wF9k+x+yFSihZshR5LSDz8lqAZ2kk04KG5HR1D1smr/kMYXa+
 0YPiZgr8YkJF3mYzPlhO40QHAXS1HFxFuLarbbWor9yoShton29dwIKnu2GKweCU
 6N0CgiAIlC2HBjDq6rHRJHvNymYp4ylEor794B9mPFYIbM+9297nA==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 46b8r0s14b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Apr 2025 06:04:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 53U1Fas4031677;
 Wed, 30 Apr 2025 06:04:17 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4699tu6rxu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Apr 2025 06:04:16 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 53U646po50266530
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Apr 2025 06:04:06 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A8E592004E;
 Wed, 30 Apr 2025 06:04:06 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0F2D92006F;
 Wed, 30 Apr 2025 06:04:03 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.61.244.175])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 30 Apr 2025 06:04:01 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>,
 Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v5 3/5] ieee1275: change the logic of ieee1275_get_devargs()
Date: Wed, 30 Apr 2025 11:32:35 +0530
Message-ID: <20250430060237.10984-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20250430060237.10984-1-avnish@linux.ibm.com>
References: <20250430060237.10984-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNDMwMDAzNyBTYWx0ZWRfXwKtp5jTrUZoA
 iBjboPFsZ1PaPPGopmc3cziy9a0OEmwMhBy5QL+pddj6vU5opapE2HZdm3bA5C8FqNoJLQo6vKX
 2H5kPjdmmRM78mM6WD3vK/Y7pK3s7VYNCJEk7wHiCBfv9XA0dfHcv8qnooi7BiZWs8qpb3bAYgz
 h6U3roIBg679ZWtvUoJjoYvwDBHdAdjvQBf80QCRNQ4pyNyOI2N3OUIvbqmXVbPNv7Zvv2SeMiw
 tj/fRybb8ahNR24Kmigw5sFlBY9+LP8gsAnFzBq63uVYCSXyKQuEjigXXwo+kwaDXkKNFyj955a
 qYMoXrrPEMY3UpOZRO59Lgf4Kh0h2HwczkYwoa9pGnQ9mI8XPYXM6DivGWSPSQtZnBonywU7HH0
 l2aqxaMt2fSjg8q4iqpjAppPHRPDp8qgYGDdMQQb6Af5MQyBYe+4BYTxpuRmHWalZPEeroS3
X-Authority-Analysis: v=2.4 cv=OqdPyz/t c=1 sm=1 tr=0 ts=6811bd61 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=XR8D0OoHHMoA:10 a=VnNF1IyMAAAA:8 a=wz9XmjxeAwFrORu178sA:9
X-Proofpoint-GUID: iq7p0izjK3uQrxHQsHtw0RQzGeGZcpXc
X-Proofpoint-ORIG-GUID: iq7p0izjK3uQrxHQsHtw0RQzGeGZcpXc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-04-30_01,2025-04-24_02,2025-02-21_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 suspectscore=0 malwarescore=0 priorityscore=1501 bulkscore=0 mlxscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 spamscore=0 mlxlogscore=999
 phishscore=0 classifier=spam authscore=0 authtc=n/a authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2504070000
 definitions=main-2504300037
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
