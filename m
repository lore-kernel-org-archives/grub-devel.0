Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB187CCF9E3
	for <grub-devel@archiver.kernel.org>; Sun,  2 Nov 2025 15:03:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vFZbl-0005MH-EC; Sun, 02 Nov 2025 10:03:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZbh-0005Le-3d
 for grub-devel@gnu.org; Sun, 02 Nov 2025 10:03:02 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZbf-00085e-1M
 for grub-devel@gnu.org; Sun, 02 Nov 2025 10:03:00 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2EPC6B022636;
 Sun, 2 Nov 2025 15:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=wMZFjb
 qTr9JwxvKCqBJuC4cVwQxHyTmS0o8kRANVepo=; b=KQXMf3/Pwe4YpPg6sv6nc6
 ingtx3suibmT8aa5Nz8RGmepD+jp9NHsb6rrE0ijpQh30tlfo9Gl7PrGBOY1/yEh
 OXsdie1HAf7w+Nk9EjliE3T/YltdTxk6c2slbWWmu7QFVC2G55epu9sQm5csoPP7
 HQW5/CIvOkkR37JnYfSNGlhhnxlvhRnp0FUJi/YOhYSCdWVo1Oa5TG91n8w/djXG
 aKO9YR0VWkB2XcmJ+2T9usYaW/VgQT667Uf4ndRMGSQhLL03+6wPo6cPF298wmBb
 zbnXJwjqrwWRP99NEZTJJeh8CeOpo2Gy82Q6GYDhFiD5+rwyX9rQ0d1BX6Y7WbtQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a59xbkkba-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 15:02:56 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2A3UhF012923;
 Sun, 2 Nov 2025 15:02:55 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4a5y81hh41-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 15:02:55 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5A2F2qcx42992044
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 2 Nov 2025 15:02:52 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 158EE20049;
 Sun,  2 Nov 2025 15:02:52 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 65FC520040;
 Sun,  2 Nov 2025 15:02:51 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.31.69])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sun,  2 Nov 2025 15:02:51 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH] Fixing a memory leak in serial.c
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251028162851.63545-1-avnish@linux.ibm.com>
Date: Sun, 2 Nov 2025 20:32:39 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <5EC6C3E3-6218-47CB-B059-9591D973AED0@linux.ibm.com>
References: <20251028162851.63545-1-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTAxMDAyMSBTYWx0ZWRfX42Ujaps5jUSg
 AoMQwvpOuvP+O6BE8gdHmbXjm23AbSDRbFU7wnbEA+dteth4qUZZ1gm3iZYZxcmtbZy4kk94bGS
 vGlSoAfVHT1WwBuD5mK+8hj+b0jFXQAWwYU0Dq0aKKl2rzuIWMhFY2B4+KFyCyYFepg1E7GYKQV
 OFTVlEC8VW92ktsNaFqp+YqyHGT/aHWC/1Dsn8gLRWBQlpOVWw9i+aDlsnhZK5uvkZREANkxX4P
 ZPHH+w3HKsZ6oAc64toGpJ0LZ+DUZ5xQGT78SiXwvMR0S1sTQ28h/s2njnVySSB9Cd8xDM6lVM5
 t9LmlWhuoTUeTbqAUfKoqJRcXOV6RzIEzTp5pG2bMS7B359DxxvcpSqAaJxb0C9qG2vbdKMA8MY
 oPEe8bjYX0ykMIE/Ry+PNlLFBK5W9Q==
X-Proofpoint-GUID: XzEiX3w7iPJ-SwmQp8pNlizIBN0OZYcr
X-Authority-Analysis: v=2.4 cv=OdCVzxTY c=1 sm=1 tr=0 ts=690772a0 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: XzEiX3w7iPJ-SwmQp8pNlizIBN0OZYcr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-02_02,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1015 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511010021
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

Cgo+IE9uIDI4IE9jdCAyMDI1LCBhdCA5OjU44oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gZ3J1Yl96YWxsb2MoKSBhbGxvY2F0ZXMgbWVtb3J5
IGZvciBwb3J0LiBBbmQgaWYgdGhlIGFsbG9jYXRpb24gZm9yCj4gcG9ydC0+bmFtZSBmYWlscywg
dGhlIGZ1bmN0aW9uIHJldHVybnMgTlVMTCB3aXRob3V0IGZyZWVpbmcgdGhlCj4gcHJldmlvdXNs
eSBhbGxvY2F0ZWQgcG9ydCBtZW1vcnkuIFRoaXMgcmVzdWx0cyBpbiBhIG1lbW9yeSBsZWFrLiBU
bwo+IGF2b2lkIHRoaXMsIHdlIG11c3QgZnJlZSBwb3J0IGJlZm9yZSByZXR1cm5pbmcuCj4gCj4g
U2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2
aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClRo
YW5rcywKU3VkaGFrYXIgIAo+IC0tLQo+IGdydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5j
IHwgNiArKysrKy0KPiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jIGIv
Z3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMKPiBpbmRleCBhYzJhOGY4Li5iM2E4YTdj
IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS90ZXJtL2llZWUxMjc1L3NlcmlhbC5jCj4gKysrIGIv
Z3J1Yi1jb3JlL3Rlcm0vaWVlZTEyNzUvc2VyaWFsLmMKPiBAQCAtMjM2LDcgKzIzNiwxMSBAQCBh
ZGRfcG9ydCAoc3RydWN0IG9mc2VyaWFsX2hhc2hfZW50ICplbnQpCj4gICAgKyBncnViX3N0cmxl
biAoZW50LT5zaG9ydGVzdCkpOwo+ICAgcG9ydC0+ZWxlbSA9IGVudDsKPiAgIGlmICghcG9ydC0+
bmFtZSkKPiAtICAgIHJldHVybiBOVUxMOwo+ICsgICAgewo+ICsgICAgICBncnViX2ZyZWUgKHBv
cnQpOwo+ICsgICAgICByZXR1cm4gTlVMTDsKPiArICAgIH0KPiArCj4gICBwdHIgPSBncnViX3N0
cGNweSAocG9ydC0+bmFtZSwgImllZWUxMjc1LyIpOwo+ICAgZ3J1Yl9zdHJjcHkgKHB0ciwgZW50
LT5zaG9ydGVzdCk7Cj4gCj4gLS0gCj4gMi40Ny4xCj4gCj4gCj4gX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+
IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
