Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BCE76EEE25C
	for <grub-devel@archiver.kernel.org>; Fri,  2 Jan 2026 10:44:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vbccz-0000dK-Lp; Fri, 02 Jan 2026 05:43:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vbccy-0000cv-Jo
 for grub-devel@gnu.org; Fri, 02 Jan 2026 05:43:28 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vbccw-0000OQ-Uu
 for grub-devel@gnu.org; Fri, 02 Jan 2026 05:43:28 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 6023YQwQ004510;
 Fri, 2 Jan 2026 10:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=JMfLeaHyibK2dxZKnfJSx7lHxS+ycFyU50LAdhNCP
 fg=; b=Ro9SwsnI9hcXSuDAWidedT4BXvr1Ree+J92zlqooUQHY6PwUm09JbuZ1c
 DElO4QjSVyQ0whgraCtzBOuq6o7CZm1oxUvi1qu7u1tf1BRG74JGbjRE/9pMRGf8
 Um/Prt1xFXenEh3osdA5DGiovdAn3FtZiiGDj/tMwrG6MVP2X3VE42umOr8IRF3I
 9PaYxadF1qI1uK9hQ0vUa4mC6zutnX7kea3L2ZjnumC4ah+vIHkfMHaa6w2jGGdH
 4iw0QYOBqkwK/mfn3wxefO6g+CUCo3vQ7kR1EzRrgStRj1FTZvmMFFnrNy5OZI4j
 NPsTYcBHCK+v7csCRjiV13LQ2mLOQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4ba74uexpj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 02 Jan 2026 10:43:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 6025f4X6008019;
 Fri, 2 Jan 2026 10:43:23 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4bav0k5vke-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 02 Jan 2026 10:43:23 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 602AhJVU51052838
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 2 Jan 2026 10:43:19 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 95A3620043;
 Fri,  2 Jan 2026 10:43:19 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EBAD820040;
 Fri,  2 Jan 2026 10:43:17 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.29.120])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  2 Jan 2026 10:43:17 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, sridharm@linux.ibm.com, ssrish@linux.ibm.com,
 mlewando@redhat.com, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v3] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
Date: Fri,  2 Jan 2026 16:13:13 +0530
Message-ID: <20260102104313.54133-1-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: kLKuCotv6Dld3pklDOekuMpkxpJ18bPI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTAyMDA5MCBTYWx0ZWRfX90r1a1Qsbyt7
 FifvA+9EpHX7CXjtN4DQMjUeLJ/q+3Wo4Gd/t5cPd5ox2KUImX6tH5BpMRw70mqHewOKBp27yDz
 wv1sR2BaSHUr+k6cJ9ZOiQVOr47lGEY93fED05f7VX1zDB1FYq0r456umcQTCRAri49H+cceWll
 HierilXjbSJhzlz56R9ILmJOard1lXOujEwmsbK/EaKYW9t7Jfa4B4xFJop85MhgCG/5hdK/DOA
 +xtNZXdXeDymUYzd7iDJiEsKOqHMMGEuQp4WdrPYEDh8YCwHJJGoe8HxsjReSngmsXP3WnWu1Md
 58srM0Ts1yfG8REEAJZOM7zxr1N3J9Dr2Q8FB8hi9zsnPLb3i+bJ9ZcAiBJE1B5mscWZjelB470
 kf62+PkqV+SPSE2etUZEwTjzzDR5KP5MULnGQD3mwZdXuWld8TWdJdf2jIXxEiU/DAXSRENukxM
 ca5r+VOHB3sCIFshhcA==
X-Authority-Analysis: v=2.4 cv=AN8t5o3d c=1 sm=1 tr=0 ts=6957a14c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8
 a=Ffs3IRtWzoDz-EJdW9oA:9
X-Proofpoint-GUID: kLKuCotv6Dld3pklDOekuMpkxpJ18bPI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-01_07,2025-12-31_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2601020090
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

V2hlbiBjcmVhdGluZyB0aGUgY29yZSBpbWFnZSB3aXRoIGFuIHVuYWxpZ25lZCBhcHBlbmRlZCBz
aWduYXR1cmUgc2l6ZSwgZS5nLiA0NzksCmZvciBQb3dlclBDLCB0aGUgZ3J1Yi1ta2ltYWdlIGFs
aWducyB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgdG8gYSBtdWx0aXBsZSBvZgo0IGJ5dGVz
LCBidXQgaXQgZG9lcyBub3QgYWRkIGEgcGFkZGluZyBuZWVkZWQgdG8gYWxpZ24gdG8gbXVsdGlw
bGUgb2YgNApieXRlcyBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZSBpbiB0aGUgYXBwZW5kZWQgc2ln
bmF0dXJlIEVMRiBub3RlLiBUaGVyZWZvcmUsIGFmdGVyCnNpZ25pbmcgYW5kIGluc3RhbGxpbmcg
dGhpcyBjb3JlIGltYWdlLCB0aGUgZmlybXdhcmUgdHJpZXMgdG8gcmVhZCB0aGUgbWFnaWMgc3Ry
aW5nCiJ+TW9kdWxlIHNpZ25hdHVyZSBhcHBlbmRlZH4iIGZyb20gdGhlIGFwcGVuZGVkIHNpZ25h
dHVyZSBFTEYgbm90ZSBidXQgZ2V0cyB0aGUKcGFydGlhbCBtYWdpYyBzdHJpbmcgbGlrZSAiTW9k
dWxlIHNpZ25hdHVyZSBhcHBlbmRlZH4iLiBJdCBsZWFkcyB0byB0aGUgYXBwZW5kZWQKc2lnbmF0
dXJlIG1hZ2ljIHN0cmluZyBtYXRjaCBmYWlsdXJlLgoKRXhhbXBsZToKZ3J1Yi1ta2ltYWdlIC1P
IHBvd2VycGMtaWVlZTEyNzUgLW8gY29yZS5lbGYgLXAgL2dydWIgLXggXAogIGtlcm5lbC5kZXIg
LS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6ZSA0NzkgLi4uCgpzaWduLWZpbGUgU0hBMjU2IC4vZ3J1
Yi5rZXkgLi9ncnViLnBlbSAuL2NvcmUuZWxmIC4vY29yZS5lbGYuc2lnbmVkCgpXaXRob3V0IHBh
ZGRpbmc6IGhleGR1bXAgLUMgLi9jb3JlLmVsZi5zaWduZWQKLgouCjAwMzgzNTUwICAwMCAwMCAw
MCAxMyAwMCAwMCAwMSBlMCAgNDEgNTMgNjkgNjcgNDEgNzAgNzAgNjUgIHwuLi4uLi4uLkFTaWdB
cHBlfAowMDM4MzU2MCAgNmUgNjQgNjUgNjQgMmQgNTMgNjkgNjcgIDZlIDYxIDc0IDc1IDcyIDY1
IDAwIDAwICB8bmRlZC1TaWduYXR1cmUuLnwKLgouCjAwMzgzNmYwICBkZCA0NyBjZCBlZCAwMiA4
ZSAxNSBhZiAgNWIgMDkgMmUgNDQgNmYgZGEgNjcgODggIHwuRy4uLi4uLlsuLkRvLmcufAowMDM4
MzcwMCAgNGQgOTQgMTcgMzEgMjYgOWQgNDcgOTUgIGQ4IDdjIGFkIDM2IDAwIGQyIDljIDUzICB8
TS4uMSYuRy4ufC42Li4uU3wKMDAzODM3MTAgIDIwIGUwIGFmIDYwIDc4IGNkIDIyIGU2ICBlZCA0
NSAxZSBiMSBlNyA3ZSBjZiBiNSAgfCAuLmB4LiIuLkUuLi5+Li58CjAwMzgzNzIwICBmYyA1OCBl
YyBkZiAxYiBhYiA3YSAwMCAgMDAgMDIgMDAgMDAgMDAgMDAgMDAgMDAgIHwuWC4uLi56Li4uLi4u
Li4ufAowMDM4MzczMCAgMDAgMDEgYjcgN2UgNGQgNmYgNjQgNzUgIDZjIDY1IDIwIDczIDY5IDY3
IDZlIDYxICB8Li4ufk1vZHVsZSBzaWduYXwKMDAzODM3NDAgIDc0IDc1IDcyIDY1IDIwIDYxIDcw
IDcwICA2NSA2ZSA2NCA2NSA2NCA3ZSAwYSAgICAgfHR1cmUgYXBwZW5kZWR+LnwKCkZpeCB0aGlz
IGJ5IGFkZGluZyBhIHBhZGRpbmcgcmVxdWlyZWQgdG8gYWxpZ24gYXBwZW5kZWQgc2lnbmF0dXJl
IHNpemUgaW4gdGhlCmFwcGVuZGVkIHNpZ25hdHVyZSBFTEYgbm90ZSB0byBtdWx0aXBsZSBvZiA0
IGJ5dGVzLgoKRXhhbXBsZToKZ3J1Yi1ta2ltYWdlIC1PIHBvd2VycGMtaWVlZTEyNzUgLW8gY29y
ZS5lbGYgLXAgL2dydWIgLXggXAogIGtlcm5lbC5kZXIgLS1hcHBlbmRlZC1zaWduYXR1cmUtc2l6
ZSA0NzkgLi4uCgpzaWduLWZpbGUgU0hBMjU2IC4vZ3J1Yi5rZXkgLi9ncnViLnBlbSAuL2NvcmUu
ZWxmIC4vY29yZS5lbGYuc2lnbmVkCgpXaXRoIHBhZGRpbmc6IGhleGR1bXAgLUMgLi9jb3JlLmVs
Zi5zaWduZWQKLgouCjAwMTM3NDYwICA2MiAwMCAwMCAwMCAwMCAwMCAwMCAxMyAgMDAgMDAgMDEg
ZWMgNDEgNTMgNjkgNjcgIHxiLi4uLi4uLi4uLi5BU2lnfAowMDEzNzQ3MCAgNDEgNzAgNzAgNjUg
NmUgNjQgNjUgNjQgIDJkIDUzIDY5IDY3IDZlIDYxIDc0IDc1ICB8QXBwZW5kZWQtU2lnbmF0dXwK
LgouCjAwMTM3NjEwICBiNyAwNyBjZCBiNiBjOCBjYSA5YSA1YiAgN2MgMTMgOGMgNzUgMWQgMWMg
NTQgODEgIHwuLi4uLi4uW3wuLnUuLlQufAowMDEzNzYyMCAgN2YgYzQgOWEgOGIgYmQgZDcgNzMg
OGQgIDJmIDdkIGQyIGU2IGQxIDNjIDUyIGE5ICB8Li4uLi4ucy4vfS4uLjxSLnwKMDAxMzc2MzAg
IDRlIDBiIGU1IDI0IGJhIDBhIDgyIGFhICA4ZSBjNSA4NiBmYSBlMSAxOSA1MCBlYyAgfE4uLiQu
Li4uLi4uLi4uUC58CjAwMTM3NjQwICA5ZiBhNyA5YSBlZCBlNSBlZCAxMyAzNSAgMDAgMDAgMDIg
MDAgMDAgMDAgMDAgMDAgIHwuLi4uLi4uNS4uLi4uLi4ufAowMDEzNzY1MCAgMDAgMDAgMDEgYzIg
N2UgNGQgNmYgNjQgIDc1IDZjIDY1IDIwIDczIDY5IDY3IDZlICB8Li4uLn5Nb2R1bGUgc2lnbnwK
MDAxMzc2NjAgIDYxIDc0IDc1IDcyIDY1IDIwIDYxIDcwICA3MCA2NSA2ZSA2NCA2NSA2NCA3ZSAw
YSAgfGF0dXJlIGFwcGVuZGVkfi58CgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkg
PHN1ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgotLS0KIHV0aWwvZ3J1Yi1ta2ltYWdleHguYyB8IDEgKwogMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1raW1h
Z2V4eC5jIGIvdXRpbC9ncnViLW1raW1hZ2V4eC5jCmluZGV4IDdmZTJlMzVlNi4uMWE0NTNhNWU4
IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtpbWFnZXh4LmMKKysrIGIvdXRpbC9ncnViLW1raW1h
Z2V4eC5jCkBAIC0yNDksNiArMjQ5LDcgQEAgU1VGRklYIChncnViX21raW1hZ2VfZ2VuZXJhdGVf
ZWxmKSAoY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVzYwogICAgIHsK
ICAgICAgIHBobnVtKys7CiAgICAgICBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9mIChz
dHJ1Y3QgZ3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSksIDQpOworICAgICAgZm9vdGVyX3Np
emUgKz0gQUxJR05fVVBfT1ZFUkhFQUQgKGFwcHNpZ19zaXplLCA0KTsKICAgICB9CiAKICAgaWYg
KGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfTE9PTkdTT05fRUxGKQotLSAKMi41MC4xIChBcHBs
ZSBHaXQtMTU1KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
