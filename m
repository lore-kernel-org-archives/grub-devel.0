Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45E39CAC583
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 11:48:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvwpR-0007Rt-A1; Tue, 09 Sep 2025 07:48:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvwpH-0007Ji-83
 for grub-devel@gnu.org; Tue, 09 Sep 2025 07:47:57 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uvwp3-0000qs-Mb
 for grub-devel@gnu.org; Tue, 09 Sep 2025 07:47:54 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5894Wrdf022057;
 Tue, 9 Sep 2025 11:47:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=JQvrXHWDcfNMtX1Qg
 mJaQ+TEoer46buzmz3lcWrZ8Sg=; b=HSe+0Ti/cuFyiNMX+t2/E/q28Qves+5eY
 uFWhMSnRgg3Ilk+ZwcexfuPsdpivlU1xsbXU5LuxhP3cnj+pAbSWYS7bQ9+quYYz
 1xUnmvBXvtQjA3lgXhK5vbtNSq47J8NTxbN3qczy5s2aaCE4n1fZ+B3NahQNqvPy
 RpLH1cK+wuf5uIpX1PCqWaMmR0pqT96uvUlrGIdp8nNj0vZVe2YefhaTp9O9vu3E
 nGTprgeq9oYURHK9uOlOxlklKcoXFrAWJflSawUfizNhDUorLMNMwRJB+n1u5xsz
 2rV1iv55LQB8GlyuDJ21t95k07hC+jYlOjhGztWPI48Yo/9mpnhjQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490cff7h22-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 11:47:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58996auP020465;
 Tue, 9 Sep 2025 11:47:12 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 490yp0u1v5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 11:47:12 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 589Bl9pQ45744636
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 11:47:09 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F0C5820043;
 Tue,  9 Sep 2025 11:47:08 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D6C6920040;
 Tue,  9 Sep 2025 11:47:03 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.16.56])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Sep 2025 11:47:03 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v10 09/22] powerpc_ieee1275: Enter lockdown based on /ibm,
 secure-boot
Date: Tue,  9 Sep 2025 17:15:17 +0530
Message-Id: <20250909114530.36863-10-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250909114530.36863-1-sudhakar@linux.ibm.com>
References: <20250909114530.36863-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: BZXgTQw-sdxRH3-fik8Pug_2-5zusAFo
X-Proofpoint-GUID: BZXgTQw-sdxRH3-fik8Pug_2-5zusAFo
X-Authority-Analysis: v=2.4 cv=EYDIQOmC c=1 sm=1 tr=0 ts=68c013c7 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=yJojWOMRYYMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=BlRlUMKLR4rfvJ7WqM8A:9 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAyMCBTYWx0ZWRfXxI05DzW52746
 9liJ++kheAgHMtG3Ri0jayRGLPrWGkKEcrU3Izj1juBvIZoXYONKl8N3FLbxqhQYn9B9bQ+5sOh
 UiKKsCoRj64B9AeeuZrQGjFKE11BvRktPemRZNsezoq+x4bDNOB6kPRbyVvaUTME8r0SBNsgDxG
 uWIjCyI/jZsfWhNpPt9ul/tZOCyGH53/aKcTyHbxP6cbYW8P0FMZGWLPPuA5U65WatPO0JDxm2n
 3S/fIQT69ZJeS/cTEPtQSYGtzIwo7fE1TgjWDGxhHtzcEqXqNsipHwAI8PMAFM+uhAy0rMwCnWm
 9WLg3HMgMNORpuagN8uD0ffcNPmv+VL2rScAOe+Th70JGBHkhX8uTmwoQcT386da+/xnuX61rvN
 akWWmp/a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-09_01,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060020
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

UmVhZCBzZWN1cmUgYm9vdCBtb2RlIGZyb20gJ2libSxzZWN1cmUtYm9vdCcgcHJvcGVydHkgYW5k
IGlmCnRoZSBzZWN1cmUgYm9vdCBtb2RlIGlzIGVuZm9yY2UsIGVudGVyIGxvY2tkb3duLiBFbHNl
IGl0IGlzCmNvbnNpZGVyZWQgYXMgZGlzYWJsZWQuIFRoZXJlIGFyZSB0aHJlZSBzZWN1cmUgYm9v
dCBtb2Rlcy4KVGhleSBhcmUKCjAgLSBkaXNhYmxlZAogICAgIE5vIHNpZ25hdHVyZSB2ZXJpZmlj
YXRpb24gaXMgcGVyZm9ybWVkLiBUaGlzIGlzIHRoZSBkZWZhdWx0LgoxIC0gYXVkaXQKICAgICBT
aWduYXR1cmUgdmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZCBhbmQgaWYgc2lnbmF0dXJlIHZlcmlm
aWNhdGlvbgogICAgIGZhaWxzLCBwb3N0IHRoZSBlcnJvcnMgYW5kIGFsbG93IHRoZSBib290IHRv
IGNvbnRpbnVlLgoyIC0gZW5mb3JjZQogICAgIExvY2tkb3duIHRoZSBHUlVCLiBTaWduYXR1cmUg
dmVyaWZpY2F0aW9uIGlzIHBlcmZvcm1lZCBhbmQKICAgICBJZiBzaWduYXR1cmUgdmVyaWZpY2F0
aW9uIGZhaWxzLCBwb3N0IHRoZSBlcnJvcnMgYW5kIHN0b3AgdGhlIGJvb3QuCgpOb3csIG9ubHkg
c3VwcG9ydCBkaXNhYmxlZCBhbmQgZW5mb3JjZS4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRl
bnMgPGRqYUBheHRlbnMubmV0PgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICAgICB8ICAyICstCiBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYgICAgfCAgMSArCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMgfCA1NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dy
dWIvbG9ja2Rvd24uaCAgICAgICAgfCAgMyArLQogNCBmaWxlcyBjaGFuZ2VkLCA1OCBpbnNlcnRp
b25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9j
cy9ncnViLnRleGkKaW5kZXggYmRiYzNiODJlLi4xNWYwODdmMjcgMTAwNjQ0Ci0tLSBhL2RvY3Mv
Z3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC04OTEyLDcgKzg5MTIsNyBAQCBwbGF0
Zm9ybXMuCiBAc2VjdGlvbiBMb2NrZG93biB3aGVuIGJvb3Rpbmcgb24gYSBzZWN1cmUgc2V0dXAK
IAogVGhlIEdSVUIgY2FuIGJlIGxvY2tlZCBkb3duIHdoZW4gYm9vdGVkIG9uIGEgc2VjdXJlIGJv
b3QgZW52aXJvbm1lbnQsIGZvciBleGFtcGxlCi1pZiB0aGUgVUVGSSBzZWN1cmUgYm9vdCBpcyBl
bmFibGVkLiBPbiBhIGxvY2tlZCBkb3duIGNvbmZpZ3VyYXRpb24sIHRoZSBHUlVCIHdpbGwKK2lm
IHRoZSBVRUZJIG9yIFBvd2VyIHNlY3VyZSBib290IGlzIGVuYWJsZWQuIE9uIGEgbG9ja2VkIGRv
d24gY29uZmlndXJhdGlvbiwgdGhlIEdSVUIgd2lsbAogYmUgcmVzdHJpY3RlZCBhbmQgc29tZSBv
cGVyYXRpb25zL2NvbW1hbmRzIGNhbm5vdCBiZSBleGVjdXRlZC4gVGhpcyBhbHNvIGluY2x1ZGVz
CiBsaW1pdGluZyB3aGljaCBmaWxlc3lzdGVtcyBhcmUgc3VwcG9ydGVkIHRvIHRob3NlIHRob3Vn
aHQgdG8gYmUgbW9yZSByb2J1c3QgYW5kCiB3aWRlbHkgdXNlZCB3aXRoaW4gR1JVQi4KZGlmZiAt
LWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmlsZS5j
b3JlLmRlZgppbmRleCBiM2Y3MTE5NmEuLmI3MmYzMjJiMSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgpAQCAt
MzMxLDYgKzMzMSw3IEBAIGtlcm5lbCA9IHsKICAgcG93ZXJwY19pZWVlMTI3NSA9IGtlcm4vcG93
ZXJwYy9jYWNoZS5TOwogICBwb3dlcnBjX2llZWUxMjc1ID0ga2Vybi9wb3dlcnBjL2RsLmM7CiAg
IHBvd2VycGNfaWVlZTEyNzUgPSBrZXJuL3Bvd2VycGMvY29tcGlsZXItcnQuUzsKKyAgcG93ZXJw
Y19pZWVlMTI3NSA9IGtlcm4vbG9ja2Rvd24uYzsKIAogICBzcGFyYzY0X2llZWUxMjc1ID0ga2Vy
bi9zcGFyYzY0L2NhY2hlLlM7CiAgIHNwYXJjNjRfaWVlZTEyNzUgPSBrZXJuL3NwYXJjNjQvZGwu
YzsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29y
ZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBhNTU4NmY4NWIuLmQ1ZWRjNmIwMyAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYwpAQCAtNDksNiArNDksMTQgQEAKICNpZiBkZWZpbmVkKF9fcG93ZXJw
Y19fKSB8fCBkZWZpbmVkKF9faTM4Nl9fKQogI2luY2x1ZGUgPGdydWIvaWVlZTEyNzUvYWxsb2Mu
aD4KICNlbmRpZgorI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCisjaW5jbHVkZSA8Z3J1Yi9sb2Nr
ZG93bi5oPgorI2VuZGlmCisKKyNpZmRlZiBfX3Bvd2VycGNfXworI2RlZmluZSBHUlVCX1NCX0RJ
U0FCTEVEICAgICAgICAoKGdydWJfdWludDMyX3QpIDApCisjZGVmaW5lIEdSVUJfU0JfRU5GT1JD
RSAgICAgICAgICgoZ3J1Yl91aW50MzJfdCkgMikKKyNlbmRpZgogCiAvKiBUaGUgbWF4aW11bSBo
ZWFwIHNpemUgd2UncmUgZ29pbmcgdG8gY2xhaW0gYXQgYm9vdC4gTm90IHVzZWQgYnkgc3BhcmMu
ICovCiAjaWZkZWYgX19pMzg2X18KQEAgLTk5NCw3ICsxMDAyLDQ5IEBAIGdydWJfcGFyc2VfY21k
bGluZSAodm9pZCkKIAl9CiAgICAgfQogfQorI2lmZGVmIF9fcG93ZXJwY19fCitzdGF0aWMgdm9p
ZAorZ3J1Yl9pZWVlMTI3NV9nZXRfc2VjdXJlX2Jvb3QgKHZvaWQpCit7CisgIGdydWJfaWVlZTEy
NzVfcGhhbmRsZV90IHJvb3Q7CisgIGdydWJfdWludDMyX3Qgc2JfbW9kZSA9IEdSVUJfU0JfRElT
QUJMRUQ7CisgIGludCByYzsKKworICByYyA9IGdydWJfaWVlZTEyNzVfZmluZGRldmljZSAoIi8i
LCAmcm9vdCk7CisgIGlmIChyYyAhPSAwKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJf
RVJSX1VOS05PV05fREVWSUNFLCAiY291bGRuJ3QgZmluZCAvIG5vZGUiKTsKKyAgICAgIHJldHVy
bjsKKyAgICB9CiAKKyAgcmMgPSBncnViX2llZWUxMjc1X2dldF9pbnRlZ2VyX3Byb3BlcnR5IChy
b290LCAiaWJtLHNlY3VyZS1ib290IiwgJnNiX21vZGUsIHNpemVvZiAoc2JfbW9kZSksIDApOwor
ICBpZiAocmMgIT0gMCkKKyAgICB7CisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9VTktOT1dO
X0RFVklDRSwgImNvdWxkbid0IGV4YW1pbmUgL2libSxzZWN1cmUtYm9vdCBwcm9wZXJ0eSIpOwor
ICAgICAgcmV0dXJuOworICAgIH0KKyAgLyoKKyAgICogU2VjdXJlIEJvb3QgTW9kZToKKyAgICog
MCAtIGRpc2FibGVkCisgICAqICAgICAgTm8gc2lnbmF0dXJlIHZlcmlmaWNhdGlvbiBpcyBwZXJm
b3JtZWQuIFRoaXMgaXMgdGhlIGRlZmF1bHQuCisgICAqIDEgLSBhdWRpdAorICAgKiAgICAgIFNp
Z25hdHVyZSB2ZXJpZmljYXRpb24gaXMgcGVyZm9ybWVkIGFuZCBpZiBzaWduYXR1cmUgdmVyaWZp
Y2F0aW9uIGZhaWxzLAorICAgKiAgICAgIHBvc3QgdGhlIGVycm9ycyBhbmQgYWxsb3cgdGhlIGJv
b3QgdG8gY29udGludWUuCisgICAqIDIgLSBlbmZvcmNlCisgICAqICAgICAgTG9ja2Rvd24gdGhl
IEdSVUIuIFNpZ25hdHVyZSB2ZXJpZmljYXRpb24gaXMgcGVyZm9ybWVkIGFuZCBJZiBzaWduYXR1
cmUgdmVyaWZpY2F0aW9uIGZhaWxzLAorICAgKiAgICAgIHBvc3QgdGhlIGVycm9ycyBhbmQgc3Rv
cCB0aGUgYm9vdC4KKyAgICoKKyAgICogTm93LCBvbmx5IHN1cHBvcnQgZGlzYWJsZWQgYW5kIGVu
Zm9yY2UuCisgICAqLworICBpZiAoc2JfbW9kZSA9PSBHUlVCX1NCX0VORk9SQ0UpCisgICAgewor
ICAgICAgZ3J1Yl9kcHJpbnRmICgiaWVlZTEyNzUiLCAiU2VjdXJlIEJvb3QgRW5hYmxlZFxuIik7
CisgICAgICBncnViX2xvY2tkb3duICgpOworICAgIH0KKyAgZWxzZQorICAgIGdydWJfZHByaW50
ZiAoImllZWUxMjc1IiwgIlNlY3VyZSBCb290IERpc2FibGVkXG4iKTsKK30KKyNlbmRpZiAvKiBf
X3Bvd2VycGNfXyAqLwogZ3J1Yl9hZGRyX3QgZ3J1Yl9tb2RiYXNlOwogCiB2b2lkCkBAIC0xMDIw
LDYgKzEwNzAsMTAgQEAgZ3J1Yl9tYWNoaW5lX2luaXQgKHZvaWQpCiAjZWxzZQogICBncnViX2lu
c3RhbGxfZ2V0X3RpbWVfbXMgKGdydWJfcnRjX2dldF90aW1lX21zKTsKICNlbmRpZgorCisjaWZk
ZWYgX19wb3dlcnBjX18KKyAgZ3J1Yl9pZWVlMTI3NV9nZXRfc2VjdXJlX2Jvb3QgKCk7CisjZW5k
aWYKIH0KIAogdm9pZApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2xvY2tkb3duLmggYi9pbmNs
dWRlL2dydWIvbG9ja2Rvd24uaAppbmRleCA0MDUzMWZhODIuLmViZmVlNGJmMCAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9ncnViL2xvY2tkb3duLmgKKysrIGIvaW5jbHVkZS9ncnViL2xvY2tkb3duLmgK
QEAgLTI0LDcgKzI0LDggQEAKICNkZWZpbmUgR1JVQl9MT0NLRE9XTl9ESVNBQkxFRCAgICAgICAw
CiAjZGVmaW5lIEdSVUJfTE9DS0RPV05fRU5BQkxFRCAgICAgICAgMQogCi0jaWZkZWYgR1JVQl9N
QUNISU5FX0VGSQorI2lmIGRlZmluZWQoR1JVQl9NQUNISU5FX0VGSSkgfHwgXAorICAgIChkZWZp
bmVkKF9fcG93ZXJwY19fKSAmJiBkZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkpCiBleHRl
cm4gdm9pZAogRVhQT1JUX0ZVTkMgKGdydWJfbG9ja2Rvd24pICh2b2lkKTsKIGV4dGVybiBpbnQK
LS0gCjIuMzkuNSAoQXBwbGUgR2l0LTE1NCkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
