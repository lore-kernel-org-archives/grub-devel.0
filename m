Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0482DC4167B
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:18:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hrW-0001FH-Ui; Thu, 30 Nov 2023 09:17:55 -0500
Received: from [2001:470:142:3::10] (helo=eggs.gnu.org)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrT-0001B3-6J
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:51 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hrO-0006pf-Rp
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:17:48 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDWmXj019844; Thu, 30 Nov 2023 14:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=SttuYVdaAbfONzFsFAPuDshZiQVnw/I+ThBCbv+ySeY=;
 b=hWuQEzg4WBF1YfqMcAxMoybBSRzxaNVCVRlIWFhjY94C2a1YLL8HQxtieFZLM80CxAXz
 gBoFW5BOANf1tzqdYaauycIuiNRdNBA5aJFJcKxbVNaaV7aVvmCB1oOEJSPVP/hZqiQp
 28laETTwDuWTX/5Hz7/D460Yngy9Ut92yiC3wMp9b3HF0hCJf4YpVAAprB09faP6L/I6
 Cl76V57KjTXKoxGq/zielQFPf/RI+c4f1Qhp0C1dps18FmqQmwQ9hYf7J09/TVv5T8zG
 CyD2jMEvaDyYlMtqd63g7Bz98ykWA5oMDHmUKmEZgnYwKhcbH3aDTLgOBWU34j4s5RwC zQ== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upuc31at4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:40 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDn0AA006135; Thu, 30 Nov 2023 14:17:39 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwy260tq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:39 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHaW149217964
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:36 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6653158055;
 Thu, 30 Nov 2023 14:17:36 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 56AB058059;
 Thu, 30 Nov 2023 14:17:35 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:35 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH v8 08/10] kern/ieee1275/ieee1275: debug: Display successful
 memory claims
Date: Thu, 30 Nov 2023 09:17:22 -0500
Message-ID: <20231130141724.1803616-9-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 4S_al0nXgJ1Bs4KBrkHEGAracyUpn_Xp
X-Proofpoint-ORIG-GUID: 4S_al0nXgJ1Bs4KBrkHEGAracyUpn_Xp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 suspectscore=0 adultscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 bulkscore=0 mlxlogscore=999 spamscore=0 malwarescore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311300103
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

RGlzcGxheSBzdWNjZXNzZnVsIG1lbW9yeSBjbGFpbXMgd2l0aCBleGFjdCBhZGRyZXNzIGFuZCBy
b3VuZGVkLWRvd24KTWlCIGxvY2F0aW9uIGFuZCByb3VuZGVkLXVwIHNpemUgaW4gTWlCLgoKU2ln
bmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KQ2M6IEVyaWMgU25v
d2JlcmcgPGVyaWMuc25vd2JlcmdAb3JhY2xlLmNvbT4KQ2M6IEhhcmkgQmF0aGluaSA8aGJhdGhp
bmlAbGludXguaWJtLmNvbT4KQ2M6IFBhdml0aHJhIFByYWthc2ggPHBhdnJhbXB1QGluLmlibS5j
b20+CkNjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4uaWQuYXU+CkNjOiBDYXJvbHlu
IFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgpDYzogTWFoZXNoIFNhbGdhb25rYXIgPG1h
aGVzaEBsaW51eC5pYm0uY29tPgpDYzogU291cmFiaCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5p
Ym0uY29tPgotLS0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgICAgICAgfCAz
ICsrKwogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUuaCB8IDMgKysrCiBp
bmNsdWRlL2dydWIvc3BhcmM2NC9pZWVlMTI3NS9pZWVlMTI3NS5oIHwgMyArKysKIDMgZmlsZXMg
Y2hhbmdlZCwgOSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVl
ZTEyNzUvaWVlZTEyNzUuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMKaW5k
ZXggZGI4NzBkYjQ3Li4zNmNhMmRiZmMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUx
Mjc1L2llZWUxMjc1LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaWVlZTEyNzUuYwpA
QCAtNTkwLDYgKzU5MCw5IEBAIGdydWJfaWVlZTEyNzVfY2xhaW0gKGdydWJfYWRkcl90IGFkZHIs
IGdydWJfc2l6ZV90IHNpemUsIHVuc2lnbmVkIGludCBhbGlnbiwKICAgICAqcmVzdWx0ID0gYXJn
cy5iYXNlOwogICBpZiAoYXJncy5iYXNlID09IElFRUUxMjc1X0NFTExfSU5WQUxJRCkKICAgICBy
ZXR1cm4gLTE7CisgIGdydWJfZHByaW50ZiAoIm1tYXAiLCAiQ0xBSU1FRDogMHglIiBQUkl4R1JV
Ql9JRUVFMTI3NV9DRUxMX1QgIiAoJSIKKwkJUFJJdUdSVUJfSUVFRTEyNzVfQ0VMTF9UICIgTWlC
KSAgc2l6ZTogJSIgUFJJdUdSVUJfU0laRSAiIE1pQlxuIiwKKwkJYXJncy5iYXNlLCBhcmdzLmJh
c2UgPj4gMjAsIEFMSUdOX1VQIChzaXplLCAxIDw8IDIwKSA+PiAyMCk7CiAgIHJldHVybiAwOwog
fQogCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9pZWVlMTI3NS5o
IGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvaWVlZTEyNzUuaAppbmRleCAzYzc2ODNm
YWQuLjRlYjIwNzAxOCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUv
aWVlZTEyNzUuaAorKysgYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9pZWVlMTI3NS5o
CkBAIC0yNSw0ICsyNSw3IEBACiAjZGVmaW5lIEdSVUJfSUVFRTEyNzVfQ0VMTF9TSVpFT0YgNAog
dHlwZWRlZiBncnViX3VpbnQzMl90IGdydWJfaWVlZTEyNzVfY2VsbF90OwogCisjZGVmaW5lIFBS
SXhHUlVCX0lFRUUxMjc1X0NFTExfVAlQUkl4R1JVQl9VSU5UMzJfVAorI2RlZmluZSBQUkl1R1JV
Ql9JRUVFMTI3NV9DRUxMX1QJUFJJdUdSVUJfVUlOVDMyX1QKKwogI2VuZGlmIC8qICEgR1JVQl9J
RUVFMTI3NV9NQUNISU5FX0hFQURFUiAqLwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3NwYXJj
NjQvaWVlZTEyNzUvaWVlZTEyNzUuaCBiL2luY2x1ZGUvZ3J1Yi9zcGFyYzY0L2llZWUxMjc1L2ll
ZWUxMjc1LmgKaW5kZXggNGIxODQ2OGQ4Li5jY2M3MWFhYzYgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUv
Z3J1Yi9zcGFyYzY0L2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIvaW5jbHVkZS9ncnViL3NwYXJj
NjQvaWVlZTEyNzUvaWVlZTEyNzUuaApAQCAtMjUsNiArMjUsOSBAQAogI2RlZmluZSBHUlVCX0lF
RUUxMjc1X0NFTExfU0laRU9GIDgKIHR5cGVkZWYgZ3J1Yl91aW50NjRfdCBncnViX2llZWUxMjc1
X2NlbGxfdDsKIAorI2RlZmluZSBQUkl4R1JVQl9JRUVFMTI3NV9DRUxMX1QJUFJJeEdSVUJfVUlO
VDY0X1QKKyNkZWZpbmUgUFJJdUdSVUJfSUVFRTEyNzVfQ0VMTF9UCVBSSXVHUlVCX1VJTlQ2NF9U
CisKIC8qIEVuY29kaW5nIG9mICdtb2RlJyBhcmd1bWVudCB0byBncnViX2llZWUxMjc1X21hcF9w
aHlzaWNhbCgpICovCiAjZGVmaW5lIElFRUUxMjc1X01BUF9XUklURQkweDAwMDEgLyogV3JpdGFi
bGUgKi8KICNkZWZpbmUgSUVFRTEyNzVfTUFQX1JFQUQJMHgwMDAyIC8qIFJlYWRhYmxlICovCi0t
IAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
