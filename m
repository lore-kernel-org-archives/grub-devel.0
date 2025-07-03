Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4BA33C77B7C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Jul 2025 07:12:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXE6p-0004g1-8a; Thu, 03 Jul 2025 03:11:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXE6m-0004ea-To
 for grub-devel@gnu.org; Thu, 03 Jul 2025 03:11:48 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXE6j-0005Ao-Is
 for grub-devel@gnu.org; Thu, 03 Jul 2025 03:11:48 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 562L8wc9018803;
 Thu, 3 Jul 2025 07:11:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=32LSql
 qqL/iCS+/8CtzFLFJzs/BtWn+bdb0W0bK2tbI=; b=Utw9PB0z39METV9JZpFLuW
 we9VEeCJDXLNRk3cPe0+Jauc6WGSI8PM02HVbyjxfKfUCUEKI/4S5NTxPqFoeUVD
 UdcnXHT+u2gr/Wf6DHsq4Iah/+zmeHU4dbaiyxkDuj+GuuZs0vQ1o2PbWiEG8sQz
 VEiIZapAREZHMji9MojCWoFt4JEJWZGuh9AeRZ3nUqfKgsU//UWIx8ezCkpnykDt
 Q0QHQpCK0Z7nb6AEPcYA55RzbsS9buSjsTRQxSqGHkGDamYHQ38sSISGBKMTEnbK
 zcFJPgexhChSgeeufq3///VrTUyKBrOYtaqaTnTsqMsm+WIzzU2jUPdEAcgi8wqQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47j83121fm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Jul 2025 07:11:41 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56342UUr021361;
 Thu, 3 Jul 2025 07:11:40 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47jwe3k8ra-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Jul 2025 07:11:40 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5637BcsI52887958
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 3 Jul 2025 07:11:39 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D5E892004F;
 Thu,  3 Jul 2025 07:11:38 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0D4D42004E;
 Thu,  3 Jul 2025 07:11:38 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.26.45])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu,  3 Jul 2025 07:11:37 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] dl: fix grub_dl_is_persistent() for EMU
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250703060941.14883-1-glin@suse.com>
Date: Thu, 3 Jul 2025 12:41:26 +0530
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Daniel Axtens <dja@axtens.net>
Message-Id: <FFFC5932-C40D-4A79-8D8A-ACFB9B71B458@linux.ibm.com>
References: <20250703060941.14883-1-glin@suse.com>
To: Gary Lin <glin@suse.com>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ugePPrmQKC1JAROmuRJb0hqBCsb1LeJ_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzAzMDA0OCBTYWx0ZWRfX5kArvsHuP/0u
 WtQiuvYf6nybeHkGkJx1ZHp0Vo//zRD6fZwZ8DbISgmFAVUhCsRwXH8GQj+GboSjpt362Zi+aS8
 uMKzLMBID8M+qsgq+O06r4kMJ2rQrmsb3B/xobmuKOg1/kw+Rj/NfJqal1PGcesRvt4Ip7BumMp
 /nZ1ZH8tjYUGoZ2dYKIk4M3iokMmRupan8r+TIe0RA6EC/JB1sUcmeCOhVosrFtuS6TkPDEyJwp
 AZbkpjiCpr95Svd3EVhgeHlWQQfKL1L2ADhHJndtnC2euLoNG4sPV2PcVr4UKYcpkhz84HEUbTU
 Y5chL6uZl0NAcHZAF+3fYkqWYV6ZlO/EEu69RQD8K6KcOy0UxMsMAke2/wGyd9n2N4gpy1oUnjf
 mHQXOuqQ56PreyHAPhkuQZEXn1Xm15nyB3x8zwkNpCUUAyCHy9b+jLJD1GNHQEnbjJoL15nY
X-Authority-Analysis: v=2.4 cv=MOlgmNZl c=1 sm=1 tr=0 ts=68662d2d cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=iox4zFpeAAAA:8
 a=JuTF4qcAAAAA:8 a=-25YgaN9Z1ger4GyQv8A:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: ugePPrmQKC1JAROmuRJb0hqBCsb1LeJ_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-03_01,2025-07-02_04,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 mlxscore=0
 adultscore=0 suspectscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 priorityscore=1501 mlxlogscore=999 spamscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507030048
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.237, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

UmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
Cgo+IE9uIDMgSnVsIDIwMjUsIGF0IDExOjM54oCvQU0sIEdhcnkgTGluIDxnbGluQHN1c2UuY29t
PiB3cm90ZToKPiAKPiBXaGVuIGF0dGVtcHRpbmcgdG8gYnVpbGQgZ3J1Yi1lbXUsIHRoZSBjb21w
aWxhdGlvbiBmYWlsZWQgd2l0aCB0aGUKPiBmb2xsb3dpbmcgZXJyb3IgbWVzc2FnZToKPiAKPiBp
bmNsdWRlL2dydWIvZGwuaDogSW4gZnVuY3Rpb24g4oCYZ3J1Yl9kbF9pc19wZXJzaXN0ZW504oCZ
Ogo+IGluY2x1ZGUvZ3J1Yi9kbC5oOjI2MjoxOiBlcnJvcjogbm8gcmV0dXJuIHN0YXRlbWVudCBp
biBmdW5jdGlvbiByZXR1cm5pbmcgbm9uLXZvaWQgWy1XZXJyb3I9cmV0dXJuLXR5cGVdCj4gCj4g
VG8gYXZvaWQgdGhlIGVyb3JyLCBtYWtlIHRoZSBmdW5jdGlvbiBhbHdheXMgcmV0dXJuIDAuCj4g
Cj4gRml4ZXM6IGJhOGVhZGRlNmJlMSAoZGw6IFByb3ZpZGUgYSBmYWtlIGdydWJfZGxfc2V0X3Bl
cnNpc3RlbnQoKSBhbmQgZ3J1Yl9kbF9pc19wZXJzaXN0ZW50KCkgZm9yIHRoZSBlbXUgdGFyZ2V0
KQo+IAo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IENjOiBEYW5p
ZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBDYzogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRo
YWthckBsaW51eC5pYm0uY29tPgo+IC0tLQo+IGluY2x1ZGUvZ3J1Yi9kbC5oIHwgMSArCj4gMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCj4gCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1
Yi9kbC5oIGIvaW5jbHVkZS9ncnViL2RsLmgKPiBpbmRleCBiODEzNWM4ZjMuLjUzYmY5YWJkYiAx
MDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvZGwuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9kbC5o
Cj4gQEAgLTI1OSw2ICsyNTksNyBAQCBncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3Qg
bW9kIF9fYXR0cmlidXRlX18oKHVudXNlZCkpKQo+IHN0YXRpYyBpbmxpbmUgaW50Cj4gZ3J1Yl9k
bF9pc19wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kIF9fYXR0cmlidXRlX18oKHVudXNlZCkpKQo+
IHsKPiArICByZXR1cm4gMDsKPiB9Cj4gI2Vsc2UKPiBzdGF0aWMgaW5saW5lIHZvaWQKPiAtLSAK
PiAyLjQzLjAKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
