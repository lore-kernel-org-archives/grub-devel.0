Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 15F31CAC5B0
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 17:49:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4jg7-00027w-S5; Fri, 03 Oct 2025 13:34:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4jft-0001tW-IW
 for grub-devel@gnu.org; Fri, 03 Oct 2025 13:34:33 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4jfi-0003kk-5Y
 for grub-devel@gnu.org; Fri, 03 Oct 2025 13:34:32 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 593A5vwn021623;
 Fri, 3 Oct 2025 17:34:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=rZUOPC
 NFc9VK5Aaz5cYuP8DFyoNz5CzQgdhkKZ4alg8=; b=ZKZPzNl6m2COiJ2I2o2T6f
 iFyvUNY1BUrOa4M9g1AbwEpmBh3lFQXtdLxCAKlbFMTr+0qt0yk9pIjq0ZIJrjjE
 T9QNp4FzeNWjalrr21UVwM1SXTdmFzK3n3zBtrIoRlR34lE+yZj5isJqlB/mSTxh
 7limrbTbtHa+VjrHdsw4UxXWV1RI8lJF9+wkjn4hXAY4tSkpZ4HzZBTWBLUYkGrT
 gstLRus+S2IzEy39EYP+cC12BKv5me3gpqKU6+IHXcQt/OW94Vmc1N73fBPK/220
 1kWqPByzBiv5xDcLEIPCDUAoZZlIYEejqg1Ws4+vFNzsv6xifhDv1kxcZZ2gC9Qw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7jx37rj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 03 Oct 2025 17:34:06 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 593FXOIH024191;
 Fri, 3 Oct 2025 17:34:05 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evy1krn4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 03 Oct 2025 17:34:05 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 593HY1BS54133216
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 3 Oct 2025 17:34:02 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D113C20049;
 Fri,  3 Oct 2025 17:34:01 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3DC0920040;
 Fri,  3 Oct 2025 17:33:59 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.213.155])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  3 Oct 2025 17:33:59 +0000 (GMT)
To: grub-devel@gnu.org
Subject: [PATCH v17 12/20] appended signatures: Introducing key management
 environment variable
Date: Fri,  3 Oct 2025 23:00:58 +0530
Message-ID: <20251003173108.8449-13-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251003173108.8449-1-sudhakar@linux.ibm.com>
References: <20251003173108.8449-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfX1j1zRgP0Rfaa
 iHbDDlSKBbx9pnMh6FBubbr2t9d7K+/md4zZ83ldIO+TbKmmRtHBKnDnNPbm+IWhYFNCOPFgQuR
 B6WERBbYrwtMcjv3oGbzUfEqYPKb/MQEnX+El3CIbchvuo4YRxdOQYdDEf9DT7oJxKPPkk2PnUF
 GtKDaP5UxNA1iCEhZL42a9wxtKPfg6yerF6Vh0bOQMP8F0YQ9rabCnpgtmvrGmzVq5LxubZsDXq
 cxsB5bzUlHv9Z7wuSbwyb9YeEb1lcYSmr8UbT3rD7P6Fmyr0eGI1xIHNCrW7yAon/UYdZys4xBj
 2m4dZ6XkT07hGNJ3BxZdBiwcu0/EnAjb5y1vsZmW9Ht3IamVwbqM25CKdpdwZvXPrKem4jCf+oX
 9UoZ9qdCNVH6rY+fltNeabSJxrBQZA==
X-Proofpoint-ORIG-GUID: FBaXVzqpk2r2QHPkMeQsrGSYXNkmwKHu
X-Proofpoint-GUID: FBaXVzqpk2r2QHPkMeQsrGSYXNkmwKHu
X-Authority-Analysis: v=2.4 cv=GdUaXAXL c=1 sm=1 tr=0 ts=68e0090e cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=hM-qc2-TD7a3hkgY6ugA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-03_05,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 spamscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270025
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
From: Sudhakar Kuppusamy via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW50cm9kdWNpbmcgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZSBrZXkgbWFuYWdlbWVudCBlbnZpcm9u
bWVudCB2YXJpYWJsZS4gSXQgaXMKYXV0b21hdGljYWxseSBzZXQgdG8gZWl0aGVyICJzdGF0aWMi
IG9yICJkeW5hbWljIiBiYXNlZCBvbiB0aGUgUGxhdGZvcm0gS2V5U3RvcmUuCgoic3RhdGljIjog
RW5mb3JjZSBzdGF0aWMga2V5IG1hbmFnZW1lbnQgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4gVGhp
cyBpcyB0aGUKICAgICAgICAgIGRlZmF1bHQuIFdoZW4gdGhlIEdSVUIgaXMgbG9ja2VkIGRvd24s
IHVzZXIgY2Fubm90IGNoYW5nZSB0aGUgdmFsdWUKICAgICAgICAgIGJ5IHNldHRpbmcgdGhlIGFw
cGVuZGVkc2lnX2tleV9tZ210IHZhcmlhYmxlIGJhY2sgdG8gImR5bmFtaWMiLgoKImR5bmFtaWMi
OiBFbmZvcmNlIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4g
V2hlbiB0aGUgR1JVQgogICAgICAgICAgIGlzIGxvY2tlZCBkb3duLCB1c2VyIGNhbm5vdCBjaGFu
Z2UgdGhlIHZhbHVlIGJ5IHNldHRpbmcgdGhlCiAgICAgICAgICAgYXBwZW5kZWRzaWdfa2V5X21n
bXQgdmFyaWFibGUgYmFjayB0byAic3RhdGljIi4KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1
cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91
aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFu
aWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmMgfCA3NSArKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQs
IDc1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5k
ZWRzaWcvYXBwZW5kZWRzaWcuYyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5jCmluZGV4IGU1M2VmZDJkYS4uY2E1NGM5MGZhIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYworKysgYi9ncnViLWNvcmUvY29t
bWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwpAQCAtMzMsNiArMzMsNyBAQAogI2luY2x1
ZGUgPGxpYnRhc24xLmg+CiAjaW5jbHVkZSA8Z3J1Yi9lbnYuaD4KICNpbmNsdWRlIDxncnViL2xv
Y2tkb3duLmg+CisjaW5jbHVkZSA8Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0
b3JlLmg+CiAKICNpbmNsdWRlICJhcHBlbmRlZHNpZy5oIgogCkBAIC05NCw2ICs5NSwxNiBAQCBz
dGF0aWMgc2JfZGF0YWJhc2VfdCBkYiA9IHsuY2VydHMgPSBOVUxMLCAuY2VydF9lbnRyaWVzID0g
MH07CiAgKi8KIHN0YXRpYyBib29sIGNoZWNrX3NpZ3MgPSBmYWxzZTsKIAorLyoKKyAqIGFwcGVu
ZF9rZXlfbWdtdDogS2V5IE1hbmFnZW1lbnQgTW9kZXMKKyAqIEZhbHNlOiBTdGF0aWMga2V5IG1h
bmFnZW1lbnQgKHVzZSBidWlsdC1pbiBLZXlzKS4gVGhpcyBpcyBkZWZhdWx0LgorICogVHJ1ZTog
RHluYW1pYyBrZXkgbWFuYWdlbWVudCAodXNlIFBsYXRmb3JtIEtleVNvdHJlKS4KKyAqLworc3Rh
dGljIGJvb2wgYXBwZW5kX2tleV9tZ210ID0gZmFsc2U7CisKKy8qIFBsYXRmb3JtIEtleVN0b3Jl
IGRiIGFuZCBkYnguICovCitzdGF0aWMgZ3J1Yl9wa3NfdCAqcGtzX2tleXN0b3JlOworCiBzdGF0
aWMgZ3J1Yl9zc2l6ZV90CiBwc2V1ZG9fcmVhZCAoc3RydWN0IGdydWJfZmlsZSAqZmlsZSwgY2hh
ciAqYnVmLCBncnViX3NpemVfdCBsZW4pCiB7CkBAIC00NjksNiArNDgwLDQ2IEBAIGdydWJfZW52
X3dyaXRlX3NlYyAoc3RydWN0IGdydWJfZW52X3ZhciAqdmFyIF9fYXR0cmlidXRlX18gKCh1bnVz
ZWQpKSwgY29uc3QgY2hhCiAgIHJldHVybiByZXQ7CiB9CiAKK3N0YXRpYyBjb25zdCBjaGFyICoK
K2dydWJfZW52X3JlYWRfa2V5X21nbXQgKHN0cnVjdCBncnViX2Vudl92YXIgKnZhciBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCisgICAgICAgICAgICAgICAgICAgICAgICBjb25zdCBjaGFyICp2
YWwgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQoreworICBpZiAoYXBwZW5kX2tleV9tZ210ID09
IHRydWUpCisgICAgcmV0dXJuICJkeW5hbWljIjsKKworICByZXR1cm4gInN0YXRpYyI7Cit9CisK
K3N0YXRpYyBjaGFyICoKK2dydWJfZW52X3dyaXRlX2tleV9tZ210IChzdHJ1Y3QgZ3J1Yl9lbnZf
dmFyICp2YXIgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCBjb25zdCBjaGFyICp2YWwpCit7Cisg
IGNoYXIgKnJldDsKKworICAvKgorICAgKiBEbyBub3QgYWxsb3cgdGhlIHZhbHVlIHRvIGJlIGNo
YW5nZWQgaWYgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBpcyBlbmFibGVkCisgICAqIChjaGVja19z
aWdzIGlzIHNldCB0byB0cnVlKSBhbmQgR1JVQiBpcyBsb2NrZWQgZG93bi4KKyAgICovCisgIGlm
IChjaGVja19zaWdzID09IHRydWUgJiYgZ3J1Yl9pc19sb2NrZG93biAoKSA9PSBHUlVCX0xPQ0tE
T1dOX0VOQUJMRUQpCisgICAgeworICAgICAgcmV0ID0gZ3J1Yl9zdHJkdXAgKGdydWJfZW52X3Jl
YWRfa2V5X21nbXQgKE5VTEwsIE5VTEwpKTsKKyAgICAgIGlmIChyZXQgPT0gTlVMTCkKKyAgICAg
ICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiBtZW1vcnkiKTsK
KworICAgICAgcmV0dXJuIHJldDsKKyAgICB9CisKKyAgaWYgKGdydWJfc3RyY21wICh2YWwsICJk
eW5hbWljIikgPT0gMCkKKyAgICBhcHBlbmRfa2V5X21nbXQgPSB0cnVlOworICBlbHNlIGlmIChn
cnViX3N0cmNtcCAodmFsLCAic3RhdGljIikgPT0gMCkKKyAgICBhcHBlbmRfa2V5X21nbXQgPSBm
YWxzZTsKKworICByZXQgPSBncnViX3N0cmR1cCAoZ3J1Yl9lbnZfcmVhZF9rZXlfbWdtdCAoTlVM
TCwgTlVMTCkpOworICBpZiAocmV0ID09IE5VTEwpCisgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
T1VUX09GX01FTU9SWSwgIm91dCBvZiBtZW1vcnkiKTsKKworICByZXR1cm4gcmV0OworfQorCiBz
dGF0aWMgZ3J1Yl9lcnJfdAogYXBwZW5kZWRzaWdfaW5pdCAoZ3J1Yl9maWxlX3QgaW8gX19hdHRy
aWJ1dGVfXyAoKHVudXNlZCkpLCBlbnVtIGdydWJfZmlsZV90eXBlIHR5cGUsCiAgICAgICAgICAg
ICAgICAgICB2b2lkICoqY29udGV4dCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksIGVudW0gZ3J1
Yl92ZXJpZnlfZmxhZ3MgKmZsYWdzKQpAQCAtNTQwLDYgKzU5MSwxMSBAQCBHUlVCX01PRF9JTklU
IChhcHBlbmRlZHNpZykKICAgaWYgKGdydWJfaXNfbG9ja2Rvd24gKCkgPT0gR1JVQl9MT0NLRE9X
Tl9FTkFCTEVEKQogICAgIGNoZWNrX3NpZ3MgPSB0cnVlOwogCisgIC8qIElmIFBLUyBrZXlzdG9y
ZSBpcyBhdmFpbGFibGUsIHVzZSBkeW5hbWljIGtleSBtYW5hZ2VtZW50LiAqLworICBwa3Nfa2V5
c3RvcmUgPSBncnViX3Brc19nZXRfa2V5c3RvcmUgKCk7CisgIGlmIChwa3Nfa2V5c3RvcmUgIT0g
TlVMTCkKKyAgICBhcHBlbmRfa2V5X21nbXQgPSB0cnVlOworCiAgIC8qCiAgICAqIFRoaXMgaXMg
YXBwZW5kZWQgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBlbnZpcm9ubWVudCB2YXJpYWJsZS4gSXQg
aXMKICAgICogYXV0b21hdGljYWxseSBzZXQgdG8gZWl0aGVyICJubyIgb3IgInllcyIgYmFzZWQg
b24gdGhlIOKAmWlibSxzZWN1cmUtYm9vdOKAmQpAQCAtNTU0LDYgKzYxMCwyMyBAQCBHUlVCX01P
RF9JTklUIChhcHBlbmRlZHNpZykKICAgZ3J1Yl9yZWdpc3Rlcl92YXJpYWJsZV9ob29rICgiY2hl
Y2tfYXBwZW5kZWRfc2lnbmF0dXJlcyIsIGdydWJfZW52X3JlYWRfc2VjLCBncnViX2Vudl93cml0
ZV9zZWMpOwogICBncnViX2Vudl9leHBvcnQgKCJjaGVja19hcHBlbmRlZF9zaWduYXR1cmVzIik7
CiAKKyAgLyoKKyAgICogVGhpcyBpcyBhcHBlbmRlZCBzaWduYXR1cmUga2V5IG1hbmFnZW1lbnQg
ZW52aXJvbm1lbnQgdmFyaWFibGUuIEl0IGlzCisgICAqIGF1dG9tYXRpY2FsbHkgc2V0IHRvIGVp
dGhlciAic3RhdGljIiBvciAiZHluYW1pYyIgYmFzZWQgb24gdGhlCisgICAqIFBsYXRmb3JtIEtl
eVN0b3JlLgorICAgKgorICAgKiAic3RhdGljIjogRW5mb3JjZSBzdGF0aWMga2V5IG1hbmFnZW1l
bnQgc2lnbmF0dXJlIHZlcmlmaWNhdGlvbi4gVGhpcyBpcworICAgKiAgICAgICAgICAgdGhlIGRl
ZmF1bHQuIFdoZW4gdGhlIEdSVUIgaXMgbG9ja2VkIGRvd24sIHVzZXIgY2Fubm90IGNoYW5nZQor
ICAgKiAgICAgICAgICAgdGhlIHZhbHVlIGJ5IHNldHRpbmcgdGhlIGFwcGVuZGVkc2lnX2tleV9t
Z210IHZhcmlhYmxlIGJhY2sgdG8KKyAgICogICAgICAgICAgICJkeW5hbWljIi4KKyAgICoKKyAg
ICogImR5bmFtaWMiOiBFbmZvcmNlIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgc2lnbmF0dXJlIHZl
cmlmaWNhdGlvbi4gV2hlbiB0aGUKKyAgICogICAgICAgICAgICBHUlVCIGlzIGxvY2tlZCBkb3du
LCB1c2VyIGNhbm5vdCBjaGFuZ2UgdGhlIHZhbHVlIGJ5IHNldHRpbmcgdGhlCisgICAqICAgICAg
ICAgICAgYXBwZW5kZWRzaWdfa2V5X21nbXQgdmFyaWFibGUgYmFjayB0byAic3RhdGljIi4KKyAg
ICovCisgIGdydWJfcmVnaXN0ZXJfdmFyaWFibGVfaG9vayAoImFwcGVuZGVkc2lnX2tleV9tZ210
IiwgZ3J1Yl9lbnZfcmVhZF9rZXlfbWdtdCwgZ3J1Yl9lbnZfd3JpdGVfa2V5X21nbXQpOworICBn
cnViX2Vudl9leHBvcnQgKCJhcHBlbmRlZHNpZ19rZXlfbWdtdCIpOworCiAgIHJjID0gZ3J1Yl9h
c24xX2luaXQgKCk7CiAgIGlmIChyYyAhPSBBU04xX1NVQ0NFU1MpCiAgICAgZ3J1Yl9mYXRhbCAo
ImVycm9yIGluaXRpbmcgQVNOLjEgZGF0YSBzdHJ1Y3R1cmVzOiAlZDogJXNcbiIsIHJjLCBhc24x
X3N0cmVycm9yIChyYykpOwpAQCAtNTc3LDUgKzY1MCw3IEBAIEdSVUJfTU9EX0ZJTkkgKGFwcGVu
ZGVkc2lnKQogICBmcmVlX2RiX2xpc3QgKCk7CiAgIGdydWJfcmVnaXN0ZXJfdmFyaWFibGVfaG9v
ayAoImNoZWNrX2FwcGVuZGVkX3NpZ25hdHVyZXMiLCBOVUxMLCBOVUxMKTsKICAgZ3J1Yl9lbnZf
dW5zZXQgKCJjaGVja19hcHBlbmRlZF9zaWduYXR1cmVzIik7CisgIGdydWJfcmVnaXN0ZXJfdmFy
aWFibGVfaG9vayAoImFwcGVuZGVkc2lnX2tleV9tZ210IiwgTlVMTCwgTlVMTCk7CisgIGdydWJf
ZW52X3Vuc2V0ICgiYXBwZW5kZWRzaWdfa2V5X21nbXQiKTsKICAgZ3J1Yl92ZXJpZmllcl91bnJl
Z2lzdGVyICgmZ3J1Yl9hcHBlbmRlZHNpZ192ZXJpZmllcik7CiB9Ci0tIAoyLjUwLjEgKEFwcGxl
IEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
