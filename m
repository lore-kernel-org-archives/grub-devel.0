Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 871F7C2BB3F
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 16:02:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3IJ5-0004fW-4c; Wed, 15 Nov 2023 10:59:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ3-0004eZ-0P
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:59:57 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3IJ1-000604-57
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:59:56 -0500
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFEMnNd032128; Wed, 15 Nov 2023 15:59:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=OpHeDaG68F1xYjmUikiaDSv2rJ/siaNGEgDxbd9vKLM=;
 b=SU7rXXlmkLomDHecaPe/WAeKvgR+bg7lJbQ7YYJV+yClXcmJ7g5/cLPT7BQCpGAetf9g
 /Cso2Vz1kLTckl2hMfpr3fLjkEpVQpNA4L2t+r+O5JPCIp4rH8VeiskUzb3m9vw2nLW9
 SXKgsvNvAwx6I66abg3R7kH+v5WxnnwylD/0uX6WgbR+BWZ4z2DZNyEW9wKiV5hZiIsB
 TxmoEPQcahBSxroORzsrKYpfK4Of8d2K52CB+naIjBTBf1T7fxyk0W93rHDlQkv7PVFf
 arL2BZrDUz0ecS9pppmIlcXdCOLc3dxeZpLjXfvugRDJXXXMzBPL/WNnNR5T1LLXwyOZ LQ== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ucypmty5r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:47 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFDn7Yx021712; Wed, 15 Nov 2023 15:59:46 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uamaygfgw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 15:59:46 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AFFxiLK26739298
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Nov 2023 15:59:44 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0A32858056;
 Wed, 15 Nov 2023 15:59:44 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7018A58052;
 Wed, 15 Nov 2023 15:59:43 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Nov 2023 15:59:43 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v5 00/10] ppc64: Restrict memory allocations for kernel and
 initrd
Date: Wed, 15 Nov 2023 10:59:31 -0500
Message-ID: <20231115155941.638232-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: v-uKv6eMylt4zhzKMJjEx9T-R6pEG3_D
X-Proofpoint-GUID: v-uKv6eMylt4zhzKMJjEx9T-R6pEG3_D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-15_15,2023-11-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 mlxscore=0
 clxscore=1015 priorityscore=1501 mlxlogscore=999 phishscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311150122
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBjb252ZXJ0cyB0aGUgUG93ZXJQQyBpZWVlMTI3NSBtZW1v
cnkgYWxsb2NhdG9yCmZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1c2UgdGhlIChQb3dlclBDKSBy
ZWdpb25zX2NsYWltIG1lbW9yeSBhbGxvY2F0b3IKdGhhdCB0YWtlcyBpbnRvIGFjY291bnQgbWVt
b3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwKc3VjaCBhcyB0aGUg
Z2FwIGJldHdlZW4gNjQwTUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgbWVtb3J5IHJlZ2lvbnMgYmV5
b25kCmFuIGFkZHJlc3MgaW4gY2FzZSBhbiBmYWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3aXNlIHRo
b3NlIHR3byBjb3VsZCBiZQpsb2FkZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSByZWdpb25zIGFu
ZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgpjb3JydXB0aW9uIG9mIHRoZSBmYWR1bXAuCgpJIGFk
anVzdGVkIHRoZSBrZXJuZWwgYW5kIGluaXRyZCBsb2FkIGluIGxvYWRlci9wb3dlcnBjL2llZWUx
Mjc1IHRvIHVzZSB0aGUKbmV3IG1lbW9yeSBhbGxvY2F0b3Igb25seSBvbiBQb3dlclZNIGFuZCBQ
b3dlcktWTSBzaW5jZSB0aGlzIGNvZGUgaXMgc2hhcmVkCndpdGggb3RoZXIgcGxhdGZvcm1zLCBz
dWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpSZWdhcmRzLAogICBTdGVmYW4KCnY1OgogIC0gUmVwbGFj
ZWQgZ3J1YiB3aXRoIEdSVUIgaW4gY29tbWl0IG1lc3NhZ2VzCiAgLSBGaXhlZCBjb3B5cmlnaHQg
aG9sZGVycyBpbiBhbGxvYy5oCgp2NDoKICAtIEZpeGVkIHR5cG9zIGluIGNvbW1pdCBtZXNzYWdl
cyBmb3VuZCBieSBIYXJpCiAgLSBFeHBvcnRpbmcgZ3J1Yl9yZWdpb25zX2NsYWltKCkgYXMgc3Vn
Z2VzdGVkIGJ5IEhhcmkKCnYzOgogIC0gQWRkcmVzc2VkIGlzc3VlcyByYWlzZWQgYnkgRGFuaWVs
IGFuZCBhZGRlZCBoaXMgUi1CIHRhZ3MKICAtIEFkZGVkIG9uZSBjb21tZW50IGZpeCBwYXRjaCBh
bmQgb25lIGZvciBkZWJ1Z2dpbmcgb3V0cHV0CiAgLSBSZW1vdmVkIGxlbiByZXR1cm4gcGFyYW1l
dGVyIGZyb20gcmVxdWVzdCBzdHJ1Y3Qgc2luY2UgdW51c2VkCgoKU3RlZmFuIEJlcmdlciAoMTAp
OgogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IEludHJvZHVjZSBhIHJlcXVlc3QgZm9yIHJl
Z2lvbnNfY2xhaW0KICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBEZWNpZGUgYnkgcmVxdWVz
dCB3aGV0aGVyIHRvIGluaXRpYWxpemUKICAgIHJlZ2lvbgogIGtlcm4vaWVlZTEyNzUvaW5pdDog
cHBjNjQ6IFJldHVybiBhbGxvY2F0ZWQgYWRkcmVzcyB1c2luZyBjb250ZXh0CiAga2Vybi9pZWVl
MTI3NS9pbml0OiBwcGM2NDogQWRkIHN1cHBvcnQgZm9yIGFsaWdubWVudCByZXF1aXJlbWVudHMK
ICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBSZW5hbWUgcmVnaW9uc19jbGFpbSB0byBncnVi
X3JlZ2lvbnNfY2xhaW0KICBrZXJuL2llZWUxMjc1L2NtYWluOiBwcGM2NDogSW50cm9kdWNlIGZs
YWdzIHRvIGlkZW50aWZ5IEtWTSBhbmQgUG93ZXIKICAgIFZNCiAgbG9hZGVyL3Bvd2VycGMvaWVl
ZTEyNzU6IFVzZSBuZXcgYWxsb2NhdGlvbiBmdW5jdGlvbiBmb3Iga2VybmVsIGFuZAogICAgaW5p
dHJkCiAga2Vybi9pZWVlMTI3NS9pZWVlMTI3NTogZGVidWc6IERpc3BsYXkgc3VjY2Vzc2Z1bCBt
ZW1vcnkgY2xhaW1zCiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogRml4IGEgY29tbWVudAog
IGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IERpc3BsYXkgdXBwZXJfbWVtX2xpbWl0IGZvciBk
ZWJ1Z2dpbmcKCiBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgICAgICAgICAgICAgICB8ICAx
ICsKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgICAgICAgICAgIHwgIDYgKy0KIGdy
dWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgICAgICAgIHwgIDIgKwogZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jICAgICAgICAgICAgfCA3MyArKysrKysrKysrKysrKysrKyst
LS0tLQogZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMgfCA1MCArKysr
KysrKysrKysrLS0tCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCAgICAgICAgICB8
ICA0ICsrCiBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oICAgICB8IDM5ICsr
KysrKysrKysrKwogNyBmaWxlcyBjaGFuZ2VkLCAxNTIgaW5zZXJ0aW9ucygrKSwgMjMgZGVsZXRp
b25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUv
YWxsb2MuaAoKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
