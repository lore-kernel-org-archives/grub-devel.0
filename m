Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AADFDC25B79
	for <grub-devel@archiver.kernel.org>; Mon, 27 May 2024 13:38:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBaYA-0000rY-CH; Mon, 27 May 2024 09:38:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sBaY9-0000rM-3q
 for grub-devel@gnu.org; Mon, 27 May 2024 09:38:05 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1sBaY7-0000Ku-GU
 for grub-devel@gnu.org; Mon, 27 May 2024 09:38:04 -0400
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44RDbVHm008633; Mon, 27 May 2024 13:37:59 GMT
DKIM-Signature: =?UTF-8?Q?v=3D1; _a=3Drsa-sha256; _c=3Drelaxed/relaxed;
 _d=3Dibm.com; _h=3Dcc?=
 =?UTF-8?Q?:content-transfer-encoding:date:from:message-id:mime-version:su?=
 =?UTF-8?Q?bject:to;_s=3Dpp1;_bh=3DYMkc/sUkHbYK5CYU9BWQzoiLrc3G5jG97L5YZkF?=
 =?UTF-8?Q?YQ5s=3D;_b=3Dm/QE0nS9H4ossKZwXhtgBZ0D3Odu4xBAqwZOhIxAnsyEqEfaMr?=
 =?UTF-8?Q?AoNolX77N9zp2iWEIT_2HV+B+s5FazXN8iLf9wRZsVluApFac38AweXBsUzmlSt?=
 =?UTF-8?Q?+Vt4asJ/6GVqNuDcW749HDlT_3UszIGGoYgpEgvxCm0p9bAZHNLUXrK0HtE0OB4?=
 =?UTF-8?Q?N9snWhidxqe9cwUs3k/uAjI8+pRLyZ_mq4IYDKNtFSA4RVCA/YXaeLWc2EHBs+e?=
 =?UTF-8?Q?mAQsncV1qAy0SB7vvheSMykV5KN6JEpALiUv_9X68vxjkefMPadWGh33tpYwD2W?=
 =?UTF-8?Q?0602jhXphqCkYkcB21gLOylyaeCKoFDdyjQsg7nXDL_8g=3D=3D_?=
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ycu7cr03r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 May 2024 13:37:58 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44RAfvuc006684; Mon, 27 May 2024 13:37:58 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ybtat9hm3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 May 2024 13:37:58 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44RDbmTd54722998
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 May 2024 13:37:50 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 397B820049;
 Mon, 27 May 2024 13:37:48 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2C1BD20040;
 Mon, 27 May 2024 13:37:46 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.77.179]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 May 2024 13:37:45 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: brking@linux.ibm.com, meghanaprakash@in.ibm.com, msuchanek@suse.com,
 mchang@suse.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] Mandatory install device check for PowerPC
Date: Mon, 27 May 2024 19:07:19 +0530
Message-Id: <20240527133719.39240-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: jnksR4K17wypMF5yfwgmKkhTfr8akfAA
X-Proofpoint-GUID: jnksR4K17wypMF5yfwgmKkhTfr8akfAA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.12.28.16
 definitions=2024-05-27_03,2024-05-24_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0
 mlxlogscore=889 priorityscore=1501 adultscore=0 bulkscore=0 phishscore=0
 suspectscore=0 mlxscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405270112
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

VGhpcyBwYXRjaCBhZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZpY2Ugd2hpbGUgaW5zdGFsbGlu
ZyBncnViIGZvciBQb3dlclBDLgpJZiBpbnN0YWxsX2RldmljZSBpcyBub3QgbWVudGlvbmVkIGlu
IGdydWIyLWluc3RhbGwsIHRoZSBlcnJvciB3aWxsIGJlIHRocm93bi4KUnVubmluZyBncnViMi1p
bnN0YWxsIG9uIFBvd2VyUEMgd2l0aG91dCB0aGUgaW5zdGFsbF9kZXZpY2UgbWF5IApyZXN1bHQg
aW4gYm9vdCBjb3JydXB0aW9uLgoKU2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlz
aEBsaW51eC5pYm0uY29tPgotLS0KIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAyICsrCiAxIGZpbGUg
Y2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWluc3RhbGwu
YyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggNWJhYmM3YS4uMTkyZDJhOCAxMDA2NDQKLS0t
IGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dydWItaW5zdGFsbC5jCkBAIC05NzAs
NiArOTcwLDggQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgICBjYXNlIEdSVUJf
SU5TVEFMTF9QTEFURk9STV9QT1dFUlBDX0lFRUUxMjc1OgogICAgICAgaWYgKGluc3RhbGxfZGV2
aWNlKQogCWlzX3ByZXAgPSAxOworICAgICAgZWxzZQorICAgICAgICBncnViX3V0aWxfZXJyb3Ig
KCIlcyIsIF8oImluc3RhbGwgZGV2aWNlIGlzbid0IHNwZWNpZmllZCIpKTsKICAgICAgIGJyZWFr
OwogICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX01JUFNfQVJDOgogICAgIGNhc2UgR1JV
Ql9JTlNUQUxMX1BMQVRGT1JNX01JUFNFTF9BUkM6Ci0tIAoyLjM5LjMKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
