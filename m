Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53DE4C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:19:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SMB-0004nM-6L; Fri, 10 Nov 2023 09:19:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SM1-0004Xk-8q
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:25 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SLz-0001zZ-9s
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:19:25 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADeKdX027770; Fri, 10 Nov 2023 14:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=RvDDyPDsCp0vqA4zmss19Qu4v+eFOSBKMkyTCqzSQXM=;
 b=hhCrYdMkOIMJxrK5H4GhZxLXBaJaByIH9KHzFp+fjeyxcGPNtPsJzxSh9qkwRsgI2b6a
 0lm+qGX3eyi9E+04JEGs8T5AdxHd+BDCcqlMh0wSyPy0IhRZmtBUGu1k4Ke0YeaMlnLJ
 hsRpRiqpV5ElPgygKhnMWbWmuNTN7N13+ISe3qy8f5Stmx+5NQc6U1Zk5nbBKpz63xRL
 2LZUo3s0JP5rR7rAABiM/X5doPUaTSHOcdH9qsBIcM4/dD5gCsmN75y0rWVPj4gLFCAR
 bj545g7iHt3CELPUQ1Gm/k1wEz8PiPN1TtxZSOow+IAx4ZXZapGY93rqOvTm1nMFJJ6E 5A== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9nkq1e0w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:19 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAE0u4P003431; Fri, 10 Nov 2023 14:19:18 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w22bay4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:19:18 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAEJG9v19333668
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:19:16 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 74A285805A;
 Fri, 10 Nov 2023 14:19:16 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6850458054;
 Fri, 10 Nov 2023 14:19:15 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 Nov 2023 14:19:15 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v3 05/10] kern/ieee1275/init: ppc64: Implement
 alloc_mem_restricted
Date: Fri, 10 Nov 2023 09:19:03 -0500
Message-ID: <20231110141908.3891074-6-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
In-Reply-To: <20231110141908.3891074-1-stefanb@linux.ibm.com>
References: <20231110141908.3891074-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: pzMYpDzeuwaiaqmbUNCTeAltlVgt3owx
X-Proofpoint-ORIG-GUID: pzMYpDzeuwaiaqmbUNCTeAltlVgt3owx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_10,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0
 mlxscore=0 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 mlxlogscore=999 adultscore=0 suspectscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100116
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

SW1wbGVtZW50IGFsbG9jX21lbV9yZXN0cmljdGVkIHRoYXQgdXNlcyByZWdpb25zX2NsYWltKCkg
Zm9yIG1lbW9yeQphbGxvY2F0aW9uLiBUaGUgaWVlZTEyNzUgbG9hZGVyIHdpbGwgdXNlIHRoaXMg
ZnVuY3Rpb24gb24gUG93ZXJWTQphbmQgUG93ZXJLVk0gYW5kIHRodXMgYXZvaWQgdXNhZ2Ugb2Yg
bWVtb3J5IHRoYXQgaXQgaXMgbm90IGFsbG93ZWQKdG8gdXNlLgoKU2lnbmVkLW9mZi1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KQ2M6IEhhcmkgQmF0aGluaSA8aGJhdGhpbmlA
bGludXguaWJtLmNvbT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmlibS5jb20+
CkNjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+CkNjOiBDYXJvbHluIFNj
aGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNhbGdhb25rYXIgPG1haGVz
aEBsaW51eC5pYm0uY29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0u
Y29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAgICAgfCA3ICsrKysr
KysKIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmggfCAzICsrKwogMiBmaWxl
cyBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCmluZGV4IGQ3
MWQ0YjY4Mi4uYTI5ZThlMDdjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCkBAIC01ODAsNiArNTgw
LDEzIEBAIHJlZ2lvbl9jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxl
biwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgIHJldHVybiByZXQ7CiB9CiAKK2ludAorYWxs
b2NfbWVtX3Jlc3RyaWN0ZWQgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4s
IGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAorICAgICAgICAgICAgICAgICAgICAgIHZvaWQgKmN0
eCkKK3sKKyAgcmV0dXJuIHJlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgY3R4KTsKK30K
Kwogc3RhdGljIGdydWJfZXJyX3QKIGdydWJfaWVlZTEyNzVfbW1fYWRkX3JlZ2lvbiAoZ3J1Yl9z
aXplX3Qgc2l6ZSwgdW5zaWduZWQgaW50IGZsYWdzKQogewpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUx
Mjc1L2FsbG9jLmgKaW5kZXggOTI1OGVkZWQxLi4yMDI3Y2NhMTYgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKKysrIGIvaW5jbHVkZS9ncnViL3Bvd2Vy
cGMvaWVlZTEyNzUvYWxsb2MuaApAQCAtMzIsNCArMzIsNyBAQCBzdHJ1Y3QgcmVnaW9uc19jbGFp
bV9yZXF1ZXN0IHsKICAgZ3J1Yl9zaXplX3QgYWxpZ247ICAgICAgLyogYWxpZ25tZW50IHJlc3Ry
aWN0aW9ucyAqLwogfTsKIAoraW50IEVYUE9SVF9GVU5DKGFsbG9jX21lbV9yZXN0cmljdGVkKSAo
Z3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLCB2b2lkICpjdHgp
OworCiAjZW5kaWYgLyogR1JVQl9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLwotLSAK
Mi4yNS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
