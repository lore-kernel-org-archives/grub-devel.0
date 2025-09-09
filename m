Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B6AACAC583
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 11:49:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvwqU-0000Wl-4b; Tue, 09 Sep 2025 07:49:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvwpl-0007rQ-EI
 for grub-devel@gnu.org; Tue, 09 Sep 2025 07:48:30 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvwpd-0000xL-WE
 for grub-devel@gnu.org; Tue, 09 Sep 2025 07:48:24 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58983La3017978;
 Tue, 9 Sep 2025 11:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=yUmO0+KGsP2TQ7KxV
 5DbOKziN2+OPs0JLdefukhReA8=; b=CPInUWdfMYfHFN98GUlXxXmu6gpPW26Su
 dekAobRCTMuohMO4w9GMPBe2xXBFbf++4ZDzOH5+BTdC15S16NNkl1PMO4U7jeYN
 o3ZdCzZjPcKtpJumdFqxbE6YfqvVwlOm9rNrtdGbgDS8LqvTJc4djLcm+ewrWVT+
 naefGrHTcWvYdPTSjUtmUZGZMqf1pr2fz8aPjytQWH/mM4vJSz55Pogp17pSn6K+
 ZRLjPzc1V5GibATbhFnheYmGHzoeON9GwPP9kxG+fWppFUSNHAnRcfoBZWo2WQ6w
 KQ8l1oFQbN6GTo+pkY9GSKGHdBimv1yUNN+VzTPKoyJ6STY6UqS/w==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acqybtf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 11:48:10 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 589A6TgY010588;
 Tue, 9 Sep 2025 11:48:10 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4910smtudh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 11:48:10 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 589Bm6pB21889410
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 11:48:06 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5B99F20043;
 Tue,  9 Sep 2025 11:48:06 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3422020040;
 Tue,  9 Sep 2025 11:48:02 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.16.56])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Sep 2025 11:48:01 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v10 17/22] appended signatures: Read default db keys from the
 ELF Note
Date: Tue,  9 Sep 2025 17:15:25 +0530
Message-Id: <20250909114530.36863-18-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250909114530.36863-1-sudhakar@linux.ibm.com>
References: <20250909114530.36863-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: I2dBXalfnGMOf7fQRyQbXQy7THXFVPYw
X-Authority-Analysis: v=2.4 cv=Mp1S63ae c=1 sm=1 tr=0 ts=68c013fa cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=Asv3Fhbr6dZU-NGH6KsA:9
X-Proofpoint-ORIG-GUID: I2dBXalfnGMOf7fQRyQbXQy7THXFVPYw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAwMCBTYWx0ZWRfX/2cmf9Jey37Z
 opf+aii515Z1+ZIwlDnG0cDlAZHznFt75hT8s3XigULK4iQ9med0U3XAagJlxuiaSyT0VgX/AEQ
 IWS8tYm9zIA7Lcm3tPhcy1mQ4O4v5cadzGzFCGvIGo3tE2Fr7+RL30WpBqOAEac6+fHyWtfmoQq
 ynORnvDg6UcbIUoH3rqAWnRM0Ny2mkaHxrZP/nao7e2m/XHeXxL70Y+euG6ohmJlm7kBUTwAwk8
 Lty+vL493EdLO1xTfEjTsuX8iVKX/bTaA1xnad3dp6GdACEipQg9EpAF9vo0Mr4UaFyF35MDLyH
 aJbRHeJ8cA5by8BPc15R9+gedkxNslyw2PceefEbHDkU8zQNrOxQGvFXzzuKdeUpt3xsZQqa0HW
 HjE7x7XU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-09_01,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0
 adultscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060000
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

SWYgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSBhbmQgdGhlCnVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhlbiByZWFkIHRoZSBzdGF0
aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKa2V5cyBmcm9tIHRoZSBHUlVCIEVMRiBOb3RlIGFuZCBh
ZGQgdGhlbSBpbnRvIHRoZSBkYiBsaXN0LgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVz
YW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9hcHBl
bmRlZHNpZy9hcHBlbmRlZHNpZy5jIHwgMTYgKysrKysrKysrKysrKy0tLQogMSBmaWxlIGNoYW5n
ZWQsIDEzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9ncnViLWNvcmUvY29tbWFu
ZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwppbmRleCA5OGI5ZTQyZGIuLjQ3NmMyMjQxZCAx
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
