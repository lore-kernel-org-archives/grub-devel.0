Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B3F8C83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:52:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTJa-0007kl-WC; Wed, 09 Jul 2025 07:50:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTIr-0006zk-Rn
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:49:34 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTIk-00070i-Po
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:49:33 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 569AUsS6028892;
 Wed, 9 Jul 2025 11:49:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=EvovyunQyHjRoWPeF
 Hpa6jK8WRT8tpJ91gB6yytoC3o=; b=PYxGM1zxitIeJ6r6CUlnIwc6PiM4NZFvj
 2lFeHx/nkaDLA64Lb8Sw9CSkEIxKCue8aKXVlh/IaR7AThAkSMfBgt43u2WElAbK
 i+WvokjKhCSBXqZhMSPzfsP1XE1J3gwkyK46VsJtLai8iiepgG4RDUb15SRg/keu
 hgP7mc1EyZUgvtftx02of/XmLUU77qR21IgbGtDtm5yyhRCCDUo80d3LH6q/f//X
 ZGmGt4ETfvRL6o81sqsgOB7aO9DHqPQBWTvNsVTLui9762iwNtWoJ+XlTFJdQOW6
 RktnuJ9DCmSSdWJk0QlGLF0D7KIMentbB4dly/Gw2T49J3hVtPAZA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puk462hd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:49:22 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5698S6sq024330;
 Wed, 9 Jul 2025 11:49:21 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qh32fnxb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:49:21 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569BnHds56426948
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 11:49:18 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DFB1D20040;
 Wed,  9 Jul 2025 11:49:17 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7418520043;
 Wed,  9 Jul 2025 11:49:15 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.9])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Jul 2025 11:49:15 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com,
 ssrish@linux.ibm.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net
Subject: [PATCH v4 20/23] appendedsig: Read default DB keys from the ELF Note
Date: Wed,  9 Jul 2025 17:15:37 +0530
Message-Id: <20250709114540.58608-21-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250709114540.58608-1-sudhakar@linux.ibm.com>
References: <20250709114540.58608-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDEwNiBTYWx0ZWRfX1dTjdmY/zOAL
 J7nCR8yWv/Dow26osmESsnJIIn6mSvYXjM5Xovp0shvX6D2rjYhJHJgwYalwiEICRtgE+mrB5q8
 BIN4rRSNdQ3GHFZ04X0NBTS/Ktny+c8t9xv5mAKuO5RKoi0FqXoBWAIFPMCNKmDQIfDY/gByRUQ
 oF/lenXvxIaUEp4GgVOx1OawbzHqBz7J7IiooB7KbvQjkyxWg2rZRt7juylu+zsQCc+8SbI/PX7
 yMuJnqA1g7p4AESJHDc/dPqq+KIyRLnUBiNJ/WYQEJ7ZrcIRIm8VaWR5RChGajeSAMx2526+4Lp
 6/LuMVzRcywVhiPpwfzeh6BNGf7PO1d85H9oCoWovGKWR2O52sVHXxMdNomK8nJikxxlqkUVg7Y
 rDocMG8conbGhfvoQACeZezwiebLAVFqrwkptUT1ee8HbOoNEA40w9+z7chj6nfzoJ+G0nx5
X-Authority-Analysis: v=2.4 cv=XYeJzJ55 c=1 sm=1 tr=0 ts=686e5742 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=L4gIg5xpTTSseJZ9meYA:9
X-Proofpoint-ORIG-GUID: ac4mYnTkEPVEfxsKnrfCnP5XAbJiQiVh
X-Proofpoint-GUID: ac4mYnTkEPVEfxsKnrfCnP5XAbJiQiVh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 mlxscore=0 impostorscore=0 phishscore=0 bulkscore=0 clxscore=1015
 spamscore=0 mlxlogscore=999 classifier=spam authscore=0 authtc=n/a authcc=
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUyBhbmQgdGhlIHVzZV9zdGF0aWNfa2V5
cyBmbGFnIGlzIHNldCwKdGhlbiByZWFkIHRoZSBzdGF0aWMga2V5cyBhcyBhIERCIGRlZmF1bHQg
a2V5cyBmcm9tIHRoZSBFTEYgbm90ZSBhbmQKYWRkIHN0b3JlZCBpbiB0aGUgZGIgbGlzdC4KClNp
Z25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
UmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3
ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyB8IDU5ICsrKysrKysrKysrKysr
LS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNDMgaW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwppbmRleCAx
MjI0ZmFiOWUuLjczM2NiMzJkYiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmMKQEAgLTk4OSw3ICs5ODksNyBAQCBjcmVhdGVfZGJ4X2xpc3QgKHZvaWQp
CiAgKiBwYXJzZSBpdCwgYW5kIGFkZCBpdCB0byB0aGUgZGIgbGlzdC4KICAqLwogc3RhdGljIGdy
dWJfZXJyX3QKLWJ1aWxkX3N0YXRpY19kYl9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1bGVf
aGVhZGVyICpoZWFkZXIpCitidWlsZF9zdGF0aWNfZGJfbGlzdCAoY29uc3Qgc3RydWN0IGdydWJf
bW9kdWxlX2hlYWRlciAqaGVhZGVyLCBjb25zdCBib29sIGlzX3BrcykKIHsKICAgZ3J1Yl9lcnJf
dCBlcnI7CiAgIHN0cnVjdCBncnViX2ZpbGUgcHNldWRvX2ZpbGU7CkBAIC0xMDA4LDYgKzEwMDgs
MTIgQEAgYnVpbGRfc3RhdGljX2RiX2xpc3QgKGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFk
ZXIgKmhlYWRlcikKICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQogICAgIHJldHVybiBlcnI7
CiAKKyAgaWYgKGlzX3BrcyA9PSB0cnVlKQorICAgIHsKKyAgICAgIGlmIChpc19kYnhfY2VydF9o
YXNoIChjZXJ0X2RhdGEsIGNlcnRfZGF0YV9zaXplKSA9PSB0cnVlKQorICAgICAgICByZXR1cm4g
R1JVQl9FUlJfQUNDRVNTX0RFTklFRDsKKyAgICB9CisKICAgZXJyID0gYWRkX2NlcnRpZmljYXRl
IChjZXJ0X2RhdGEsIGNlcnRfZGF0YV9zaXplLCAmZGIsIHRydWUpOwogICBncnViX2ZyZWUgKGNl
cnRfZGF0YSk7CiAKQEAgLTEwNjAsNiArMTA2NiwyNSBAQCBmcmVlX2RieF9saXN0ICh2b2lkKQog
ICBncnViX21lbXNldCAoJmRieCwgMCwgc2l6ZW9mIChkYngpKTsKIH0KIAorc3RhdGljIGdydWJf
ZXJyX3QKK2xvYWRfc3RhdGljX2tleXMgKGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIg
KmhlYWRlciwgY29uc3QgYm9vbCBpc19wa3MpCit7CisgIGludCByYyA9IEdSVUJfRVJSX05PTkU7
CisKKyAgRk9SX01PRFVMRVMgKGhlYWRlcikKKyAgICB7CisgICAgICAvKiBOb3QgYW4gRUxGIG1v
ZHVsZSwgc2tpcC4gICovCisgICAgICBpZiAoaGVhZGVyLT50eXBlICE9IE9CSl9UWVBFX1g1MDlf
UFVCS0VZKQorICAgICAgICBjb250aW51ZTsKKworICAgICAgcmMgPSBidWlsZF9zdGF0aWNfZGJf
bGlzdCAoaGVhZGVyLCBpc19wa3MpOworICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCisg
ICAgICAgIHJldHVybiByYzsKKyAgICB9CisKKyAgcmV0dXJuIHJjOworfQorCiBHUlVCX01PRF9J
TklUIChhcHBlbmRlZHNpZykKIHsKICAgaW50IHJjOwpAQCAtMTA3OCwyNiArMTEwMywyOCBAQCBH
UlVCX01PRF9JTklUIChhcHBlbmRlZHNpZykKIAogICBpZiAoIWdydWJfcGtzX3VzZV9rZXlzdG9y
ZSAmJiBjaGVja19zaWdzID09IENIRUNLX1NJR1NfRk9SQ0VEKQogICAgIHsKLSAgICAgIEZPUl9N
T0RVTEVTIChoZWFkZXIpCisgICAgICByYyA9IGxvYWRfc3RhdGljX2tleXMgKGhlYWRlciwgZmFs
c2UpOworICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHsKLSAgICAgICAg
ICAvKiBOb3QgYW4gRUxGIG1vZHVsZSwgc2tpcC4gICovCi0gICAgICAgICAgaWYgKGhlYWRlci0+
dHlwZSAhPSBPQkpfVFlQRV9YNTA5X1BVQktFWSkKLSAgICAgICAgICAgIGNvbnRpbnVlOwotCi0g
ICAgICAgICAgcmMgPSBidWlsZF9zdGF0aWNfZGJfbGlzdCAoaGVhZGVyKTsKLSAgICAgICAgICBp
ZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKLSAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgZnJl
ZV9kYl9saXN0ICgpOwotICAgICAgICAgICAgICBncnViX2Vycm9yIChyYywgInN0YXRpYyBkYiBs
aXN0IGNyZWF0aW9uIGZhaWxlZC4iKTsKLSAgICAgICAgICAgIH0KLSAgICAgICAgICBlbHNlCi0g
ICAgICAgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ0aGUgZGIgbGlzdCBub3cg
aGFzICUiIFBSSXVHUlVCX1NJWkUgIiBzdGF0aWMga2V5cy5cbiIsCi0gICAgICAgICAgICAgICAg
ICAgICAgICAgIGRiLmNlcnRfZW50cmllcyk7CisgICAgICAgICAgZnJlZV9kYl9saXN0ICgpOwor
ICAgICAgICAgIGdydWJfZXJyb3IgKHJjLCAic3RhdGljIGRiIGxpc3QgY3JlYXRpb24gZmFpbGVk
LiIpOwogICAgICAgICB9CisgICAgICBlbHNlCisgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVu
ZGVkc2lnIiwgInRoZSBkYiBsaXN0IG5vdyBoYXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBr
ZXlzLlxuIiwKKyAgICAgICAgICAgICAgICAgICAgICBkYi5jZXJ0X2VudHJpZXMpOwogICAgIH0K
ICAgZWxzZSBpZiAoZ3J1Yl9wa3NfdXNlX2tleXN0b3JlICYmIGNoZWNrX3NpZ3MgPT0gQ0hFQ0tf
U0lHU19GT1JDRUQpCiAgICAgewotICAgICAgcmMgPSBjcmVhdGVfZGJfbGlzdCAoKTsKKworICAg
ICAgaWYgKGdydWJfcGtzX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cyA9PSB0cnVlKQorICAgICAg
ICB7CisgICAgICAgICAgZ3J1Yl9wcmludGYgKCJXYXJuaW5nOiBkYiB2YXJpYWJsZSBpcyBub3Qg
YXZhaWxhYmxlIGF0IFBLUyBhbmQgdXNpbmcgYSBzdGF0aWMga2V5cyAiCisgICAgICAgICAgICAg
ICAgICAgICAgICJhcyBhIGRlZmF1bHQga2V5IGluIGRiIGxpc3RcbiIpOworICAgICAgICAgIHJj
ID0gbG9hZF9zdGF0aWNfa2V5cyAoaGVhZGVyLCBncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGlj
X2tleXMpOworICAgICAgICB9CisgICAgICBlbHNlCisgICAgICAgIHJjID0gY3JlYXRlX2RiX2xp
c3QgKCk7CisKICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgICB7CiAgICAg
ICAgICAgZnJlZV9kYl9saXN0ICgpOwotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
