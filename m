Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 319F4C3600E
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:34:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWVf-00018x-57; Wed, 26 Mar 2025 15:33:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVL-00015m-Is
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:42 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVH-0004SZ-Nj
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:35 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QJ2Ba2000586;
 Wed, 26 Mar 2025 19:33:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=N5q7Y9noBwM3kndeX
 rNF65CY21y/M1QJk4u9jku+7pk=; b=QsK2GUrmTdTRMIHH79z/htVUeONCzch9v
 yyElzg4KMYHeZJ2PHkoRWV2Q1siRRifig1yU9SqWMW521Z2c12BO2gnSiN0rGQ1Z
 2+2CUZnMRC/fbiCAlWXtnsORvxcHp89NZqaEHdFhGclm7/n6oTaZlFsGLS/sBeYb
 5s+u6VDlLUm70QJledmOtujDhWZig5VODbn1FT+x3zNk8uScpAW1gfvozMw6/jOH
 3nXA3aZ9op2aAqxk/Gn4hUC2rgLmlsapTRvKP2rL/u7MkjD/+P+Ek3KeROl2X1mB
 t9n5+4t5fyB79NtWrJFAWKiJ5s8V1093acSfBlIgTXoeKv/9r47Og==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45m3q0ny4y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:27 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QIU4a4012250;
 Wed, 26 Mar 2025 19:33:26 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 45j91m9xf5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:26 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJXMdf36635026
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:33:22 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B8B0020040;
 Wed, 26 Mar 2025 19:33:22 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 64C1320043;
 Wed, 26 Mar 2025 19:33:20 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:33:20 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 03/21] docs/grub: Document signing grub with an appended
 signature
Date: Thu, 27 Mar 2025 01:02:24 +0530
Message-ID: <20250326193242.703506-4-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 3m-DTPPm0KFF_t6TsiEA4_C6WuUGI2l4
X-Proofpoint-GUID: 3m-DTPPm0KFF_t6TsiEA4_C6WuUGI2l4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 malwarescore=0
 suspectscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 phishscore=0
 mlxlogscore=999 priorityscore=1501 adultscore=0 bulkscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502280000 definitions=main-2503260116
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpTaWduaW5nIGdydWIgZm9yIGZp
cm13YXJlIHRoYXQgdmVyaWZpZXMgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIGlzIGEKYml0IGZpZGRs
eS4gSSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZpZ3VyZSBpdCBvdXQgZnJvbSBzY3Jh
dGNoCnNvIGRvY3VtZW50IGl0IGhlcmUuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxk
amFAYXh0ZW5zLm5ldD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51
eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0u
Y29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMzIgKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9j
cy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAwZTg3N2UwMjYuLjE5YmJlOWIyYiAx
MDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTkyNjIs
NiArOTI2MiwzOCBAQCBpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4g
bWFpbnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAogd2lsbCBhbHNvIGJlIG5lY2Vzc2Fy
eSB0byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUK
IGtleSBkYXRhYmFzZS4KIAorQHNlY3Rpb24gU2lnbmluZyBHUlVCIHdpdGggYW4gYXBwZW5kZWQg
c2lnbmF0dXJlCitUaGUgQGZpbGV7Y29yZS5pbWd9IGl0c2VsZiBjYW4gYmUgc2lnbmVkIHdpdGgg
YSBMaW51eCBrZXJuZWwgbW9kdWxlLXN0eWxlCithcHBlbmRlZCBzaWduYXR1cmUuCitUbyBzdXBw
b3J0IElFRUUxMjc1IHBsYXRmb3JtcyB3aGVyZSB0aGUgYm9vdCBpbWFnZSBpcyBvZnRlbiBsb2Fk
ZWQgZGlyZWN0bHkKK2Zyb20gYSBkaXNrIHBhcnRpdGlvbiByYXRoZXIgdGhhbiBmcm9tIGEgZmls
ZSBzeXN0ZW0sIHRoZSBAZmlsZXtjb3JlLmltZ30KK2NhbiBzcGVjaWZ5IHRoZSBzaXplIGFuZCBs
b2NhdGlvbiBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHdpdGggYW4gRUxGCitub3RlIGFkZGVk
IGJ5IEBjb21tYW5ke2dydWItaW5zdGFsbH0uCitBbiBpbWFnZSBjYW4gYmUgc2lnbmVkIHRoaXMg
d2F5IHVzaW5nIHRoZSBAY29tbWFuZHtzaWduLWZpbGV9IGNvbW1hbmQgZnJvbQordGhlIExpbnV4
IGtlcm5lbDoKK0BleGFtcGxlCitAZ3JvdXAKKyMgZ3J1Yi5rZXkgaXMgeW91ciBwcml2YXRlIGtl
eSBhbmQgY2VydGlmaWNhdGUuZGVyIGlzIHlvdXIgcHVibGljIGtleQorIyBEZXRlcm1pbmUgdGhl
IHNpemUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVwZW5kcyBvbiB0aGUgc2lnbmlu
ZworIyBjZXJ0aWZpY2F0ZSBhbmQgdGhlIGhhc2ggYWxnb3JpdGhtCit0b3VjaCBlbXB0eQorc2ln
bi1maWxlIFNIQTI1NiBncnViLmtleSBjZXJ0aWZpY2F0ZS5kZXIgZW1wdHkgZW1wdHkuc2lnCitT
SUdfU0laRT1gc3RhdCAtYyAnJXMnIGVtcHR5LnNpZ2AKK3JtIGVtcHR5IGVtcHR5LnNpZworIyBC
dWlsZCBhIGdydWIgaW1hZ2Ugd2l0aCAkU0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRoZSBzaWduYXR1
cmUKK2dydWItaW5zdGFsbCAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRTSUdfU0laRSAtLW1v
ZHVsZXM9Ii4uLiIgLi4uCisjIFJlcGxhY2UgdGhlIHJlc2VydmVkIHNpemUgd2l0aCBhIHNpZ25h
dHVyZToKKyMgY3V0IG9mZiB0aGUgbGFzdCAkU0lHX1NJWkUgYnl0ZXMgd2l0aCB0cnVuY2F0ZSdz
IG1pbnVzIG1vZGlmaWVyCit0cnVuY2F0ZSAtcyAtJFNJR19TSVpFIC9ib290L2dydWIvcG93ZXJw
Yy1pZWVlMTI3NS9jb3JlLmVsZiBjb3JlLmVsZi51bnNpZ25lZAorIyBzaWduIHRoZSB0cmltbWVk
IGZpbGUgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUsIHJlc3RvcmluZyB0aGUgY29ycmVjdCBz
aXplCitzaWduLWZpbGUgU0hBMjU2IGdydWIua2V5IGNlcnRpZmljYXRlLmRlciBjb3JlLmVsZi51
bnNpZ25lZCBjb3JlLmVsZi5zaWduZWQKKyMgRG9uJ3QgZm9yZ2V0IHRvIGluc3RhbGwgdGhlIHNp
Z25lZCBpbWFnZSBhcyByZXF1aXJlZAorIyAoZS5nLiBvbiBwb3dlcnBjLWllZWUxMjc1LCB0byB0
aGUgUFJlUCBwYXJ0aXRpb24pCitAZW5kIGdyb3VwCitAZW5kIGV4YW1wbGUKK0FzIHdpdGggVUVG
SSBzZWN1cmUgYm9vdCwgaXQgaXMgbmVjZXNzYXJ5IHRvIGJ1aWxkLWluIHRoZSByZXF1aXJlZCBt
b2R1bGVzLAorb3Igc2lnbiB0aGVtIHNlcGFyYXRlbHkuCisKIEBub2RlIFBsYXRmb3JtIGxpbWl0
YXRpb25zCiBAY2hhcHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9ucwogCi0tIAoyLjQzLjUKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
