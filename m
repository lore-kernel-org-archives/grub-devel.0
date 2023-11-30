Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07CB3C46CA3
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:18:24 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrT-00016i-MH; Thu, 30 Nov 2023 09:17:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrM-00014D-0w
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrJ-0006oQ-53
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:43 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDFnHL006344; Thu, 30 Nov 2023 14:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=wNXJzK3IxJYCWEyF0bm0hKogR5LZQrIJAhvbup5mJy8=;
 b=cGrcsJBO/iLNmG35uKxUsbuoDq8cVHykRT5XyshDOAcv1/5y5ILiocWpl54newf5GbfT
 PQiyADYHaHtmg1QGphT2Nml1n1vx3uW6ZGcNszf+P5Mm3aFOSuDCINS6OwtvCRk3fVr/
 DZdq6j5kLS1t1O2u91lpjs2GNvLFSkhTq/l8bRr9s6PfuPVN2Qgz5pGGYU4/A1Gm+dJf
 wAVfIBwNYk2PDPDMl9wn58F0p14g8W+G2TOwNRmXtcq0DytOi085vB/9TjSWyskF2/3B
 uDLJImBUznPYx+9v/MBvnoVa0g5GXN4A++3/j5dHumZy885KEQPjF7yKrLNhgNsvtmeE rA== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upu4ba2p8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:30 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDnAEh021344; Thu, 30 Nov 2023 14:17:29 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukumyxqmy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:29 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHR0a64946682
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:27 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1BB8E5805B;
 Thu, 30 Nov 2023 14:17:27 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2E0F358059;
 Thu, 30 Nov 2023 14:17:26 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:26 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v8 00/10] ppc64: Restrict memory allocations for kernel and
 initrd
Date: Thu, 30 Nov 2023 09:17:14 -0500
Message-ID: <20231130141724.1803616-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: pDTgBbtjcEx_4b7sOEHPdVc8cG_fSZfh
X-Proofpoint-GUID: pDTgBbtjcEx_4b7sOEHPdVc8cG_fSZfh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0
 mlxlogscore=999 spamscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 mlxscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311300103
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

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBjb252ZXJ0cyB0aGUgUG93ZXJQQyBpZWVlMTI3NSBtZW1v
cnkgYWxsb2NhdG9yCmZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1c2UgdGhlIChQb3dlclBDKSBy
ZWdpb25zX2NsYWltIG1lbW9yeSBhbGxvY2F0b3IKdGhhdCB0YWtlcyBpbnRvIGFjY291bnQgbWVt
b3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwKc3VjaCBhcyB0aGUg
Z2FwIGJldHdlZW4gNjQwTUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgbWVtb3J5IHJlZ2lvbnMgYmV5
b25kCmFuIGFkZHJlc3MgaW4gY2FzZSBhbiBmYWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3aXNlIHRo
b3NlIHR3byBjb3VsZCBiZQpsb2FkZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSByZWdpb25zIGFu
ZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgpjb3JydXB0aW9uIG9mIHRoZSBmYWR1bXAuCgpJIGFk
anVzdGVkIHRoZSBrZXJuZWwgYW5kIGluaXRyZCBsb2FkIGluIGxvYWRlci9wb3dlcnBjL2llZWUx
Mjc1IHRvIHVzZQp0aGUgbmV3IG1lbW9yeSBhbGxvY2F0b3Igb25seSBvbiBQb3dlclZNIGFuZCBQ
b3dlcktWTSBzaW5jZSB0aGlzIGNvZGUgaXMKc2hhcmVkIHdpdGggb3RoZXIgcGxhdGZvcm1zLCBz
dWNoIGFzIG9sZCBQb3dlck1BQ3MgYW5kIGkzODYuCgpSZWdhcmRzLAogICBTdGVmYW4KCnY4Ogog
IC0gOC8xMDogbWVyZ2VkIERhbmllbCdzIHBhdGNoIHRvIGZpeCBzcGFyYyBidWlsZAoKdjc6CiAg
LSAxLzEwOiBNb3ZlIGhlYWRlciBmaWxlIHRvIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxvYy5o
IGZvciBpZWVlMTI3NS9pMzg2CiAgLSA2LzEwOiBNYWtlIG5ldyAjZGVmaW5lcyBhdmFpbGFibGUg
Zm9yIGllZWUxMjc1L2kzODYgYnV0IHNldCBLVk0gb24gUG93ZXIKICAgICAgICAgIGZsYWcgb25s
eSBpZiBfX3Bvd2VycGNfXyBpcyBkZWZpbmVkCgp2NjoKICAtIDcvMTA6IFJlcG9ydCBPT00gZXJy
b3IgaWYgaW5pdHJkIGNvdWxkIG5vdCBiZSBsb2FkZWQKCnY1OgogIC0gUmVwbGFjZWQgZ3J1YiB3
aXRoIEdSVUIgaW4gY29tbWl0IG1lc3NhZ2VzCiAgLSBGaXhlZCBjb3B5cmlnaHQgaG9sZGVycyBp
biBhbGxvYy5oCgp2NDoKICAtIEZpeGVkIHR5cG9zIGluIGNvbW1pdCBtZXNzYWdlcyBmb3VuZCBi
eSBIYXJpCiAgLSBFeHBvcnRpbmcgZ3J1Yl9yZWdpb25zX2NsYWltKCkgYXMgc3VnZ2VzdGVkIGJ5
IEhhcmkKCnYzOgogIC0gQWRkcmVzc2VkIGlzc3VlcyByYWlzZWQgYnkgRGFuaWVsIGFuZCBhZGRl
ZCBoaXMgUi1CIHRhZ3MKICAtIEFkZGVkIG9uZSBjb21tZW50IGZpeCBwYXRjaCBhbmQgb25lIGZv
ciBkZWJ1Z2dpbmcgb3V0cHV0CiAgLSBSZW1vdmVkIGxlbiByZXR1cm4gcGFyYW1ldGVyIGZyb20g
cmVxdWVzdCBzdHJ1Y3Qgc2luY2UgdW51c2VkCgoKU3RlZmFuIEJlcmdlciAoMTApOgogIGtlcm4v
aWVlZTEyNzUvaW5pdDogcHBjNjQ6IEludHJvZHVjZSBhIHJlcXVlc3QgZm9yIHJlZ2lvbnNfY2xh
aW0KICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBEZWNpZGUgYnkgcmVxdWVzdCB3aGV0aGVy
IHRvIGluaXRpYWxpemUKICAgIHJlZ2lvbgogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IFJl
dHVybiBhbGxvY2F0ZWQgYWRkcmVzcyB1c2luZyBjb250ZXh0CiAga2Vybi9pZWVlMTI3NS9pbml0
OiBwcGM2NDogQWRkIHN1cHBvcnQgZm9yIGFsaWdubWVudCByZXF1aXJlbWVudHMKICBrZXJuL2ll
ZWUxMjc1L2luaXQ6IHBwYzY0OiBSZW5hbWUgcmVnaW9uc19jbGFpbSB0byBncnViX3JlZ2lvbnNf
Y2xhaW0KICBrZXJuL2llZWUxMjc1L2NtYWluOiBwcGM2NDogSW50cm9kdWNlIGZsYWdzIHRvIGlk
ZW50aWZ5IEtWTSBhbmQgUG93ZXIKICAgIFZNCiAgbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzU6IFVz
ZSBuZXcgYWxsb2NhdGlvbiBmdW5jdGlvbiBmb3Iga2VybmVsIGFuZAogICAgaW5pdHJkCiAga2Vy
bi9pZWVlMTI3NS9pZWVlMTI3NTogZGVidWc6IERpc3BsYXkgc3VjY2Vzc2Z1bCBtZW1vcnkgY2xh
aW1zCiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogRml4IGEgY29tbWVudAogIGtlcm4vaWVl
ZTEyNzUvaW5pdDogcHBjNjQ6IERpc3BsYXkgdXBwZXJfbWVtX2xpbWl0IGZvciBkZWJ1Z2dpbmcK
CiBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgICAgICAgICAgICAgICB8ICAyICsKIGdydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgICAgICAgICAgIHwgIDggKystCiBncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jICAgICAgICB8ICAzICsKIGdydWItY29yZS9rZXJuL2ll
ZWUxMjc1L2luaXQuYyAgICAgICAgICAgIHwgNzMgKysrKysrKysrKysrKysrKysrLS0tLS0KIGdy
dWItY29yZS9sb2FkZXIvcG93ZXJwYy9pZWVlMTI3NS9saW51eC5jIHwgNTUgKysrKysrKysrKysr
KystLS0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxvYy5oICAgICAgICAgICAgIHwgMzkgKysr
KysrKysrKysrCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCAgICAgICAgICB8ICA0
ICsrCiBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9pZWVlMTI3NS5oICB8ICAzICsKIGlu
Y2x1ZGUvZ3J1Yi9zcGFyYzY0L2llZWUxMjc1L2llZWUxMjc1LmggIHwgIDMgKwogOSBmaWxlcyBj
aGFuZ2VkLCAxNjYgaW5zZXJ0aW9ucygrKSwgMjQgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAx
MDA2NDQgaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKCi0tIAoyLjQzLjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
