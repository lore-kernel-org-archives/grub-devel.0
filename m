Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0EE5D12D69
	for <grub-devel@archiver.kernel.org>; Wed,  3 Dec 2025 14:32:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQnuA-00039T-Q3; Wed, 03 Dec 2025 09:32:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vQnts-00032w-7f
 for grub-devel@gnu.org; Wed, 03 Dec 2025 09:32:12 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vQnta-0000J5-5r
 for grub-devel@gnu.org; Wed, 03 Dec 2025 09:32:11 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B3Arr6Z021659;
 Wed, 3 Dec 2025 14:31:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=91mTUJSTN8qJ2VFTWDsbJWFI1T0/Pq+dQp+o1MKN8
 xo=; b=K0XqbmxyNOcWJKMBT7y9e1QYKY4bj1RGcHKQlNj4iiVzKdL+LbXNvwt4J
 zsQWCM3klJjFt4JHr6Er3g3+Jb7bn1qeUW/D59wfqMjYO2Lc6xPb3jN89FsIdj47
 IYUWFNCs2qMqIrzzaDr483SjCi2YpOviQS6Wm/0eSXGCeg37mrwaHZBqJO/7LArd
 CcN5P3KJSo7usFZci/oyFkJyT1W1DpxKQ8pVRSJa/EQNWtlCxqU3LEF/P0ZHRbkI
 7K+6vXQ4ptky1FWYmWLmaoyGaat2WcalwAr8GjmDi0WEEnxXXj439WwsvPHuHXqZ
 DNxf0ejJvMEfc3wa5X0aa1eA6knCQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrbgbb25-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 03 Dec 2025 14:31:25 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B3E9LpK021504;
 Wed, 3 Dec 2025 14:31:24 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4at8c6bq2m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 03 Dec 2025 14:31:24 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B3EVKCC55640552
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 3 Dec 2025 14:31:20 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A565920049;
 Wed,  3 Dec 2025 14:31:20 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5BBD020040;
 Wed,  3 Dec 2025 14:31:19 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.220.120])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  3 Dec 2025 14:31:19 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
Date: Wed,  3 Dec 2025 20:00:36 +0530
Message-ID: <20251203143036.30898-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 4PbqRzA-FlnbC2dIITdYPa5K7SukskTW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAxNiBTYWx0ZWRfX/xByG231x0QC
 RP6FivJYgZrclfog934YzqLhUpxQ+MmzSlAPBdTWspLTcrlcxO8eIL3K3ZYds0+GLGZv9tJ1Nzg
 9KLb06AKSqNRVCA87X6ItKKNDPcFV8FRyon6gz+i7WTyl8temu/0lQX6XW3l4z3jeBcMz1ixR7X
 iPuOoUmGKwmbObQjlnuSzDwUFpK4gtby+9uoOddEDjFBwSe8Tjv9Pr4vvd2sPyh8p0h4IhLYPC3
 tJuxcXSbdnNXTULwY46FzO5AWPHHMi3HnuYVSK33feMDvUuzNb+BjKZOpaTC9sQLiaMnjosUVp9
 ysC8x46IbG5g7LFF/0nRfdr4i8hXfIx2coGzEe67EG89vvnQB1D6OTw4tGdbY9jwuaM0p90PYQN
 j8FtU85dhtZ7KZh/Zvo5Ib3rhjDSfw==
X-Authority-Analysis: v=2.4 cv=UO7Q3Sfy c=1 sm=1 tr=0 ts=693049bd cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=W-MqsN1Ex5b-JR-8n48A:9
X-Proofpoint-GUID: 4PbqRzA-FlnbC2dIITdYPa5K7SukskTW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-03_01,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511290016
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

VGhlIGdydWItbWtpbWFnZSBkb2VzIG5vdCBhZGQgemVybyBwYWRkaW5nIHdoZW4gY3JlYXRpbmcg
Y29yZS5lbGYgd2l0aCBhbgphcHBlbmRlZCBzaWduYXR1cmUgc2l6ZSB0aGF0IGlzIG5vdCBhbGln
bmVkIHRvIGEgbXVsdGlwbGUgb2YgNCBieXRlcy4KRmlybXdhcmUgaXMgdW5hYmxlIHRvIHJlYWQg
dGhlIG1hZ2ljIHN0cmluZyAifk1vZHVsZSBzaWduYXR1cmUgYXBwZW5kZWR+Igpmcm9tIGNvcmUu
ZWxmLgoKVG8gZml4IHRoaXMsIHJvdW5kIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSBzaXplICsgYXBw
ZW5kZWQgc2lnbmF0dXJlIEVMRiBub3RlCnNpemUgdXAgdG8gdGhlIG5lYXJlc3QgbXVsdGlwbGUg
b2YgYSA0LWJ5dGUgYWxpZ25tZW50IGFuZCB0cnVuY2F0ZSBpdCB0byB0aGUKYXBwZW5kZWQgc2ln
bmF0dXJlIHNpemUuCgpFeGFtcGxlOgpncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAt
byBjb3JlLmVsZiAtZCBncnViLWNvcmUgLXAgL2dydWIyIC14IFwKICBrZXJuZWwuZGVyIC0tYXBw
ZW5kZWQtc2lnbmF0dXJlLXNpemUgNDkwIC4uLgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIHV0aWwvZ3J1Yi1ta2ltYWdleHgu
YyB8IDggKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtpbWFnZXh4LmMgYi91dGlsL2dydWItbWtp
bWFnZXh4LmMKaW5kZXggN2ZlMmUzNWU2Li4wN2E4MGEzNmQgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1
Yi1ta2ltYWdleHguYworKysgYi91dGlsL2dydWItbWtpbWFnZXh4LmMKQEAgLTI0OCw3ICsyNDgs
MTMgQEAgU1VGRklYIChncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxmKSAoY29uc3Qgc3RydWN0IGdy
dWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVzYwogICBpZiAoYXBwc2lnX3NpemUpCiAgICAgewog
ICAgICAgcGhudW0rKzsKLSAgICAgIGZvb3Rlcl9zaXplICs9IEFMSUdOX1VQIChzaXplb2YgKHN0
cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3RlKSwgNCk7CisgICAgICAvKgorICAgICAg
ICogUm91bmRzIGEgYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgKyBhcHBlbmRlZCBzaWduYXR1cmUg
bm90ZSBzaXplIHVwIHRvCisgICAgICAgKiB0aGUgbmVhcmVzdCBtdWx0aXBsZSBvZiBhIDQtYnl0
ZSBhbGlnbm1lbnQuCisgICAgICAgKi8KKyAgICAgIGZvb3Rlcl9zaXplICs9IEFMSUdOX1VQIChz
aXplb2YgKHN0cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3RlKSArIGFwcHNpZ19zaXpl
LCA0KTsKKyAgICAgIC8qIFRydW5jYXRpbmcgdG8gYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUuICov
CisgICAgICBmb290ZXJfc2l6ZSAtPSBhcHBzaWdfc2l6ZTsKICAgICB9CiAKICAgaWYgKGltYWdl
X3RhcmdldC0+aWQgIT0gSU1BR0VfTE9PTkdTT05fRUxGKQotLSAKMi41MC4xIChBcHBsZSBHaXQt
MTU1KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
