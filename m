Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 423EDC5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 15:57:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1LQ-0001QO-FQ; Tue, 10 Jun 2025 11:57:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Gg-0006ts-Ox
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:06 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Gf-0007Wy-8Z
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:52:06 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55ABntPf001022;
 Tue, 10 Jun 2025 15:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=sdTCMNLclUQwjdBoZ
 /Q6svRKkS2akkr70Po0E80UTNo=; b=N5ZaSYTNe4Kw9FY/Bn/0oFLvzdVNIUqSU
 maiydp9W/Z6JgT3QMud2Ig/tok8fWcChZQqPOEd6aLSNfkQQlE02vbmq2ps/Ss4W
 0tvEc0CGiJ44YQL5UGCGvNc2R3tEnK6DB3/1fViBdLV6RIW+q/1gCW2R3JNnvsJA
 zK/iB7uzrIINy0pK1BkArSAbGz7xJ8w+rO4j8H3Ddh7N8/fPGls78F8/yDMMO0s1
 7U44obBIOxqwFAbT9WEDVdAUyXq8B6GxkQE2CaQoCfn6XK7xMkRNhuIM50ZVtA+r
 EcDloCO6fgh/FICeHfi6rNxRtLMDm/EkVFqAJYldhIZtVdVD3y+tw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474x4m4f56-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:52:02 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ADL90V014908;
 Tue, 10 Jun 2025 15:52:02 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4750rp354u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:52:02 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFpw0n57410034
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:51:58 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4CE9320043;
 Tue, 10 Jun 2025 15:51:58 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4987A20040;
 Tue, 10 Jun 2025 15:51:55 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:51:54 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v3 04/25] dl: provide a fake grub_dl_set_persistent and
 grub_dl_is_persistent for the emu target
Date: Tue, 10 Jun 2025 21:20:38 +0530
Message-ID: <20250610155100.440044-5-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Y4X4sgeN c=1 sm=1 tr=0 ts=684854a2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=6IFa9wvqVegA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=GqnSrhtJmVq5DxnHzMAA:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: URtuKbPdc_je_ix0qW-WbT1CQC1qmPSX
X-Proofpoint-ORIG-GUID: URtuKbPdc_je_ix0qW-WbT1CQC1qmPSX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyNyBTYWx0ZWRfX/lbtex7Fnic+
 gt8nvPox7RNZChvrLa9RaQ+cecVsTYwKuiyLfLOO1mqUV3rfktsXSV0uRfaFXa6zvpPlaP3TeKM
 PRKkQfGWk0e4afIcdcNgaxgGBmA41uw7ScQu96zVtJCChFjAfu5uNfUj74pzfIwm6GVwt0mkMjR
 a6v1hvz1h05EpIoZUSweN0sjOM13TAVKEWSu2U9MYB5vSbBueUxmtOlNwhDvvoYSUQcfPKzXRIH
 SbkX9wxovArp6Sp7ejxSRsHUWpszBCU07dP3fArhGkhyGVf95QFFGUm/U/TnhHvA44PEs+yvEgK
 7r/oelhthjuV1hi3oS0QSgqE/GB2MoxybD9be+TIJC6Uu4WfvSsLjmyDcdh+UCtieA/UAKJHhdP
 v4oS5bvh38YQBHxcFGzw2ZcflejDY8EPGIn4tk3K8uK4ancFY47wKrMHeETztcHN4ugNlia+
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=752 spamscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 suspectscore=0 phishscore=0 mlxscore=0 priorityscore=1501
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100127
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpUcnlpbmcgdG8gc3RhcnQgZ3J1
Yi1lbXUgd2l0aCBhIG1vZHVsZSB0aGF0IGNhbGxzIGdydWJfZGxfc2V0X3BlcnNpc3RlbnQKYW5k
IGdydWJfZGxfaXNfcGVyc2lzdGVudCB3aWxsIGNyYXNoIGJlY2F1c2UgZ3J1Yi1lbXUgZmFrZXMg
bW9kdWxlcyBhbmQKcGFzc2VzIE5VTEwgdG8gdGhlIG1vZHVsZSBpbml0IGZ1bmN0aW9uLgoKUHJv
dmlkZSBhbiBlbXB0eSBmdW5jdGlvbiBmb3IgdGhlIGVtdSBjYXNlLgoKRml4ZXM6IGVlNzgwOGUy
MTk3YyAoZGw6IEFkZCBzdXBwb3J0IGZvciBwZXJzaXN0ZW50IG1vZHVsZXMpClNpZ25lZC1vZmYt
Ynk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWth
ciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4g
QmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhh
biA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2RsLmggfCAyMSArKysr
KysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2RsLmggYi9pbmNsdWRlL2dydWIv
ZGwuaAppbmRleCA4NDUwOWM1YzEuLmI4MTM1YzhmMyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnVi
L2RsLmgKKysrIGIvaW5jbHVkZS9ncnViL2RsLmgKQEAgLTI0Miw2ICsyNDIsMjUgQEAgZ3J1Yl9k
bF9nZXQgKGNvbnN0IGNoYXIgKm5hbWUpCiAgIHJldHVybiAwOwogfQogCisjaWZkZWYgR1JVQl9N
QUNISU5FX0VNVQorLyoKKyAqIFVuZGVyIGdydWItZW11LCBtb2R1bGVzIGFyZSBmYWtlZCBhbmQg
TlVMTCBpcyBwYXNzZWQgdG8gR1JVQl9NT0RfSU5JVC4KKyAqIFNvIHdlIGZha2UgdGhpcyBvdXQg
dG8gYXZvaWQgYSBOVUxMIGRlcmVmLgorICovCitzdGF0aWMgaW5saW5lIHZvaWQKK2dydWJfZGxf
c2V0X3BlcnNpc3RlbnQgKGdydWJfZGxfdCBtb2QgX19hdHRyaWJ1dGVfXygodW51c2VkKSkpCit7
Cit9CisKKy8qCisgKiBVbmRlciBncnViLWVtdSwgbW9kdWxlcyBhcmUgZmFrZWQgYW5kIE5VTEwg
aXMgcGFzc2VkIHRvIEdSVUJfTU9EX0lOSVQuCisgKiBTbyB3ZSBmYWtlIHRoaXMgb3V0IHRvIGF2
b2lkIGEgTlVMTCBkZXJlZi4KKyAqLworc3RhdGljIGlubGluZSBpbnQKK2dydWJfZGxfaXNfcGVy
c2lzdGVudCAoZ3J1Yl9kbF90IG1vZCBfX2F0dHJpYnV0ZV9fKCh1bnVzZWQpKSkKK3sKK30KKyNl
bHNlCiBzdGF0aWMgaW5saW5lIHZvaWQKIGdydWJfZGxfc2V0X3BlcnNpc3RlbnQgKGdydWJfZGxf
dCBtb2QpCiB7CkBAIC0yNTMsNyArMjcyLDcgQEAgZ3J1Yl9kbF9pc19wZXJzaXN0ZW50IChncnVi
X2RsX3QgbW9kKQogewogICByZXR1cm4gbW9kLT5wZXJzaXN0ZW50OwogfQotCisjZW5kaWYKICNl
bmRpZgogCiBncnViX2Vycl90IGdydWJfZGxfcmVnaXN0ZXJfc3ltYm9sIChjb25zdCBjaGFyICpu
YW1lLCB2b2lkICphZGRyLAotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
