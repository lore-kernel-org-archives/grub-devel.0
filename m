Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E3432C02183
	for <grub-devel@archiver.kernel.org>; Wed, 15 Jan 2025 12:17:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tY2Ka-0002BG-Ky; Wed, 15 Jan 2025 07:17:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tY2KY-0002B3-Ts
 for grub-devel@gnu.org; Wed, 15 Jan 2025 07:17:07 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tY2KX-0002h4-1D
 for grub-devel@gnu.org; Wed, 15 Jan 2025 07:17:06 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50F85elW017456;
 Wed, 15 Jan 2025 12:16:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=vUzk6+g7kr4JDjP/NcBhvFGkDb7jzpSV1LBwPuf8D
 cE=; b=q21Dy/9ttB9tcQ5lpAvq/g6RBmBF8b0IkwslUbaVPd9NrPhlCCDRXx7Ic
 nZLndWsrqsv82bZceFGO0r5AWg5pI+etfdEd8pDzy7rb2jUAotYuUBIjkwQHOz3U
 qV7gNWZsJA0UkKG2/SkCLKSO5BP4bGGtaxlwnM0T6qXYVKGwQo1dCRBPmy9nCQ4/
 XjXMvR4Ag9PNk6xYi7G4T5eKrrHN5thi9HmmfzQlJ+Q6smqLfD8BxX9v1iEcQIij
 TsZ7FRbl6W9xl2fkOkxZ/3ayb0DtIGAb4B0u9kFeNmfeCMWY7BNR5SFZ5JqWU3FV
 o2BzeAzlvlC6m3gnazrfybbV7azTQ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44697311b9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Jan 2025 12:16:38 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 50F9KwwE004543;
 Wed, 15 Jan 2025 12:16:38 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4442ysrd4q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Jan 2025 12:16:37 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 50FCGVCG34210544
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Jan 2025 12:16:31 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 232432004B;
 Wed, 15 Jan 2025 12:16:31 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6F65420040;
 Wed, 15 Jan 2025 12:16:27 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.61.249.120])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Jan 2025 12:16:26 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mchauras@linux.ibm.com, mamatha4@linux.ibm.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: [PATCH] powerpc: increase MIN RMA size for CAS negotiation
Date: Wed, 15 Jan 2025 17:46:05 +0530
Message-ID: <20250115121605.56049-1-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.46.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: HJ9P2aaveSIZlpmf7Cand1J30SUliMXI
X-Proofpoint-GUID: HJ9P2aaveSIZlpmf7Cand1J30SUliMXI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-01-15_04,2025-01-15_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 malwarescore=0 adultscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 suspectscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501150091
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.793, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

Q2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxsIHJlc3VsdApp
biBtb3JlIG1lbW9yeSBhdCBib290IHRpbWUgZm9yIFBvd2VyUEMuIFdoZW4gUG93ZXJQQyBMUEFS
IHVzZS91c2VzIHZUUE0sClNlY3VyZSBCb290IG9yIEZBRHVtcCwgdGhlIDUxMiBNQiBSTUEgbWVt
b3J5IGlzIG5vdCBzdWZmaWNpZW50IGZvcgpib290aW5nLiBXaXRoIHRoaXMgNTEyIE1CIFJNQSwg
R1JVQjIgcnVuIG91dCBvZiBtZW1vcnkgYW5kIHVuYWJsZSB0bwpsb2FkIHRoZSBuZWNlc3Nhcnku
IFNvbWV0aW1lcyBldmVuIHVzYWdlIG9mIENEUk9NIHdoaWNoIHJlcXVpcmVzIG1vcmUKbWVtb3J5
IGZvciBpbnN0YWxsYXRpb24gYWxvbmcgd2l0aCB0aGUgb3B0aW9ucyBtZW50aW9uZWQgYWJvdmUg
dHJvdWJsZXMKdGhlIGJvb3QgbWVtb3J5IGFuZCByZXN1bHQgaW4gYm9vdCBmYWlsdXJlcy4gSW5j
cmVhc2luZyB0aGUgUk1BIHNpemUKd2lsbCByZXNvbHZlcyBtdWx0aXBsZSBvdXQgb2YgbWVtb3J5
IGlzc3VlcyBvYnNlcnZlZCBpbiBQb3dlclBDLgoKRmFpbHVyZSBkZXRhaWxzIChHUlVCMiBkZWJ1
Z3MpOgoKa2Vybi9pZWVlMTI3NS9pbml0LmM6NTUwOiBtbSByZXF1ZXN0ZWQgcmVnaW9uIG9mIHNp
emUgODUxMzAwMCwgZmxhZ3MgMQprZXJuL2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5vdCBzYXRp
c2Z5IGFsbG9jYXRpb24gYW5kIHJldGFpbiBtaW5pbXVtIHJ1bnRpbWUKc3BhY2UKa2Vybi9pZWVl
MTI3NS9pbml0LmM6NTUwOiBtbSByZXF1ZXN0ZWQgcmVnaW9uIG9mIHNpemUgODUxMzAwMCwgZmxh
Z3MgMAprZXJuL2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5vdCBzYXRpc2Z5IGFsbG9jYXRpb24g
YW5kIHJldGFpbiBtaW5pbXVtIHJ1bnRpbWUKc3BhY2UKa2Vybi9maWxlLmM6MjE1OiBDbG9zaW5n
IGAvcHBjL3BwYzY0L2luaXRyZC5pbWcnIC4uLgprZXJuL2Rpc2suYzoyOTc6IENsb3NpbmcKYGll
ZWUxMjc1Ly92ZGV2aWNlL3Ytc2NzaQpAMzAwMDAwNjcvZGlza0A4MzAwMDAwMDAwMDAwMDAwJy4u
LgprZXJuL2Rpc2suYzozMTE6IENsb3NpbmcKYGllZWUxMjc1Ly92ZGV2aWNlL3Ytc2NzaQpAMzAw
MDAwNjcvZGlza0A4MzAwMDAwMDAwMDAwMDAwJyBzdWNjZWVkZWQuCmtlcm4vZmlsZS5jOjIyNTog
Q2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyBmYWlsZWQgd2l0aCAzLgprZXJuL2ZpbGUu
YzoxNDg6IE9wZW5pbmcgYC9wcGMvcHBjNjQvaW5pdHJkLmltZycgc3VjY2VlZGVkLgplcnJvcjog
Li4vLi4vZ3J1Yi1jb3JlL2tlcm4vbW0uYzo1NTI6b3V0IG9mIG1lbW9yeS4KClNpZ25lZC1vZmYt
Ynk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMgfCAzMyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0t
LS0KIDEgZmlsZSBjaGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYwppbmRleCBkZmJkMGI4Li41MDJlYmYxIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCkBAIC04NTIsNyArODUyLDcgQEAgZ3J1Yl9pZWVlMTI3NV9pYm1fY2FzICh2b2lkKQog
ICAgIC52ZWMxID0gMHg4MCwgLyogaWdub3JlICovCiAgICAgLnZlYzJfc2l6ZSA9IDEgKyBzaXpl
b2YgKHN0cnVjdCBvcHRpb25fdmVjdG9yMikgLSAyLAogICAgIC52ZWMyID0gewotICAgICAgMCwg
MCwgLTEsIC0xLCAtMSwgLTEsIC0xLCA1MTIsIC0xLCAwLCA0OAorICAgICAgMCwgMCwgLTEsIC0x
LCAtMSwgLTEsIC0xLCA3NjgsIC0xLCAwLCA0OAogICAgIH0sCiAgICAgLnZlYzNfc2l6ZSA9IDIg
LSAxLAogICAgIC52ZWMzID0gMHgwMGUwLCAvKiBhc2sgZm9yIEZQICsgVk1YICsgREZQIGJ1dCBk
b24ndCBoYWx0IGlmIHVuc2F0aXNmaWVkICovCkBAIC04ODksNiArODg5LDEwIEBAIGdydWJfY2xh
aW1faGVhcCAodm9pZCkKIHsKICAgZ3J1Yl9lcnJfdCBlcnI7CiAgIGdydWJfdWludDMyX3QgdG90
YWwgPSBIRUFQX01BWF9TSVpFOworI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCisgIGdydWJfdWlu
dDMyX3QgaWJtX2NhX3N1cHBvcnRfcmVib290OworICBncnViX3NzaXplX3QgYWN0dWFsOworI2Vu
ZGlmCiAKICAgZXJyID0gZ3J1Yl9pZWVlMTI3NV90b3RhbF9tZW0gKCZybW9fdG9wKTsKIApAQCAt
OTAxLDExICs5MDUsMzIgQEAgZ3J1Yl9jbGFpbV9oZWFwICh2b2lkKQogICAgIGdydWJfbW1fYWRk
X3JlZ2lvbl9mbiA9IGdydWJfaWVlZTEyNzVfbW1fYWRkX3JlZ2lvbjsKIAogI2lmIGRlZmluZWQo
X19wb3dlcnBjX18pCisgIC8qIENoZWNrIGlmIGl0J3MgYSBDQVMgcmVib290IHdpdGggYmVsb3cg
cHJvcGVydHkuIElmIHNvLCB3ZSB3aWxsIHNraXAgQ0FTIGNhbGwgKi8KKyAgaWJtX2NhX3N1cHBv
cnRfcmVib290ID0gMDsKKyAgaWYgKGdydWJfaWVlZTEyNzVfZ2V0X2ludGVnZXJfcHJvcGVydHkg
KGdydWJfaWVlZTEyNzVfY2hvc2VuLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgImlibSxjbGllbnQtYXJjaGl0ZWN0dXJlLXN1cHBvcnQtcmVib290IiwKKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZpYm1fY2Ffc3VwcG9ydF9yZWJv
b3QsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2YgKGli
bV9jYV9zdXBwb3J0X3JlYm9vdCksCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmYWN0dWFsKSA+PSAwKQorICAgIGdydWJfZHByaW50ZiAoImllZWUxMjc1IiwgImli
bSxjbGllbnQtYXJjaGl0ZWN0dXJlLXN1cHBvcnQtcmVib290OiAldVxuIiwKKyAgICAgICAgICAg
ICAgICAgIGlibV9jYV9zdXBwb3J0X3JlYm9vdCk7CisKICAgaWYgKGdydWJfaWVlZTEyNzVfdGVz
dF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfQ0FOX1RSWV9DQVNfRk9SX01PUkVfTUVNT1JZKSkK
ICAgICB7Ci0gICAgICAvKiBpZiB3ZSBoYXZlIGFuIGVycm9yLCBkb24ndCBjYWxsIENBUywganVz
dCBob3BlIGZvciB0aGUgYmVzdCAqLwotICAgICAgaWYgKGVyciA9PSBHUlVCX0VSUl9OT05FICYm
IHJtb190b3AgPCAoNTEyICogMTAyNCAqIDEwMjQpKQotCWdydWJfaWVlZTEyNzVfaWJtX2NhcyAo
KTsKKyAgICAgIC8qCisgICAgICAgKiBJZiB3ZSBoYXZlIGFuIGVycm9yIG9yIHRoZSByZWJvb3Qg
aXMgZGV0ZWN0ZWQgYXMgQ0FTIHJlYm9vdCwKKyAgICAgICAqIGRvbid0IGNhbGwgQ0FTLCBqdXN0
IGhvcGUgZm9yIHRoZSBiZXN0LgorICAgICAgICogQWxvbmcgd2l0aCB0aGUgYWJvdmUsIGlmIHRo
ZSBybW9fdG9wIGlzIDUxMiBNQiBvciBhYm92ZS4gV2UKKyAgICAgICAqIHdpbGwgc2tpcCB0aGUg
Q0FTIGNhbGwuIFRob3VnaCBpZiB3ZSBjYWxsIENBUywgdGhlIHJtb190b3Agd2lsbAorICAgICAg
ICogYmUgc2V0IHRvIDc2OCBNQiB2aWEgQ0FTIFZlY3RvcjIuIFRoaXMgY29uZGl0aW9uIGlzIHJl
cXVpcmVkIHRvIGF2b2lkIHRoZQorICAgICAgICogaXNzdWUgd2hlcmUgdGhlIG9sZGVyIExpbnV4
IGtlcm5lbHMgYXJlIHN0aWxsIHVzaW5nIHJtb190b3AgYXMgNTEyIE1CLgorICAgICAgICogQ2Fs
bGluZyBDQVMgd2hlbiBybW9fdG9wIGlzIGxlc3MgdGhlbiA3NjggTUIgd2lsbCByZXN1bHQgaW4g
YSBpc3N1ZQorICAgICAgICogd2hlcmUgd2Ugd29uJ3QgYmUgYWJsZSB0byBib290IHRvIGEgbmV3
ZXIga2VybmVsIGFuZCBjb250aW51ZSB0bworICAgICAgICogYm9vdCB3aXRoIG9sZGVyIGtlcm5l
bCBoYXZpbmcgcm1vX3RvcCBhcyA1MTIgTUIuCisgICAgICAgKi8KKyAgICAgIGlmICghaWJtX2Nh
X3N1cHBvcnRfcmVib290ICYmIGVyciA9PSBHUlVCX0VSUl9OT05FCisgICAgICAgICAgJiYgcm1v
X3RvcCA8ICg1MTIgKiAxMDI0ICogMTAyNCkpCisgICAgICAgIGdydWJfaWVlZTEyNzVfaWJtX2Nh
cyAoKTsKICAgICB9CiAjZW5kaWYKIAotLSAKMi4zOS4zCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
