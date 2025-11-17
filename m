Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0A63CEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 07:12:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKtPZ-0007rE-TT; Mon, 17 Nov 2025 02:12:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vKtOv-0007dc-H6
 for grub-devel@gnu.org; Mon, 17 Nov 2025 02:11:52 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vKtOm-0001IT-Ak
 for grub-devel@gnu.org; Mon, 17 Nov 2025 02:11:43 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AH1uJH0009408
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=1JELH
 cpx1c/PQ7ZdWALpVlVwo9Fhebf4MR9dqefflR8=; b=MH4+ApAfUSp5NOe/7Q6u+
 mgC3ZhjWPyvndjQ1Ora3uT3ogxiNaqNzCqUAW+khi1hZw6dMW8JLOPD2ATIW2S/S
 /VsLCdB3FQbad/wnTiyPUSCrnIWF35AVtlrBIp9KGciBIL9s+br2xZA6miR9xD1H
 jpVsqW87vryRhPlaaaUkhgGXO2z48BqbTLjgZQePfykx77UqmaoYvKsv24Iw6gYM
 tzf/720urOx4ZLIyusu4MV9QEy877J9I+00rNgyflHrKdUXGG3hQctfj73oFAdTA
 7wJQMEJY3H/0lJNzF6/SW2eHP7WlnTbVD3qEFqeiexhbZ7QgKzfS1et8UaS24YXi
 g==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aej8j1vb1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:21 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AH6FUok007231
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:20 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefy7a4a1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:20 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 5AH78Lvv034264
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:20 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 4aefy7a49k-1; Mon, 17 Nov 2025 07:11:19 +0000
To: grub-devel@gnu.org
Subject: [PATCH 2/2] fs/zfs: Avoid pointer downcasting in dnode_get()
Date: Mon, 17 Nov 2025 07:11:15 +0000
Message-Id: <20251117071115.4029271-3-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20251117071115.4029271-1-alec.r.brown@oracle.com>
References: <20251117071115.4029271-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_02,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 bulkscore=0
 mlxscore=0 malwarescore=0 adultscore=0 mlxlogscore=764 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511170059
X-Proofpoint-ORIG-GUID: e_ein30IVoVAlS7vgXqh6DSDl_9XSUEE
X-Proofpoint-GUID: e_ein30IVoVAlS7vgXqh6DSDl_9XSUEE
X-Authority-Analysis: v=2.4 cv=I7xohdgg c=1 sm=1 tr=0 ts=691aca99 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=yPCof4ZbAAAA:8
 a=NBqaxeBKRGMVfAEqZSEA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfX4tm35G9TM7DI
 Nog9ExBvYh5uokHuBTLRcT7alvDAbQtrGrA5kx3VOCeUxkdms+tY2dMJtC5OSTSSacfv2N29xpA
 sdi0wcCE7nGIWABJTP5zDiiFjs4sF9h/vklSicZ5lBhrWrG6VmkL1tNF6YVz+ovWseG5pPJJuvH
 66VXD8ZTwy/kg7A+1f7fHWiaalsDp2qLLaQ0VbX3TfLiIM872TqBeMzwJDSyvlkJc4Ge8BKVOKM
 p/Sg9GvqbS/ZJVD57pJZwe6kUcwiGJBVoSJsFaIZkefBv2atEjQtqjmALGmEWNSCHqeCpdO2UhJ
 NnBH2u0oKIk0wH3/NnUwhhI+Lzpgvbi8ih3hccBRoh0Qfkgu/YNUO6rTXhR1O0z9/cpwOARo23G
 qj2DvXE1VPLzlfP/bpQRswgZSTraCw==
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q292ZXJpdHkgbWFya3MgbXVsdGlwbGUgaXNzdWVzIGluIGdydWItY29yZS9mcy96ZnMvemZzLmMg
YXMgZWl0aGVyICJVbnRydXN0ZWQKdmFsdWUgYXMgYXJndW1lbnQiLCAiVW50cnVzdGVkIHBvaW50
ZXIgcmVhZCIsIG9yICJVbnRydXN0ZWQgbG9vcCBib3VuZCIuIEVhY2gKb2YgdGhlc2UgaXNzdWVz
IHNoYXJlIGEgY29tbW9uIGNhdXNlIHdoZXJlIENvdmVyaXR5IGZpbmRzIHRoYXQgZGF0YS0+ZG5v
ZGVfYnVmCmdldHMgdGFpbnRlZCBieSBkbmJ1ZiBzaW5jZSBpdCBpcyBkb3duY2FzdGluZyBmcm9t
ICh2b2lkICopIHRvIChkbm9kZV9waHlzX3QgKikKYW5kIGNvdWxkIGltcGx5IHRoYXQgdGhlIGRh
dGEgdGhlIHBvaW50ZXIgcG9pbnRzIHRvIGlzIHRhaW50ZWQuIEhvd2V2ZXIsIHRoZQpmdW5jdGlv
biB6aW9fcmVhZCgpLCB3aGljaCByZWFkcyB0aGlzIGRhdGEgZnJvbSBkaXNrLCBzYW5pdGl6ZXMg
dGhpcyBkYXRhIGJ5CnZlcmlmeWluZyBpdHMgY2hlY2tzdW0uIFRvIHJlc29sdmUgdGhlIGlzc3Vl
cyBmb3IgQ292ZXJpdHksIHNldHRpbmcgZG5idWYgdG8KKGRub2RlX3BoeXNfdCAqKSBhdCB0aGUg
c3RhcnQgb2YgdGhlIGZ1bmN0aW9uIGRub2RlX2dldCgpIHNlZW1zIHRvIGRvIHRoZQp0cmljay4K
CkZpeGVzOiBDSUQgODk2MzMwCkZpeGVzOiBDSUQgODk2MzMxCkZpeGVzOiBDSUQgODk2MzM0CkZp
eGVzOiBDSUQgODk2MzM2CkZpeGVzOiBDSUQgODk3MzM3CkZpeGVzOiBDSUQgODk2MzQwCkZpeGVz
OiBDSUQgMzE0MDIwCgpTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25Ab3Jh
Y2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvemZzL3pmcy5jIHwgNiArKystLS0KIDEgZmlsZSBj
aGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2ZzL3pmcy96ZnMuYyBiL2dydWItY29yZS9mcy96ZnMvemZzLmMKaW5kZXggYWZlODIx
ZjliLi44M2RmYTZkNTIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzLmMKKysrIGIv
Z3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwpAQCAtMjc0Myw3ICsyNzQzLDcgQEAgZG5vZGVfZ2V0IChk
bm9kZV9lbmRfdCAqIG1kbiwgZ3J1Yl91aW50NjRfdCBvYmpudW0sIGdydWJfdWludDhfdCB0eXBl
LAogICBncnViX3VpbnQ2NF90IGJsa2lkLCBibGtzejsJLyogdGhlIGJsb2NrIGlkIHRoaXMgb2Jq
ZWN0IGRub2RlIGlzIGluICovCiAgIGludCBlcGJzOwkJCS8qIHNoaWZ0IG9mIG51bWJlciBvZiBk
bm9kZXMgaW4gYSBibG9jayAqLwogICBpbnQgaWR4OwkJCS8qIGluZGV4IHdpdGhpbiBhIGJsb2Nr
ICovCi0gIHZvaWQgKmRuYnVmOworICBkbm9kZV9waHlzX3QgKmRuYnVmOwogICBncnViX2Vycl90
IGVycjsKICAgZ3J1Yl96ZnNfZW5kaWFuX3QgZW5kaWFuOwogCkBAIC0yNzczLDcgKzI3NzMsNyBA
QCBkbm9kZV9nZXQgKGRub2RlX2VuZF90ICogbWRuLCBncnViX3VpbnQ2NF90IG9iam51bSwgZ3J1
Yl91aW50OF90IHR5cGUsCiAKICAgZ3J1Yl9kcHJpbnRmICgiemZzIiwgImVuZGlhbiA9ICVkLCBi
bGtpZD0lbGx4XG4iLCBtZG4tPmVuZGlhbiwKIAkJKHVuc2lnbmVkIGxvbmcgbG9uZykgYmxraWQp
OwotICBlcnIgPSBkbXVfcmVhZCAobWRuLCBibGtpZCwgJmRuYnVmLCAmZW5kaWFuLCBkYXRhKTsK
KyAgZXJyID0gZG11X3JlYWQgKG1kbiwgYmxraWQsICh2b2lkICoqKSAmZG5idWYsICZlbmRpYW4s
IGRhdGEpOwogICBpZiAoZXJyKQogICAgIHJldHVybiBlcnI7CiAgIGdydWJfZHByaW50ZiAoInpm
cyIsICJhbGl2ZVxuIik7CkBAIC0yNzk1LDcgKzI3OTUsNyBAQCBkbm9kZV9nZXQgKGRub2RlX2Vu
ZF90ICogbWRuLCBncnViX3VpbnQ2NF90IG9iam51bSwgZ3J1Yl91aW50OF90IHR5cGUsCiAgICAg
ICBkYXRhLT5kbm9kZV9lbmRpYW4gPSBlbmRpYW47CiAgICAgfQogCi0gIGdydWJfbWVtbW92ZSAo
JihidWYtPmRuKSwgKGRub2RlX3BoeXNfdCAqKSBkbmJ1ZiArIGlkeCwgRE5PREVfU0laRSk7Cisg
IGdydWJfbWVtbW92ZSAoJihidWYtPmRuKSwgZG5idWYgKyBpZHgsIEROT0RFX1NJWkUpOwogICBp
ZiAoZGF0YS0+ZG5vZGVfYnVmID09IDApCiAJICAvKiBkbmJ1ZiBub3QgdXNlZCBhbnltb3JlIGlm
IGRhdGEtPmRub2RlX21kbiBtYWxsb2MgZmFpbGVkICovCiAJICBncnViX2ZyZWUgKGRuYnVmKTsK
LS0gCjIuMjcuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
