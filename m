Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2941CAC5A7
	for <grub-devel@archiver.kernel.org>; Mon, 22 Sep 2025 09:31:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v0ct9-000317-HB; Mon, 22 Sep 2025 05:31:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v0csl-0002ZF-23
 for grub-devel@gnu.org; Mon, 22 Sep 2025 05:30:51 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1v0csd-0007mx-9L
 for grub-devel@gnu.org; Mon, 22 Sep 2025 05:30:50 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58M5X7Ep012992;
 Mon, 22 Sep 2025 09:30:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=FmOccq8GDZG1x9TSN
 P7ohpMpzp9DpLIRKLvVv+wRV94=; b=gad/yaP0PJ/jsjsWbANko1yuCyy5KuEbt
 hks4eF8W/WstDIbZND+J6P7PE/P0nuEsPlzAvIrHiqYmqhYRCmmGd2wCd0FzjhOq
 y+7FfyOrt4PjnuzuSG+jogPWzDpLkRcTBsH7OZa03k3y4iTHze+oeYZ4OMuIdWOh
 xhtc6Zm82sLz4rtPZIeIhauZ/DD1qRGnU8KTAewpVDD6TfAQL8nOgtx8wcHqclAJ
 hzakoKb9on78c0xZ5dVQuS4+obJZBnocrAip6xZKNj48c+1FvGwaepkfz5Fncht4
 gtrlqpqTVueVKs8mDAxPBR2JbpCeltPVHilNzxsCzt/rYHy72wNIQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 499n0j9pqk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 22 Sep 2025 09:30:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58M8VM9R018427;
 Mon, 22 Sep 2025 09:30:35 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49a7kmdet9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 22 Sep 2025 09:30:35 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58M9UV2L57934224
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 22 Sep 2025 09:30:31 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6D5802004B;
 Mon, 22 Sep 2025 09:30:31 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 046E52004E;
 Mon, 22 Sep 2025 09:30:26 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.218.27])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 22 Sep 2025 09:30:23 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v12 20/22] docs/grub: Document signing GRUB under UEFI
Date: Mon, 22 Sep 2025 14:58:01 +0530
Message-ID: <20250922092814.39630-21-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250922092814.39630-1-sudhakar@linux.ibm.com>
References: <20250922092814.39630-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTIwMDAzMyBTYWx0ZWRfXzcnufRZP5m64
 yPnDaGfLPHHREo27mfff1ZYg4GbgZQyQ8l03OukFLdpIl/MF6XirHiVbTvg6mX1/FugTv8QDCp9
 bNXP+9a4/cqosQGmYkmH/ml4u07cxU9QOgFpeE/CE9NX3fOsIMQlupW0C6zixgejBLrtDCrNkoX
 Nsb1geobk6aAVkaU31ey9/4eukeQ9JlxV3T/8Q3/SzwARTckd7LI7o0uJV9xZryhty2pyk6yE7E
 JW+pwx08X2/8iIMBqcVTWJeCU0KV3V7PQoCY/ldECpzU86GKdhEJ4Coc8B6ukevEYDsk6ShiEkA
 P4IP5wPsaSBHZOWwLQbuRR3mN8HYS5uFTxCbnDTo04qjDZqk5oMZ+WynwoO5oOMkvW6SeLag9GT
 LFfvrnls
X-Authority-Analysis: v=2.4 cv=TOlFS0la c=1 sm=1 tr=0 ts=68d1173c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=yJojWOMRYYMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=bcbO8iTLAfmGqmdM7hEA:9 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: Kb5qDxBYKN6opY7izV3oX5HYT5J_YgcR
X-Proofpoint-GUID: Kb5qDxBYKN6opY7izV3oX5HYT5J_YgcR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-22_01,2025-09-19_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2509200033
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CgpCZWZvcmUgYWRkaW5nIGluZm9y
bWF0aW9uIGFib3V0IGhvdyBHUlVCIGlzIHNpZ25lZCB3aXRoIGFuIGFwcGVuZGVkCnNpZ25hdHVy
ZSBzY2hlbWUsIGl0J3Mgd29ydGggYWRkaW5nIHNvbWUgaW5mb3JtYXRpb24gYWJvdXQgaG93IGl0
CmNhbiBjdXJyZW50bHkgYmUgc2lnbmVkIGZvciBVRUZJLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVs
IEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0
ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCAxOCArKysrKysrKysrKysrKysrKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCA4YTIzYzI5YTMuLjM1ODk3
NWZjOCAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAg
LTg5MDcsNiArODkwNyw3IEBAIGVudmlyb25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFuZHMgYXJl
IGxpc3RlZCBpbiB0aGUgc2FtZSBvcmRlci4KICogTWVhc3VyZWQgQm9vdDo6ICAgICAgICAgICAg
ICAgICAgICAgIE1lYXN1cmluZyBib290IGNvbXBvbmVudHMKICogTG9ja2Rvd246OiAgICAgICAg
ICAgICAgICAgICAgICAgICAgIExvY2tkb3duIHdoZW4gYm9vdGluZyBvbiBhIHNlY3VyZSBzZXR1
cAogKiBUUE0yIGtleSBwcm90ZWN0b3I6OiAgICAgICAgICAgICAgICAgTWFuYWdpbmcgZGlzayBr
ZXkgd2l0aCBUUE0yIGtleSBwcm90ZWN0b3IKKyogU2lnbmluZyBHUlVCIGl0c2VsZjo6ICAgICAg
ICAgICAgICAgIEVuc3VyaW5nIHRoZSBpbnRlZ3JpdHkgb2YgdGhlIEdSVUIgY29yZSBpbWFnZQog
QGVuZCBtZW51CiAKIEBub2RlIEF1dGhlbnRpY2F0aW9uIGFuZCBhdXRob3Jpc2F0aW9uCkBAIC04
OTg3LDcgKzg5ODgsNyBAQCBjb21tYW5kcy4KIAogR1JVQidzIEBmaWxle2NvcmUuaW1nfSBjYW4g
b3B0aW9uYWxseSBwcm92aWRlIGVuZm9yY2VtZW50IHRoYXQgYWxsIGZpbGVzCiBzdWJzZXF1ZW50
bHkgcmVhZCBmcm9tIGRpc2sgYXJlIGNvdmVyZWQgYnkgYSB2YWxpZCBkaWdpdGFsIHNpZ25hdHVy
ZS4KLVRoaXMgZG9jdW1lbnQgZG9lcyBAc3Ryb25ne25vdH0gY292ZXIgaG93IHRvIGVuc3VyZSB0
aGF0IHlvdXIKK1RoaXMgc2VjdGlvbiBkb2VzIEBzdHJvbmd7bm90fSBjb3ZlciBob3cgdG8gZW5z
dXJlIHRoYXQgeW91cgogcGxhdGZvcm0ncyBmaXJtd2FyZSAoZS5nLiwgQ29yZWJvb3QpIHZhbGlk
YXRlcyBAZmlsZXtjb3JlLmltZ30uCiAKIElmIGVudmlyb25tZW50IHZhcmlhYmxlIEBjb2Rle2No
ZWNrX3NpZ25hdHVyZXN9CkBAIC05NTk1LDYgKzk1OTYsMjEgQEAgd2hpY2ggaW5jcmVhc2VzIHRo
ZSByaXNrIG9mIHBhc3N3b3JkIGxlYWthZ2UgZHVyaW5nIHRoZSBwcm9jZXNzLiBNb3Jlb3Zlciwg
dGhlCiBzdXBlcnVzZXIgbGlzdCBtdXN0IGJlIHdlbGwgbWFpbnRhaW5lZCwgYW5kIHRoZSBwYXNz
d29yZCB1c2VkIGNhbm5vdCBiZQogc3luY2hyb25pemVkIHdpdGggTFVLUyBrZXkgcm90YXRpb24u
CiAKK0Bub2RlIFNpZ25pbmcgR1JVQiBpdHNlbGYKK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBpdHNl
bGYKK1RvIGVuc3VyZSBhIGNvbXBsZXRlIHNlY3VyZS1ib290IGNoYWluLCB0aGVyZSBtdXN0IGJl
IGEgd2F5IGZvciB0aGUgY29kZSB0aGF0Citsb2FkcyBHUlVCIHRvIHZlcmlmeSB0aGUgaW50ZWdy
aXR5IG9mIHRoZSBjb3JlIGltYWdlLgorVGhpcyBpcyB1bHRpbWF0ZWx5IHBsYXRmb3JtLXNwZWNp
ZmljIGFuZCBpbmRpdmlkdWFsIHBsYXRmb3JtcyBjYW4gZGVmaW5lIHRoZWlyCitvd24gbWVjaGFu
aXNtcy4gSG93ZXZlciwgdGhlcmUgYXJlIGdlbmVyYWwtcHVycG9zZSBtZWNoYW5pc21zIHRoYXQg
Y2FuIGJlIHVzZWQKK3dpdGggR1JVQi4KK0BzZWN0aW9uIFNpZ25pbmcgR1JVQiBmb3IgVUVGSSBz
ZWN1cmUgYm9vdAorT24gVUVGSSBwbGF0Zm9ybXMsIEBmaWxle2NvcmUuaW1nfSBpcyBhIFBFIGJp
bmFyeS4gVGhlcmVmb3JlLCBpdCBjYW4gYmUgc2lnbmVkCit3aXRoIGEgdG9vbCBzdWNoIGFzIEBj
b21tYW5ke3Blc2lnbn0gb3IgQGNvbW1hbmR7c2JzaWdufS4gUmVmZXIgdG8gdGhlCitzdWdnZXN0
aW9ucyBpbiBAcHhyZWZ7VUVGSSBzZWN1cmUgYm9vdCBhbmQgc2hpbX0gdG8gZW5zdXJlIHRoYXQg
dGhlIGZpbmFsCitpbWFnZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4gbWFp
bnRhaW4gdGhlIHNlY3VyZS1ib290IGNoYWluLiBJdAord2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0
byBlbnJvbGwgdGhlIHB1YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKK2tl
eSBkYXRhYmFzZS4KKwogQG5vZGUgUGxhdGZvcm0gbGltaXRhdGlvbnMKIEBjaGFwdGVyIFBsYXRm
b3JtIGxpbWl0YXRpb25zCiAKLS0gCjIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
