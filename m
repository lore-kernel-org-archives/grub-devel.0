Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD319C4167D
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 16:15:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1UAI-0005tm-GG; Fri, 10 Nov 2023 11:15:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1UAE-0005qr-H5
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:15:22 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1UAB-0004T6-Ke
 for grub-devel@gnu.org; Fri, 10 Nov 2023 11:15:21 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAFh2B6005996; Fri, 10 Nov 2023 16:15:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=LSxSHvDZJ6p8jf6AmVjghHIMKq6XQbXC6ot7AAMNy9Q=;
 b=CGY37ytvUgnCC2Ly6/NxVZsGYvetJsS88zbsUSPLL2Kd9sn+wyVttOrXuhTnKJwptlX3
 cjGN2S0MicnjI5eacHYqQbySE/LEBJEkcpJ+GxvahL8X0Nuj6nZom2MgbZl3CN9z9/uK
 4lvKzqhqhE9+EbNN8MsXIU6N20PpJYjXh1NJO3Nbx8nL+r3cNert9S0H5b8+KQabz144
 sTpF7QR/iiy5DvB5P0Jn8J+a3Tz+L4ikiTQwgjOSz235rcyOL8W8AapxAaVULzDcPQGE
 uxnBKhy8T5+PaLisv2tkAlID2tUCbMdZYQ4WRKKYZkgLfpDde5YreiRKsLerhuB032xG kQ== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9ph3tk8n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:15:12 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAE4dPc028371; Fri, 10 Nov 2023 16:10:04 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22uxrx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 16:10:04 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAGA2gl15860292
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 16:10:02 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3084458059;
 Fri, 10 Nov 2023 16:10:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 901F958055;
 Fri, 10 Nov 2023 16:10:01 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 16:10:01 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v4 10/10] kern/ieee1275/init: ppc64: Display upper_mem_limit
 for debugging
Date: Fri, 10 Nov 2023 11:09:53 -0500
Message-ID: <20231110160953.3918186-11-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110160953.3918186-1-stefanb@linux.ibm.com>
References: <20231110160953.3918186-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: WqWZ9meGs9er2z3YKffADvi6NnPnB0oT
X-Proofpoint-ORIG-GUID: WqWZ9meGs9er2z3YKffADvi6NnPnB0oT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_13,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999
 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 mlxscore=0 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100135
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

RGlzcGxheSB1cHBlcl9tZW1fbGltaXQgYW5kIGl0cyByb3VuZGVkLWRvd24gdmFsdWUgaW4gTWlC
LgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgot
LS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDMgKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCmluZGV4IDE2NGNjY2IyYS4u
NzJlMDI5MmEzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC00NTQsNiArNDU0LDkgQEAgZ3J1
Yl9yZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLAog
CiAgICAgICAgICAgY2hlY2tfa2VybmVsX2R1bXAgKCZ1cHBlcl9tZW1fbGltaXQpOwogCisgICAg
ICAgICAgZ3J1Yl9kcHJpbnRmICgiaWVlZTEyNzUiLCAidXBwZXJfbWVtX2xpbWl0IGlzIGF0ICVs
bHggKCVsbGQgTWlCKVxuIiwKKyAgICAgICAgICAgICAgICAgICAgICAgIHVwcGVyX21lbV9saW1p
dCwgdXBwZXJfbWVtX2xpbWl0ID4+IDIwKTsKKwogICAgICAgICAgIC8qCiAgICAgICAgICAgICog
d2Ugb3JkZXIgdGhlc2UgY2FzZXMgdG8gcHJlZmVyIGhpZ2hlciBhZGRyZXNzZXMgYW5kIGF2b2lk
IHNvbWUKICAgICAgICAgICAgKiBzcGxpdHRpbmcgaXNzdWVzCi0tIAoyLjI1LjEKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
