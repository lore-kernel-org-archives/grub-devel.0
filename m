Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BC934CA0FE1
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 11:17:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqVBz-0008Va-I9; Mon, 25 Aug 2025 07:16:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uqVAx-0007c3-WA
 for grub-devel@gnu.org; Mon, 25 Aug 2025 07:15:48 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uqVAu-0003gt-9J
 for grub-devel@gnu.org; Mon, 25 Aug 2025 07:15:47 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57P9Ak5J019463;
 Mon, 25 Aug 2025 11:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=7AH6a3oEGyU5L2wLF
 Wqo83ayrHnac+iVGu2kFmW08hg=; b=iiR5jQUOmtWMrBFximoNLigoXU2NdsWvw
 XsR/wc7pIvoI9NYTc32CkkW6pJZ2WvggC9zrRi6yIfj14QI+XgQGBHSKc7TpihQw
 DwaFRmCZKk8sqvbV1cO9N/J59qAkTnk+AQ9EJFduaOKbOJzdvTCu7vWIdV0fyLqJ
 s+aE1gt3+4JOMQw9RPt/lDQDm0nvSV0A95WBpNaWKfJj3c2QM3HP2cAUs78shTpR
 LnNL9XvGW7wzII65XDTK4cuBMJgw83M+vaVk/blKuL3Wun4hynkHrOisFnMEoMtJ
 wkT/jXxpDnGsqDG2ktb+gV3cMcgsiQSFUteF12IjVEpcXf4kmoztw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48q557rjhn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Aug 2025 11:15:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57P978lu007459;
 Mon, 25 Aug 2025 11:15:39 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 48qqyu5psf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Aug 2025 11:15:39 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57PBFZdZ31719872
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 11:15:35 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ABF2020043;
 Mon, 25 Aug 2025 11:15:35 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 13E7E20040;
 Mon, 25 Aug 2025 11:15:33 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.23.29])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Aug 2025 11:15:32 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v9 16/21] appended signatures: Read default db keys from the
 ELF Note
Date: Mon, 25 Aug 2025 16:38:38 +0530
Message-Id: <20250825110843.82675-17-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250825110843.82675-1-sudhakar@linux.ibm.com>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: U2uP1GpP3zL9Oy76jgVzqebnwWZUXe0l
X-Proofpoint-ORIG-GUID: U2uP1GpP3zL9Oy76jgVzqebnwWZUXe0l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAyMSBTYWx0ZWRfXw4ksCyRCYerI
 2V3lSPx+sH8E8r9Njj7qZ2oeOyeJlS9EMZGjQnmJ0QGFAChrE1l8Ty2ARs1T70lqG8xdm/+Rjgn
 wi7Oq6hN2RbC1rANwWvPrIMYgco2tN1l6bIMD5h0Y2YtD5h2XQUYpq2azzgVWiisy3s6Dhc8Qzu
 sqshHcUSWJ5D1QXQSbGlCJZKv8XhrDUyaYL5oIeIC3Dv/V93Z2ipRuiISOexLYYMrOFMXNuIvSV
 ougDPW/raVf3cAtjLEBFaCL2r5cqm7YARdj8750NozO0OpUfIAOkJ9GTWCVUOqO38pMbbElb37M
 0zsH4Nw/RV4REkizCmXkOFm2exoZ3Df4MMURjv7PRgGtovsru7Vji0X1RDBLUyelH2tYXgSyLjc
 TITTixAs
X-Authority-Analysis: v=2.4 cv=A8ZsP7WG c=1 sm=1 tr=0 ts=68ac45dc cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=D2vmMFFZVfhwLoqiP8IA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_05,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508230021
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSBhbmQgdGhlCnVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIG5vdCBzZXQsIHRoZW4gcmVhZCB0aGUg
a2V5cyBmcm9tIHRoZSBQS1MKa2V5c3RvcmUgYXMgd2VsbCBmcm9tIEVMRiBOb3RlLCBhbmQgYWRk
IHRoZW0gaW50byB0aGUgZGIuCk90aGVyd2lzZSwgaXQgb25seSByZWFkcyB0aGUgc3RhdGljIGtl
eXMgZnJvbSB0aGUgRUxGIE5vdGUgYW5kCmFkZHMgdGhlbSBpbnRvIHRoZSBkYi4KClNpZ25lZC1v
ZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3
ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6
IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvY29t
bWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyB8IDE0ICsrKysrKysrKysrLS0tCiAxIGZp
bGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyBiL2dydWItY29y
ZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jCmluZGV4IDgzZTk3ODE0YS4uNWRh
NjAzZWI2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5k
ZWRzaWcuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcu
YwpAQCAtMTE1NCw5ICsxMTU0LDE3IEBAIGJ1aWxkX3Brc19rZXlzdG9yZSAodm9pZCkKICAgaWYg
KGVyciAhPSBHUlVCX0VSUl9OT05FKQogICAgIGdydWJfcHJpbnRmICgid2FybmluZzogZGJ4IGxp
c3QgbWlnaHQgbm90IGJlIGZ1bGx5IHBvcHVsYXRlZFxuIik7CiAKLSAgZXJyID0gY3JlYXRlX2Ri
X2xpc3QgKCk7Ci0gIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKLSAgICBncnViX3ByaW50ZiAo
Indhcm5pbmc6IGRiIGxpc3QgbWlnaHQgbm90IGJlIGZ1bGx5IHBvcHVsYXRlZFxuIik7CisgIGlm
IChncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tleXMgPT0gdHJ1ZSkKKyAgICBncnViX2Rw
cmludGYgKCJhcHBlbmRlZHNpZyIsICJkYiB2YXJpYWJsZSBpcyBub3QgYXZhaWxhYmxlIGF0IFBL
UyBhbmQgIgorICAgICAgICAgICAgICAgICAgInVzaW5nIGEgc3RhdGljIGtleXMgYXMgYSBkZWZh
dWx0IGtleSBpbiBkYiBsaXN0XG4iKTsKKworICBidWlsZF9zdGF0aWNfZGJfbGlzdCAoKTsKKyAg
aWYgKGdydWJfcGtzX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cyA9PSBmYWxzZSkKKyAgICB7Cisg
ICAgICBlcnIgPSBjcmVhdGVfZGJfbGlzdCAoKTsKKyAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJf
Tk9ORSkKKyAgICAgICAgZ3J1Yl9wcmludGYgKCJ3YXJuaW5nOiBkYiBsaXN0IG1pZ2h0IG5vdCBi
ZSBmdWxseSBwb3B1bGF0ZWRcbiIpOworICAgIH0KIAogICBncnViX3Brc19mcmVlX2tleXN0b3Jl
ICgpOwogICBncnViX2RwcmludGYgKCJhcHBlbmRlZHNpZyIsICJ0aGUgZGIgbGlzdCBub3cgaGFz
ICV1IGtleXNcbiIKLS0gCjIuMzkuNSAoQXBwbGUgR2l0LTE1NCkKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
