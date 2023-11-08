Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49B5BC4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 14:42:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0jkX-0007Yl-Si; Wed, 08 Nov 2023 09:41:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1r0jkU-0007Rt-Ex
 for grub-devel@gnu.org; Wed, 08 Nov 2023 09:41:42 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1r0jkS-0008PS-E2
 for grub-devel@gnu.org; Wed, 08 Nov 2023 09:41:42 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8Efa8W020357 for <grub-devel@gnu.org>; Wed, 8 Nov 2023 14:41:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=D5nH+bA7UdIhMX3e53dKBGdE4G1Ger0hQYPxvB4Kqy4=;
 b=NoLzBjRDVrQwCq1J8EnVtif2P2UGeJN3iV5RcY4R/rdtBw77HMvSpk1UrCkNUGWPXD4C
 we6rbHNJTTtMD6tl02qzRBC49XzoRMS2W0urgA6KRMH5tQtnnGC6eUTAXpV4BwF13b/+
 5I2G909wbmqvhyRQlYt/aVBYEdOPHFecQq2ZlvPl+onHolZFgTPj1na5eiUWguc8PnVe
 2rnCXk6IEVmnjE0nqmjUgx7uH0zedfcZX2YUpXjxOjvhiNNfBwHe2ROsgD/bnrgrZHjd
 tugbOtte4BFH0odhqnYwCC96/gPk3gduF/Nf/wrPgmER5nx1Qtt8AXyX/9DGTVVm1yQV cA== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u8cahr027-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 08 Nov 2023 14:41:38 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8EMZl7028371 for <grub-devel@gnu.org>; Wed, 8 Nov 2023 14:41:38 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3u7w22dccb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 08 Nov 2023 14:41:38 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3A8EfZ1L61866328
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 8 Nov 2023 14:41:35 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1123020043;
 Wed,  8 Nov 2023 14:41:35 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2301720040;
 Wed,  8 Nov 2023 14:41:33 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.43.222.192]) by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  8 Nov 2023 14:41:32 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Subject: [PATCH] ieee1275/ofdisk: vscsi lun handling on lun len
Date: Wed,  8 Nov 2023 20:10:35 +0530
Message-ID: <20231108144034.372110-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: MVIUp2lCVFQDZS0nSQD18mQdWLXXkXYz
X-Proofpoint-GUID: MVIUp2lCVFQDZS0nSQD18mQdWLXXkXYz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-08_03,2023-11-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 mlxlogscore=819 malwarescore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 mlxscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311080120
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=mchauras@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

VGhlIHJldHVybmVkIGRhdGEgZm9yICJ2c2NzaS1yZXBvcnQtbHVucyIgaXMgYWN0dWFsbHkgYW4g
YXJyYXkgb2ZkaXNrCmJ1ZmZlci1hZGRyIGFuZCBidWZmZXItbGVuIHBhaXJzLiBUaGUgZXhwcmVz
c2lvbiAiKGFyZ3MudGFibGUgKyA0ICsgOCAqIGkpIgppcyBpbmNvcnJlY3QsIGluIGFkZGl0aW9u
IHRvIGJlaW5nIGNvbmZ1c2luZy4gSW4gYWRkaXRpb24sIHRoZSBsaXN0IG9mCmx1bnMgaXMgbm90
IE5VTEwtdGVybWluYXRlZCwgYXMgaW1wbGVtZW50ZWQgYnkgdGhlICJ3aGlsZSAoKnB0cikiOgpz
aW5jZSB0aGUgZmlyc3QgcmVwb3J0ZWQgTFVOIGlzIGxpa2VseSB0byBiZSAiMCIgdGhpcyBsb29w
IGVuZHMgdXAKcHJvY2Vzc2luZyBubyBMVU5zIGF0IGFsbCBpbiBtb3N0IGNhc2VzLiBUaGUgbGlz
dCBvZiBMVU5zIGlzIHRlcm1pbmF0ZWQKYWNjb3JkaW5nIHRvIGxlbmd0aCwgbm90IGJ5IGEgdmFs
dWUuCgpTaWduZWQtb2ZmLWJ5OiBNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YSA8bWNoYXVyYXNAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDExICsr
KysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIGIvZ3J1Yi1j
b3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKaW5kZXggYzU4YTFmY2U4Li5lY2E0NDdkYzAgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCisrKyBiL2dydWItY29y
ZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCkBAIC0yMjUsOCArMjI1LDEyIEBAIGRldl9pdGVyYXRl
IChjb25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyAqYWxpYXMpCiAJZ3J1Yl9pZWVl
MTI3NV9jZWxsX3QgdGFibGU7CiAgICAgICB9CiAgICAgICBhcmdzOworICAgICAgc3RydWN0IGx1
bl9sZW4geworCWdydWJfdWludDY0X3QgKmJ1Zl9hZHI7CisJZ3J1Yl91aW50NjRfdCBidWZfbGVu
OworICAgICAgfSAqdGJsOwogICAgICAgY2hhciAqYnVmLCAqYnVmcHRyOwotICAgICAgdW5zaWdu
ZWQgaTsKKyAgICAgIHVuc2lnbmVkIGksIGo7CiAKICAgICAgIGlmIChncnViX2llZWUxMjc1X29w
ZW4gKGFsaWFzLT5wYXRoLCAmaWhhbmRsZSkpCiAJcmV0dXJuOwpAQCAtMjUxLDEyICsyNTUsMTMg
QEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICphbGlh
cykKIAlyZXR1cm47CiAgICAgICBidWZwdHIgPSBncnViX3N0cGNweSAoYnVmLCBhbGlhcy0+cGF0
aCk7CiAKKyAgICAgIHRibCA9IChzdHJ1Y3QgbHVuX2xlbiAqKWFyZ3MudGFibGU7CiAgICAgICBm
b3IgKGkgPSAwOyBpIDwgYXJncy5uZW50cmllczsgaSsrKQogCXsKIAkgIGdydWJfdWludDY0X3Qg
KnB0cjsKIAotCSAgcHRyID0gKihncnViX3VpbnQ2NF90ICoqKSAoYXJncy50YWJsZSArIDQgKyA4
ICogaSk7Ci0JICB3aGlsZSAoKnB0cikKKwkgIHB0ciA9IChncnViX3VpbnQ2NF90ICopKGdydWJf
YWRkcl90KXRibFtpXS5idWZfYWRyOworCSAgZm9yIChqID0gMDsgaiA8IHRibFtpXS5idWZfbGVu
OyBqKyspCiAJICAgIHsKIAkgICAgICBncnViX3NucHJpbnRmIChidWZwdHIsIDMyLCAiL2Rpc2tA
JSIgUFJJeEdSVUJfVUlOVDY0X1QsICpwdHIrKyk7CiAJICAgICAgZGV2X2l0ZXJhdGVfcmVhbCAo
YnVmLCBidWYpOwotLSAKMi40MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
