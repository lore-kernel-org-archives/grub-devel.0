Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97A57D65553
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 20:41:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tG2Lo-0001zt-FT; Tue, 26 Nov 2024 15:40:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lm-0001z7-D7
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tG2Lk-0000bJ-MX
 for grub-devel@gnu.org; Tue, 26 Nov 2024 15:39:58 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQAcu9T000872;
 Tue, 26 Nov 2024 20:39:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=V6FlgzrmUe2pY5wQd
 0uwwATYJiPvBN8bQe4YiU2KpxI=; b=En+WjD2EBmDAgJES4XGlEki7X9TNKCQiL
 JwFaAQ6vHSwGRAGbaKr2fgt3eBx+da0R4v6vsJHMfD0U1y0odaBWfbxv0hBUAiA8
 ScizQUZ/itHb208zmiIV0dQhnwDtMXrlXmGBNsrgG9I8RRjh+/5pX6MHIsm2y4rN
 4Ksi7zKkJX19YMEbFnO73rpQ6PfEvJigAJvS8dweh2uxTfknC/FPCfxsZGKrugN3
 bV7HJ8E+DXKrM14uZJN2/cZFf/HscOAG97QualQh5KTgoc2iSEqxKc5ez0BXX6Kg
 8CormGQCVAnHvIyEGj174BdTlOe0PD6ydiupM0NJoVluimidzDZaA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43387c06f3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:55 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQFfI4H026337;
 Tue, 26 Nov 2024 20:39:54 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 433v30w0jv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 20:39:54 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQKdr3S56099186
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 20:39:53 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4E1A358043;
 Tue, 26 Nov 2024 20:39:53 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B941B58059;
 Tue, 26 Nov 2024 20:39:52 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 20:39:52 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v3 6/7] ieee1275/tcg2: Add TCG2 driver for ieee1275 PowerPC
 firmware
Date: Tue, 26 Nov 2024 15:39:45 -0500
Message-ID: <20241126203946.1555449-7-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241126203946.1555449-1-stefanb@linux.ibm.com>
References: <20241126203946.1555449-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: IJsaJCUUfsAf2JIo9xnrAfs9RNN4ZszI
X-Proofpoint-ORIG-GUID: IJsaJCUUfsAf2JIo9xnrAfs9RNN4ZszI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 mlxscore=0 lowpriorityscore=0 phishscore=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 bulkscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411260163
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.931, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
YXJlIEFQSSBjYWxscy4gTW92ZSB0Y2cyLmMgaW50byB0aGUgVENHMiBkcml2ZXIuCgpTaWduZWQt
b2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1j
b3JlL01ha2VmaWxlLmNvcmUuZGVmICAgfCAgIDMgKy0KIGdydWItY29yZS9saWIvaWVlZTEyNzUv
dGNnMi5jIHwgMTA0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMg
Y2hhbmdlZCwgMTA2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYK
aW5kZXggYzVmZDc5NmQ0Li44ZWNlZGY5ODYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmls
ZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKQEAgLTExNTUsNyAr
MTE1NSw2IEBAIG1vZHVsZSA9IHsKICAgbmFtZSA9IHRwbTsKICAgY29tbW9uID0gY29tbWFuZHMv
dHBtLmM7CiAgIGllZWUxMjc1ID0gY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5jOwotICBpZWVl
MTI3NSA9IGxpYi9pZWVlMTI3NS90Y2cyLmM7CiAgIGVuYWJsZSA9IHBvd2VycGNfaWVlZTEyNzU7
CiB9OwogCkBAIC0yNTc2LDggKzI1NzUsMTAgQEAgbW9kdWxlID0gewogICBjb21tb24gPSBsaWIv
dHNzMi90c3MyLmM7CiAgIGVmaSA9IGxpYi9lZmkvdGNnMi5jOwogICBlbXUgPSBsaWIvdHNzMi90
Y2cyX2VtdS5jOworICBwb3dlcnBjX2llZWUxMjc1ID0gbGliL2llZWUxMjc1L3RjZzIuYzsKICAg
ZW5hYmxlID0gZWZpOwogICBlbmFibGUgPSBlbXU7CisgIGVuYWJsZSA9IHBvd2VycGNfaWVlZTEy
NzU7CiAgIGNwcGZsYWdzID0gJy1JJChzcmNkaXIpL2xpYi90c3MyJzsKIH07CiAKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jIGIvZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3
NS90Y2cyLmMKaW5kZXggM2FjYmNjMTU2Li5jMTc1MjlmNzUgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9saWIvaWVlZTEyNzUvdGNnMi5jCisrKyBiL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5j
CkBAIC0yMyw2ICsyMyw4IEBACiAjaW5jbHVkZSA8Z3J1Yi9tbS5oPgogI2luY2x1ZGUgPGdydWIv
bWlzYy5oPgogCisjaW5jbHVkZSA8dGNnMi5oPgorCiBncnViX2llZWUxMjc1X2loYW5kbGVfdCBn
cnViX2llZWUxMjc1X3RwbV9paGFuZGxlID0gR1JVQl9JRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7
CiAKIGdydWJfZXJyX3QKQEAgLTUzLDMgKzU1LDEwNSBAQCBncnViX2llZWUxMjc1X3RwbV9pbml0
ICh2b2lkKQogCiAgIHJldHVybiBHUlVCX0VSUl9OT05FOwogfQorCitncnViX2Vycl90CitncnVi
X3RjZzJfZ2V0X21heF9vdXRwdXRfc2l6ZSAoZ3J1Yl9zaXplX3QgKnNpemUpCit7CisgIHN0cnVj
dCB0cG1fZ2V0X21heGltdW1fY21kX3NpemUKKyAgeworICAgIHN0cnVjdCBncnViX2llZWUxMjc1
X2NvbW1vbl9oZHIgY29tbW9uOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IG1ldGhvZDsKKyAg
ICBncnViX2llZWUxMjc1X2NlbGxfdCBpaGFuZGxlOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90
IGNhdGNoX3Jlc3VsdDsKKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBzaXplOworICB9OworICBz
dHJ1Y3QgdHBtX2dldF9tYXhpbXVtX2NtZF9zaXplIGFyZ3M7CisgIHN0YXRpYyBib29sIGVycm9y
X2Rpc3BsYXllZCA9IGZhbHNlOworICBncnViX2Vycl90IGVycjsKKworICBlcnIgPSBncnViX2ll
ZWUxMjc1X3RwbV9pbml0ICgpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgICBy
ZXR1cm4gZXJyOworCisgIElOSVRfSUVFRTEyNzVfQ09NTU9OICgmYXJncy5jb21tb24sICJjYWxs
LW1ldGhvZCIsIDIsIDIpOworICBhcmdzLm1ldGhvZCA9IChncnViX2llZWUxMjc1X2NlbGxfdCkg
ImdldC1tYXhpbXVtLWNtZC1zaXplIjsKKyAgYXJncy5paGFuZGxlID0gZ3J1Yl9pZWVlMTI3NV90
cG1faWhhbmRsZTsKKworICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFyZ3MpID09IC0x
KQorICAgIHJldHVybiBHUlVCX0VSUl9JTlZBTElEX0NPTU1BTkQ7CisKKyAgLyoKKyAgICogY2F0
Y2hfcmVzdWx0IGlzIHNldCBpZiBmaXJtd2FyZSBkb2VzIG5vdCBzdXBwb3J0IGdldC1tYXhpbXVt
LWNtZC1zaXplCisgICAqIHJjIGlzIEdSVUJfSUVFRTEyNzVfQ0VMTF9GQUxTRSAoMCkgb24gZmFp
bHVyZQorICAgKi8KKyAgaWYgKGFyZ3MuY2F0Y2hfcmVzdWx0KQorICAgIHsKKyAgICAgIGlmICgh
ZXJyb3JfZGlzcGxheWVkKQorCXsKKwkgIGVycm9yX2Rpc3BsYXllZCA9IHRydWU7CisJICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwKKwkJCSAgICAgImdldC1tYXhpbXVt
LWNtZC1zaXplIGZhaWxlZDogRmlybXdhcmUgaXMgbGlrZWx5IHRvbyBvbGQuXG4iKTsKKwl9Cisg
ICAgICByZXR1cm4gR1JVQl9FUlJfSU5WQUxJRF9DT01NQU5EOworICAgIH0KKworICAqc2l6ZSA9
IGFyZ3Muc2l6ZTsKKworICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKK30KKworZ3J1Yl9lcnJfdAor
Z3J1Yl90Y2cyX3N1Ym1pdF9jb21tYW5kIChncnViX3NpemVfdCBpbnB1dF9zaXplLAorCQkJICBn
cnViX3VpbnQ4X3QgKmlucHV0LAorCQkJICBncnViX3NpemVfdCBvdXRwdXRfc2l6ZSwKKwkJCSAg
Z3J1Yl91aW50OF90ICpvdXRwdXQpCit7CisgIHN0cnVjdCB0cG1fcGFzc190aHJvdWdoX3RvX3Rw
bQorICB7CisgICAgc3RydWN0IGdydWJfaWVlZTEyNzVfY29tbW9uX2hkciBjb21tb247CisgICAg
Z3J1Yl9pZWVlMTI3NV9jZWxsX3QgbWV0aG9kOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGlo
YW5kbGU7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgYnVmX3NpemU7CisgICAgZ3J1Yl9pZWVl
MTI3NV9jZWxsX3QgYnVmX2FkZHI7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgY2F0Y2hfcmVz
dWx0OworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJlc3Bfc2l6ZTsKKyAgfTsKKyAgc3RydWN0
IHRwbV9wYXNzX3Rocm91Z2hfdG9fdHBtIGFyZ3M7CisgIHN0YXRpYyBib29sIGVycm9yX2Rpc3Bs
YXllZCA9IGZhbHNlOworICBncnViX2Vycl90IGVycjsKKworICBpZiAoaW5wdXRfc2l6ZSA9PSAw
IHx8IGlucHV0ID09IE5VTEwgfHwKKyAgICAgIG91dHB1dF9zaXplID09IDAgfHwgb3V0cHV0ID09
IE5VTEwpCisgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKKworICBlcnIgPSBncnVi
X2llZWUxMjc1X3RwbV9pbml0ICgpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAg
ICByZXR1cm4gZXJyOworCisgIElOSVRfSUVFRTEyNzVfQ09NTU9OICgmYXJncy5jb21tb24sICJj
YWxsLW1ldGhvZCIsIDQsIDIpOworICBhcmdzLm1ldGhvZCA9IChncnViX2llZWUxMjc1X2NlbGxf
dCkgInBhc3MtdGhyb3VnaC10by10cG0iOworICBhcmdzLmloYW5kbGUgPSBncnViX2llZWUxMjc1
X3RwbV9paGFuZGxlOworICBhcmdzLmJ1Zl9zaXplID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBp
bnB1dF9zaXplOworICBhcmdzLmJ1Zl9hZGRyID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBpbnB1
dDsKKworICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFyZ3MpID09IC0xKQorICAgIHJl
dHVybiBHUlVCX0VSUl9JTlZBTElEX0NPTU1BTkQ7CisKKyAgLyoKKyAgICogY2F0Y2hfcmVzdWx0
IGlzIHNldCBpZiBmaXJtd2FyZSBkb2VzIG5vdCBzdXBwb3J0IHBhc3MtdGhyb3VnaC10by10cG0K
KyAgICovCisgIGlmIChhcmdzLmNhdGNoX3Jlc3VsdCkKKyAgICB7CisgICAgICBpZiAoIWVycm9y
X2Rpc3BsYXllZCkKKwl7CisJICBlcnJvcl9kaXNwbGF5ZWQgPSB0cnVlOworCSAgcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsCisJCQkgICAgICJwYXNzLXRocm91Z2gtdG8t
dHBtIGZhaWxlZDogRmlybXdhcmUgaXMgbGlrZWx5IHRvbyBvbGQuXG4iKTsKKwl9CisgICAgICBy
ZXR1cm4gR1JVQl9FUlJfSU5WQUxJRF9DT01NQU5EOworICAgIH0KKworICBncnViX21lbWNweSAo
b3V0cHV0LCBpbnB1dCwgYXJncy5yZXNwX3NpemUpOworCisgIHJldHVybiBHUlVCX0VSUl9OT05F
OworfQotLSAKMi4yNS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
