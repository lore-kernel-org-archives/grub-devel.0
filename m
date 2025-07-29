Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7ADF6C83F26
	for <grub-devel@archiver.kernel.org>; Tue, 29 Jul 2025 14:55:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uglhG-00087C-1C; Tue, 29 Jul 2025 10:52:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uglgu-0007BL-3L
 for grub-devel@gnu.org; Tue, 29 Jul 2025 10:52:34 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uglgs-0007AF-6Z
 for grub-devel@gnu.org; Tue, 29 Jul 2025 10:52:31 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56TEi0fQ017211;
 Tue, 29 Jul 2025 14:52:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=eopEOBjLH5cgV/Bi2
 4Ct6x4v+b0UaNZGz3UQuymWVF4=; b=XH4ZziONrvGjVUmAwaCg1lct5mVYlx3vz
 aW3rPW0Aozs8knnyMuWYi4BJA4uLQBBf08WjYebKqw1UvRR+KTcEF6y0YuacpZw9
 B3uWZuJa6hvdxQaehmy6uiqLXVEWq+BVFoQ5OShWHQLfQHeSJDBEhS3DG1WQHz77
 8DTlO9pGmNSAyxyn2jxPAHIltmmCjUx/tt1dRx0f2fkJLDcaj9xbCCvqrreB+vjn
 9OCLu2XFycmETmaEPPikw0zdY6EMyFEFN4x8SzD2VZM0jzAPqH2fYx/31kJU6Ui0
 uMjeevEa2zF+X2RYb9MMrjRYTkFCnFuFzU8WTwEBHMz4C/HOnTR+g==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4864k7qsjc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:52:26 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 56TEqQ7p011523;
 Tue, 29 Jul 2025 14:52:26 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4864k7qsj9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:52:26 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56TDatPY018275;
 Tue, 29 Jul 2025 14:52:25 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 485abp2u9r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:52:25 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56TEqLDF52625772
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 29 Jul 2025 14:52:21 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 379C520043;
 Tue, 29 Jul 2025 14:52:21 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7C47020040;
 Tue, 29 Jul 2025 14:52:18 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.21.169])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 29 Jul 2025 14:52:18 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 02/20] crypto: Move storage for grub_crypto_pk_* to crypto.c
Date: Tue, 29 Jul 2025 20:21:38 +0530
Message-Id: <20250729145156.3522-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250729145156.3522-1-sudhakar@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: O0kkm5dwlokL-0fBtQf34cePGrexk9YO
X-Proofpoint-GUID: Q192qutADGFoJJgfBGEVIov0sllZBN5w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzI5MDExMyBTYWx0ZWRfXxj2Bl8Uh4vxJ
 zP0CyUC4QE3+2Xc2MyBSew1x4x+3lGAQ3x7CnuEWqs0H3I83YkKS+Az+VWZ02I1HhfjMcRXzQdJ
 iLuYLbb1Q+iOEn0UqI/O00R8AG4CCicM1xT4EyLDvf+fIy5X9GMpmF5enYknDYvSqJJKodLkPb0
 Mx1+HF1x+ZcDY0nw+IEJHeOwsR8B9ycujOJ/wobChRA8Xypeu6y9bzU49Y0K24mqX3oLhugytNP
 x3iOIIBMelldnKwJlUdqawhzSFScR3yRvhjLbJgR3CilQnm+WqTkBC3QEJUfyl/eN8+/WhtPDe8
 7OdoP4FQcarQH8SY1vyTlR0dmqwRdr4OtgS/Cr+GPbzw+CP0lrTm4hEzOVnkx0F3MexyL/2wQZq
 8XVFZPKnAE0VkMUBHGLrUTx4v2s3ouCr1sHfyRmOPru9bB5pF75kZ2CTKs50avd3b3xUxL79
X-Authority-Analysis: v=2.4 cv=ZoDtK87G c=1 sm=1 tr=0 ts=6888e02a cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=Wb1JkmetP80A:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-29_03,2025-07-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 mlxscore=0 clxscore=1015
 adultscore=0 impostorscore=0 mlxlogscore=999 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507290113
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
eCBlNjE4ODc4NjIuLjI1MWVkMWIwNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Bn
cC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwpAQCAtMTM2LDEwICsxMzYsNiBAQCBz
dHJ1Y3Qgc2lnbmF0dXJlX3Y0X2hlYWRlcgogICBncnViX3VpbnQxNl90IGhhc2hlZF9zdWI7CiB9
IEdSVUJfUEFDS0VEOwogCi1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19kc2E7
Ci1zdHJ1Y3QgZ2NyeV9wa19zcGVjICpncnViX2NyeXB0b19wa19lY2RzYTsKLXN0cnVjdCBnY3J5
X3BrX3NwZWMgKmdydWJfY3J5cHRvX3BrX3JzYTsKLQogc3RydWN0CiB7CiAgIGNvbnN0IGNoYXIg
Km5hbWU7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2NyeXB0by5jIGIvZ3J1Yi1jb3JlL2xp
Yi9jcnlwdG8uYwppbmRleCBkZDYwZGQ0YWMuLjI5MmI3NDdiMiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2xpYi9jcnlwdG8uYworKysgYi9ncnViLWNvcmUvbGliL2NyeXB0by5jCkBAIC0xNzAsNiAr
MTcwLDEwIEBAIGdydWJfbWRfdW5yZWdpc3RlciAoZ2NyeV9tZF9zcGVjX3QgKmNpcGhlcikKICAg
ICAgIH0KIH0KIAorc3RydWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZHNhOworc3Ry
dWN0IGdjcnlfcGtfc3BlYyAqZ3J1Yl9jcnlwdG9fcGtfZWNkc2E7CitzdHJ1Y3QgZ2NyeV9wa19z
cGVjICpncnViX2NyeXB0b19wa19yc2E7CisKIHZvaWQKIGdydWJfY3J5cHRvX2hhc2ggKGNvbnN0
IGdjcnlfbWRfc3BlY190ICpoYXNoLCB2b2lkICpvdXQsIGNvbnN0IHZvaWQgKmluLAogCQkgIGdy
dWJfc2l6ZV90IGlubGVuKQotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
