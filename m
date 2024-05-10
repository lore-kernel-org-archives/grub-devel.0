Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9DA9EC25B10
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 11:06:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5O5N-0004Uv-Q4; Fri, 10 May 2024 07:06:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O5H-0004UP-OY
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O5G-0005rs-7o
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:39 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAbCqC012699; Fri, 10 May 2024 11:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=TU0jYuYB/PxdNwrgPt/BAf8nLLpn0nOsuj9AUVi6al4=;
 b=Ffh0d5HINdJfGoYmae4DWlNlS6Jh3ezFczUPwjG2nEeuie2NkyNc+ITHxJ0Bum8rgS/6
 cggdzkbl2cw5U/SF6E14hMK2TMbiqSQiMkHd3f/dAaUIhUmtnHkgO2zb59xOC2d0uJFf
 v5/HWsPu9L1obcS0kcIAFejSOHxqql1UcOaW3oB0O33Eze9L+CARaI3tav2pJhnLaBgV
 F+WDmBoA8D3t6CHunn+Kn78MixtcQ6i+610p5nVCOcQ5d1A+hT1fSj3edRWzCySktbpp
 d61d/4e0haG2cozorKEAkN1LtlLO76ayTMFoBAlUsxVnSM4TgQ4CaIOC2Hy/MdPjoU8X gA== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3y1hyr027j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:35 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AB5fpo009249; Fri, 10 May 2024 11:06:34 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xyshtgsxw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:34 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44AB6NRM48235000
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 May 2024 11:06:25 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 69AEE2004B;
 Fri, 10 May 2024 11:06:23 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D15FB20040;
 Fri, 10 May 2024 11:06:21 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.119.86]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 May 2024 11:06:21 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.vnet.ibm.com>,
 Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v2 4/6] ieee1275: change the logic of ieee1275_get_devargs()
Date: Fri, 10 May 2024 16:34:49 +0530
Message-Id: <20240510110451.47007-5-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240510110451.47007-1-avnish@linux.ibm.com>
References: <20240510110451.47007-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: gzmobDDYSpPsYLWdL-tNzqvcdWuKmxPB
X-Proofpoint-GUID: gzmobDDYSpPsYLWdL-tNzqvcdWuKmxPB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-10_07,2024-05-10_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0
 priorityscore=1501 clxscore=1015 suspectscore=0 mlxlogscore=999
 impostorscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2405010000 definitions=main-2405100079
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

RnJvbTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC52bmV0LmlibS5jb20+IAoKVXN1YWxs
eSBncnViIHdpbGwgcGFyc2UgdGhlIFBGVyBhcmd1bWVudHMgYnkgc2VhcmNoaW5nIGZvciB0aGUg
Zmlyc3Qgb2NjdXJlbmNlIG9mIHRoZSBjaGFyYWN0ZXIgJzonLgpIb3dldmVyLCB3ZSBjYW4gaGF2
ZSB0aGlzIGNoYXIgbW9yZSB0aGFuIG9uY2Ugb24gTlFOLgpUaGlzIHBhdGNoIGNoYW5nZXMgdGhl
IGxvZ2ljIHRvIGZpbmQgdGhlIGxhc3Qgb2NjdXJlbmNlIG9mIHRoaXMgY2hhciBzbyB3ZSBjYW4g
Z2V0IHRoZSBwcm9wZXIgdmFsdWVzCmZvciBOVk1lb0ZDCgpTaWduZWQtb2ZmLWJ5OiBEaWVnbyBE
b21pbmdvcyA8ZGllZ29kb0Bici5pYm0uY29tPgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhh
biA8YXZuaXNoQGxpbnV4LnZuZXQuaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3
NS9vcGVuZncuYyB8IDE5ICsrKysrKysrKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCAxNyBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L29wZW5mdy5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMKaW5k
ZXggMDI3ODA1NC4uYjk3MTA0YyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
b3BlbmZ3LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMKQEAgLTMyNCw3
ICszMjQsNyBAQCBncnViX2NsYWltbWFwIChncnViX2FkZHJfdCBhZGRyLCBncnViX3NpemVfdCBz
aXplKQogc3RhdGljIGNoYXIgKgogZ3J1Yl9pZWVlMTI3NV9nZXRfZGV2YXJncyAoY29uc3QgY2hh
ciAqcGF0aCkKIHsKLSAgY2hhciAqY29sb24gPSBncnViX3N0cmNociAocGF0aCwgJzonKTsKKyAg
Y2hhciAqY29sb24gPSBncnViX3N0cnJjaHIgKHBhdGgsICc6Jyk7CiAKICAgaWYgKCEgY29sb24p
CiAgICAgcmV0dXJuIDA7CkBAIC0zMzksNiArMzM5LDIxIEBAIGdydWJfaWVlZTEyNzVfZ2V0X2Rl
dm5hbWUgKGNvbnN0IGNoYXIgKnBhdGgpCiAgIGNoYXIgKmNvbG9uID0gZ3J1Yl9zdHJjaHIgKHBh
dGgsICc6Jyk7CiAgIGludCBwYXRobGVuID0gZ3J1Yl9zdHJsZW4gKHBhdGgpOwogICBzdHJ1Y3Qg
Z3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyBjdXJhbGlhczsKKworICAvKiBDaGVjayBzb21lIHNwZWNp
YWwgY2FzZXMgKi8KKyAgaWYoZ3J1Yl9zdHJzdHIocGF0aCwgIm52bWUtb2YiKSkKKyAgICB7Cisg
ICAgICBjaGFyICpuYW1lc3BhY2Vfc3BsaXQgPSBncnViX3N0cnN0cihwYXRoLCIvbmFtZXNwYWNl
QCIpOworICAgICAgaWYobmFtZXNwYWNlX3NwbGl0KQorICAgICAgICB7CisgICAgICAgICAgY29s
b24gPSBncnViX3N0cmNociAobmFtZXNwYWNlX3NwbGl0LCAnOicpOworICAgICAgICB9CisgICAg
ICBlbHNlCisgICAgICAgIHsKKyAgICAgICAgICBjb2xvbiA9IE5VTEw7CisgICAgICAgIH0KKyAg
ICB9CisKICAgaWYgKGNvbG9uKQogICAgIHBhdGhsZW4gPSAoaW50KShjb2xvbiAtIHBhdGgpOwog
CkBAIC01NzksNyArNTk0LDcgQEAgZ3J1Yl9pZWVlMTI3NV9nZXRfYm9vdF9kZXYgKHZvaWQpCiAg
ICAgICByZXR1cm4gTlVMTDsKICAgICB9CiAKLSAgYm9vdHBhdGggPSAoY2hhciAqKSBncnViX21h
bGxvYyAoKGdydWJfc2l6ZV90KSBib290cGF0aF9zaXplICsgNjQpOworICBib290cGF0aCA9IChj
aGFyICopIGdydWJfbWFsbG9jICgoZ3J1Yl9zaXplX3QpIGJvb3RwYXRoX3NpemUgKyA2NCArIDI1
Nik7CiAgIGlmICghIGJvb3RwYXRoKQogICAgIHsKICAgICAgIGdydWJfcHJpbnRfZXJyb3IgKCk7
Ci0tIAoyLjMxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
