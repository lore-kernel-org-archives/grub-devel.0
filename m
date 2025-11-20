Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00477CF64A2
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 08:13:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLzmT-0000iZ-EX; Thu, 20 Nov 2025 03:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vLzmN-0000fa-1D
 for grub-devel@gnu.org; Thu, 20 Nov 2025 03:12:36 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vLzmL-0003yI-Ba
 for grub-devel@gnu.org; Thu, 20 Nov 2025 03:12:34 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJLkq6b021466;
 Thu, 20 Nov 2025 08:12:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=ON0lVQbtzYwsyx3TcSU/pHKult/HAHlKHgZCtTdU2
 Ao=; b=EvuKwRZwTsV50NlKVAb2hAsXDTsQDY6nFWCRByWlW2pjzKwFSyqYfqgm3
 1bdqJ9F5XULKhBPMcVFwn9CqDNzWBe1Ev9IWjR6srt5bUqmCso9H0o3U8wEiyPQ4
 XsI3VlgTXY/tMZwvzT+5x6LtsqTimAGkmWWI7dV11/VvU8vnD1I4Qms0DxiICr9o
 bxonLEAoxrqivc55d7XF1L5uhjPVW7YeC61kmGTNs/li13U4tRfT2KPOW7r9Y8XW
 lgA87Rurn+EkjrWejJ1k832KbiwcoZzchi4B7CaVdHzeroMXJJu2ubVypUnhu7hd
 LXqyBHJOCOk03z4pxlgCul0USAfCw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejjwd6hj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 08:12:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AK6OoL8022340;
 Thu, 20 Nov 2025 08:12:29 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af4un5b47-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Nov 2025 08:12:29 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AK8CPiT24773128
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 20 Nov 2025 08:12:25 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6045820049;
 Thu, 20 Nov 2025 08:12:25 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 95A6820040;
 Thu, 20 Nov 2025 08:12:24 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.109.249.180])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 20 Nov 2025 08:12:24 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] normal/cmdline: fix hist_lines state loss and grub calloc
 failure check
Date: Thu, 20 Nov 2025 13:41:41 +0530
Message-ID: <20251120081141.12904-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=BanVE7t2 c=1 sm=1 tr=0 ts=691ecd6e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8
 a=bOiTFz6683Gs6cI95ykA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX6oc4rZJGja77
 Fbq7PZKBM1mQZsReua7HwwwFiXYnT+AvHC0Fhtsj8lzzj22KFO0gD36AMkozoDlhtwnuiynQcK0
 oyaDP3mwngRY35SzKs3YGJ/0SqherAveuUX486DOSqaNzgLN2IH6NkQ5sizcS8KV7n1qN/MBvF/
 cpYzd2v9NBgjuNajI0jGBNbi5MwAyhttDcTpcnbLdp7DsiWbuK5SPzkFxD6ATRLq1zmT4KMOM9t
 S9k5zoPqDJsu6G8rt4zur/dYUNtunYltGlGAibP2s5mkhaOCxwE37/MemZiLGIGDNQKCpoUVQVq
 W6ArOyaMumUTQgMUxTb+ey8MQ3fRRk+mlZjYzp6nLJ5fTNCBPprJeCETPias3rmebM4tU6AtNYN
 R1saNVzEe9sNTafWokY0wt25JA9eHA==
X-Proofpoint-GUID: WgUQ1dVWFdIL2Faa76rkiEmEulLDbAzc
X-Proofpoint-ORIG-GUID: WgUQ1dVWFdIL2Faa76rkiEmEulLDbAzc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-20_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

QWRkaW5nIGEgZml4IGZvciBoaXN0X2xpbmVzIG1lbW9yeSBsZWFrIGFuZCBzdGF0ZSBsb3NzLiBJ
bgpjdXJyZW50IGNvZGUsIHdlIG92ZXJ3cml0ZSBoaXN0X2xpbmVzIGJlZm9yZSBjaGVja2luZyB0
aGUKYWxsb2NhdGlvbiByZXN1bHQuIElmIGdydWJfY2FsbG9jIGZhaWxzLCBoaXN0X2xpbmVzIGJl
Y29tZXMgTlVMTAphbmQgd2UgbG9vc2UgdGhlIHJlZmVyZW5jZSB0byB0aGUgcHJldmlvdXNseSBh
bGxvY2F0ZWQgaGlzdF9saW5lcy4KV2l0aCB0aGlzIG5ldyBjaGFuZ2UuIE9uIGZhaWx1cmUsIGhp
c3RfbGluZXMgcmVtYWlucyBwb2ludGluZyB0bwp0aGUgb2xkIHZhbGlkIG1lbW9yeS4gTm8gbGVh
aywgbm8gc3RhdGUgY29ycnVwdGlvbi4KCkFsb25nIHdpdGggdGhpcywgYWRkaW5nIGEgZmFpbHVy
ZSBjaGVjayBpbiBncnViX2NhbGxvYygpLiBJZgpncnViX2NhbGxvYyBmYWlscywgKGUuZy4sIGR1
ZSB0byBtZW1vcnkgYWxsb2NhdGlvbiBmYWlsdXJlKSwKaXQgcmV0dXJucyBOVUxMLiBUaGVuLCBw
YXNzaW5nIGhpc3RfbGluZXMgKHdoaWNoIHdvdWxkIGJlIE5VTEwpCnRvIGdydWJfbWVtbW92ZSgp
IHdpbGwgcmVzdWx0IGluIGEgbnVsbCBwb2ludGVyIGRlcmVmZXJlbmNlLAphbmQgY2FuIGNhdXNl
IGFuIHVuZGVmaW5lZCBiZWhhdmlvci4KClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxh
dm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvbm9ybWFsL2NtZGxpbmUuYyB8IDcg
KysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9ub3JtYWwvY21kbGluZS5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5lLmMKaW5k
ZXggOWM2ZDlhZC4uMTRhNDBhNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5l
LmMKKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9jbWRsaW5lLmMKQEAgLTQyLDcgKzQyLDE0IEBAIGdy
dWJfZXJyX3QKIGdydWJfc2V0X2hpc3RvcnkgKGludCBuZXdzaXplKQogewogICBncnViX3VpbnQz
Ml90ICoqb2xkX2hpc3RfbGluZXMgPSBoaXN0X2xpbmVzOworCiAgIGhpc3RfbGluZXMgPSBncnVi
X2NhbGxvYyAobmV3c2l6ZSwgc2l6ZW9mIChncnViX3VpbnQzMl90ICopKTsKKyAgaWYgKGhpc3Rf
bGluZXMgPT0gTlVMTCkKKyAgICB7CisgICAgICAvKiBXZSBuZWVkIHRvIHJlc3RvcmUgaGlzdF9s
aW5lcyB0byBhdm9pZCBtZW1vcnkgbGVhayBhbmQgc3RhdGUgbG9zcyAqLworICAgICAgaGlzdF9s
aW5lcyA9IG9sZF9oaXN0X2xpbmVzOworICAgICAgcmV0dXJuIGdydWJfZXJybm87CisgICAgfQog
CiAgIC8qIENvcHkgdGhlIG9sZCBsaW5lcyBpbnRvIHRoZSBuZXcgYnVmZmVyLiAgKi8KICAgaWYg
KG9sZF9oaXN0X2xpbmVzKQotLSAKMi40Ny4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
