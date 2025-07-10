Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E8C2C83F17
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 15:14:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZsxl-0006Iu-5c; Thu, 10 Jul 2025 11:13:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZsu9-0003lh-Gs
 for grub-devel@gnu.org; Thu, 10 Jul 2025 11:09:47 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZsu6-0006LU-Rb
 for grub-devel@gnu.org; Thu, 10 Jul 2025 11:09:45 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56ABp2Gh013115;
 Thu, 10 Jul 2025 15:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=IxrIAO
 288XcePy/OO6MKz/83AB4Ie7fZMzwONgYbAvs=; b=MOKGeRMHqqpM0Qep5qTAn2
 g2Adl9Ktm1lA2BlJ0GS2S/QdcMHqAxVwKF2ceLVnlbHwJ2P3xY9DK//eSIIhxuZ6
 4podUuc0gPDhlxnO34mDC2OXhCTxu0bdOPe0AtifeFQ9BT+yllYZ/XBsNH6m/yMz
 KZ7ejsQOA7Xvb8cd4s5M/AFjEfNEbNUCWzt6hVi3N9NZ0+ufzl8CsqU81SP/Jmqx
 b5DU6xsQQNa/5UXXgl6rPf4Yi+9z/JoyTx3lG4703EkiHIuK0UuDuyUslSQhDv5p
 RC1L1/tT/GpyF47vA6VaISkXBl4TigIpI9Z+FMi0FZ+ewRyzohSPmnO5Wae6JJKw
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47t3xdbpjg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 15:09:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56AEMU9x002865;
 Thu, 10 Jul 2025 15:09:38 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47qfvmp3u8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 10 Jul 2025 15:09:38 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56AF9bLP48235004
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Jul 2025 15:09:37 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E47A32004B;
 Thu, 10 Jul 2025 15:09:36 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AA34B20040;
 Thu, 10 Jul 2025 15:09:35 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.126])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 10 Jul 2025 15:09:35 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH 2/7] tss2: Introduce grub_tcg2_cap_pcr()
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250708083135.14809-3-glin@suse.com>
Date: Thu, 10 Jul 2025 20:39:11 +0530
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Message-Id: <E73AE952-5E3C-4388-AB85-A136AE6D66B3@linux.ibm.com>
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-3-glin@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: pt674L2e7uX6SgTNokoSdRBUPVnq6M80
X-Authority-Analysis: v=2.4 cv=MLRgmNZl c=1 sm=1 tr=0 ts=686fd7b4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=eqkM1GkdZP3Jc1FG2QwA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: pt674L2e7uX6SgTNokoSdRBUPVnq6M80
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzEwMDEyNyBTYWx0ZWRfXxBpOlT9su3ug
 eTyStZWpVUHwi9h7Dim2oQMB+2ZGAeZYTR2QeblrZFjxzLYibD4UontjkvSn5bHbQIC9EmK9TjK
 b/zqFCrllgm2wS6RGmYvG9JY2+3DJRmrn/AtiCuK/JvDEA+09FX+/zMsmBNQTpor1dQHDa3W+G7
 15WhoC7bbV5m+WVoOImnh3j2r5HkcWkuis7wMQqkyPZ3D/6uNkw9BmmWhZucsKZQdXWgZoyojIO
 t4ccH0eOrQLmnZRpzZBAL8nxPOISdBPTNSIJ1cD+l1KY7XjoQaUiWs4Bh2fO0B0jgH3vclGPVfO
 Fl32QHbra89yM24/iQWyjsJfvXgNnqYmJrlpRkI9Z6QIZniXMBZEABnwWfkhDLNOoeD0bFx4lzJ
 r6aFCqFoig/vhNq2eePngKVrJEy3byEBye8AGSYt/0sqnhDYDLU2JBIk/dbX7p6qb0e+DkMw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-10_03,2025-07-09_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0
 adultscore=0 priorityscore=1501 mlxscore=0 clxscore=1015 impostorscore=0
 malwarescore=0 mlxlogscore=999 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507100127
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

Cgo+IE9uIDggSnVsIDIwMjUsIGF0IDI6MDHigK9QTSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwg
PGdydWItZGV2ZWxAZ251Lm9yZz4gd3JvdGU6Cj4gCj4gVGhpcyBjb21taXQgaW50cm9kdWNlcyB0
aGUgZGVmaW5pdGlvbiBvZiBncnViX3RjZzJfY2FwX3BjcigpLCBhIG5ldwo+IGZ1bmN0aW9uIGRl
c2lnbmVkIHRvIGVuaGFuY2UgdGhlIHNlY3VyaXR5IG9mIHNlYWxlZCBrZXlzLiBJdHMgcHJpbWFy
eQo+IHB1cnBvc2UgaXMgdG8gImNhcCIgYSBzcGVjaWZpYyBQQ1IgYnkgZXh0ZW5kaW5nIGl0IHdp
dGggYSBTRVBBUkFUT1IKPiBldmVudC4gVGhpcyBhY3Rpb24gY3J5cHRvZ3JhcGhpY2FsbHkgYWx0
ZXJzIHRoZSBQQ1IgdmFsdWUsIG1ha2luZyBpdAo+IGltcG9zc2libGUgdG8gdW5zZWFsIGFueSBr
ZXkgdGhhdCB3YXMgcHJldmlvdXNseSBzZWFsZWQgdG8gdGhlIG9yaWdpbmFsCj4gUENSIHN0YXRl
LiBDb25zZXF1ZW50bHksIHRoZSBzZWFsZWQga2V5IHJlbWFpbnMgcHJvdGVjdGVkIGFnYWluc3QK
PiB1bmF1dGhvcml6ZWQgdW5zZWFsaW5nIGF0dGVtcHRzIHVudGlsIHRoZSBhc3NvY2lhdGVkIFBD
UnMgYXJlIHJlc2V0IHRvCj4gdGhlaXIgaW5pdGlhbCBjb25maWd1cmF0aW9uLCB0eXBpY2FsbHkg
b2NjdXJyaW5nIGR1cmluZyBhIHN1YnNlcXVlbnQKPiBzeXN0ZW0gYm9vdC4KPiAKPiBTaWduZWQt
b2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAtLS0KPiBncnViLWNvcmUvbGliL3Rz
czIvdGNnMi5oIHwgNSArKysrKwo+IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykKPiAK
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIuaCBiL2dydWItY29yZS9saWIv
dHNzMi90Y2cyLmgKPiBpbmRleCAzZDI2MzczZGQuLmM3ZTgwZDM1NSAxMDA2NDQKPiAtLS0gYS9n
cnViLWNvcmUvbGliL3RzczIvdGNnMi5oCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi90c3MyL3RjZzIu
aAo+IEBAIC0yMyw2ICsyMyw4IEBACj4gI2luY2x1ZGUgPGdydWIvZXJyLmg+Cj4gI2luY2x1ZGUg
PGdydWIvdHlwZXMuaD4KPiAKPiArI2RlZmluZSBFVl9TRVBBUkFUT1IgMHgwNAo+ICsKPiBleHRl
cm4gZ3J1Yl9lcnJfdAo+IGdydWJfdGNnMl9nZXRfbWF4X291dHB1dF9zaXplIChncnViX3NpemVf
dCAqc2l6ZSk7Cj4gCj4gQEAgLTMyLDQgKzM0LDcgQEAgZ3J1Yl90Y2cyX3N1Ym1pdF9jb21tYW5k
IChncnViX3NpemVfdCBpbnB1dF9zaXplLAo+IAkJCSAgZ3J1Yl9zaXplX3Qgb3V0cHV0X3NpemUs
Cj4gCQkJICBncnViX3VpbnQ4X3QgKm91dHB1dCk7Cj4gCj4gK2V4dGVybiBncnViX2Vycl90Cj4g
K2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3QgcGNyKTsKPiArCgpJIHRoaW5rIHRoaXMg
cGF0Y2ggc2hvdWxkIGJlIG1lcmdlZCB3aXRoIHBhdGNoIHdoaWNoIGRlZmluZSB0aGlzIGZ1bmN0
aW9ucy4KClRoYW5rcywKU3VkaGFrYXIKCj4gI2VuZGlmIC8qICEgR1JVQl9UUE0yX1RDRzJfSEVB
REVSICovCj4gLS0gCj4gMi40My4wCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2
ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
