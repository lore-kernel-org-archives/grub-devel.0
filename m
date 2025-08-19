Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28DBECA0EEB
	for <grub-devel@archiver.kernel.org>; Tue, 19 Aug 2025 13:15:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoMBY-0007yz-Iu; Tue, 19 Aug 2025 09:15:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoMBT-0007l3-R2
 for grub-devel@gnu.org; Tue, 19 Aug 2025 09:15:27 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoMBR-00081G-PR
 for grub-devel@gnu.org; Tue, 19 Aug 2025 09:15:27 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57J9cH1Q010399;
 Tue, 19 Aug 2025 13:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=CIPgiZdslD1G1OrLb
 trDXoOUUtgV6/cm//p6KsIsLB4=; b=F5JFlCvKZVx7NwV2xQHKzAMj4DHxTYkuI
 jK1MmUaoqNi8L0H8VhSBwx1rnJ2YeNs1ARheOfntQgubiB7409UlBSynxUX7duhY
 8dHmSImu1lx/oamFmQuQIDMECY75Xw3c6vctAnEocTl1TBto6Zde/gBRFwJBUO6l
 orEyAysYnNAgfvdHAkQBohZDFg8OAVauthTbc0JSQXHMv/AuWNgqllt3vSspmdoS
 o8ylTUPNMa3hFw+y6h1lz8vc405uJyXPE0U9dDzuX5DArZP4oUtKpL87L3oWLLf+
 RLu7dC2Kg+cJo6Qw5l9+kcZ4ZgecLdKs8xbLhU+QQAny4fPmU/Jmg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48jhn3xjdk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Aug 2025 13:15:22 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57JA734H014791;
 Tue, 19 Aug 2025 13:15:21 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48k5tmt8ym-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Aug 2025 13:15:21 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57JDFHC650331994
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 19 Aug 2025 13:15:17 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4C19D20043;
 Tue, 19 Aug 2025 13:15:17 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DAA4420040;
 Tue, 19 Aug 2025 13:15:14 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.124.211.37])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 19 Aug 2025 13:15:14 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com
Subject: [PATCH v7 19/20] docs/grub: Document signing GRUB with an appended
 signature
Date: Tue, 19 Aug 2025 18:43:22 +0530
Message-Id: <20250819131323.57631-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250819131323.57631-1-sudhakar@linux.ibm.com>
References: <20250819131323.57631-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: H6Ljgb9Tr0CEQKeyZy3TMaEd51HzffRK
X-Authority-Analysis: v=2.4 cv=L6wdQ/T8 c=1 sm=1 tr=0 ts=68a478ea cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=2OwXVqhp2XgA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=BlRlUMKLR4rfvJ7WqM8A:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: H6Ljgb9Tr0CEQKeyZy3TMaEd51HzffRK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE2MDAyNyBTYWx0ZWRfX9reorQoiNReJ
 E0bwG1AEOhBGQZ4/yXeA9FjK+JG+kDTXi9DuwyarcsrsRwU3xGozjKFS1OECmYRTrWxbA3I3bGs
 1o6u5v5eZm8HrHwrN1izzdfBgrj8jv6utltfyIL7E4h/jMkU3JPDkzfjQA9iQ0p2TIvbYpR0Sn2
 n6+Fr1VYz6iaQKdWsjmSnoqvRY/SdN3XbNXNMpVWchON9ZKbMP7g+copGxGmKNJHhERyfesyQ8v
 GZG3FW4XZGZXMzBPPuALG+zq9neUOoIOMy0+hdLNVyO4f2/KOLjMml0TTXloneaiEbR+Nku8MbL
 bFeyLMB/OQEqtgekw15d3+SHdUlC4aBMWmzjihWopty0xZ2ru6x6NPAri4slXsXDnkd1NwWyMM2
 C7FSrvnq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-19_02,2025-08-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 phishscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2508160027
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

U2lnbmluZyBHUlVCIGZvciBmaXJtd2FyZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25h
dHVyZSBpcyBhCmJpdCBmaWRkbHkuIEkgZG9uJ3Qgd2FudCBwZW9wbGUgdG8gaGF2ZSB0byBmaWd1
cmUgaXQgb3V0IGZyb20gc2NyYXRjaApzbyBkb2N1bWVudCBpdCBoZXJlLgoKU2lnbmVkLW9mZi1i
eTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2Fy
IEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBC
ZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFu
IDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDEwMCArKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMTAwIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3Mv
Z3J1Yi50ZXhpCmluZGV4IDcyZWU4ZDA4Yy4uNTA3MmJiYjEzIDEwMDY0NAotLS0gYS9kb2NzL2dy
dWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtOTM3OSw2ICs5Mzc5LDEwNiBAQCBpbWFn
ZSB3b3JrcyB1bmRlciBVRUZJIHNlY3VyZSBib290IGFuZCBjYW4gbWFpbnRhaW4gdGhlIHNlY3Vy
ZS1ib290IGNoYWluLiBJdAogd2lsbCBhbHNvIGJlIG5lY2Vzc2FyeSB0byBlbnJvbGwgdGhlIHB1
YmxpYyBrZXkgdXNlZCBpbnRvIGEgcmVsZXZhbnQgZmlybXdhcmUKIGtleSBkYXRhYmFzZS4KIAor
QHNlY3Rpb24gU2lnbmluZyBHUlVCIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlCitUaGUgQGZp
bGV7Y29yZS5lbGZ9IGl0c2VsZiBjYW4gYmUgc2lnbmVkIHdpdGggYSBMaW51eCBrZXJuZWwgbW9k
dWxlLXN0eWxlCithcHBlbmRlZCBzaWduYXR1cmUuCitUbyBzdXBwb3J0IElFRUUxMjc1IHBsYXRm
b3JtcyB3aGVyZSB0aGUgYm9vdCBpbWFnZSBpcyBvZnRlbiBsb2FkZWQgZGlyZWN0bHkKK2Zyb20g
YSBkaXNrIHBhcnRpdGlvbiByYXRoZXIgdGhhbiBmcm9tIGEgZmlsZSBzeXN0ZW0sIHRoZSBAZmls
ZXtjb3JlLmVsZn0KK2NhbiBzcGVjaWZ5IHRoZSBzaXplIGFuZCBsb2NhdGlvbiBvZiB0aGUgYXBw
ZW5kZWQgc2lnbmF0dXJlIHdpdGggYW4gRUxGCitOb3RlIGFkZGVkIGJ5IEBjb21tYW5ke2dydWIt
aW5zdGFsbH0gb3IgQGNvbW1hbmR7Z3J1Yi1ta2ltYWdlfS4KK0FuIGltYWdlIGNhbiBiZSBzaWdu
ZWQgdGhpcyB3YXkgdXNpbmcgdGhlIEBjb21tYW5ke3NpZ24tZmlsZX0gY29tbWFuZCBmcm9tCit0
aGUgTGludXgga2VybmVsOgorCitAaXRlbWl6ZQorQGl0ZW0gU2lnbmluZyBhIEdSVUIgaW1hZ2Ug
dXNpbmcgYSBzaW5nbGUgc2lnbmVyIGtleS4gVGhlIGdydWIua2V5IGlzIHlvdXIKK3ByaXZhdGUg
a2V5IHVzZWQgZm9yIEdSVUIgc2lnbmluZywgZ3J1Yi5kZXIgaXMgYSBjb3JyZXNwb25kaW5nIHB1
YmxpYyBrZXkKKyhjZXJ0aWZpY2F0ZSkgdXNlZCBmb3IgR1JVQiBzaWduYXR1cmUgdmVyaWZpY2F0
aW9uLCBhbmQgdGhlIGtlcm5lbC5kZXIgaXMKK3lvdXIgcHVibGljIGtleSAoY2VydGlmaWNhdGUp
IHVzZWQgZm9yIGtlcm5lbCBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgorQGV4YW1wbGUKK0Bncm91
cAorIyBEZXRlcm1pbmUgdGhlIHNpemUgb2YgdGhlIGFwcGVuZGVkIHNpZ25hdHVyZS4gSXQgZGVw
ZW5kcyBvbiB0aGUKKyMgc2lnbmluZyBrZXkgKGNlcnRpZmljYXRlKSBhbmQgdGhlIGhhc2ggYWxn
b3JpdGhtLgorIworIyBTaWduaW5nIHRoZSAvZGV2L251bGwgd2l0aCBhbiBhcHBlbmRlZCBzaWdu
YXR1cmUuCisKK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgZ3J1Yi5kZXIgL2Rldi9udWxsIC4v
ZW1wdHkuc2lnCisKKyMgR2V0IHRoZSBzaXplIG9mIHRoZSBzaWduYXR1cmUuCisKK0VNUFRZX1NJ
R19TSVpFPWBzdGF0IC1jICclcycgLi9lbXB0eS5zaWdgCisKKyMgUmVtb3ZlIHRoZSBlbXB0eSBm
aWxlIHNpZ25hdHVyZS4KKworcm0gLi9lbXB0eS5zaWcKKworIyBCdWlsZCBhIEdSVUIgaW1hZ2Ug
d2l0aCAkRU1QVFlfU0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRoZSBzaWduYXR1cmUuCisKK2dydWIt
aW5zdGFsbCAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRFTVBUWV9TSUdfU0laRSAteCBrZXJu
ZWwuZGVyIFwKKyAgLS1tb2R1bGVzPSJhcHBlbmRlZHNpZyAuLi4iIC4uLgorICAgICAgICAgICAg
ICAgICAgICAgIG9yCitncnViLW1raW1hZ2UgLU8gcG93ZXJwYy1pZWVlMTI3NSAtbyBjb3JlLmVs
Zi51bnNpZ25lZCAteCBrZXJuZWwuZGVyIFwKKyAgLXAgL2dydWIgLS1hcHBlbmRlZC1zaWduYXR1
cmUtc2l6ZSAkRU1QVFlfU0lHX1NJWkUgXAorICAtLW1vZHVsZXM9ImFwcGVuZGVkc2lnIC4uLiIg
Li4uCisKKyMgU2lnbmluZyBhIEdSVUIgaW1hZ2Ugd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUu
CisKK3NpZ24tZmlsZSBTSEEyNTYgZ3J1Yi5rZXkgZ3J1Yi5kZXIgY29yZS5lbGYudW5zaWduZWQg
Y29yZS5lbGYuc2lnbmVkCisKK0BlbmQgZ3JvdXAKK0BlbmQgZXhhbXBsZQorQGl0ZW0gU2lnbmlu
ZyBhIEdSVUIgaW1hZ2UgdXNpbmcgbW9yZSB0aGFuIG9uZSBzaWduZXIga2V5LiBUaGUgZ3J1YjEu
a2V5IGFuZAorZ3J1YjIua2V5IGFyZSBwcml2YXRlIGtleXMgdXNlZCBmb3IgR1JVQiBzaWduaW5n
LCBncnViMS5kZXIgYW5kIGdydWIyLmRlcgorYXJlIGNvcnJlc3BvbmRpbmcgcHVibGljIGtleXMg
KGNlcnRpZmljYXRlcykgdXNlZCBmb3IgR1JVQiBzaWduYXR1cmUgdmVyaWZpY2F0aW9uLgorVGhl
IGtlcm5lbDEuZGVyIGFuZCBrZXJuZWwyLmRlciBhcmUgeW91ciBwdWJsaWMga2V5cyAoY2VydGlm
aWNhdGVzKSB1c2VkIGZvcgora2VybmVsIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24uCitAZXhhbXBs
ZQorQGdyb3VwCisjIEdlbmVyYXRlIGEgcmF3IHNpZ25hdHVyZSBmb3IgL2Rldi9udWxsIHNpZ25p
bmcgdXNpbmcgT3BlblNTTC4KKworb3BlbnNzbCBjbXMgLXNpZ24gLWJpbmFyeSAtbm9jZXJ0cyAt
aW4gL2Rldi9udWxsIC1zaWduZXIgXAorICBncnViMS5kZXIgLWlua2V5IGdydWIxLmtleSAtc2ln
bmVyIGdydWIyLmRlciAtaW5rZXkgZ3J1YjIua2V5IFwKKyAgLW91dCAuL2VtcHR5LnA3cyAtb3V0
Zm9ybSBERVIgLW5vYXR0ciAtbWQgc2hhMjU2CisKKyMgU2lnbmluZyB0aGUgL2Rldi9udWxsIHdp
dGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgorCitzaWduLWZpbGUgLXMgLi9lbXB0eS5wN3Mgc2hh
MjU2IC9kZXYvbnVsbCAvZGV2L251bGwgLi9lbXB0eS5zaWduZWQKKworIyBHZXQgdGhlIHNpemUg
b2YgdGhlIHNpZ25hdHVyZS4KKworRU1QVFlfU0lHX1NJWkU9YHN0YXQgLWMgJyVzJyAuL2VtcHR5
LnNpZ25lZGAKKworIyBSZW1vdmUgdGhlIGVtcHR5IGZpbGUgc2lnbmF0dXJlcy4KKworcm0gLi9l
bXB0eS5zaWduZWQgLi9lbXB0eS5wN3MKKworIyBCdWlsZCBhIEdSVUIgaW1hZ2Ugd2l0aCAkRU1Q
VFlfU0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRoZSBzaWduYXR1cmUuCisKK2dydWItaW5zdGFsbCAt
LWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRFTVBUWV9TSUdfU0laRSAteCBrZXJuZWwxLmRlciBc
CisgIGtlcm5lbDIuZGVyIC0tbW9kdWxlcz0iYXBwZW5kZWRzaWcgLi4uIiAuLi4KKyAgICAgICAg
ICAgICAgICAgICAgICAgICBvcgorZ3J1Yi1ta2ltYWdlIC1PIHBvd2VycGMtaWVlZTEyNzUgLW8g
Y29yZS5lbGYudW5zaWduZWQgLXgga2VybmVsMS5kZXIgXAorICBrZXJuZWwyLmRlciAtcCAvZ3J1
YiAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplICRFTVBUWV9TSUdfU0laRSBcCisgIC0tbW9kdWxl
cz0iYXBwZW5kZWRzaWcgLi4uIiAuLi4KKworIyBHZW5lcmF0ZSBhIHJhdyBzaWduYXR1cmUgZm9y
IEdSVUIgaW1hZ2Ugc2lnbmluZyB1c2luZyBPcGVuU1NMLgorCitvcGVuc3NsIGNtcyAtc2lnbiAt
YmluYXJ5IC1ub2NlcnRzIC1pbiBjb3JlLmVsZi51bnNpZ25lZCAtc2lnbmVyIFwKKyAgZ3J1YjEu
ZGVyIC1pbmtleSBncnViMS5rZXkgLXNpZ25lciBncnViMi5kZXIgLWlua2V5IGdydWIyLmtleSBc
CisgIC1vdXQgY29yZS5wN3MgLW91dGZvcm0gREVSIC1ub2F0dHIgLW1kIHNoYTI1NgorCisjIFNp
Z25pbmcgYSBHUlVCIGltYWdlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlLgorCitzaWduLWZp
bGUgLXMgY29yZS5wN3Mgc2hhMjU2IC9kZXYvbnVsbCBjb3JlLmVsZi51bnNpZ25lZCBjb3JlLmVs
Zi5zaWduZWQKKworQGVuZCBncm91cAorQGVuZCBleGFtcGxlCitAaXRlbSBEb24ndCBmb3JnZXQg
dG8gaW5zdGFsbCB0aGUgc2lnbmVkIGltYWdlIGFzIHJlcXVpcmVkCisoZS5nLiBvbiBwb3dlcnBj
LWllZWUxMjc1LCB0byB0aGUgUFJlUCBwYXJ0aXRpb24pLgorQGVuZCBpdGVtaXplCisKK0FzIHdp
dGggVUVGSSBzZWN1cmUgYm9vdCwgaXQgaXMgbmVjZXNzYXJ5IHRvIGJ1aWxkLWluIHRoZSByZXF1
aXJlZCBtb2R1bGVzLAorb3Igc2lnbiB0aGVtIGlmIHRoZXkgYXJlIG5vdCBwYXJ0IG9mIHRoZSBH
UlVCIGltYWdlLgorCiBAbm9kZSBQbGF0Zm9ybSBsaW1pdGF0aW9ucwogQGNoYXB0ZXIgUGxhdGZv
cm0gbGltaXRhdGlvbnMKIAotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
