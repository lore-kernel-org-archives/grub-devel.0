Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81716CA0EC4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 03:47:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulfxu-00059i-Px; Mon, 11 Aug 2025 23:46:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ulfxr-00055q-EI
 for grub-devel@gnu.org; Mon, 11 Aug 2025 23:46:19 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ulfxh-0008FD-D9
 for grub-devel@gnu.org; Mon, 11 Aug 2025 23:46:18 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57C0u5ma023567;
 Tue, 12 Aug 2025 03:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2025-04-25; bh=tVqpG
 pi84qhH6UjPwCl9Zr0+gZH9f5cnbwaou/HYnuo=; b=Ts/yyVG5LzPyMLjuH0iwb
 /33kgKDsJuGDOYUnKFUguaGUdP2adYz4hQvvRsQ+B/2n5D8Uj/yXyBL3zHAzM13K
 vuBTeXwU4CTGCCl6CWU1qcS1eXr3DviHGEx0wwKUtNTyMLawaqcFqbLH+0axsHRa
 EVmzjSx6Uog2/AwrscvikXMStbzvgZ9dfOFHmD7hn4gMDhAmQzq8G0OXJt9UyKUO
 mKrZSwvI9btMviYVgWET2orcyW2UrqnDIZNN6As+cF0SRv2mu/N6GXhFZYnwx8fa
 0KcuZYqMd0/wlGNjHaSQMOhMjI15Dbue8Vv+puUZH5BC8qpcCa/KJNVeOtVP4XJO
 Q==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48dvrfuuva-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 03:46:00 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57C3MneX038715; Tue, 12 Aug 2025 03:45:45 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 48dvsfyqkd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 03:45:45 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 57C3jil4019882;
 Tue, 12 Aug 2025 03:45:44 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 48dvsfyqk9-1; Tue, 12 Aug 2025 03:45:44 +0000
To: grub-devel@gnu.org
Subject: [PATCH v6 1/5] kern/misc: Implement grub_strtok()
Date: Tue, 12 Aug 2025 03:45:32 +0000
Message-Id: <20250812034536.1785163-2-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20250812034536.1785163-1-alec.r.brown@oracle.com>
References: <20250812034536.1785163-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-12_01,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxscore=0 phishscore=0
 spamscore=0 suspectscore=0 mlxlogscore=999 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2507300000
 definitions=main-2508120031
X-Authority-Analysis: v=2.4 cv=B/S50PtM c=1 sm=1 tr=0 ts=689ab8f8 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=2OwXVqhp2XgA:10 a=yPCof4ZbAAAA:8 a=4_4KAXEiAAAA:8 a=gzsb5JxkI9MIpKSbMjwA:9
 a=2dBW64JbcpvAzUZBiPf5:22 cc=ntf awl=host:12070
X-Proofpoint-ORIG-GUID: h4Y8BIn_JBLviyFAs0e-zxO6Ofe00uES
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDAzMiBTYWx0ZWRfX++rLJJbyxlri
 TYL2oAJMtfDj0c52aG/fpc9tRtkJUMd+F+RYBiYSrMCrD5Q+QwI3ekR0qNEyKgbd9wzv1isV9ll
 DpBK8p5c7k6pjKlRuRKAme08rNNpr5YKwM10DHhSet755za2pFLsJ2taBK88lZj3r48y2YlRTsA
 v6TnyhXBObavuc3YE9+ZsKCq8DfZsBc0A3OAhr8VQEBbtBiNdzJpXa5wInn9bPriqPvW4OkysRQ
 ounsoJNsZnx/9sVtepZiBH3TDAsDso7597pQRjzYRYE9a+jfPSf/ZhBZtfwK3FBxVysohNfsI80
 IMqBXRJdBTqrW1tDZYONAlosEOaQD6kUVOt2AWHnPhk/MV9WJUMc/tkCMLcY4Ea/aQndNB+zzZT
 O3kiCGVjYoyckjbLV/YP2IcwYuI1NdZBsjctueQz3O7gNagHD4Xhq7A4n96MVfFtLGTygL3C
X-Proofpoint-GUID: h4Y8BIn_JBLviyFAs0e-zxO6Ofe00uES
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.299,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, lsandova@redhat.com, mlewando@redhat.com,
 ross.philipson@oracle.com, 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWRkIHRoZSBmdW5jdGlvbnMgZ3J1Yl9zdHJ0b2soKSBhbmQgZ3J1Yl9zdHJ0b2tfcigpIHRvIGhl
bHAgcGFyc2Ugc3RyaW5ncyBpbnRvCnRva2VucyBzZXBhcmF0ZWQgYnkgY2hhcmFjdGVycyBpbiB0
aGUgJ2RlbGltJyBwYXJhbWV0ZXIuIFRoZXNlIGZ1bmN0aW9ucyBhcmUKcHJlc2VudCBpbiBnbnVs
aWIgYnV0IGNhbGxpbmcgdGhlbSBkaXJlY3RseSBmcm9tIHRoZSBnbnVsaWIgY29kZSBpcyBxdWl0
ZQpjaGFsbGVuZ2luZyBzaW5jZSB0aGUgY2FsbCAiI2luY2x1ZGUgPHN0cmluZy5oPiIgd291bGQg
aW5jbHVkZSB0aGUgaGVhZGVyIGZpbGUKZ3J1Yi1jb3JlL2xpYi9wb3NpeF93cmFwL3N0cmluZy5o
IGluc3RlYWQgb2YgZ3J1Yi1jb3JlL2xpYi9nbnVsaWIvc3RyaW5nLmgsCndoZXJlIHN0cnRvaygp
IGFuZCBzdHJ0b2tfcigpIGFyZSBkZWNsYXJlZC4gU2luY2UgdGhpcyBvdmVybGFwIGlzIHF1aXRl
CnByb2JsZW1hdGljLCB0aGUgc2ltcGxlciBzb2x1dGlvbiB3YXMgdG8gaW1wbGVtZW50IHRoZSBj
b2RlIGluIHRoZSBHUlVCIGJhc2VkCm9uIGdudWxpYidzIGltcGxlbWVudGF0aW9uLiBGb3IgbW9y
ZSBpbmZvcm1hdGlvbiBvbiB0aGVzZSBmdW5jdGlvbnMsIHZpc2l0IHRoZQpMaW51eCBQcm9ncmFt
bWVyJ3MgTWFudWFsKCJtYW4gc3RydG9rIikuCgpTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxh
bGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9taXNjLmMgfCA2MiAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiBpbmNsdWRlL2dydWIv
bWlzYy5oICAgfCAgMyArKysKIDIgZmlsZXMgY2hhbmdlZCwgNjUgaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpp
bmRleCAyYjc5MjIzOTMuLjI1OGY5MTg5MyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlz
Yy5jCisrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAtNDAxLDYgKzQwMSw2OCBAQCBncnVi
X3N0cndvcmQgKGNvbnN0IGNoYXIgKmhheXN0YWNrLCBjb25zdCBjaGFyICpuZWVkbGUpCiAgIHJl
dHVybiAwOwogfQogCitjaGFyICoKK2dydWJfc3RydG9rX3IgKGNoYXIgKnMsIGNvbnN0IGNoYXIg
KmRlbGltLCBjaGFyICoqc2F2ZV9wdHIpCit7CisgIGNoYXIgKnRva2VuOworICBjb25zdCBjaGFy
ICpjOworICBib29sIGlzX2RlbGltOworCisgIGlmIChzID09IE5VTEwpCisgICAgcyA9ICpzYXZl
X3B0cjsKKworICAvKiBTY2FuIGxlYWRpbmcgZGVsaW1pdGVycy4gKi8KKyAgd2hpbGUgKCpzICE9
ICdcMCcpCisgICAgeworICAgICAgaXNfZGVsaW0gPSBmYWxzZTsKKyAgICAgIGZvciAoYyA9IGRl
bGltOyAqYyAhPSAnXDAnOyBjKyspCisJeworCSAgaWYgKCpzID09ICpjKQorCSAgICB7CisJICAg
ICAgaXNfZGVsaW0gPSB0cnVlOworCSAgICAgIGJyZWFrOworCSAgICB9CisJfQorICAgICAgaWYg
KGlzX2RlbGltID09IHRydWUpCisJcysrOworICAgICAgZWxzZQorCWJyZWFrOworICAgIH0KKwor
ICBpZiAoKnMgPT0gJ1wwJykKKyAgICB7CisgICAgICAqc2F2ZV9wdHIgPSBzOworICAgICAgcmV0
dXJuIE5VTEw7CisgICAgfQorCisgIC8qIEZpbmQgdGhlIGVuZCBvZiB0aGUgdG9rZW4uICovCisg
IHRva2VuID0gczsKKyAgd2hpbGUgKCpzICE9ICdcMCcpCisgICAgeworICAgICAgZm9yIChjID0g
ZGVsaW07ICpjICE9ICdcMCc7IGMrKykKKwl7CisJICBpZiAoKnMgPT0gKmMpCisJICAgIHsKKwkg
ICAgICAqcyA9ICdcMCc7CisJICAgICAgKnNhdmVfcHRyID0gcyArIDE7CisJICAgICAgcmV0dXJu
IHRva2VuOworCSAgICB9CisJfQorICAgICAgcysrOworICAgIH0KKworICAqc2F2ZV9wdHIgPSBz
OworICByZXR1cm4gdG9rZW47Cit9CisKK2NoYXIgKgorZ3J1Yl9zdHJ0b2sgKGNoYXIgKnMsIGNv
bnN0IGNoYXIgKmRlbGltKQoreworICBzdGF0aWMgY2hhciAqbGFzdDsKKworICByZXR1cm4gZ3J1
Yl9zdHJ0b2tfciAocywgZGVsaW0sICZsYXN0KTsKK30KKwogaW50CiBncnViX2lzc3BhY2UgKGlu
dCBjKQogewpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL21pc2MuaCBiL2luY2x1ZGUvZ3J1Yi9t
aXNjLmgKaW5kZXggZTA4N2U3YjNlLi45NTIyZDczMDUgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1
Yi9taXNjLmgKKysrIGIvaW5jbHVkZS9ncnViL21pc2MuaApAQCAtMTI2LDYgKzEyNiw5IEBAIGNo
YXIgKkVYUE9SVF9GVU5DKGdydWJfc3RyY2hyKSAoY29uc3QgY2hhciAqcywgaW50IGMpOwogY2hh
ciAqRVhQT1JUX0ZVTkMoZ3J1Yl9zdHJyY2hyKSAoY29uc3QgY2hhciAqcywgaW50IGMpOwogaW50
IEVYUE9SVF9GVU5DKGdydWJfc3Ryd29yZCkgKGNvbnN0IGNoYXIgKnMsIGNvbnN0IGNoYXIgKncp
OwogCitjaGFyICpFWFBPUlRfRlVOQyhncnViX3N0cnRva19yKSAoY2hhciAqcywgY29uc3QgY2hh
ciAqZGVsaW0sIGNoYXIgKipzYXZlX3B0cik7CitjaGFyICpFWFBPUlRfRlVOQyhncnViX3N0cnRv
aykgKGNoYXIgKnMsIGNvbnN0IGNoYXIgKmRlbGltKTsKKwogLyogQ29waWVkIGZyb20gZ251bGli
LgogICAgV3JpdHRlbiBieSBCcnVubyBIYWlibGUgPGJydW5vQGNsaXNwLm9yZz4sIDIwMDUuICov
CiBzdGF0aWMgaW5saW5lIGNoYXIgKgotLSAKMi4yNy4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
