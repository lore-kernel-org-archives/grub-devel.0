Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46796C197A0
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55bz-0001J3-7s; Mon, 20 Nov 2023 09:50:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bZ-0000re-J6
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:32 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bX-0008Kr-Eh
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:29 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKE3AIJ019964; Mon, 20 Nov 2023 14:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=ew8nJKBnKv9Y9Z6icwGbirYWtmH35wX5z3Hjc65MtIA=;
 b=ggcPZdpfnHNYimPI4njj5uIM01Xts+ydRcUkk5swd8OSvMOd1ZEgzBA0nb44iJCsP4xk
 uXI0VF6xoBeThBR6Jol39th4AAfTDOzbsKTVmYYzN/U6vX+kGTvLjTSPCOSXG1KCGrFI
 ofHiW2D3Lc1keAJsm+1JLRqm13zuLitKI3rcxBKpc4EPrlFTKzE0a8y4vzDks0cm4bw1
 cQeDCTcZW5CKuPfb9lAKz0O+BxsTH3fNY3t3ATaqmSJ1IDnC6dTeXVpo6YRNHWxpHvCd
 uXfk1j48+gMwmfnn1bEs1DJvYGHJ6tPl+fKEAZ8dnL0xA5khZJjXOouhJ0kKAIHJK19Q 0A== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug8vehm7d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:14 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDXxqZ010129; Mon, 20 Nov 2023 14:50:14 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uf8knhsgw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:14 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoBf825821934
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:11 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4929F5805D;
 Mon, 20 Nov 2023 14:50:11 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B4E3D58055;
 Mon, 20 Nov 2023 14:50:10 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:10 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v6 00/10] ppc64: Restrict memory allocations for kernel and
 initrd
Date: Mon, 20 Nov 2023 09:49:57 -0500
Message-ID: <20231120145007.2428394-1-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: CnTdThvTTLaXSocOklSOu8Cn4P-Kqj7U
X-Proofpoint-ORIG-GUID: CnTdThvTTLaXSocOklSOu8Cn4P-Kqj7U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0
 lowpriorityscore=0 mlxscore=0 bulkscore=0 impostorscore=0 mlxlogscore=999
 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311200103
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
Mjc1IHRvIHVzZSB0aGUKbmV3IG1lbW9yeSBhbGxvY2F0b3Igb25seSBvbiBQb3dlclZNIGFuZCBQ
b3dlcktWTSBzaW5jZSB0aGlzIGNvZGUgaXMgc2hhcmVkCndpdGggb3RoZXIgcGxhdGZvcm1zLCBz
dWNoIGFzIG9sZCBQb3dlck1BQ3MuCgpSZWdhcmRzLAogICBTdGVmYW4KCnY2OgogIC0gNy8xMDog
UmVwb3J0IE9PTSBlcnJvciBpZiBpbml0cmQgY291bGQgbm90IGJlIGxvYWRlZAoKdjU6CiAgLSBS
ZXBsYWNlZCBncnViIHdpdGggR1JVQiBpbiBjb21taXQgbWVzc2FnZXMKICAtIEZpeGVkIGNvcHly
aWdodCBob2xkZXJzIGluIGFsbG9jLmgKCnY0OgogIC0gRml4ZWQgdHlwb3MgaW4gY29tbWl0IG1l
c3NhZ2VzIGZvdW5kIGJ5IEhhcmkKICAtIEV4cG9ydGluZyBncnViX3JlZ2lvbnNfY2xhaW0oKSBh
cyBzdWdnZXN0ZWQgYnkgSGFyaQoKdjM6CiAgLSBBZGRyZXNzZWQgaXNzdWVzIHJhaXNlZCBieSBE
YW5pZWwgYW5kIGFkZGVkIGhpcyBSLUIgdGFncwogIC0gQWRkZWQgb25lIGNvbW1lbnQgZml4IHBh
dGNoIGFuZCBvbmUgZm9yIGRlYnVnZ2luZyBvdXRwdXQKICAtIFJlbW92ZWQgbGVuIHJldHVybiBw
YXJhbWV0ZXIgZnJvbSByZXF1ZXN0IHN0cnVjdCBzaW5jZSB1bnVzZWQKCgpTdGVmYW4gQmVyZ2Vy
ICgxMCk6CiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogSW50cm9kdWNlIGEgcmVxdWVzdCBm
b3IgcmVnaW9uc19jbGFpbQogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IERlY2lkZSBieSBy
ZXF1ZXN0IHdoZXRoZXIgdG8gaW5pdGlhbGl6ZQogICAgcmVnaW9uCiAga2Vybi9pZWVlMTI3NS9p
bml0OiBwcGM2NDogUmV0dXJuIGFsbG9jYXRlZCBhZGRyZXNzIHVzaW5nIGNvbnRleHQKICBrZXJu
L2llZWUxMjc1L2luaXQ6IHBwYzY0OiBBZGQgc3VwcG9ydCBmb3IgYWxpZ25tZW50IHJlcXVpcmVt
ZW50cwogIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IFJlbmFtZSByZWdpb25zX2NsYWltIHRv
IGdydWJfcmVnaW9uc19jbGFpbQogIGtlcm4vaWVlZTEyNzUvY21haW46IHBwYzY0OiBJbnRyb2R1
Y2UgZmxhZ3MgdG8gaWRlbnRpZnkgS1ZNIGFuZCBQb3dlcgogICAgVk0KICBsb2FkZXIvcG93ZXJw
Yy9pZWVlMTI3NTogVXNlIG5ldyBhbGxvY2F0aW9uIGZ1bmN0aW9uIGZvciBrZXJuZWwgYW5kCiAg
ICBpbml0cmQKICBrZXJuL2llZWUxMjc1L2llZWUxMjc1OiBkZWJ1ZzogRGlzcGxheSBzdWNjZXNz
ZnVsIG1lbW9yeSBjbGFpbXMKICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBGaXggYSBjb21t
ZW50CiAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogRGlzcGxheSB1cHBlcl9tZW1fbGltaXQg
Zm9yIGRlYnVnZ2luZwoKIGdydWItY29yZS9NYWtlZmlsZS5hbSAgICAgICAgICAgICAgICAgICAg
IHwgIDEgKwogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYyAgICAgICAgICAgfCAgNiAr
LQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYyAgICAgICAgfCAgMiArCiBncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgICAgICAgICAgICB8IDczICsrKysrKysrKysrKysr
KysrKy0tLS0tCiBncnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYyB8IDU1
ICsrKysrKysrKysrKysrLS0tCiBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCAgICAg
ICAgICB8ICA0ICsrCiBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oICAgICB8
IDM5ICsrKysrKysrKysrKwogNyBmaWxlcyBjaGFuZ2VkLCAxNTYgaW5zZXJ0aW9ucygrKSwgMjQg
ZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVl
ZTEyNzUvYWxsb2MuaAoKLS0gCjIuMjUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
