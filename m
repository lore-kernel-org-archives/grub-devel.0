Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E8C6E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:59:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvVN-0003n6-Rd; Wed, 18 Dec 2024 09:58:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvVL-0003kj-Hq
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:27 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvVK-0005to-1M
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:27 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIE6C8b008983;
 Wed, 18 Dec 2024 14:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=uI6wzOSg0htQ3sz+v
 5oGOcPyb36jZ9BjtSrAGKfQSQM=; b=Fpbx80lB3vHt+XbUWlFSUZoscjUb3RsCT
 rlrNwOO8G+l2asl4a0D27I7PZvMWQ18UxuSmOgoN424p6UsmMQIkn8IkOb0yqFtA
 uVlXFejVMNw4c/TM+P2XKbntLUFCRK99NIK0aOSTb1qqSMbDxcX9n7vvWMQ3UKes
 Gxr7q4jPmh/D7IvA76Pmr5lUOTqmA1jm4uHW9EccihhcMxjjhDUkuaEnKQ0SCsYB
 8+ZiMPJXhwj2g0sgl6+8CCAPJZVnqbnuxuppdtJkNV8hM9AQXiqU4VJ9rRUK/V8d
 0hR0qbZuT7QnVhN6D4uTDKsoRuuBu4cBEsfpdyzolniPhB1aSVkMQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43kyv4r9pj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:23 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIE11vl011271;
 Wed, 18 Dec 2024 14:58:22 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hpjk855u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:22 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEwJ8x52232690
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:58:19 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4F18420049;
 Wed, 18 Dec 2024 14:58:19 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 13A3520040;
 Wed, 18 Dec 2024 14:58:17 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:58:16 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 06/21] crypto: move storage for grub_crypto_pk_* to crypto.c
Date: Wed, 18 Dec 2024 20:26:32 +0530
Message-ID: <20241218145647.1390837-7-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: VI75K6aR7h2DTgIrrEKvpQHj-0u0cbcs
X-Proofpoint-ORIG-GUID: VI75K6aR7h2DTgIrrEKvpQHj-0u0cbcs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0
 lowpriorityscore=0 mlxlogscore=999 mlxscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 adultscore=0 phishscore=0 bulkscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2411120000
 definitions=main-2412180113
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
ZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Ci0t
LQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIHwgNCAtLS0tCiBncnViLWNvcmUvbGliL2NyeXB0
by5jICAgfCA0ICsrKysKIDIgZmlsZXMgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9wZ3AuYwppbmRleCBiMDg0ZGM5YTIuLmE0NWMyMjEzYyAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpA
QCAtMTQ3LDEwICsxNDcsNiBAQCBjb25zdCBjaGFyICpoYXNoZXNbXSA9IHsKICAgWzB4MGJdID0g
InNoYTIyNCIKIH07CiAKLXN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2RzYTsK
LXN0cnVjdCBnY3J5X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX2VjZHNhOwotc3RydWN0IGdjcnlf
cGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfcnNhOwotCiBzdGF0aWMgaW50CiBkc2FfcGFkIChnY3J5
X21waV90ICpobXBpLCBncnViX3VpbnQ4X3QgKmh2YWwsCiAJIGNvbnN0IGdjcnlfbWRfc3BlY190
ICpoYXNoLCBzdHJ1Y3QgZ3J1Yl9wdWJsaWNfc3Via2V5ICpzayk7CmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL2NyeXB0by5jIGIvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYwppbmRleCAzOTZmNzY0
MTAuLmQ1M2RkYmUyYyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYworKysgYi9n
cnViLWNvcmUvbGliL2NyeXB0by5jCkBAIC0xMjEsNiArMTIxLDEwIEBAIGdydWJfbWRfdW5yZWdp
c3RlciAoZ2NyeV9tZF9zcGVjX3QgKmNpcGhlcikKICAgICAgIH0KIH0KIAorc3RydWN0IGdjcnlf
cGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZHNhOworc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9j
cnlwdG9fcGtfZWNkc2E7CitzdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19yc2E7
CisKIHZvaWQKIGdydWJfY3J5cHRvX2hhc2ggKGNvbnN0IGdjcnlfbWRfc3BlY190ICpoYXNoLCB2
b2lkICpvdXQsIGNvbnN0IHZvaWQgKmluLAogCQkgIGdydWJfc2l6ZV90IGlubGVuKQotLSAKMi40
My41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
