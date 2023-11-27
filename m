Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D73CC4167B
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 12:00:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7aGe-00052d-Oz; Mon, 27 Nov 2023 06:59:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGd-00051d-3W
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7aGa-0000M2-T7
 for grub-devel@gnu.org; Mon, 27 Nov 2023 06:59:10 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBobRL026045; Mon, 27 Nov 2023 11:59:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=omc3cejkK8in0r9MLQOFUqqow+MrwerQiOjEQbAEdXM=;
 b=ceY+cHPvcnrITY+vpwSaZfGSyhAahFQMfFNIzQQhk/iSeoSdXcbC0ohwbr+wMD+eejHe
 WOmrowQ8jYybfN6xTBGyPFmlpKzDt+PFHxq39nxMZ2mXG7Xdl5F08QAbxS5k2Rowqios
 9RKDHhGNCQiIVlH7/BNvhFK68UKZHKEDUGabjhgOY836ISKZWj0+8izMBM8tN0w/txtB
 2Hr7UShNKQBUHejF+7bcvETNNefKbQC50lfzSNlec7bfCwDGhJfGO9ZjJ3E60RYkZ2Wo
 0NYcBMZ7PoGvmK3pOguitz+dKr60BTF/qevJ9by+Oxsx7K1r8jVbF5k3SJQqEcYWApo0 7w== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3umtke063d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:59:00 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARBYet7016213; Mon, 27 Nov 2023 11:58:59 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukv8n8dry-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 11:58:59 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARBwuP059244822
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 11:58:56 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 69BAE5805F;
 Mon, 27 Nov 2023 11:58:56 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CC50158051;
 Mon, 27 Nov 2023 11:58:55 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 11:58:55 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v7 00/10] ppc64: Restrict memory allocations for kernel and
 initrd
Date: Mon, 27 Nov 2023 06:58:43 -0500
Message-ID: <20231127115853.718827-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: -jf__blCq_SghEK7XOdqrpqc8DgTRuyk
X-Proofpoint-GUID: -jf__blCq_SghEK7XOdqrpqc8DgTRuyk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_09,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0
 mlxscore=0 bulkscore=0 malwarescore=0 clxscore=1015 phishscore=0
 spamscore=0 suspectscore=0 mlxlogscore=986 lowpriorityscore=0
 priorityscore=1501 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311270081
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
dWNoIGFzIG9sZCBQb3dlck1BQ3MgYW5kIGkzODYuCgpSZWdhcmRzLAogICBTdGVmYW4KCnY3Ogog
IC0gMS8xMDogTW92ZSBoZWFkZXIgZmlsZSB0byBpbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2Mu
aCBmb3IgaWVlZTEyNzUvaTM4NgogIC0gNi8xMDogTWFrZSBuZXcgI2RlZmluZXMgYXZhaWxhYmxl
IGZvciBpZWVlMTI3NS9pMzg2IGJ1dCBzZXQgS1ZNIG9uIFBvd2VyCiAgICAgICAgICBmbGFnIG9u
bHkgaWYgX19wb3dlcnBjX18gaXMgZGVmaW5lZAoKdjY6CiAgLSA3LzEwOiBSZXBvcnQgT09NIGVy
cm9yIGlmIGluaXRyZCBjb3VsZCBub3QgYmUgbG9hZGVkCgp2NToKICAtIFJlcGxhY2VkIGdydWIg
d2l0aCBHUlVCIGluIGNvbW1pdCBtZXNzYWdlcwogIC0gRml4ZWQgY29weXJpZ2h0IGhvbGRlcnMg
aW4gYWxsb2MuaAoKdjQ6CiAgLSBGaXhlZCB0eXBvcyBpbiBjb21taXQgbWVzc2FnZXMgZm91bmQg
YnkgSGFyaQogIC0gRXhwb3J0aW5nIGdydWJfcmVnaW9uc19jbGFpbSgpIGFzIHN1Z2dlc3RlZCBi
eSBIYXJpCgp2MzoKICAtIEFkZHJlc3NlZCBpc3N1ZXMgcmFpc2VkIGJ5IERhbmllbCBhbmQgYWRk
ZWQgaGlzIFItQiB0YWdzCiAgLSBBZGRlZCBvbmUgY29tbWVudCBmaXggcGF0Y2ggYW5kIG9uZSBm
b3IgZGVidWdnaW5nIG91dHB1dAogIC0gUmVtb3ZlZCBsZW4gcmV0dXJuIHBhcmFtZXRlciBmcm9t
IHJlcXVlc3Qgc3RydWN0IHNpbmNlIHVudXNlZAoKClN0ZWZhbiBCZXJnZXIgKDEwKToKICBrZXJu
L2llZWUxMjc1L2luaXQ6IHBwYzY0OiBJbnRyb2R1Y2UgYSByZXF1ZXN0IGZvciByZWdpb25zX2Ns
YWltCiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogRGVjaWRlIGJ5IHJlcXVlc3Qgd2hldGhl
ciB0byBpbml0aWFsaXplCiAgICByZWdpb24KICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBS
ZXR1cm4gYWxsb2NhdGVkIGFkZHJlc3MgdXNpbmcgY29udGV4dAogIGtlcm4vaWVlZTEyNzUvaW5p
dDogcHBjNjQ6IEFkZCBzdXBwb3J0IGZvciBhbGlnbm1lbnQgcmVxdWlyZW1lbnRzCiAga2Vybi9p
ZWVlMTI3NS9pbml0OiBwcGM2NDogUmVuYW1lIHJlZ2lvbnNfY2xhaW0gdG8gZ3J1Yl9yZWdpb25z
X2NsYWltCiAga2Vybi9pZWVlMTI3NS9jbWFpbjogcHBjNjQ6IEludHJvZHVjZSBmbGFncyB0byBp
ZGVudGlmeSBLVk0gYW5kIFBvd2VyCiAgICBWTQogIGxvYWRlci9wb3dlcnBjL2llZWUxMjc1OiBV
c2UgbmV3IGFsbG9jYXRpb24gZnVuY3Rpb24gZm9yIGtlcm5lbCBhbmQKICAgIGluaXRyZAogIGtl
cm4vaWVlZTEyNzUvaWVlZTEyNzU6IGRlYnVnOiBEaXNwbGF5IHN1Y2Nlc3NmdWwgbWVtb3J5IGNs
YWltcwogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IEZpeCBhIGNvbW1lbnQKICBrZXJuL2ll
ZWUxMjc1L2luaXQ6IHBwYzY0OiBEaXNwbGF5IHVwcGVyX21lbV9saW1pdCBmb3IgZGVidWdnaW5n
CgogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAgICAgICAgICAgICAgICAgICAgfCAgMiArCiBncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jICAgICAgICAgICB8ICA4ICsrLQogZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyAgICAgICAgfCAgMiArCiBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9pbml0LmMgICAgICAgICAgICB8IDczICsrKysrKysrKysrKysrKysrKy0tLS0tCiBn
cnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYyB8IDU1ICsrKysrKysrKysr
KysrLS0tCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaCAgICAgICAgICAgICB8IDM5ICsr
KysrKysrKysrKwogaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggICAgICAgICAgfCAg
NCArKwogNyBmaWxlcyBjaGFuZ2VkLCAxNTkgaW5zZXJ0aW9ucygrKSwgMjQgZGVsZXRpb25zKC0p
CiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKCi0tIAoy
LjQyLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
