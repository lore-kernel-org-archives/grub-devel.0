Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 05518CAC5A7
	for <grub-devel@archiver.kernel.org>; Mon, 22 Sep 2025 09:36:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v0crv-0001Qf-M7; Mon, 22 Sep 2025 05:29:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v0crt-0001Q1-2n
 for grub-devel@gnu.org; Mon, 22 Sep 2025 05:29:57 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v0crp-0007Rq-JW
 for grub-devel@gnu.org; Mon, 22 Sep 2025 05:29:56 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58LLrRMx001530;
 Mon, 22 Sep 2025 09:29:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=SCNkX3is8ZmWGoR6Y
 /uc2W5XVnE+BQO/owURCEvdZZQ=; b=LwBVl3wDsR8vY3Ig9GgJ06LkJILRfKPf6
 0gjTZlDKZ0wQvYwhndKyG8eH6dG27G+CfyB1GpZfv3VyvTZT36e/QYmjcLY1s/gv
 i0MzAr9D2SMjQpoGXXj9P6lm0pfJ4tlfq/wCAhCv2ZkYqjf8TWyeLvDtQUEJG9w0
 QVOg1SWKnFsQfTtQYSxo1xTWWd7cqM/4QUYSGqpU47x1xnmqmb32ukD5Sb6WJCGx
 n9IQ4Yq4ovIEOP8OeFiFln9+xcOSixpQmNyPCVpdwzDfGfZ/kKbqVQTsYOZuh+yA
 E7sz2K+iezUYo7S8rk6ctcC+48zf7i89iNhq2dLFis9665VFSZ+fA==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 499hpq1t93-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 22 Sep 2025 09:29:51 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58M5ZWrl014253;
 Mon, 22 Sep 2025 09:29:50 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49a8tj57df-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 22 Sep 2025 09:29:50 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58M9TkPE30933354
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Sep 2025 09:29:46 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8BDF220043;
 Mon, 22 Sep 2025 09:29:46 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CAF0B2004B;
 Mon, 22 Sep 2025 09:29:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.218.27])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 22 Sep 2025 09:29:43 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v12 17/22] appended signatures: Read default db keys from the
 ELF Note
Date: Mon, 22 Sep 2025 14:57:58 +0530
Message-ID: <20250922092814.39630-18-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250922092814.39630-1-sudhakar@linux.ibm.com>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=FrEF/3rq c=1 sm=1 tr=0 ts=68d1170f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=Asv3Fhbr6dZU-NGH6KsA:9
X-Proofpoint-ORIG-GUID: RfBQojuklJH-ypr3yRKsn49bYQ9snmFV
X-Proofpoint-GUID: RfBQojuklJH-ypr3yRKsn49bYQ9snmFV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE5MDIyNCBTYWx0ZWRfX6Ev3wZfn78tz
 A2YxEEih5KnsRYYKQNXORzEPPnPd8iaOEcxAGW7/jwNP0DWrkXwtdOVTECwxtr2bHkhPr77cgG2
 Z1oHayfVXu/BksxIkpvdngl2xy9S/5KNDUBOGR7GNbR7OvLbz5FungUdvXbughRuOu3p+MzruJL
 jGDtAejIkjzmp0B83GuRpdwjujAPiSLeIYNiR7MJ8S9GfHJpgJEjsjTQoqemLFu5/JoToj0LEvb
 jdqvqzUS0hggR1S5MOhhHuatTdDuDmTsLMpwHhOlr7xaZz2sKs2Nhpjmkd+0wVaaOyyuCKqjxEP
 ev25+8VbZDrFM+nOYzB7bRZwBGZVDaAW8iCS/6gdWC6rwVQzapWnew0I4Mk9psAL7fBobVQA4M8
 Eo+deyQH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-22_01,2025-09-19_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 clxscore=1015 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509190224
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

SWYgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSBhbmQgdGhlCnVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhlbiByZWFkIHRoZSBzdGF0
aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKa2V5cyBmcm9tIHRoZSBHUlVCIEVMRiBOb3RlIGFuZCBh
ZGQgdGhlbSBpbnRvIHRoZSBkYiBsaXN0LgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVz
YW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9hcHBl
bmRlZHNpZy9hcHBlbmRlZHNpZy5jIHwgMTYgKysrKysrKysrKysrKy0tLQogMSBmaWxlIGNoYW5n
ZWQsIDEzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9ncnViLWNvcmUvY29tbWFu
ZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwppbmRleCA0NDQxMmE2MTQuLmZhOTdhNjQ0MCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMK
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKQEAgLTEx
MzUsOSArMTEzNSwxOSBAQCBjcmVhdGVfZGJzX2Zyb21fcGtzICh2b2lkKQogICBpZiAoZXJyICE9
IEdSVUJfRVJSX05PTkUpCiAgICAgZ3J1Yl9wcmludGYgKCJ3YXJuaW5nOiBkYnggbGlzdCBtaWdo
dCBub3QgYmUgZnVsbHkgcG9wdWxhdGVkXG4iKTsKIAotICBlcnIgPSBsb2FkX3BrczJkYiAoKTsK
LSAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQotICAgIGdydWJfcHJpbnRmICgid2FybmluZzog
ZGIgbGlzdCBtaWdodCBub3QgYmUgZnVsbHkgcG9wdWxhdGVkXG4iKTsKKyAgLyoKKyAgICogVGhl
IHN0YXRpYyBrZXlzIGZyb20gdGhlIEdSVUIgRUxGIE5vdGUgYXJlIHBvcHVsYXRlZCBpbiB0aGUg
ZGIgbGlzdAorICAgKiBpZiB1c2Vfc3RhdGljX2tleXMgZmFsZyBpcyBzZXQgdG8gdHJ1ZSB3aGVu
IHNlY3VyZSBib290IGlzIGVuYWJsZWQKKyAgICogd2l0aCBkeW5hbWljIGtleSBtYW5hZ2VtZW50
LgorICAgKi8KKyAgaWYgKHBrc19rZXlzdG9yZS0+dXNlX3N0YXRpY19rZXlzID09IHRydWUpCisg
ICAgbG9hZF9lbGYyZGIgKCk7CisgIGVsc2UKKyAgICB7CisgICAgICBlcnIgPSBsb2FkX3BrczJk
YiAoKTsKKyAgICAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICAgICAgZ3J1Yl9wcmlu
dGYgKCJ3YXJuaW5nOiBkYiBsaXN0IG1pZ2h0IG5vdCBiZSBmdWxseSBwb3B1bGF0ZWRcbiIpOwor
ICAgIH0KIAogICBncnViX3Brc190bXBfZnJlZSAoKTsKICAgZ3J1Yl9kcHJpbnRmICgiYXBwZW5k
ZWRzaWciLCAidGhlIGRiIGxpc3Qgbm93IGhhcyAldSBrZXlzXG4iCi0tIAoyLjUwLjEgKEFwcGxl
IEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
