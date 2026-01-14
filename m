Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A46BD31A0E
	for <grub-devel@archiver.kernel.org>; Wed, 14 Jan 2026 05:06:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vft5O-0004JI-HJ; Wed, 14 Jan 2026 00:06:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vft5L-0004G1-Sf
 for grub-devel@gnu.org; Wed, 14 Jan 2026 00:06:24 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vft5J-0002KW-O1
 for grub-devel@gnu.org; Wed, 14 Jan 2026 00:06:23 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60E3rjMx029996;
 Wed, 14 Jan 2026 05:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=k0+69d
 q8Kjv1YVD0BtuaGHe1+3GTHrDJKDKjBGUI+MA=; b=ZgcnuuCxGJALA8+nGQVH3N
 wuP/HXN+kJZgxkdSFPg7Z1x9zZQoloTvHW5tma0i7c8uB8mKEnC2cZsMOoV0G02s
 zDU+ZcB54sbvtUKVFQJeplB3ZcNAwPdz6kRcZNoAzOLJBJVnVv2lJLFK9au51gei
 3PIeEX3q3mYPw+cTTtrVQylx41rG7PxJr+IpcZgor+KAfIm8OOaZdFQR2Bca6StH
 D+rXZ2H5A8KrTxnKsWDcixNL522qo+4NDju/q+qdlTGP/CVnqYq7YkX62Jle1Jak
 j7br1NIpFMKUZZC6ajR2RvnmaGmawt9N32bu/7V6jxUgC99MvHc0Jtr6MjBxB3cA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bkedsyd0g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Jan 2026 05:06:18 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 60E51Y8N010398;
 Wed, 14 Jan 2026 05:06:17 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bkedsyd0d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Jan 2026 05:06:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60E1EBVP002565;
 Wed, 14 Jan 2026 05:06:16 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4bm13srf9d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 14 Jan 2026 05:06:16 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60E56FDw28770978
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Jan 2026 05:06:15 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2923B2004B;
 Wed, 14 Jan 2026 05:06:15 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D134220040;
 Wed, 14 Jan 2026 05:06:13 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.19.191])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 14 Jan 2026 05:06:13 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] build: Add grub-core/tests/crypto_cipher_mode_vectors.h
 file to EXTRA_DIST
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20260113180058.15314-1-daniel.kiper@oracle.com>
Date: Wed, 14 Jan 2026 10:36:00 +0530
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, development@efficientek.com, 
 phcoder@gmail.com, ross.philipson@oracle.com, ssrish@linux.ibm.com
Message-Id: <0A0CD595-2EBB-4133-B9C5-8E5EB888BC1C@linux.ibm.com>
References: <20260113180058.15314-1-daniel.kiper@oracle.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTE0MDAzNCBTYWx0ZWRfX/rx9JGYAX9Pn
 PMhuHkjgBc6ushuBGMM1dqVFcFbUuT+cPpYnWrvfqq2E0NK6AAg/OOFMQSBSQaOVy2hTzLaERON
 623gGxRNvfhLYxSqF1qx/mJ+2W8cOU86nrhK2qr61i+NLpBMS+ya8IbK7qUVjWm1kgUizkGqp4K
 ZVNkkzIQVs4c9C2B1jQFb3Vg55vD2HmR8tbZYS2zH5JdGiWo8zcDyWIw72dV4WhElgxUcsE9Yur
 qTv05Cmy4xnD4Kc0MDNOHG8Rgi6miD2rmQZjzRRdDxOXsRA5UB20Ch4eVHdR3q/UegO2REMFS3I
 olTA8n+jBkMqaSje6DzAqrnfSigU6O6Mm3FHIkZATg73OQAF5sPIwiTN1XxzwI60XN0nxI7Ygw4
 rsD9kas3LGbtRDnnQAmZG68D/bZiJ9RhrMHJabGlr4JSEaUTiiE7CvGOgjeDagQZzyAjeHtfBrX
 W2+//hGNa7YFQza/8sQ==
X-Proofpoint-GUID: MVz1zIgoI0pSfgdSsXWup_8DQ6cZENjE
X-Authority-Analysis: v=2.4 cv=WLJyn3sR c=1 sm=1 tr=0 ts=6967244a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 5QyJ9opB85PYFVyw8H9HPzJAB-PVopsM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-14_01,2026-01-09_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 malwarescore=0 phishscore=0 suspectscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2512120000
 definitions=main-2601140034
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

Cgo+IE9uIDEzIEphbiAyMDI2LCBhdCAxMTozMOKAr1BNLCBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPiB3cm90ZToKPiAKPiBUaGlzIGZpbGUgd2FzIG5vdCBhZGRlZCB0byBF
WFRSQV9ESVNUIGR1cmluZyB0ZXN0IGNyZWF0aW9uLgo+IAo+IEZpeGVzOiA1MWViYzZmNjcgKHRl
c3RzOiBBZGQgZnVuY3Rpb25hbCB0ZXN0cyBmb3IgZWNiL2NiYyBoZWxwZXJzKQo+IAo+IFNpZ25l
ZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpSZXZpZXdl
ZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgoKVGhhbmtz
LApTdWRoYWthciAgCj4gLS0tCj4gY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IHwgMSArCj4gMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCj4gCj4gZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZp
bGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAo+IGluZGV4IDI4OGJhMWY4
Ny4uZDIyYjZjODYyIDEwMDY0NAo+IC0tLSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAo+ICsr
KyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdAo+IEBAIC03Miw2ICs3Miw3IEBAIEVYVFJBX0RJ
U1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMQo+IEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5k
ICQodG9wX3NyY2RpcikvaW5jbHVkZSAtbmFtZSAnKi5oJykKPiBFWFRSQV9ESVNUICs9ICQoc2hl
bGwgZmluZCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS9saWIgLW5hbWUgJyouaCcpCj4gRVhUUkFf
RElTVCArPSBncnViLWNvcmUvZWZpZW11L3J1bnRpbWUvY29uZmlnLmgKPiArRVhUUkFfRElTVCAr
PSBncnViLWNvcmUvdGVzdHMvY3J5cHRvX2NpcGhlcl9tb2RlX3ZlY3RvcnMuaAo+IEVYVFJBX0RJ
U1QgKz0gZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvYXNuMV90ZXN0LmgKPiBFWFRSQV9ESVNUICs9ICQo
c2hlbGwgZmluZCAkKHRvcF9zcmNkaXIpL2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzIC1uYW1l
ICcqLmgnKQo+IEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvZ3J1Yi1j
b3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3RvciAtbmFtZSAnKi5oJykKPiAtLSAKPiAyLjEx
LjAKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
