Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F25F1C83F03
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:49:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTI3-0006Ad-N8; Wed, 09 Jul 2025 07:48:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTHi-00066e-Nl
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:48:26 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTHc-0006qR-0z
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:48:21 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5694nE3b018414;
 Wed, 9 Jul 2025 11:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=Vo7bXMZrLw4AUS7V8
 X6LC8rstbyb/B7YepctHiDnsJE=; b=c2yeIuuXMdsIp+xhViQzz4b6KVM6IrB1f
 VfE8tVi91l0wgaaEd9G5/p+QyZ06j/2IckzU+LHPz8E5I8iUoOcaVurfnM6kPQFd
 TxxbF/8DrMj586HBap8rt76qrFhCWjnlOf8KDTzOCSQCGpbbxG2vx6RYKLvWaCgC
 pFf1s1egBpyLTCKqce7HYEmdMslb6kBvND8KJTm8P9HqtWcjRd9RolMZo0RmaGmg
 /22gmO1U0xHGxD6VRFXrUrrOjGa0yzBIUEF5tSW4NbZCN0U2WUOoidrb7KmwUQVi
 LOHlmrfOpFQ6rlnqNOLKCcSrbdxphuXDFciIear/eCZgzFsxiIoQA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puss61k2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:11 +0000 (GMT)
Received: from m0356517.ppops.net (m0356517.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 569BmAOJ022518;
 Wed, 9 Jul 2025 11:48:10 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puss61k0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:10 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5698OIXJ013552;
 Wed, 9 Jul 2025 11:48:09 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qgkkyrnr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:09 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569Bm5sN33751734
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 11:48:05 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8AC0D20043;
 Wed,  9 Jul 2025 11:48:05 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C277C20040;
 Wed,  9 Jul 2025 11:48:02 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.9])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Jul 2025 11:48:02 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com,
 ssrish@linux.ibm.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Daniel Axtens <dja@axtens.net>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 05/23] crypto: Move storage for grub_crypto_pk_* to crypto.c
Date: Wed,  9 Jul 2025 17:15:22 +0530
Message-Id: <20250709114540.58608-6-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250709114540.58608-1-sudhakar@linux.ibm.com>
References: <20250709114540.58608-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Vaj3PEp9 c=1 sm=1 tr=0 ts=686e56fb cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=Wb1JkmetP80A:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=bcbO8iTLAfmGqmdM7hEA:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: sZkK-IhHGejMnzP_MZ0WvjHnyZmagTP7
X-Proofpoint-ORIG-GUID: M9kHE7xxKbmhPGKS6LYICPtmhrAlpwjR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDEwNiBTYWx0ZWRfX3fKoOBDCnhdb
 cAuTFD1+ZwzS8BK24SESeOwJ9s0w9bPkhCSjgExGLEvQ3R+iLnPMz8MuYneklIK6MH37uIQxBct
 EMM2lufqmqiO1fDlbP+epAt0M/9QwZsR4IxKcHIsm3WRYX5VdQq5S8dxQZDO26yb9obY03Fg29K
 EsCg9TGiqhmBngMWxBgR6Q7APwPqBvlDs6NEgfn+u0/Um55oqXOLMw1ZNlJUFL9kDWHwYos1w5n
 wBfm274EXPEntq8J4YeZiuNdXk4Uvwc3SHhSL9Apf54JDN7obVc2C04caQfGwS0uvx+QgdkDAAX
 kXt6i71Fb2kjd9nD96KIP5qaniPsjZJaQlnmdYFu37lnr8CX+OfxYRHQIpVXh1VBA4WVQIPpotw
 pC2Q3vfPzPWr1+6RhGwiXMDdcF4YRNmZVzH/7GTkWky7lMUSJx5X1X7rwqaDFDEDX8mzT04N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 suspectscore=0 clxscore=1015 adultscore=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 mlxscore=0
 spamscore=0 phishscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507090106
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUaGUgd2F5IGdjcnlfcnNhIGFu
ZCBmcmllbmRzICh0aGUgYXN5bW1ldHJpYyBjaXBoZXJzKSBhcmUgbG9hZGVkIGZvciB0aGUKcGdw
IG1vZHVsZSBpcyBhIGJpdCBxdWlya3kuCgppbmNsdWRlL2dydWIvY3J5cHRvLmggY29udGFpbnM6
CiAgZXh0ZXJuIHN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKCmNvbW1h
bmRzL3BncC5jIGNvbnRhaW5zIHRoZSBhY3R1YWwgc3RvcmFnZToKICBzdHJ1Y3QgZ2NyeV9wa19z
cGVjICpncnViX2NyeXB0b19wa19yc2E7CgpBbmQgdGhlIG1vZHVsZSBpdHNlbGYgc2F2ZXMgdG8g
dGhlIHN0b3JhZ2UgaW4gcGdwLmM6CiAgR1JVQl9NT0RfSU5JVChnY3J5X3JzYSkKICB7CiAgICBn
cnViX2NyeXB0b19wa19yc2EgPSAmX2djcnlfcHVia2V5X3NwZWNfcnNhOwogIH0KClRoaXMgaXMg
YW5ub3lpbmc6IGdjcnlfcnNhIG5vdyBoYXMgYSBkZXBlbmRlbmN5IG9uIHBncCEKCldlIHdhbnQg
dG8gYmUgYWJsZSB0byBicmluZyBpbiBnY3J5X3JzYSB3aXRob3V0IGJyaW5naW5nIGluIFBHUCwK
c28gbW92ZSB0aGUgc3RvcmFnZSB0byBjcnlwdG8uYy4KClByZXZpb3VzbHksIGdjcnlfcnNhIGRl
cGVuZGVkIG9uIHBncCBhbmQgbXBpLiBOb3cgaXQgZGVwZW5kcyBvbgpjcnlwdG8gYW5kIG1waS4g
QXMgcGdwIGRlcGVuZHMgb24gY3J5cHRvLCB0aGlzIGRvZXNuJ3QgYWRkIGFueSBuZXcKbW9kdWxl
IGRlcGVuZGVuY2llcyB1c2luZyB0aGUgUEdQIHZlcmZpZXIuCgpbRldJVywgdGhlIHN0b3J5IGlz
IGRpZmZlcmVudCBmb3IgdGhlIHN5bW1ldHJpYyBjaXBoZXJzLiBjcnlwdG9kaXNrCmFuZCBmcmll
bmRzICh6ZnMgZW5jcnlwdGlvbiBldGMpIHVzZSBncnViX2NyeXB0b19sb29rdXBfY2lwaGVyX2J5
X25hbWUoKQp0byBnZXQgYSBjaXBoZXIgaGFuZGxlLiBUaGF0IGRlcGVuZHMgb24gZ3J1Yl9jaXBo
ZXJzIGJlaW5nIHBvcHVsYXRlZApieSBwZW9wbGUgY2FsbGluZyBncnViX2NpcGhlcl9yZWdpc3Rl
ci4gaW1wb3J0X2djcnkucHkgZW5zdXJlcyB0aGF0IHRoZQpzeW1tZXRyaWMgY2lwaGVycyBjYWxs
IGl0Ll0KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWdu
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJl
dmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2Vk
LWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6
IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmll
bCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRz
L3BncC5jIHwgNCAtLS0tCiBncnViLWNvcmUvbGliL2NyeXB0by5jICAgfCA0ICsrKysKIDIgZmls
ZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwppbmRl
eCBjODBmNmNiYWQuLjNiZTAyMjU5MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Bn
cC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpAQCAtMTQ3LDEwICsxNDcsNiBAQCBj
b25zdCBjaGFyICpoYXNoZXNbXSA9IHsKICAgWzB4MGJdID0gInNoYTIyNCIKIH07CiAKLXN0cnVj
dCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2RzYTsKLXN0cnVjdCBnY3J5X3BrX3NwZWMg
KmdydWJfY3J5cHRvX3BrX2VjZHNhOwotc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9f
cGtfcnNhOwotCiBzdGF0aWMgaW50CiBkc2FfcGFkIChnY3J5X21waV90ICpobXBpLCBncnViX3Vp
bnQ4X3QgKmh2YWwsCiAJIGNvbnN0IGdjcnlfbWRfc3BlY190ICpoYXNoLCBzdHJ1Y3QgZ3J1Yl9w
dWJsaWNfc3Via2V5ICpzayk7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2NyeXB0by5jIGIv
Z3J1Yi1jb3JlL2xpYi9jcnlwdG8uYwppbmRleCAzOTZmNzY0MTAuLmQ1M2RkYmUyYyAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYworKysgYi9ncnViLWNvcmUvbGliL2NyeXB0by5j
CkBAIC0xMjEsNiArMTIxLDEwIEBAIGdydWJfbWRfdW5yZWdpc3RlciAoZ2NyeV9tZF9zcGVjX3Qg
KmNpcGhlcikKICAgICAgIH0KIH0KIAorc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9f
cGtfZHNhOworc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZWNkc2E7CitzdHJ1
Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19yc2E7CisKIHZvaWQKIGdydWJfY3J5cHRv
X2hhc2ggKGNvbnN0IGdjcnlfbWRfc3BlY190ICpoYXNoLCB2b2lkICpvdXQsIGNvbnN0IHZvaWQg
KmluLAogCQkgIGdydWJfc2l6ZV90IGlubGVuKQotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
