Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC5CCD59D7F
	for <grub-devel@archiver.kernel.org>; Mon, 25 Nov 2024 22:42:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFhmJ-0002xS-Ja; Mon, 25 Nov 2024 17:41:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmG-0002wT-8C
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:56 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmE-0004ik-81
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:55 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4APGbSOH027288;
 Mon, 25 Nov 2024 22:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=BypTCd54x4tLZPz+D
 sUEPAmI43lY/JhENNb81FVPxik=; b=MhGMj1DwM7R7twQUHIivDt66OW+j2tG2A
 T8emy45KdCkBsyUJAf2NPkog0Ye9SxlI9mK4Y5vu2gJA/Z9Y7lktwTnJc8ixtrLR
 t+RP4uDLw87XgZKxLl/ZOhVB5EAv89v3P70UA9xwMomVx3KXffzVdrUkAerqx2oh
 B1fMMLpkPKU5vDOXj8pkyLrGULX5b3r/8lewJMMIC+mc+u0fwLV/X/SV/C3Ms4jq
 hBfor/SPGszGieFWKDZxJ+luzgAiHTOPwx89jDjbnhouAiYUxivrEdHHHLM6OTAi
 n5qEXcpTmcH0TMbwrMzz4yuBTfsr3pXAiC4vo7DyCK2uacRs+zbpw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43387btv3r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4APGYfOT027187;
 Mon, 25 Nov 2024 22:41:51 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 433ukj38an-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:51 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4APMfoeA56951240
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2024 22:41:51 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C1A8858059;
 Mon, 25 Nov 2024 22:41:50 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3410758058;
 Mon, 25 Nov 2024 22:41:50 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Nov 2024 22:41:50 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 4/5] ieee1275/tcg2: Add TCG2 driver for ieee1275 PowerPC
 firmware
Date: Mon, 25 Nov 2024 17:41:41 -0500
Message-ID: <20241125224142.1531174-5-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241125224142.1531174-1-stefanb@linux.ibm.com>
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: leQDj80BPbD6eBSOA1mHJY0andJ84lRs
X-Proofpoint-ORIG-GUID: leQDj80BPbD6eBSOA1mHJY0andJ84lRs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 mlxscore=0 lowpriorityscore=0 phishscore=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 bulkscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411250187
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.93, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

Rm9sbG93IHJlY2VudCBleHRlbnNpb25zIG9mIEVGSSBzdXBwb3J0IHByb3ZpZGluZyBhIFRDRzIg
ZHJpdmVyIHdpdGggYQpwdWJsaWMgQVBJIGZvciBnZXR0aW5nIHRoZSBtYXhpbXVtIFRQTSBjb21t
YW5kIHNpemUgYW5kIHBhc3NpbmcgYSBUUE0KY29tbWFuZCB0aHJvdWdoIHRvIHRoZSBUUE0gMi4g
SW1wbGVtZW50IHRoaXMgZnVuY3Rpb25hbGl0eSB1c2luZwppZWVlMTI3NSBQb3dlclBDIGZpcm13
YXJlIEFQSSBjYWxscy4gQ29udmVydCB0aGUgdGNnMiBkcml2ZXIgY29kZSBub3cKdG8gYSBidWls
dC1pbiBkcml2ZXIuCgpTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmICAgfCAgIDMgKy0KIGdy
dWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jIHwgMTA0ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgMTA2IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggYzVmZDc5NmQ0Li44ZWNlZGY5ODYgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUu
Y29yZS5kZWYKQEAgLTExNTUsNyArMTE1NSw2IEBAIG1vZHVsZSA9IHsKICAgbmFtZSA9IHRwbTsK
ICAgY29tbW9uID0gY29tbWFuZHMvdHBtLmM7CiAgIGllZWUxMjc1ID0gY29tbWFuZHMvaWVlZTEy
NzUvaWJtdnRwbS5jOwotICBpZWVlMTI3NSA9IGxpYi9pZWVlMTI3NS90Y2cyLmM7CiAgIGVuYWJs
ZSA9IHBvd2VycGNfaWVlZTEyNzU7CiB9OwogCkBAIC0yNTc2LDggKzI1NzUsMTAgQEAgbW9kdWxl
ID0gewogICBjb21tb24gPSBsaWIvdHNzMi90c3MyLmM7CiAgIGVmaSA9IGxpYi9lZmkvdGNnMi5j
OwogICBlbXUgPSBsaWIvdHNzMi90Y2cyX2VtdS5jOworICBwb3dlcnBjX2llZWUxMjc1ID0gbGli
L2llZWUxMjc1L3RjZzIuYzsKICAgZW5hYmxlID0gZWZpOwogICBlbmFibGUgPSBlbXU7CisgIGVu
YWJsZSA9IHBvd2VycGNfaWVlZTEyNzU7CiAgIGNwcGZsYWdzID0gJy1JJChzcmNkaXIpL2xpYi90
c3MyJzsKIH07CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jIGIv
Z3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMKaW5kZXggOGYyOWIzYzFlLi42M2VmMzRmY2Qg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jCisrKyBiL2dydWItY29y
ZS9saWIvaWVlZTEyNzUvdGNnMi5jCkBAIC0yMyw2ICsyMyw4IEBACiAjaW5jbHVkZSA8Z3J1Yi9t
bS5oPgogI2luY2x1ZGUgPGdydWIvbWlzYy5oPgogCisjaW5jbHVkZSA8dGNnMi5oPgorCiBncnVi
X2llZWUxMjc1X2loYW5kbGVfdCBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlID0gSUVFRTEyNzVf
SUhBTkRMRV9JTlZBTElEOwogCiBncnViX2Vycl90CkBAIC01MCwzICs1MiwxMDUgQEAgZ3J1Yl9p
ZWVlMTI3NV90cG1faW5pdCAodm9pZCkKIAogICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KKwor
Z3J1Yl9lcnJfdAorZ3J1Yl90Y2cyX2dldF9tYXhfb3V0cHV0X3NpemUgKGdydWJfc2l6ZV90ICpz
aXplKQoreworICBzdHJ1Y3QgdHBtX2dldF9tYXhpbXVtX2NtZF9zaXplCisgIHsKKyAgICBzdHJ1
Y3QgZ3J1Yl9pZWVlMTI3NV9jb21tb25faGRyIGNvbW1vbjsKKyAgICBncnViX2llZWUxMjc1X2Nl
bGxfdCBtZXRob2Q7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgaWhhbmRsZTsKKyAgICBncnVi
X2llZWUxMjc1X2NlbGxfdCBjYXRjaF9yZXN1bHQ7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qg
c2l6ZTsKKyAgfTsKKyAgc3RydWN0IHRwbV9nZXRfbWF4aW11bV9jbWRfc2l6ZSBhcmdzOworICBz
dGF0aWMgaW50IGVycm9yX2Rpc3BsYXllZCA9IDA7CisgIGdydWJfZXJyX3QgZXJyOworCisgIGVy
ciA9IGdydWJfaWVlZTEyNzVfdHBtX2luaXQgKCk7CisgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9O
RSkKKyAgICAgIHJldHVybiBlcnI7CisKKyAgSU5JVF9JRUVFMTI3NV9DT01NT04gKCZhcmdzLmNv
bW1vbiwgImNhbGwtbWV0aG9kIiwgMiwgMik7CisgIGFyZ3MubWV0aG9kID0gKGdydWJfaWVlZTEy
NzVfY2VsbF90KSAiZ2V0LW1heGltdW0tY21kLXNpemUiOworICBhcmdzLmloYW5kbGUgPSBncnVi
X2llZWUxMjc1X3RwbV9paGFuZGxlOworCisgIGlmIChJRUVFMTI3NV9DQUxMX0VOVFJZX0ZOICgm
YXJncykgPT0gLTEpCisgICAgcmV0dXJuIEdSVUJfRVJSX0lOVkFMSURfQ09NTUFORDsKKworICAv
KgorICAgKiBjYXRjaF9yZXN1bHQgaXMgc2V0IGlmIGZpcm13YXJlIGRvZXMgbm90IHN1cHBvcnQg
Z2V0LW1heGltdW0tY21kLXNpemUKKyAgICogcmMgaXMgR1JVQl9JRUVFMTI3NV9DRUxMX0ZBTFNF
ICgwKSBvbiBmYWlsdXJlCisgICAqLworICBpZiAoYXJncy5jYXRjaF9yZXN1bHQpCisgICAgewor
ICAgICAgaWYgKCFlcnJvcl9kaXNwbGF5ZWQpCisJeworCSAgZXJyb3JfZGlzcGxheWVkKys7CisJ
ICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwKKwkJCSAgICAgImdldC1t
YXhpbXVtLWNtZC1zaXplIGZhaWxlZDogRmlybXdhcmUgaXMgbGlrZWx5IHRvbyBvbGQuXG4iKTsK
Kwl9CisgICAgICByZXR1cm4gR1JVQl9FUlJfSU5WQUxJRF9DT01NQU5EOworICAgIH0KKworICAq
c2l6ZSA9IGFyZ3Muc2l6ZTsKKworICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKK30KKworZ3J1Yl9l
cnJfdAorZ3J1Yl90Y2cyX3N1Ym1pdF9jb21tYW5kIChncnViX3NpemVfdCBpbnB1dF9zaXplLAor
CQkJICBncnViX3VpbnQ4X3QgKmlucHV0LAorCQkJICBncnViX3NpemVfdCBvdXRwdXRfc2l6ZSwK
KwkJCSAgZ3J1Yl91aW50OF90ICpvdXRwdXQpCit7CisgIHN0cnVjdCB0cG1fcGFzc190aHJvdWdo
X3RvX3RwbQorICB7CisgICAgc3RydWN0IGdydWJfaWVlZTEyNzVfY29tbW9uX2hkciBjb21tb247
CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbWV0aG9kOworICAgIGdydWJfaWVlZTEyNzVfY2Vs
bF90IGloYW5kbGU7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgYnVmX3NpemU7CisgICAgZ3J1
Yl9pZWVlMTI3NV9jZWxsX3QgYnVmX2FkZHI7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgY2F0
Y2hfcmVzdWx0OworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJlc3Bfc2l6ZTsKKyAgfTsKKyAg
c3RydWN0IHRwbV9wYXNzX3Rocm91Z2hfdG9fdHBtIGFyZ3M7CisgIHN0YXRpYyBpbnQgZXJyb3Jf
ZGlzcGxheWVkID0gMDsKKyAgZ3J1Yl9lcnJfdCBlcnI7CisKKyAgaWYgKGlucHV0X3NpemUgPT0g
MCB8fCBpbnB1dCA9PSBOVUxMIHx8CisgICAgICBvdXRwdXRfc2l6ZSA9PSAwIHx8IG91dHB1dCA9
PSBOVUxMKQorICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJHVU1FTlQ7CisKKyAgZXJyID0gZ3J1
Yl9pZWVlMTI3NV90cG1faW5pdCAoKTsKKyAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorICAg
ICAgcmV0dXJuIGVycjsKKworICBJTklUX0lFRUUxMjc1X0NPTU1PTiAoJmFyZ3MuY29tbW9uLCAi
Y2FsbC1tZXRob2QiLCA0LCAyKTsKKyAgYXJncy5tZXRob2QgPSAoZ3J1Yl9pZWVlMTI3NV9jZWxs
X3QpICJwYXNzLXRocm91Z2gtdG8tdHBtIjsKKyAgYXJncy5paGFuZGxlID0gZ3J1Yl9pZWVlMTI3
NV90cG1faWhhbmRsZTsKKyAgYXJncy5idWZfc2l6ZSA9IChncnViX2llZWUxMjc1X2NlbGxfdCkg
aW5wdXRfc2l6ZTsKKyAgYXJncy5idWZfYWRkciA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgaW5w
dXQ7CisKKyAgaWYgKElFRUUxMjc1X0NBTExfRU5UUllfRk4gKCZhcmdzKSA9PSAtMSkKKyAgICBy
ZXR1cm4gR1JVQl9FUlJfSU5WQUxJRF9DT01NQU5EOworCisgIC8qCisgICAqIGNhdGNoX3Jlc3Vs
dCBpcyBzZXQgaWYgZmlybXdhcmUgZG9lcyBub3Qgc3VwcG9ydCBwYXNzLXRocm91Z2gtdG8tdHBt
CisgICAqLworICBpZiAoYXJncy5jYXRjaF9yZXN1bHQpCisgICAgeworICAgICAgaWYgKCFlcnJv
cl9kaXNwbGF5ZWQpCisJeworCSAgZXJyb3JfZGlzcGxheWVkKys7CisJICByZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwKKwkJCSAgICAgInBhc3MtdGhyb3VnaC10by10cG0g
ZmFpbGVkOiBGaXJtd2FyZSBpcyBsaWtlbHkgdG9vIG9sZC5cbiIpOworCX0KKyAgICAgIHJldHVy
biBHUlVCX0VSUl9JTlZBTElEX0NPTU1BTkQ7CisgICAgfQorCisgIGdydWJfbWVtY3B5IChvdXRw
dXQsIGlucHV0LCBhcmdzLnJlc3Bfc2l6ZSk7CisKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9
Ci0tIAoyLjI1LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
