Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D251FD116F6
	for <grub-devel@archiver.kernel.org>; Tue,  2 Dec 2025 13:00:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQPzR-0003Nu-JS; Tue, 02 Dec 2025 08:00:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vQPzI-0003HY-L5
 for grub-devel@gnu.org; Tue, 02 Dec 2025 08:00:13 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vQPzE-0006jy-So
 for grub-devel@gnu.org; Tue, 02 Dec 2025 08:00:12 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B2Be1fZ011424;
 Tue, 2 Dec 2025 13:00:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=mHpJup4p849H7hFgoVOFfhiBWCwZQ4Fr/DVGWLdaN
 ig=; b=e8f49cjzGKPhHdkTO5z8Hhj0vjyXFBo0p478TxrB+VhTtDaMTO2+zGqLy
 M0/8x6kcFuBzfTtZ9fEDT2ejVXjD0c07cBmoiF8Hs1q34y5JTA1RFFhn+qGFUuj2
 BX9UJ5gRDngXUHCVtiLvg6orHVBRyw2Q/bMIG6OBguN19dl7iTibakeoXuZJSncU
 V2Fsd9kHpaW5RHIBW3aVQaqkn3BX9O1QrccObY3iarGws2F/eG6HzpfWmO4hcj0d
 W4L1Da4Ee6sGAlk7fIBPn/mg+53gjpVpD/S1jhqh1zvqmDvAXal/XeyqAIg2ERnE
 EfxHVnO3/MTlkp9oG0n0TE/OGq5WA==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqp8pw09v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 13:00:05 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B2B2jLg008558;
 Tue, 2 Dec 2025 13:00:05 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4arc5mvd2x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 13:00:05 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B2D03FF30146964
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 2 Dec 2025 13:00:03 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2FAE520049;
 Tue,  2 Dec 2025 13:00:03 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 282BC20040;
 Tue,  2 Dec 2025 13:00:02 +0000 (GMT)
Received: from 192.168.101.82 (unknown [9.43.72.97])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  2 Dec 2025 13:00:01 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH v2] ieee1275 : Add a check for invalid partition number
Date: Tue,  2 Dec 2025 18:29:44 +0530
Message-ID: <20251202125944.74874-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAwMCBTYWx0ZWRfX26vv1JnnaRK0
 aCdXVNkEPQ2Rn4UQQnud4ezjLDSUWr2kqWSmmG3O6Yuc2R8MZfhEStXHl4mjZE8209SoiruV4US
 WvTitY1jWgyQqDlKsYtLP1ujCw+mheLl186j6ivapG16bqhlcYau3u8FmOYp78O5FKVhKIwC52m
 thCDLquf42uWWbgTk3evXsDAT1YRY8K2Yz122ED2j/aaPeRnOoqOJl5bdM+33fiIaaVbQ38cRwr
 LS+CAwvgTmD5Sst9OH4ZyA8Axm9jK/keq59J6jA1227p0tDLDO8PbX332azXJ/DjjOyxCwdg1Ug
 eRS7eUQWw/igCGjUsgsgLr6DD/XdUjMOolNe16WdctMzwcSZ4wRpZqxTqZRw082PxdhV2qVvlQL
 dTWNSSS02qJMjGpy6j/YedrdPtD2Pg==
X-Authority-Analysis: v=2.4 cv=dIerWeZb c=1 sm=1 tr=0 ts=692ee2d5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=Up2OpRLJaUm0hHO2gxwA:9
X-Proofpoint-ORIG-GUID: I4Iz_nhcvS2xhbTmFrCTHUWF0inIKpSc
X-Proofpoint-GUID: I4Iz_nhcvS2xhbTmFrCTHUWF0inIKpSc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-01_01,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 malwarescore=0 suspectscore=0 adultscore=0 bulkscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511290000
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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

QWRkaW5nIGEgY2hlY2sgZm9yIGludmFsaWQgcGFydGl0aW9uIG51bWJlci4gZ3J1Yl9zdHJ0b3Vs
KCkgY2FuIGZhaWwKaW4gc2V2ZXJhbCBzY2VuYXJpb3MgbGlrZSBpbnZhbGlkIGlucHV0LCBvdmVy
ZmxvdywgZXRjIHdpbGwgcmVzdWx0IGluCmFuIGludmFsaWQgcGFydGl0aW9uIG51bWJlciB3aGlj
aCBjb3VsZCBsZWFkIHRvIGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2
bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9vcGVuZncuYyB8IDEzICsrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAxMiBp
bnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4v
aWVlZTEyNzUvb3BlbmZ3LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwppbmRl
eCAzYjQ5MmRkLi5lODJkYzM0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9v
cGVuZncuYworKysgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYwpAQCAtNTEyLDcg
KzUxMiwxOCBAQCBncnViX2llZWUxMjc1X2VuY29kZV9kZXZuYW1lIChjb25zdCBjaGFyICpwYXRo
KQogICAgIH0KICAgaWYgKHBhcnRpdGlvbiAmJiBwYXJ0aXRpb25bMF0pCiAgICAgewotICAgICAg
dW5zaWduZWQgaW50IHBhcnRubyA9IGdydWJfc3RydG91bCAocGFydGl0aW9uLCAwLCAwKTsKKyAg
ICAgIGNoYXIgKmVuZHB0cjsKKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworICAg
ICAgdW5zaWduZWQgaW50IHBhcnRubyA9IGdydWJfc3RydG91bCAocGFydGl0aW9uLCAmZW5kcHRy
LCAwKTsKKworICAgICAgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9ORSB8fCAqZW5kcHRy
ICE9ICdcMCcpCisgICAgICAgIHsKKyAgICAgICAgICBncnViX2ZyZWUgKHBhcnRpdGlvbik7Cisg
ICAgICAgICAgZ3J1Yl9mcmVlIChkZXZpY2UpOworICAgICAgICAgIGdydWJfZnJlZSAoZW5jb2Rp
bmcpOworICAgICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImlu
dmFsaWQgcGFydGl0aW9uIG51bWJlciIpKTsKKyAgICAgICAgICByZXR1cm4gTlVMTDsKKyAgICAg
ICAgfQogCiAgICAgICAqb3B0cisrID0gJywnOwogCi0tIAoyLjUyLjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
