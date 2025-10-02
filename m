Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6CFA0CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 16:52:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4MUu-0004Gp-Qb; Thu, 02 Oct 2025 12:49:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MUp-0004Fu-G6
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:49:35 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v4MUi-0004fB-DP
 for grub-devel@gnu.org; Thu, 02 Oct 2025 12:49:35 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592D7W8j007814;
 Thu, 2 Oct 2025 16:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=kOtVfbAi66tq+BcCb
 w5Y9WgXs3hlrFg4g4iviEUABzU=; b=p2qN+0ZyOpIYCSpDPY6Mj6xDZgw2bhzz5
 Qb8tbbud90ZhtDtKcNgp0653dVs5w9xMmDCT5Qm1JF9PbI2AQKwIXG9WNspnzSBE
 N58dJgy+0j4R4MxDFt8+2hkhvAC0B1CI9ad4rZvbFb2MNTLU4Z16HPwak1KvIeSO
 ryha+wChMBS3TPxib541kBLP0Ohi33kpM3EBgIaal0jx9a681B41VlckviCdzaUH
 U41QiTfaNhwoH7b3htMDCToqVCCVlmxgGYcuuUw4SKFrrsEVKrHx/ndOR+QgwNUF
 gRQO5XcTWBfGfgiDLAmtILPUSiUKM1UcqeKApiDCh5D1wFaYXRaZQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e7n86mur-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:49:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 592E9ulp001577;
 Thu, 2 Oct 2025 16:49:19 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evfjemn9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 16:49:19 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592GnFkf57344480
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 16:49:16 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D728620040;
 Thu,  2 Oct 2025 16:49:15 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A38102004B;
 Thu,  2 Oct 2025 16:49:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.77])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 16:49:11 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v15 09/20] powerpc_ieee1275: Enter lockdown based on /ibm,
 secure-boot
Date: Thu,  2 Oct 2025 22:15:22 +0530
Message-ID: <20251002164535.65728-10-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20251002164535.65728-1-sudhakar@linux.ibm.com>
References: <20251002164535.65728-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: KuhYBfV85Mq9gNT2SRI3B9c8ubB3EXzH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAyNSBTYWx0ZWRfXy9UKYWPCfIiv
 femOdKCOgxYu2P3DjwdmxTz/hFCTvkVO0DOzt8Qg7VE4Cr8mPQHDJnimxQwp03iHQr3jlbciwJD
 1o+7erbyoXi4jRBJ90FybNFeWj2Dz7h80BVeQsPcv4tDhB0d/6FN0Tp2XB9WWkMQZEGLDjCwCT+
 UO6XTEUHYjdgRs3kljxySrCLxkCf82N75A+spM175vcJzrg1lvp2tu4+YZqgx6inC1DSamOj1vt
 HHhqpUXRyGasBOnKtZRXX+4RQgfZzTCxNftgJ/1KqfLZF6QZVm/Z4HdfrUDsQ2wNLR4BKlE8JSO
 a0dgrvsRZte06Tx6M2Q4rR+fGWyGAJMe1pgAGLnvn4phCUyCmMEeoBKesVuuy6ZYqGezyUJK1T2
 tUcmVCXIf2ZdNqaS36DhMqnii0rIKw==
X-Proofpoint-GUID: KuhYBfV85Mq9gNT2SRI3B9c8ubB3EXzH
X-Authority-Analysis: v=2.4 cv=T7qBjvKQ c=1 sm=1 tr=0 ts=68dead10 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=x6icFKpwvdMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=BlRlUMKLR4rfvJ7WqM8A:9 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_06,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 clxscore=1015 suspectscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270025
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

UmVhZCBzZWN1cmUgYm9vdCBtb2RlIGZyb20gJ2libSxzZWN1cmUtYm9vdCcgcHJvcGVydHkgYW5k
IGlmIHRoZSBzZWN1cmUgYm9vdAptb2RlIGlzIHNldCB0byAyIChlbmZvcmNlKSwgZW50ZXIgbG9j
a2Rvd24uIEVsc2UgaXQgaXMgY29uc2lkZXJlZCBhcyBkaXNhYmxlZC4KVGhlcmUgYXJlIHRocmVl
IHNlY3VyZSBib290IG1vZGVzLiBUaGV5IGFyZQoKMCAtIGRpc2FibGVkCiAgICAgTm8gc2lnbmF0
dXJlIHZlcmlmaWNhdGlvbiBpcyBwZXJmb3JtZWQuIFRoaXMgaXMgdGhlIGRlZmF1bHQuCjEgLSBh
dWRpdAogICAgIFNpZ25hdHVyZSB2ZXJpZmljYXRpb24gaXMgcGVyZm9ybWVkIGFuZCBpZiBzaWdu
YXR1cmUgdmVyaWZpY2F0aW9uIGZhaWxzLAogICAgIHBvc3QgdGhlIGVycm9ycyBhbmQgYWxsb3cg
dGhlIGJvb3QgdG8gY29udGludWUuCjIgLSBlbmZvcmNlCiAgICAgTG9ja2Rvd24gdGhlIEdSVUIu
IFNpZ25hdHVyZSB2ZXJpZmljYXRpb24gaXMgcGVyZm9ybWVkIGFuZCBpZiBzaWduYXR1cmUKICAg
ICB2ZXJpZmljYXRpb24gZmFpbHMsIHBvc3QgdGhlIGVycm9ycyBhbmQgc3RvcCB0aGUgYm9vdC4K
Ck5vdywgb25seSBzdXBwb3J0IGRpc2FibGVkIGFuZCBlbmZvcmNlLgoKU2lnbmVkLW9mZi1ieTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1
cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJn
ZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxh
dm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICAgIHwgIDIg
Ky0KIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICB8ICAxICsKIGdydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYyB8IDU0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysK
IGluY2x1ZGUvZ3J1Yi9sb2NrZG93bi5oICAgICAgICB8ICAzICstCiA0IGZpbGVzIGNoYW5nZWQs
IDU4IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnVi
LnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAzNzI5N2ZjMmMuLjFjMzNiNDRlMiAxMDA2NDQK
LS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTkxNDQsNyArOTE0
NCw3IEBAIHBsYXRmb3Jtcy4KIEBzZWN0aW9uIExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNl
Y3VyZSBzZXR1cAogCiBUaGUgR1JVQiBjYW4gYmUgbG9ja2VkIGRvd24gd2hlbiBib290ZWQgb24g
YSBzZWN1cmUgYm9vdCBlbnZpcm9ubWVudCwgZm9yIGV4YW1wbGUKLWlmIHRoZSBVRUZJIHNlY3Vy
ZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9ja2VkIGRvd24gY29uZmlndXJhdGlvbiwgdGhlIEdS
VUIgd2lsbAoraWYgVUVGSSBvciBQb3dlciBzZWN1cmUgYm9vdCBpcyBlbmFibGVkLiBPbiBhIGxv
Y2tlZCBkb3duIGNvbmZpZ3VyYXRpb24sIHRoZSBHUlVCIHdpbGwKIGJlIHJlc3RyaWN0ZWQgYW5k
IHNvbWUgb3BlcmF0aW9ucy9jb21tYW5kcyBjYW5ub3QgYmUgZXhlY3V0ZWQuIFRoaXMgYWxzbyBp
bmNsdWRlcwogbGltaXRpbmcgd2hpY2ggZmlsZXN5c3RlbXMgYXJlIHN1cHBvcnRlZCB0byB0aG9z
ZSB0aG91Z2h0IHRvIGJlIG1vcmUgcm9idXN0IGFuZAogd2lkZWx5IHVzZWQgd2l0aGluIEdSVUIu
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFr
ZWZpbGUuY29yZS5kZWYKaW5kZXggMGZjZjY3ZjlkLi44ZTM5Mjk3MTAgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKQEAgLTMzMyw2ICszMzMsNyBAQCBrZXJuZWwgPSB7CiAgIHBvd2VycGNfaWVlZTEyNzUgPSBr
ZXJuL3Bvd2VycGMvY2FjaGUuUzsKICAgcG93ZXJwY19pZWVlMTI3NSA9IGtlcm4vcG93ZXJwYy9k
bC5jOwogICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2NvbXBpbGVyLXJ0LlM7Cisg
IHBvd2VycGNfaWVlZTEyNzUgPSBrZXJuL2xvY2tkb3duLmM7CiAKICAgc3BhcmM2NF9pZWVlMTI3
NSA9IGtlcm4vc3BhcmM2NC9jYWNoZS5TOwogICBzcGFyYzY0X2llZWUxMjc1ID0ga2Vybi9zcGFy
YzY0L2RsLmM7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgYi9n
cnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKaW5kZXggYTU1ODZmODViLi5hODFhMzZmNTcg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYworKysgYi9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9pbml0LmMKQEAgLTQ5LDYgKzQ5LDE0IEBACiAjaWYgZGVmaW5lZChf
X3Bvd2VycGNfXykgfHwgZGVmaW5lZChfX2kzODZfXykKICNpbmNsdWRlIDxncnViL2llZWUxMjc1
L2FsbG9jLmg+CiAjZW5kaWYKKyNpZiBkZWZpbmVkKF9fcG93ZXJwY19fKQorI2luY2x1ZGUgPGdy
dWIvbG9ja2Rvd24uaD4KKyNlbmRpZgorCisjaWZkZWYgX19wb3dlcnBjX18KKyNkZWZpbmUgR1JV
Ql9TQl9ESVNBQkxFRCAgICAgICAgKChncnViX3VpbnQzMl90KSAwKQorI2RlZmluZSBHUlVCX1NC
X0VORk9SQ0UgICAgICAgICAoKGdydWJfdWludDMyX3QpIDIpCisjZW5kaWYKIAogLyogVGhlIG1h
eGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5nIHRvIGNsYWltIGF0IGJvb3QuIE5vdCB1c2VkIGJ5
IHNwYXJjLiAqLwogI2lmZGVmIF9faTM4Nl9fCkBAIC05OTQsNyArMTAwMiw0OSBAQCBncnViX3Bh
cnNlX2NtZGxpbmUgKHZvaWQpCiAJfQogICAgIH0KIH0KKyNpZmRlZiBfX3Bvd2VycGNfXworc3Rh
dGljIHZvaWQKK2dydWJfaWVlZTEyNzVfZ2V0X3NlY3VyZV9ib290ICh2b2lkKQoreworICBncnVi
X2llZWUxMjc1X3BoYW5kbGVfdCByb290OworICBncnViX3VpbnQzMl90IHNiX21vZGUgPSBHUlVC
X1NCX0RJU0FCTEVEOworICBncnViX2ludDMyX3QgcmM7CisKKyAgcmMgPSBncnViX2llZWUxMjc1
X2ZpbmRkZXZpY2UgKCIvIiwgJnJvb3QpOworICBpZiAocmMgIT0gMCkKKyAgICB7CisgICAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dOX0RFVklDRSwgImNvdWxkbid0IGZpbmQgLyBub2Rl
Iik7CisgICAgICByZXR1cm47CisgICAgfQogCisgIHJjID0gZ3J1Yl9pZWVlMTI3NV9nZXRfaW50
ZWdlcl9wcm9wZXJ0eSAocm9vdCwgImlibSxzZWN1cmUtYm9vdCIsICZzYl9tb2RlLCBzaXplb2Yg
KHNiX21vZGUpLCAwKTsKKyAgaWYgKHJjICE9IDApCisgICAgeworICAgICAgZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfVU5LTk9XTl9ERVZJQ0UsICJjb3VsZG4ndCBleGFtaW5lIC9pYm0sc2VjdXJlLWJv
b3QgcHJvcGVydHkiKTsKKyAgICAgIHJldHVybjsKKyAgICB9CisgIC8qCisgICAqIFNlY3VyZSBC
b290IE1vZGU6CisgICAqIDAgLSBkaXNhYmxlZAorICAgKiAgICAgIE5vIHNpZ25hdHVyZSB2ZXJp
ZmljYXRpb24gaXMgcGVyZm9ybWVkLiBUaGlzIGlzIHRoZSBkZWZhdWx0LgorICAgKiAxIC0gYXVk
aXQKKyAgICogICAgICBTaWduYXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZCBhbmQgaWYg
c2lnbmF0dXJlIHZlcmlmaWNhdGlvbgorICAgKiAgICAgIGZhaWxzLCBwb3N0IHRoZSBlcnJvcnMg
YW5kIGFsbG93IHRoZSBib290IHRvIGNvbnRpbnVlLgorICAgKiAyIC0gZW5mb3JjZQorICAgKiAg
ICAgIExvY2tkb3duIHRoZSBHUlVCLiBTaWduYXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1l
ZCBhbmQgSWYKKyAgICogICAgICBzaWduYXR1cmUgdmVyaWZpY2F0aW9uIGZhaWxzLCBwb3N0IHRo
ZSBlcnJvcnMgYW5kIHN0b3AgdGhlIGJvb3QuCisgICAqCisgICAqIE5vdywgb25seSBzdXBwb3J0
IGRpc2FibGVkIGFuZCBlbmZvcmNlLgorICAgKi8KKyAgaWYgKHNiX21vZGUgPT0gR1JVQl9TQl9F
TkZPUkNFKQorICAgIHsKKyAgICAgIGdydWJfZHByaW50ZiAoImllZWUxMjc1IiwgIlNlY3VyZSBC
b290IEVuYWJsZWRcbiIpOworICAgICAgZ3J1Yl9sb2NrZG93biAoKTsKKyAgICB9CisgIGVsc2UK
KyAgICBncnViX2RwcmludGYgKCJpZWVlMTI3NSIsICJTZWN1cmUgQm9vdCBEaXNhYmxlZFxuIik7
Cit9CisjZW5kaWYgLyogX19wb3dlcnBjX18gKi8KIGdydWJfYWRkcl90IGdydWJfbW9kYmFzZTsK
IAogdm9pZApAQCAtMTAyMCw2ICsxMDcwLDEwIEBAIGdydWJfbWFjaGluZV9pbml0ICh2b2lkKQog
I2Vsc2UKICAgZ3J1Yl9pbnN0YWxsX2dldF90aW1lX21zIChncnViX3J0Y19nZXRfdGltZV9tcyk7
CiAjZW5kaWYKKworI2lmZGVmIF9fcG93ZXJwY19fCisgIGdydWJfaWVlZTEyNzVfZ2V0X3NlY3Vy
ZV9ib290ICgpOworI2VuZGlmCiB9CiAKIHZvaWQKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9s
b2NrZG93bi5oIGIvaW5jbHVkZS9ncnViL2xvY2tkb3duLmgKaW5kZXggNDA1MzFmYTgyLi5lYmZl
ZTRiZjAgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9sb2NrZG93bi5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9sb2NrZG93bi5oCkBAIC0yNCw3ICsyNCw4IEBACiAjZGVmaW5lIEdSVUJfTE9DS0RPV05f
RElTQUJMRUQgICAgICAgMAogI2RlZmluZSBHUlVCX0xPQ0tET1dOX0VOQUJMRUQgICAgICAgIDEK
IAotI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKKyNpZiBkZWZpbmVkKEdSVUJfTUFDSElORV9FRkkp
IHx8IFwKKyAgICAoZGVmaW5lZChfX3Bvd2VycGNfXykgJiYgZGVmaW5lZChHUlVCX01BQ0hJTkVf
SUVFRTEyNzUpKQogZXh0ZXJuIHZvaWQKIEVYUE9SVF9GVU5DIChncnViX2xvY2tkb3duKSAodm9p
ZCk7CiBleHRlcm4gaW50Ci0tIAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
