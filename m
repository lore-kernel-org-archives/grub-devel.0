Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4363CCAC593
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 11:06:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uy710-0005a2-30; Mon, 15 Sep 2025 07:05:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uy70s-0005Vt-OF
 for grub-devel@gnu.org; Mon, 15 Sep 2025 07:04:50 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uy70g-0004qg-Tt
 for grub-devel@gnu.org; Mon, 15 Sep 2025 07:04:50 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58F9Ow0C018083;
 Mon, 15 Sep 2025 11:04:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=uFNZOgroOs45D8R/U
 Ho+gSGnL8WSgVo3c+huEv6gOAQ=; b=toEpqA78hVAW66Dxc0ATPolEoZVr1zrI+
 u/CTOAt8zusRopjiHyKDwOW9LcuIGknuBJsJb/yRxOzj3rDuXf8F6pC7oWISWcIt
 Tg/ehp9kMoafUyDYyZc/IzOyaFf0oPG9+FRqm2UJDE1XIkUgC/azWPmEF7LGmLkQ
 u5neBHlMXlk/8UB6MguausYDgUGU7Xa+qyI2R7L2qY8WpJGetRhBkoozjDKXJ7Um
 ojTQr6l7WgkEu5oXBox6Ig8ZgLUXI42+OBB/uPSaKHCx1ZTQ+/KxPlkyzzVHC9JN
 SKmfLV+t2qyr1l5QSGZ746Bo4TsyENIytFZsOYhUSlrsg3XQaYtCw==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 496g530fs4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:04:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58F9IMLF008987;
 Mon, 15 Sep 2025 11:04:30 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 495nn35qu5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 11:04:30 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58FB4QBh51052844
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 15 Sep 2025 11:04:26 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 872CC20043;
 Mon, 15 Sep 2025 11:04:26 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4A30C20040;
 Mon, 15 Sep 2025 11:04:23 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.79.204.18])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 15 Sep 2025 11:04:23 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v11 17/22] appended signatures: Read default db keys from the
 ELF Note
Date: Mon, 15 Sep 2025 16:31:24 +0530
Message-Id: <20250915110129.20898-18-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250915110129.20898-1-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: p4T9JkapmBlP275rDRYIVqzeQPGRt27z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE1MDA4NiBTYWx0ZWRfX7VIdxj9N5uDB
 P8omuSji9r4I+4N5A2TMTD9euvgyZWvFtICF2PzJkM8aHsfWWCFWAO2ywpV+8chHpmyONNYjDP+
 0yqpBUFxulXVPayw9dVEKpjwzn1/PazeXSKJ2Aq/VPZQkAzxmK9oOdiYLW5Wh63V/Z//ailt56z
 +jLwLjGHX8UpT2zHyhgPkVE7jZHqHIHiGB9BUB1jLeIFZq7mIwXS8UEjRGriOaFoBH2u+8uC1GM
 0H4UPe+/6dclsp1SmMvyPJwe1eQpugywnU/vEAmqQOAbi7Te4NH9rroaHfyh4AiC0Q6tFmcJ6yx
 iwMnZdrn++fJk4E2xsUAuz9XWF/l9ugC9pNkSR9fjaG/AOTl6OB02ezTowj3JMKm5iZr602BBEb
 goP3kVHU
X-Proofpoint-ORIG-GUID: p4T9JkapmBlP275rDRYIVqzeQPGRt27z
X-Authority-Analysis: v=2.4 cv=UJ7dHDfy c=1 sm=1 tr=0 ts=68c7f2bf cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=Asv3Fhbr6dZU-NGH6KsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-15_04,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 suspectscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509150086
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
ZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwppbmRleCA1ZWFlNTYyMzcuLjQ1MDc1OTkxZSAx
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
ZWRzaWciLCAidGhlIGRiIGxpc3Qgbm93IGhhcyAldSBrZXlzXG4iCi0tIAoyLjM5LjUgKEFwcGxl
IEdpdC0xNTQpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
