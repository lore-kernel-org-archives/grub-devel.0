Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6DFD4C4167B
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:19:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SM4-0004gL-VN; Fri, 10 Nov 2023 09:19:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SLz-0004Uo-RY
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:23 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SLx-0001yS-Fr
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:23 -0500
Received: from pps.filterd (m0353728.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAEBPYX016044; Fri, 10 Nov 2023 14:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=u3WNgiO6JLRd/uP+i60JrvKJeIJEsoL5RllmW5aKTfc=;
 b=mD7iXZPP46CUpxEMEHRM3DS/zazcU9gI7CweGJfcEwzDhCaIOZ1PEQpGYjOoDPrI992S
 N4hrMbMRpW9Jk1yJvt+N7/fHw6hc9NCPL2qaRJBYTHbGx4eqIxVkfybykfCVOa31DhiP
 nB76TZHOX4V5izfvxtGnLfFosv/6InjmZUdKY3bSLGT4sHFHCy/7gXyn3nTEgGhDWGIG
 KJE/NxVqMN096odh4DzwtnJRBkaKQoBIIphfmYYIt6uXPJY5rhjO94vciBwsKbjgde+p
 n1LeDDylmWGdzHaiiITwGl0sbZCRUDhVnX8xH63xq5MngtANAFzOsW6+9eI2O7iCS4+p ag== 
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9nsjru4g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:14 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADtlPT014332; Fri, 10 Nov 2023 14:19:12 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22bc7x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:12 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEJAK959638114
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:19:10 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5DC925805A;
 Fri, 10 Nov 2023 14:19:10 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 64BAE58054;
 Fri, 10 Nov 2023 14:19:09 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 14:19:09 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 00/10] ppc64: Restrict memory allocations for kernel and
 initrd
Date: Fri, 10 Nov 2023 09:18:58 -0500
Message-ID: <20231110141908.3891074-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: y5xEMYwij8L_rbaZotCbgrjVlkkKJb9L
X-Proofpoint-ORIG-GUID: y5xEMYwij8L_rbaZotCbgrjVlkkKJb9L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_11,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 priorityscore=1501 phishscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100118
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
dWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpSZWdhcmRzLAogICBTdGVmYW4KCnYzOgogIC0gQWRkcmVz
c2VkIGlzc3VlcyByYWlzZWQgYnkgRGFuaWVsIGFuZCBhZGRlZCBoaXMgUi1CIHRhZ3MKICAtIEFk
ZGVkIG9uZSBjb21tZW50IGZpeCBwYXRjaCBhbmQgb25lIGZvciBkZWJ1Z2dpbmcgb3V0cHV0CiAg
LSBSZW1vdmVkIGxlbiByZXR1cm4gcGFyYW1ldGVyIGZyb20gcmVxdWVzdCBzdHJ1Y3Qgc2luY2Ug
dW51c2VkCgoKU3RlZmFuIEJlcmdlciAoMTApOgogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6
IEludHJvZHVjZSBhIHJlcXVlc3QgZm9yIHJlZ2lvbnNfY2xhaW0KICBrZXJuL2llZWUxMjc1L2lu
aXQ6IHBwYzY0OiBEZWNpZGUgYnkgcmVxdWVzdCB3aGV0aGVyIHRvIGluaXRpYWxpemUKICAgIHJl
Z2lvbgogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IFJldHVybiBhbGxvY2F0ZWQgYWRkcmVz
cyB1c2luZyBjb250ZXh0CiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogQWRkIHN1cHBvcnQg
Zm9yIGFsaWdubWVudCByZXF1aXJlbWVudHMKICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBJ
bXBsZW1lbnQgYWxsb2NfbWVtX3Jlc3RyaWN0ZWQKICBrZXJuL2llZWUxMjc1L2NtYWluOiBwcGM2
NDogSW50cm9kdWNlIGZsYWdzIHRvIGlkZW50aWZ5IFBvd2VyIFZNIGFuZAogICAgS1ZNCiAgbG9h
ZGVyL3Bvd2VycGMvaWVlZTEyNzU6IFVzZSBuZXcgYWxsb2NhdGlvbiBmdW5jdGlvbiBmb3Iga2Vy
bmVsIGFuZAogICAgaW5pdHJkCiAga2Vybi9pZWVlMTI3NS9pZWVlMTI3NTogZGVidWc6IERpc3Bs
YXkgc3VjY2Vzc2Z1bCBtZW1vcnkgY2xhaW1zCiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDog
Rml4IGEgY29tbWVudAogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IERpc3BsYXkgdXBwZXJf
bWVtX2xpbWl0IGZvciBkZWJ1Z2dpbmcKCiBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgICAg
ICAgICAgICAgICB8ICAxICsKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgICAgICAg
ICAgIHwgIDYgKy0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgICAgICAgIHwg
IDIgKwogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jICAgICAgICAgICAgfCA3NiArKysr
KysrKysrKysrKysrKysrLS0tLQogZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xp
bnV4LmMgfCA1MCArKysrKysrKysrKystLS0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3
NS5oICAgICAgICAgIHwgIDQgKysKIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9j
LmggICAgIHwgMzggKysrKysrKysrKysrCiA3IGZpbGVzIGNoYW5nZWQsIDE1NiBpbnNlcnRpb25z
KCspLCAyMSBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvcG93
ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCgotLSAKMi4yNS4xCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
