Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52D7DCAC592
	for <grub-devel@archiver.kernel.org>; Mon, 15 Sep 2025 15:13:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyAsP-0003M5-Jo; Mon, 15 Sep 2025 11:12:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1uy3Yg-00073F-H5
 for grub-devel@gnu.org; Mon, 15 Sep 2025 03:23:30 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sridharm@linux.ibm.com>)
 id 1uy3YT-0000o3-0w
 for grub-devel@gnu.org; Mon, 15 Sep 2025 03:23:28 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58F43SuU023352;
 Mon, 15 Sep 2025 07:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=26D0UXg3FzKYPjdztoZZA0KX5Z333HY1dpe8pWEs4
 0U=; b=BprnGHA5cUHaFVjckJ9GKQ2ePEA6UPwsY9V+YsRcccoAhzv4zK66q/pmK
 u6BXtJdCwaEbg63aGdvPtzLB/Ka38Kh26plo7eaxiqS5FUiPLybcV64Xdb5BBAAa
 2zxeEeM6ZIoBheiYE5LgmUi1b2G39Z0TydAXzAFVihoBqCJuadCjT4qCCv2oAKIl
 DJKKKF//43h/sGudgSaEiLfNH1p8RzEBJj519iRBIg1Kshuv8I7BQV3ph/p/kN8n
 QZblWlt6C/latslb8DAZpMqBqgmWgvtM9ASKpFn5fW7pVdNU0UfzwM4CnxFIAN+C
 /bsHQBR4ewXfNk6npFZuQnbpUO9CQ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49504b12gr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 07:23:08 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58F7GDha016446;
 Mon, 15 Sep 2025 07:23:07 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49504b12g5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 07:23:07 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58F35tDb022347;
 Mon, 15 Sep 2025 07:23:06 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495kxpd6d3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Sep 2025 07:23:06 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58F7N2fB35783138
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 15 Sep 2025 07:23:02 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 561C920043;
 Mon, 15 Sep 2025 07:23:02 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 68D0920040;
 Mon, 15 Sep 2025 07:23:00 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.79.193.20])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 15 Sep 2025 07:23:00 +0000 (GMT)
From: Sridhar Markonda <sridharm@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, sudhakar@linux.ibm.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com
Subject: [PATCH] docs/grub.texi: Fix build warnings in libgcrypt and blsuki doc
Date: Mon, 15 Sep 2025 12:52:59 +0530
Message-Id: <20250915072259.6274-1-sridharm@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTEzMDAyMCBTYWx0ZWRfX41Vr9/QdiEsF
 GL57uHDsZcH7XhGsXn1g5woMaAxswPbG3QzR5aokEEFO9iZBSd5/y9LnwfJAd8YWtLETDybKdYU
 akDKdx40YgQd1OAaJ2aZm9rCTW1g0q/dAe14Fc4wtCkoo+ElTJQf3tjplI4CT9nrWFeA9dAT3qv
 9S2pFXiTqbGj4/eVAJGnXvKclQ8ujLK2Xqp4EQ3qxjeHaaPuWq4q02FfaPKTVuyBNu2nKg8fTIb
 x6pBe3/e9VC2PLYNmZyiMUwlVC4RGLhAkoMbi/rjlRoQJ8mq9Pkrk8EFdqs6pRtZ6AdLaSC2fGU
 B7+Ma8N/gDlU7x50FbATcizNeQzgJQvQp55eDg2o+jsGhN/gK7qmeSyU7n8c18WJ/whQLvfGq5P
 VLuLxg1W
X-Proofpoint-ORIG-GUID: NMU-MgSjG8eKaVJ3Oeh5uvePAIaOa9vf
X-Authority-Analysis: v=2.4 cv=dt/bC0g4 c=1 sm=1 tr=0 ts=68c7bedc cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=yJojWOMRYYMA:10 a=nv23E9fyAAAA:8 a=VnNF1IyMAAAA:8 a=fxhdxE6rNAJL6xUBAewA:9
 a=ehkDpipTsgk7cDPTKqUC:22
X-Proofpoint-GUID: oj_xqepxy5cYAfPOoJFVmfgqe_TOmzdz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-15_03,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0
 spamscore=0 clxscore=1011 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509130020
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sridharm@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 15 Sep 2025 11:12:18 -0400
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

Rm9sbG93aW5nIHdhcm5pbmdzIHRocm93biBkdXJpbmcgYnVpbGQgbGliZ3JjeXB0IGFuZCBibHVz
a2kgZG9jCgpncnViLnRleGk6NDc0NDogd2FybmluZzogbm9kZSBuZXh0IHBvaW50ZXIgZm9yIGBn
Y3J5X2FyY2ZvdXJfbW9kdWxlJyBpcyBgZ2NyeV9ibGFrZTJfbW9kdWxlJyBidXQgbmV4dCBpcyBg
Z2NyeV9hcmlhX21vZHVsZScgaW4gbWVudQpncnViLnRleGk6NDc0NDogd2FybmluZzogbm9kZSBw
cmV2IHBvaW50ZXIgZm9yIGBnY3J5X2FyY2ZvdXJfbW9kdWxlJyBpcyBgZ2NyeV9hcmlhX21vZHVs
ZScgYnV0IHByZXYgaXMgYGZ1bmN0aW9uYWxfdGVzdF9tb2R1bGUnIGluIG1lbnUKZ3J1Yi50ZXhp
OjQ3NTE6IHdhcm5pbmc6IG5vZGUgcHJldiBwb2ludGVyIGZvciBgZ2NyeV9ibGFrZTJfbW9kdWxl
JyBpcyBgZ2NyeV9hcmNmb3VyX21vZHVsZScgYnV0IHByZXYgaXMgYGdjcnlfYXJpYV9tb2R1bGUn
IGluIG1lbnUKZ3J1Yi50ZXhpOjg1MzI6IHdhcm5pbmc6IG5vZGUgbmV4dCBwb2ludGVyIGZvciBg
dHJ1c3QnIGlzIGB1bnNldCcgYnV0IG5leHQgaXMgYHVraScgaW4gbWVudQpncnViLnRleGk6ODU0
OTogd2FybmluZzogbm9kZSBuZXh0IHBvaW50ZXIgZm9yIGB1bnNldCcgaXMgYHVraScgYnV0IG5l
eHQgaXMgYHZlcmlmeV9kZXRhY2hlZCcgaW4gbWVudQpncnViLnRleGk6ODU0OTogd2FybmluZzog
bm9kZSBwcmV2IHBvaW50ZXIgZm9yIGB1bnNldCcgaXMgYHRydXN0JyBidXQgcHJldiBpcyBgdWtp
JyBpbiBtZW51CmdydWIudGV4aTo4NTU3OiB3YXJuaW5nOiBub2RlIG5leHQgcG9pbnRlciBmb3Ig
YHVraScgaXMgYHZlcmlmeV9kZXRhY2hlZCcgYnV0IG5leHQgaXMgYHVuc2V0JyBpbiBtZW51Cmdy
dWIudGV4aTo4NTU3OiB3YXJuaW5nOiBub2RlIHByZXYgcG9pbnRlciBmb3IgYHVraScgaXMgYHVu
c2V0JyBidXQgcHJldiBpcyBgdHJ1c3QnIGluIG1lbnUKZ3J1Yi50ZXhpOjg2MDA6IHdhcm5pbmc6
IG5vZGUgcHJldiBwb2ludGVyIGZvciBgdmVyaWZ5X2RldGFjaGVkJyBpcyBgdWtpJyBidXQgcHJl
diBpcyBgdW5zZXQnIGluIG1lbnUKCkZpeCBvcmRlciBvZiBnY3J5X2FyaWFfbW9kdWxlIGFuZCB1
bnNldCBub2RlcwoKU2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1AbGlu
dXguaWJtLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDI2ICsrKysrKysrKysrKystLS0tLS0t
LS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCBiODFl
YjFkOTMuLmQ2N2FlYjg4NiAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9n
cnViLnRleGkKQEAgLTQ3MTAsMTEgKzQ3MTAsNiBAQCBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBw
b3J0IGZ1bmN0aW9ucyAoaGVscGVyIGZ1bmN0aW9ucykgZm9yIGZpbGUgc3lzdGVtcy4KIFRoaXMg
bW9kdWxlIHByb3ZpZGVzIHN1cHBvcnQgZm9yIHJ1bm5pbmcgdGhlIEdSVUIgZnVuY3Rpb25hbCB0
ZXN0cyB1c2luZwogY29tbWFuZHMgQGNvbW1hbmR7ZnVuY3Rpb25hbF90ZXN0fSBhbmQgQGNvbW1h
bmR7YWxsX2Z1bmN0aW9uYWxfdGVzdH0uCiAKLUBub2RlIGdjcnlfYXJpYV9tb2R1bGUKLUBzZWN0
aW9uIGdjcnlfYXJpYQotVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEFSSUEg
Y2lwaGVyLgotVGhpcyBHUlVCIG1vZHVsZSBpcyBiYXNlZCBvbiBsaWJnY3J5cHQuCi0KIEBub2Rl
IGdjcnlfYXJjZm91cl9tb2R1bGUKIEBzZWN0aW9uIGdjcnlfYXJjZm91cgogVGhpcyBtb2R1bGUg
cHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIGFyY2ZvdXIgc3RyZWFtIGNpcGhlciBhbHNvIGtub3du
IGFzIFJDNC4KQEAgLTQ3MjIsNiArNDcxNywxMSBAQCBJZiBzZWN1cml0eSBpcyBhIGNvbmNlcm4s
IFJDNCAvIGFyY2ZvdXIgY2lwaGVyIGlzIGNvbnNpZGVyIGJyb2tlbiAobXVsdGlwbGUKIGtub3du
IHZ1bG5lcmFiaWxpdGllcyBtYWtlIHRoaXMgaW5zZWN1cmUpLgogVGhpcyBHUlVCIG1vZHVsZSBp
cyBiYXNlZCBvbiBsaWJnY3J5cHQuCiAKK0Bub2RlIGdjcnlfYXJpYV9tb2R1bGUKK0BzZWN0aW9u
IGdjcnlfYXJpYQorVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3VwcG9ydCBmb3IgdGhlIEFSSUEgY2lw
aGVyLgorVGhpcyBHUlVCIG1vZHVsZSBpcyBiYXNlZCBvbiBsaWJnY3J5cHQuCisKIEBub2RlIGdj
cnlfYmxha2UyX21vZHVsZQogQHNlY3Rpb24gZ2NyeV9ibGFrZTIKIFRoaXMgbW9kdWxlIHByb3Zp
ZGVzIHN1cHBvcnQgZm9yIHRoZSBCTEFLRTJiIGFuZCBCTEFLRTJzIG1lc3NhZ2UgZGlnZXN0cy4K
QEAgLTgzNzIsMTQgKzgzNzIsNiBAQCBpbmZvcm1hdGlvbi4KIEBlbmQgZGVmZm4KIAogCi1Abm9k
ZSB1bnNldAotQHN1YnNlY3Rpb24gdW5zZXQKLQotQGRlZmZuIENvbW1hbmQgdW5zZXQgZW52dmFy
Ci1VbnNldCB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgQHZhcntlbnZ2YXJ9LgotQGVuZCBkZWZm
bgotCi0KIEBub2RlIHVraQogQHN1YnNlY3Rpb24gdWtpCiAKQEAgLTg0MTIsNiArODQwNCwxNCBA
QCB3aWxsIGJlIGFkZGVkIHRvIHRoZSBHUlVCIG1lbnUuCiBGb3IgbW9yZSBpbmZvcm1hdGlvbiBv
biBVS0ksIHNlZTogQHVyZWZ7aHR0cHM6Ly91YXBpLWdyb3VwLm9yZy9zcGVjaWZpY2F0aW9ucy9z
cGVjcy91bmlmaWVkX2tlcm5lbF9pbWFnZS8sIFRoZSBVbmlmaWVkIEtlcm5lbCBJbWFnZSBTcGVj
aWZpY2F0aW9ufQogQGVuZCBkZWZmbgogCitAbm9kZSB1bnNldAorQHN1YnNlY3Rpb24gdW5zZXQK
KworQGRlZmZuIENvbW1hbmQgdW5zZXQgZW52dmFyCitVbnNldCB0aGUgZW52aXJvbm1lbnQgdmFy
aWFibGUgQHZhcntlbnZ2YXJ9LgorQGVuZCBkZWZmbgorCisKIEBpZ25vcmUKIEBub2RlIHZiZWlu
Zm8KIEBzdWJzZWN0aW9uIHZiZWluZm8KLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
