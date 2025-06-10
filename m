Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69289C5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:05:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1T9-0008Ev-K8; Tue, 10 Jun 2025 12:05:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Iu-0007PJ-9d
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:54:24 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1Is-0007q7-Hy
 for grub-devel@gnu.org; Tue, 10 Jun 2025 11:54:24 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AEJwVM013018;
 Tue, 10 Jun 2025 15:54:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=vkMKDx6Hi80m9jWSz
 U9Zn7OgLGi2vzcEbO4xuggFR60=; b=FVyptIkzYWu04tHgAxYxyH3vgAKofMWtl
 8DTPGVioopGKq8QWaW/VTMcVnW2gamao5mAXt8mkVGGiuAHfWoYxvNC+72MGx4p6
 sUSX2H22DY0zAHW4D1XpjO3piHtexb0456f4I4WvgZQJ2qXYnuo9i4yMoTPYXwXI
 a+wQCpanhOX9tBTzAs8ergdiOE+NOomw8/zMdX5eyZKy4KGT8DkRZNAanCXECmii
 gbWDE9hVop3efzLko5v4XWnySdeG9fGl8E6h+z+V9kXdBwoBZHeo/t7Nzli5wUYa
 /HJ+J/zm8DrANWxoK3HoNz7jROVpc1fV9DqveReXOBtU+TlP5nRHg==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474dv7f89g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:54:18 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55ADjHJU027957;
 Tue, 10 Jun 2025 15:54:17 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47518mb2b2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 15:54:17 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AFsD4346334456
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 15:54:13 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6BA1620043;
 Tue, 10 Jun 2025 15:54:13 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 275FC20040;
 Tue, 10 Jun 2025 15:54:10 +0000 (GMT)
Received: from thinkpadT15.ibmuc.com (unknown [9.39.21.107])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 15:54:09 +0000 (GMT)
From: Sudhakar <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, msuchanek@suse.com, mlewando@redhat.com,
 glin@suse.com, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 stefanb@linux.ibm.com, avnish@linux.ibm.com
Subject: [PATCH v3 21/25] powerpc_ieee1275: set use_static_keys flag
Date: Tue, 10 Jun 2025 21:20:55 +0530
Message-ID: <20250610155100.440044-22-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250610155100.440044-1-sudhakar@linux.ibm.com>
References: <20250610155100.440044-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: MuExvBgJTakIz3mHDSuoLRDeeX57cSt2
X-Proofpoint-GUID: MuExvBgJTakIz3mHDSuoLRDeeX57cSt2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEyNyBTYWx0ZWRfXxWnIk6CWgsYo
 1fdkvblXWY4nJ5S7WBBAeeRgTiIp+6fbJiyI1p6fokhc+eVdJMHp1BVWDAc6CZ2pxcCGg1fab0C
 l7zchJsZmgWxlzZ6Zn4laAQdU0A0T1TJGMCZJ20gq3hsEXl7WHcm1TC5G5PZg+1BY+OF+MkhusZ
 FCsru8IUgToupBrY5PbCaVAL/RkabZBXENrpKegsJEbaGPJnSXZz5wRIPGzKJ0Ij52QhfP1o0CT
 fnauUMm/wES4Jnf6n9sdFhWXboIyRiXXuoZ0dwRIC0LQq9Hn5dR96GbJcaGag6MW+CePp/KWCOa
 p5logUjSYKF62Qkpu2uI0BniBLDmZuc19VF6vpXkRZpJS4aY72DXskgox09lpK3Yl+oXyovyK4N
 SUAflMzgavWa1fjeG0yzFXD8kNGi+KmLXgNvIp+m0jyRZiRFLpcnE5XNJtBhx1B4zhhayfct
X-Authority-Analysis: v=2.4 cv=CfMI5Krl c=1 sm=1 tr=0 ts=6848552a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=6IFa9wvqVegA:10 a=VnNF1IyMAAAA:8 a=YWB0xWvDwFJWbM5o9YEA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 mlxscore=0
 suspectscore=0 mlxlogscore=999 adultscore=0 malwarescore=0
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100127
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgoKSW50cm9k
dWNlIHRoZSB1c2Vfc3RhdGljX2tleXMgZmxhZyB0byBpbmRpY2F0ZSB0aGF0IHN0YXRpYyBrZXlz
IGFyZSB0byBiZSB1c2VkCnJhdGhlciB0aGFuIGtleXMgZnJvbSB0aGUgUEtTIHN0b3JhZ2UncyBE
QiB2YXJpYWJsZS4gVGhpcyB2YXJpYWJsZSBpcyBzZXQgd2hlbgpTZWN1cmUgQm9vdCBpcyBlbmFi
bGVkIHdpdGggUEtTIGJ1dCB0aGUgREIgdmFyaWFibGUgaXMgbm90IHByZXNlbnQgaW4gdGhlIFBL
UyBzdG9yYWdlLgpUaGUgYXBwZW5kZWRzaWcgbW9kdWxlIHdvdWxkIHVzZSB0aGlzIHZhcmlhYmxl
IHRvIGV4dHJhY3QgdGhlIGRlZmF1bHQgREIga2V5cyBmcm9tCnRoZSBFTEYgbm90ZSBhbmQgc3Rv
cmUgdGhlIGtleXMgZm91bmQgdGhlcmUgaW4gdGhlIHRydXN0ZWRsaXN0LgoKU2lnbmVkLW9mZi1i
eTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogQXZu
aXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIC4uLi9rZXJuL3Bvd2VycGMv
aWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYyAgICB8IDE2ICsrKysrKysrKysrKysrKy0KIGdy
dWItY29yZS90ZXJtL3RwYXJtLmMgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAxIC0KIC4u
Li9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaCAgICB8IDExICsrKysr
Ky0tLS0tCiBpbmNsdWRlL2dydWIvdHlwZXMuaCAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgMiArKwogNCBmaWxlcyBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1f
a2V5c3RvcmUuYyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuYwppbmRleCA0NGVjNmU4YjcuLjRiZTYyM2M1YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCisrKyBiL2dydWItY29y
ZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYwpAQCAtMzQsNyArMzQs
MTEgQEAKIC8qIFBsYXRmb3JtIEtleXN0b3JlICovCiBzdGF0aWMgZ3J1Yl9zaXplX3QgcGtzX21h
eF9vYmplY3Rfc2l6ZTsKIGdydWJfdWludDhfdCBncnViX3Brc191c2Vfa2V5c3RvcmUgPSAwOwot
Z3J1Yl9wa3NfdCBncnViX3Brc19rZXlzdG9yZSA9IHsgLmRiID0gTlVMTCwgLmRieCA9IE5VTEws
IC5kYl9lbnRyaWVzID0gMCwgLmRieF9lbnRyaWVzID0gMCB9OworZ3J1Yl9wa3NfdCBncnViX3Br
c19rZXlzdG9yZSA9IHsgLmRiID0gTlVMTCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIC5kYnggPSBOVUxMLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmRiX2Vu
dHJpZXMgPSAwLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgLmRieF9lbnRyaWVz
ID0gMCwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC51c2Vfc3RhdGljX2tleXMg
PSBmYWxzZSB9OwogCiAvKiBDb252ZXJ0IHRoZSBlc2wgZGF0YSBpbnRvIHRoZSBFU0wgKi8KIHN0
YXRpYyBncnViX2VzbF90ICoKQEAgLTMxMiw2ICszMTYsMTYgQEAgZ3J1Yl9wa3Nfa2V5c3RvcmVf
aW5pdCAodm9pZCkKICAgICAgIGdydWJfbWVtc2V0ICgmZ3J1Yl9wa3Nfa2V5c3RvcmUsIDAsIHNp
emVvZiAoZ3J1Yl9wa3NfdCkpOwogICAgICAgLyogREIgKi8KICAgICAgIHJjID0gcmVhZF9zZWN1
cmVfYm9vdF92YXJpYWJsZXMgKDAsIERCLCAmZ3J1Yl9wa3Nfa2V5c3RvcmUuZGIsICZncnViX3Br
c19rZXlzdG9yZS5kYl9lbnRyaWVzKTsKKyAgICAgIGlmIChyYyA9PSBQS1NfT0JKRUNUX05PVF9G
T1VORCkKKyAgICAgICAgeworICAgICAgICAgIHJjID0gR1JVQl9FUlJfTk9ORTsKKyAgICAgICAg
ICAvKgorICAgICAgICAgICAqIERCIHZhcmlhYmxlIHdvbid0IGJlIGF2YWlsYWJsZSBieSBkZWZh
dWx0IGluIFBLUy4KKyAgICAgICAgICAgKiBTbywgaXQgd2lsbCBsb2FkIHRoZSBEZWZhdWx0IEtl
eXMgZnJvbSBFTEYgTm90ZQorICAgICAgICAgICAqLworICAgICAgICAgIGdydWJfcGtzX2tleXN0
b3JlLnVzZV9zdGF0aWNfa2V5cyA9IHRydWU7CisgICAgICAgIH0KKwogICAgICAgaWYgKHJjID09
IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHsKICAgICAgICAgICAvKiBEQlggKi8KZGlmZiAtLWdp
dCBhL2dydWItY29yZS90ZXJtL3RwYXJtLmMgYi9ncnViLWNvcmUvdGVybS90cGFybS5jCmluZGV4
IGZiNWIxNWE4OC4uZjJkYjMyNWY2IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvdGVybS90cGFybS5j
CisrKyBiL2dydWItY29yZS90ZXJtL3RwYXJtLmMKQEAgLTQ2LDcgKzQ2LDYgQEAKIC8qCiAgKiBD
b21tb24vdHJvdWJsZXNvbWUgY2hhcmFjdGVyIGRlZmluaXRpb25zCiAgKi8KLXR5cGVkZWYgY2hh
ciBncnViX2Jvb2xfdDsKICNpZm5kZWYgRkFMU0UKICMgZGVmaW5lIEZBTFNFICgwKQogI2VuZGlm
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlz
dG9yZS5oIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUu
aAppbmRleCBlZDZjYzZiZDAuLmFkNzI4NGYyNyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL3Bv
d2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaAorKysgYi9pbmNsdWRlL2dydWIvcG93
ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCkBAIC0xOTksMTAgKzE5OSwxMSBAQCBz
dHJ1Y3QgZ3J1Yl9wa3Nfc2QKIC8qIFRoZSBzdHJ1Y3R1cmUgb2YgYSBQS1MuKi8KIHN0cnVjdCBn
cnViX3BrcwogewotICBncnViX3Brc19zZF90ICpkYjsgICAgICAgIC8qIHNpZ25hdHVyZSBkYXRh
YmFzZSAqLwotICBncnViX3Brc19zZF90ICpkYng7ICAgICAgIC8qIGZvcmJpZGRlbiBzaWduYXR1
cmUgZGF0YWJhc2UgKi8KLSAgZ3J1Yl9zaXplX3QgZGJfZW50cmllczsgICAvKiBzaXplIG9mIHNp
Z25hdHVyZSBkYXRhYmFzZSAqLwotICBncnViX3NpemVfdCBkYnhfZW50cmllczsgIC8qIHNpemUg
b2YgZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLworICBncnViX3Brc19zZF90ICpkYjsg
ICAgICAgICAgLyogc2lnbmF0dXJlIGRhdGFiYXNlICovCisgIGdydWJfcGtzX3NkX3QgKmRieDsg
ICAgICAgICAvKiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNlICovCisgIGdydWJfc2l6ZV90
IGRiX2VudHJpZXM7ICAgICAvKiBzaXplIG9mIHNpZ25hdHVyZSBkYXRhYmFzZSAqLworICBncnVi
X3NpemVfdCBkYnhfZW50cmllczsgICAgLyogc2l6ZSBvZiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRh
dGFiYXNlICovCisgIGdydWJfYm9vbF90IHVzZV9zdGF0aWNfa2V5czsvKiBmbGFnIHRvIGluZGlj
YXRlIHVzZSBvZiBzdGF0aWMga2V5cyAqLwogfSBHUlVCX1BBQ0tFRDsKIAogI2lmZGVmIF9fcG93
ZXJwY19fCkBAIC0yMjYsNyArMjI3LDcgQEAgZ3J1Yl9wa3NfZnJlZV9rZXlzdG9yZSAodm9pZCkK
IH0KIAogZ3J1Yl91aW50OF90IGdydWJfcGtzX3VzZV9rZXlzdG9yZSA9IDA7Ci1ncnViX3Brc190
IGdydWJfcGtzX2tleXN0b3JlID0ge05VTEwsIE5VTEwsIDAsIDB9OworZ3J1Yl9wa3NfdCBncnVi
X3Brc19rZXlzdG9yZSA9IHtOVUxMLCBOVUxMLCAwLCAwLCBmYWxzZX07CiAKICNlbmRpZgogCmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdHlwZXMuaCBiL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCmlu
ZGV4IGNlOTE0ZGVjYi4uODY1ZDU2YTdlIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvdHlwZXMu
aAorKysgYi9pbmNsdWRlL2dydWIvdHlwZXMuaApAQCAtMzk3LDQgKzM5Nyw2IEBAIHN0cnVjdCBn
cnViX3V1aWQKICAgZ3J1Yl91aW50OF90IGJbR1JVQl9VVUlEX1NJWkVdOwogfTsKIAordHlwZWRl
ZiBjaGFyIGdydWJfYm9vbF90OworCiAjZW5kaWYgLyogISBHUlVCX1RZUEVTX0hFQURFUiAqLwot
LSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
