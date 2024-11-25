Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0E7D6D59D7E
	for <grub-devel@archiver.kernel.org>; Mon, 25 Nov 2024 22:42:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFhmG-0002wX-Ax; Mon, 25 Nov 2024 17:41:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmE-0002vk-MU
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:54 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmD-0004hv-1k
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:54 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4APKlMPL026913;
 Mon, 25 Nov 2024 22:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=QNi/ahH00aGMiBHac
 uXeiRiUDc+vkv7ea865xFbBUuw=; b=UmEfXXZR51Ok2fmSbfwO8RDV2fwig9Sj5
 YYqdOygmRSNV3KwkA2GjFoumQq2N6H5/qYz9N+kVCxTKY6sEBeaMJ5WCifs3ZVBW
 FCxMMNlgSxwcIUvfvYgkk8NGjDHyQgEjFnAmLJA8SKRtJQF6ohbIF5tzhWWnNh9r
 Ku5HVQIXCr8WEYFDPk/I3IC6gWX3n1DW7ggCqi43zC5zqnx5ryPXKG5fD98prYK/
 HqJH6e91Uf105mEwhILOhBOwkqZlyNomwUPDwK3QhmhNRrNUDw6MhHvdmJoznSYh
 C4qMZxr1fsZL0O9mYKNG0/n/4zUPieSiI4gFpFjMj63xxiaiqpf1A==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43386navgu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4APFW44Y002648;
 Mon, 25 Nov 2024 22:41:50 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 433tcmb9vq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:50 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4APMfmwk55050552
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2024 22:41:49 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 900955805B;
 Mon, 25 Nov 2024 22:41:48 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EFB0D58059;
 Mon, 25 Nov 2024 22:41:47 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Nov 2024 22:41:47 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 1/5] tss2: Adjust bit fields for big endian targets
Date: Mon, 25 Nov 2024 17:41:38 -0500
Message-ID: <20241125224142.1531174-2-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241125224142.1531174-1-stefanb@linux.ibm.com>
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Qu9TiblRQWP7rHktX4oxp9F7winq6Kjr
X-Proofpoint-ORIG-GUID: Qu9TiblRQWP7rHktX4oxp9F7winq6Kjr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 mlxscore=0
 mlxlogscore=999 suspectscore=0 impostorscore=0 malwarescore=0 spamscore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411250187
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.93, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

VGhlIFRQTSBiaXQgZmllbGRzIG5lZWQgdG8gYmUgaW4gcmV2ZXJzZSBvcmRlciBmb3IgYmlnIGVu
ZGlhbiB0YXJnZXRzLApzdWNoIGFzIGllZWUxMjc1IFBvd2VyUEMgcGxhdGZvcm1zIHRoYXQgcnVu
IGdydWIgaW4gYmlnIGVuZGlhbiBtb2RlLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8
c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+Ci0tLQogZ3J1Yi1jb3JlL2xpYi90c3MyL3RzczJfc3RydWN0cy5oIHwgMzggKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDM4IGluc2VydGlvbnMoKykK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmggYi9ncnViLWNv
cmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKaW5kZXggY2EzM2RiM2VjLi5lNTM5MGFiNTYgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaAorKysgYi9ncnViLWNv
cmUvbGliL3RzczIvdHNzMl9zdHJ1Y3RzLmgKQEAgLTE0Nyw2ICsxNDcsMTUgQEAgdHlwZWRlZiBU
UE0yQl9ESUdFU1RfdCBUUE0yQl9OT05DRV90OwogLyogVFBNQV9TRVNTSU9OIFN0cnVjdHVyZSAq
Lwogc3RydWN0IFRQTUFfU0VTU0lPTgogeworI2lmZGVmIEdSVUJfVEFSR0VUX1dPUkRTX0JJR0VO
RElBTgorICBncnViX3VpbnQ4X3QgYXVkaXQ6MTsKKyAgZ3J1Yl91aW50OF90IGVuY3J5cHQ6MTsK
KyAgZ3J1Yl91aW50OF90IGRlY3J5cHQ6MTsKKyAgZ3J1Yl91aW50OF90IHJlc2VydmVkOjI7Cisg
IGdydWJfdWludDhfdCBhdWRpdFJlc2V0OjE7CisgIGdydWJfdWludDhfdCBhdWRpdEV4Y2x1c2l2
ZToxOworICBncnViX3VpbnQ4X3QgY29udGludWVTZXNzaW9uOjE7CisjZWxzZQogICBncnViX3Vp
bnQ4X3QgY29udGludWVTZXNzaW9uOjE7CiAgIGdydWJfdWludDhfdCBhdWRpdEV4Y2x1c2l2ZTox
OwogICBncnViX3VpbnQ4X3QgYXVkaXRSZXNldDoxOwpAQCAtMTU0LDYgKzE2Myw3IEBAIHN0cnVj
dCBUUE1BX1NFU1NJT04KICAgZ3J1Yl91aW50OF90IGRlY3J5cHQ6MTsKICAgZ3J1Yl91aW50OF90
IGVuY3J5cHQ6MTsKICAgZ3J1Yl91aW50OF90IGF1ZGl0OjE7CisjZW5kaWYKIH07CiB0eXBlZGVm
IHN0cnVjdCBUUE1BX1NFU1NJT04gVFBNQV9TRVNTSU9OX3Q7CiAKQEAgLTIwNiw2ICsyMTYsMjQg
QEAgdHlwZWRlZiBzdHJ1Y3QgVFBNMkJfU0VOU0lUSVZFX0NSRUFURSBUUE0yQl9TRU5TSVRJVkVf
Q1JFQVRFX3Q7CiAvKiBUUE1BX09CSkVDVCBTdHJ1Y3R1cmUgKi8KIHN0cnVjdCBUUE1BX09CSkVD
VAogeworI2lmZGVmIEdSVUJfVEFSR0VUX1dPUkRTX0JJR0VORElBTgorICBncnViX3VpbnQzMl90
IHJlc2VydmVkNToxMzsKKyAgZ3J1Yl91aW50MzJfdCBzaWduOjE7CisgIGdydWJfdWludDMyX3Qg
ZGVjcnlwdDoxOworICBncnViX3VpbnQzMl90IHJlc3RyaWN0ZWQ6MTsKKyAgZ3J1Yl91aW50MzJf
dCByZXNlcnZlZDQ6NDsKKyAgZ3J1Yl91aW50MzJfdCBlbmNyeXB0ZWREdXBsaWNhdGlvbjoxOwor
ICBncnViX3VpbnQzMl90IG5vREE6MTsKKyAgZ3J1Yl91aW50MzJfdCByZXNlcnZlZDM6MjsKKyAg
Z3J1Yl91aW50MzJfdCBhZG1pbldpdGhQb2xpY3k6MTsKKyAgZ3J1Yl91aW50MzJfdCB1c2VyV2l0
aEF1dGg6MTsKKyAgZ3J1Yl91aW50MzJfdCBzZW5zaXRpdmVEYXRhT3JpZ2luOjE7CisgIGdydWJf
dWludDMyX3QgZml4ZWRQYXJlbnQ6MTsKKyAgZ3J1Yl91aW50MzJfdCByZXNlcnZlZDI6MTsKKyAg
Z3J1Yl91aW50MzJfdCBzdENsZWFyOjE7CisgIGdydWJfdWludDMyX3QgZml4ZWRUUE06MTsKKyAg
Z3J1Yl91aW50MzJfdCByZXNlcnZlZDE6MTsKKyNlbHNlCiAgIGdydWJfdWludDMyX3QgcmVzZXJ2
ZWQxOjE7CiAgIGdydWJfdWludDMyX3QgZml4ZWRUUE06MTsKICAgZ3J1Yl91aW50MzJfdCBzdENs
ZWFyOjE7CkBAIC0yMjIsNiArMjUwLDcgQEAgc3RydWN0IFRQTUFfT0JKRUNUCiAgIGdydWJfdWlu
dDMyX3QgZGVjcnlwdDoxOwogICBncnViX3VpbnQzMl90IHNpZ246MTsKICAgZ3J1Yl91aW50MzJf
dCByZXNlcnZlZDU6MTM7CisjZW5kaWYKIH07CiB0eXBlZGVmIHN0cnVjdCBUUE1BX09CSkVDVCBU
UE1BX09CSkVDVF90OwogCkBAIC01MTYsMTIgKzU0NSwyMSBAQCB0eXBlZGVmIHN0cnVjdCBUUE0y
Ql9EQVRBIFRQTTJCX0RBVEFfdDsKIC8qIFRQTUFfTE9DQUxJVFkgU3RydWN0dXJlICovCiBzdHJ1
Y3QgVFBNQV9MT0NBTElUWQogeworI2lmZGVmIEdSVUJfVEFSR0VUX1dPUkRTX0JJR0VORElBTgor
ICBncnViX3VpbnQ4X3QgRXh0ZW5kZWQ6MzsKKyAgZ3J1Yl91aW50OF90IFRQTV9MT0NfRk9VUjox
OworICBncnViX3VpbnQ4X3QgVFBNX0xPQ19USFJFRToxOworICBncnViX3VpbnQ4X3QgVFBNX0xP
Q19UV086MTsKKyAgZ3J1Yl91aW50OF90IFRQTV9MT0NfT05FOjE7CisgIGdydWJfdWludDhfdCBU
UE1fTE9DX1pFUk86MTsKKyNlbHNlCiAgIGdydWJfdWludDhfdCBUUE1fTE9DX1pFUk86MTsKICAg
Z3J1Yl91aW50OF90IFRQTV9MT0NfT05FOjE7CiAgIGdydWJfdWludDhfdCBUUE1fTE9DX1RXTzox
OwogICBncnViX3VpbnQ4X3QgVFBNX0xPQ19USFJFRToxOwogICBncnViX3VpbnQ4X3QgVFBNX0xP
Q19GT1VSOjE7CiAgIGdydWJfdWludDhfdCBFeHRlbmRlZDozOworI2VuZGlmCiB9OwogdHlwZWRl
ZiBzdHJ1Y3QgVFBNQV9MT0NBTElUWSBUUE1BX0xPQ0FMSVRZX3Q7CiAKLS0gCjIuMjUuMQoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
