Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1D69BC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:35:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWWb-0002kj-UP; Wed, 26 Mar 2025 15:34:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWWY-0002ZK-E0
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:34:51 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWWW-0004lx-L7
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:34:50 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QD066M002027;
 Wed, 26 Mar 2025 19:34:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=S62OFyCQyT5k0j1GA
 bGrpW43x+ZRBi/df54j0KFcW+Y=; b=Q3GG90vEAVTJ5Q49pwwJLLDSablB24I1u
 herzS4yVYLzaZMfaavQNuXW7D7loxtNUo1rZlaQm6iDLXgMEIx9frujnlJ3FM1dD
 HweORn2Q6OFGGp/f4r4faxwbQGCZEjJDdPskHoJoJbtVrtE2jkoPOt8NKsBtvvoL
 pYNEV9OYdSNrauTiB7sRP0vUTmO1MdGaTkU7I0dZ8H1rnDkU/sMqGr3ifBfAkHdM
 Z528TAJ9N+dI/rGXV4CnVj+nlI+KZ5MaKkrPZ4M2qg/lqhLM3O7lsj5W7SIMF0Xn
 2vJIv7iDsYZvs5enSbOOe9Jjgbp5SSejTvj5WuybPzP35ZP7wjbxA==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45m9ya4rb2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:34:44 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QHFILT030299;
 Wed, 26 Mar 2025 19:34:43 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 45j7htj6ju-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:34:43 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJYeD651773804
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:34:40 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E657420043;
 Wed, 26 Mar 2025 19:34:39 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9466420040;
 Wed, 26 Mar 2025 19:34:37 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:34:37 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 19/21] appendedsig: Reads the default DB keys from ELF Note
Date: Thu, 27 Mar 2025 01:02:40 +0530
Message-ID: <20250326193242.703506-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 9q9IPDXSQxLQepT4GZbixtDQsApwVcHt
X-Proofpoint-ORIG-GUID: 9q9IPDXSQxLQepT4GZbixtDQsApwVcHt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0
 mlxlogscore=999 mlxscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 phishscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503260119
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUyBhbmQgdGhlIHVzZV9zdGF0aWNfa2V5
cyBmbGFnIGlzIHNldCwKdGhlbiByZWFkIHRoZSBEQiBkZWZhdWx0IGtleXMgZnJvbSB0aGUgRUxG
IG5vdGUgYW5kIHN0b3JlIHRoZW0gaW4gdGhlIHRydXN0ZWQgbGlzdCBidWZmZXIuCgpTaWduZWQt
b2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmll
d2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5
OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgfCA1NiArKysrKysrKysrKysrKy0tLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKaW5kZXggM2FiYjQ1
YWUwLi41NjMxZjBhYjQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNp
Zy9hcHBlbmRlZHNpZy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5jCkBAIC0xMDQxLDcgKzEwNDEsNyBAQCBjcmVhdGVfZGlzdHJ1c3RlZF9saXN0ICh2
b2lkKQogICogcGFyc2UgaXQsIGFuZCBhZGQgaXQgdG8gdGhlIHRydXN0ZWQgbGlzdC4KICAqLwog
c3RhdGljIGdydWJfZXJyX3QKLWJ1aWxkX3N0YXRpY190cnVzdGVkX2xpc3QgKGNvbnN0IHN0cnVj
dCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcikKK2J1aWxkX3N0YXRpY190cnVzdGVkX2xpc3Qg
KGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlciwgY29uc3QgZ3J1Yl9ib29s
X3QgaXNfcGtzKQogewogICBncnViX2Vycl90IGVyciA9IEdSVUJfRVJSX05PTkU7CiAgIHN0cnVj
dCBncnViX2ZpbGUgcHNldWRvX2ZpbGU7CkBAIC0xMDYwLDYgKzEwNjAsMTMgQEAgYnVpbGRfc3Rh
dGljX3RydXN0ZWRfbGlzdCAoY29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVy
KQogICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCiAgICAgcmV0dXJuIGVycjsKIAorICBpZiAo
aXNfcGtzKQorICAgIHsKKyAgICAgIGVyciA9IGlzX2Rpc3RydXN0ZWRfY2VydF9oYXNoIChjZXJ0
X2RhdGEsIGNlcnRfZGF0YV9zaXplKTsKKyAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkK
KyAgICAgICAgcmV0dXJuIGVycjsKKyAgICB9CisKICAgZXJyID0gYWRkX2NlcnRpZmljYXRlIChj
ZXJ0X2RhdGEsIGNlcnRfZGF0YV9zaXplLCAmZGIsIDEpOwogICBncnViX2ZyZWUgKGNlcnRfZGF0
YSk7CiAKQEAgLTExMTIsNiArMTExOSwyMiBAQCBmcmVlX2Rpc3RydXN0ZWRfbGlzdCAodm9pZCkK
ICAgZ3J1Yl9tZW1zZXQgKCZkYngsIDAsIHNpemVvZiAoZGJ4KSk7CiB9CiAKK3N0YXRpYyBncnVi
X2Vycl90Citsb2FkX3N0YXRpY19rZXlzIChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVy
ICpoZWFkZXIsIGNvbnN0IGdydWJfYm9vbF90IGlzX3BrcykKK3sKKyAgaW50IHJjID0gR1JVQl9F
UlJfTk9ORTsKKyAgRk9SX01PRFVMRVMgKGhlYWRlcikKKyAgICB7CisgICAgICAvKiBOb3QgYW4g
RUxGIG1vZHVsZSwgc2tpcC4gICovCisgICAgICBpZiAoaGVhZGVyLT50eXBlICE9IE9CSl9UWVBF
X1g1MDlfUFVCS0VZKQorICAgICAgICBjb250aW51ZTsKKyAgICAgIHJjID0gYnVpbGRfc3RhdGlj
X3RydXN0ZWRfbGlzdCAoaGVhZGVyLCBpc19wa3MpOworICAgICAgaWYgKHJjICE9IEdSVUJfRVJS
X05PTkUpCisgICAgICAgIHJldHVybiByYzsKKyAgICB9CisgIHJldHVybiByYzsKK30KKwogR1JV
Ql9NT0RfSU5JVCAoYXBwZW5kZWRzaWcpCiB7CiAgIGludCByYzsKQEAgLTExMzAsMjYgKzExNTMs
MjcgQEAgR1JVQl9NT0RfSU5JVCAoYXBwZW5kZWRzaWcpCiAKICAgaWYgKCFncnViX3Brc191c2Vf
a2V5c3RvcmUgJiYgY2hlY2tfc2lncyA9PSBjaGVja19zaWdzX2ZvcmNlZCkKICAgICB7Ci0gICAg
ICBGT1JfTU9EVUxFUyAoaGVhZGVyKQorICAgICAgcmMgPSBsb2FkX3N0YXRpY19rZXlzIChoZWFk
ZXIsIGZhbHNlKTsKKyAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgICB7Ci0g
ICAgICAgICAgLyogTm90IGFuIEVMRiBtb2R1bGUsIHNraXAuICAqLwotICAgICAgICAgIGlmICho
ZWFkZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUwOV9QVUJLRVkpCi0gICAgICAgICAgICBjb250aW51
ZTsKLQotICAgICAgICAgIHJjID0gYnVpbGRfc3RhdGljX3RydXN0ZWRfbGlzdCAoaGVhZGVyKTsK
LSAgICAgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKLSAgICAgICAgICAgIHsKLSAgICAg
ICAgICAgICAgZnJlZV90cnVzdGVkX2xpc3QgKCk7Ci0gICAgICAgICAgICAgIGdydWJfZXJyb3Ig
KHJjLCAic3RhdGljIHRydXN0ZWQgbGlzdCBjcmVhdGlvbiBmYWlsZWQiKTsKLSAgICAgICAgICAg
IH0KLSAgICAgICAgICBlbHNlCi0gICAgICAgICAgICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNp
ZyIsICJ0aGUgdHJ1c3RlZCBsaXN0IG5vdyBoYXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBr
ZXlzXG4iLAotICAgICAgICAgICAgICAgICAgICAgICAgICBkYi5rZXlfZW50cmllcyk7CisgICAg
ICAgICAgZnJlZV90cnVzdGVkX2xpc3QgKCk7CisgICAgICAgICAgZ3J1Yl9lcnJvciAocmMsICJz
dGF0aWMgdHJ1c3RlZCBsaXN0IGNyZWF0aW9uIGZhaWxlZCIpOwogICAgICAgICB9CisgICAgICBl
bHNlCisgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgInRoZSB0cnVzdGVkIGxp
c3Qgbm93IGhhcyAlIiBQUkl1R1JVQl9TSVpFICIgc3RhdGljIGtleXNcbiIsCisgICAgICAgICAg
ICAgICAgICAgICAgZGIua2V5X2VudHJpZXMpOwogICAgIH0KICAgZWxzZSBpZiAoZ3J1Yl9wa3Nf
dXNlX2tleXN0b3JlICYmIGNoZWNrX3NpZ3MgPT0gY2hlY2tfc2lnc19mb3JjZWQpCiAgICAgewot
ICAgICAgcmMgPSBjcmVhdGVfdHJ1c3RlZF9saXN0ICgpOworICAgICAgaWYgKGdydWJfcGtzX2tl
eXN0b3JlLnVzZV9zdGF0aWNfa2V5cykKKyAgICAgICAgeworICAgICAgICAgIGdydWJfcHJpbnRm
ICgiV2FybmluZzogZGIgdmFyaWFibGUgaXMgbm90IGF2YWlsYWJsZSBhdCBQS1MgYW5kIHVzaW5n
IGEgc3RhdGljIGtleXMgIgorICAgICAgICAgICAgICAgICAgICAgICAiYXMgYSBkZWZhdWx0IGtl
eSBpbiB0cnVzdGVkIGxpc3RcbiIpOworICAgICAgICAgIHJjID0gbG9hZF9zdGF0aWNfa2V5cyAo
aGVhZGVyLCBncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tleXMpOworICAgICAgICB9Cisg
ICAgICBlbHNlCisgICAgICAgIHJjID0gY3JlYXRlX3RydXN0ZWRfbGlzdCAoKTsKKwogICAgICAg
aWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHsKICAgICAgICAgICBmcmVlX3RydXN0
ZWRfbGlzdCAoKTsKLS0gCjIuNDMuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
