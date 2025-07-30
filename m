Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 847A3C87FC9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Jul 2025 05:35:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ugzTP-0002CV-CW; Wed, 30 Jul 2025 01:35:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1ugzTM-00027w-9G
 for grub-devel@gnu.org; Wed, 30 Jul 2025 01:35:28 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1ugzTK-0002zo-HW
 for grub-devel@gnu.org; Wed, 30 Jul 2025 01:35:27 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56U0NHfg008953;
 Wed, 30 Jul 2025 05:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=iRJ+NIIrfplD2lILo
 faZH1iTz2E+sx1N0fThg3rZWsw=; b=cOuSv6orsFxzapu5fu5soCnffydvN32W/
 HC8Rb9A2IdhC9J7qVdH/YQ47hK14Bbpsm8s0Y0RCRdKSuFtO0ihiJlIXy0fukfan
 zZUZ1YSoWWJguVmg538UaCMQ8Typfk/fZlI/Q2hRhJaY1J89VR+jk59Ck/7zjtjX
 2eF4DYWKi0nKa342N7XDk55wZVbRS+ekgw6B8Ds0JAFha3Y1KGwd0Mj1T3e+S8G+
 sV1jnmMnkveiGyJ3JnG1zX5eP9nc0XswfL3cr/xZPOL5o0RkHFH2hs10FS2ucz4t
 H+S01cgnf7efgBpvJ3yEkKci0x7O9WNF7I8IIhh9pE1h/9xlfnvxw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 484qcg2vxp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Jul 2025 05:35:25 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56U5BQs1017955;
 Wed, 30 Jul 2025 05:35:24 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4859btp4xg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Jul 2025 05:35:24 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56U5ZF6D40632734
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Jul 2025 05:35:15 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E2D982004D;
 Wed, 30 Jul 2025 05:35:14 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 609EA2004B;
 Wed, 30 Jul 2025 05:35:13 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.65])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 30 Jul 2025 05:35:13 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchang@suse.com, Avnish Chouhan <avnish@linux.ibm.com>,
 Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v6 3/6] ieee1275: change the logic of ieee1275_get_devargs()
Date: Wed, 30 Jul 2025 11:04:02 +0530
Message-ID: <20250730053405.41417-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20250730053405.41417-1-avnish@linux.ibm.com>
References: <20250730053405.41417-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzMwMDAzNSBTYWx0ZWRfX812BjWb8htbu
 066FqC6SG5Mv0VFZ+iZtWLfEysbWDac5azlAVIEEYQnNXZxYRDC82udSE7NUFrCdN4jo0jZgFg8
 PQs06xL5kWQ4guE866r7xL+w9r+tIhxh82NqTI5XWeWYHZsmxag0/bjtJDSLmwKlBTvTG9kiWKH
 3ilxiEPDVSDwNq6GtkGaWxIxj4BQ8OBRbwXo7lpEmZqmL2zteGacHW8f/2Iyg0Z2rxNCVhXlTfD
 Cu6TiWd+LuSSg0iNi3mPWaTBjgE/8vzSBJWx+I+9c19Das4BWxn+zdkNMnqDlu6nBZW77cByjiv
 vy8RpuJqVc4xZLfsnhnp2c6HD28IF2cwyp39srh4I8hTTmIKmdMudSD/d4qDwyJuciBS9EnT2xm
 kgs9ikj1W4eka59Bw5NhYPoIxvvkzEPrXRX2+nIPmmPZfo8W6ssfo+a6tyEULAhmRHco1Q5E
X-Proofpoint-ORIG-GUID: lediQGZ42lg2rfWVKWz8FfGcKYYknf4R
X-Authority-Analysis: v=2.4 cv=Lp2Symdc c=1 sm=1 tr=0 ts=6889af1d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=wz9XmjxeAwFrORu178sA:9
X-Proofpoint-GUID: lediQGZ42lg2rfWVKWz8FfGcKYYknf4R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-30_02,2025-07-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 mlxscore=0 priorityscore=1501
 adultscore=0 clxscore=1011 lowpriorityscore=0 malwarescore=0 suspectscore=0
 mlxlogscore=999 spamscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507300035
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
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
