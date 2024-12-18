Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BF865E77187
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:59:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvVN-0003lE-Bt; Wed, 18 Dec 2024 09:58:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvVH-0003jf-3I
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:23 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvVF-0005st-3u
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:58:22 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BI86DFG028317;
 Wed, 18 Dec 2024 14:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=em4u3E3gEhxzK4vKo
 qhJT7GniIeYl/afOK7YqixFDl0=; b=hQzWUhw/cdn+1dNbsOHgQmEsPd5NA5+Mc
 pt1WU62tV2GbxwmGwug8EdWoR2XSKXA3yvkekNlqCSrRBi8+1AVGXIb0IWlNX6Kt
 r1pgFHdKD73gzInZ8Sbseh8gL/L/UBXpaP+72RxCBdJkrdYIkLMw5dlB17NEs9MI
 zBMfXhPlo7FfGlw09y0GMEHzH/ddsQh8OPfLWbyT4LnyBKcjEbvGe2pNChO8GOj+
 A87UybN1/PRIm6D1MEh4tjHJV45ICJpoYG/Bi3fyLK/tnPqAoTVCVWVEH67J7YiE
 /kazIiWa0LWbUTjQ7THNWeS8fFTOBiuyMZliDUzbKwgfI0kjzpQzQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43ktk2hvcx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:18 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIBXWAc014320;
 Wed, 18 Dec 2024 14:58:17 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43hmqy8hvq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:58:17 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEwE3P48759272
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:58:14 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1E49B20049;
 Wed, 18 Dec 2024 14:58:14 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D9C520040;
 Wed, 18 Dec 2024 14:58:11 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:58:11 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 05/21] pgp: factor out rsa_pad
Date: Wed, 18 Dec 2024 20:26:31 +0530
Message-ID: <20241218145647.1390837-6-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: X1frt9MSpKYI764m6_Sb2Ptg2GFoREDI
X-Proofpoint-ORIG-GUID: X1frt9MSpKYI764m6_Sb2Ptg2GFoREDI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 mlxscore=0
 spamscore=0 impostorscore=0 clxscore=1015 mlxlogscore=999 adultscore=0
 phishscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412180113
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cgpyc2FfcGFkIGRvZXMgdGhlIFBL
Q1MjMSB2MS41IHBhZGRpbmcgZm9yIHRoZSBSU0Egc2lnbmF0dXJlIHNjaGVtZS4KV2Ugd2FudCB0
byB1c2UgaXQgaW4gb3RoZXIgUlNBIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gYXBwbGljYXRpb25z
LgoKSSBjb25zaWRlcmVkIGFuZCByZWplY3RlZCBwdXR0aW5nIGl0IGluIGxpYi9jcnlwdG8uYy4g
VGhhdCBmaWxlIGRvZXNuJ3QKY3VycmVudGx5IHJlcXVpcmUgYW55IE1QSSBmdW5jdGlvbnMsIGJ1
dCByc2FfcGFkIGRvZXMuIFRoYXQncyBub3Qgc28KbXVjaCBvZiBhIHByb2JsZW0gZm9yIHRoZSBn
cnViIGtlcm5lbCBhbmQgbW9kdWxlcywgYnV0IGNyeXB0by5jIGFsc28KZ2V0cyBidWlsdCBpbnRv
IGFsbCB0aGUgZ3J1YiB1dGlsaXRpZXMuIFNvIC0gZGVzcGl0ZSB0aGUgdXRpbHMgbm90CnVzaW5n
IGFueSBhc3ltbWV0cmljIGNpcGhlcnMgLSAgd2Ugd291bGQgbmVlZCB0byBidWlsdCB0aGUgZW50
aXJlIE1QSQppbmZyYXN0cnVjdHVyZSBpbiB0byB0aGVtLgoKQSBiZXR0ZXIgYW5kIHNpbXBsZXIg
c29sdXRpb24gaXMganVzdCB0byBzcGluIHJzYV9wYWQgb3V0IGludG8gaXRzIG93bgpQS0NTIzEg
djEuNSBtb2R1bGUuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5l
dD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgotLS0KIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8ICA4ICsrKysrCiBncnViLWNv
cmUvY29tbWFuZHMvcGdwLmMgICAgfCAyOCArKy0tLS0tLS0tLS0tLS0tLS0KIGdydWItY29yZS9s
aWIvcGtjczFfdjE1LmMgICB8IDU5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysKIGluY2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaCAgICB8IDI3ICsrKysrKysrKysrKysrKysrCiA0
IGZpbGVzIGNoYW5nZWQsIDk2IGluc2VydGlvbnMoKyksIDI2IGRlbGV0aW9ucygtKQogY3JlYXRl
IG1vZGUgMTAwNjQ0IGdydWItY29yZS9saWIvcGtjczFfdjE1LmMKIGNyZWF0ZSBtb2RlIDEwMDY0
NCBpbmNsdWRlL2dydWIvcGtjczFfdjE1LmgKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggZjcwZTAyZTY5
Li42MGRiMmFkYzUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysg
Yi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKQEAgLTI1NDAsNiArMjU0MCwxNCBAQCBtb2R1
bGUgPSB7CiAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKIAorbW9kdWxlID0g
eworICBuYW1lID0gcGtjczFfdjE1OworICBjb21tb24gPSBsaWIvcGtjczFfdjE1LmM7CisKKyAg
Y2ZsYWdzID0gJyQoQ0ZMQUdTX0dDUlkpIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8tc2lnbi1j
b21wYXJlJzsKKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7Cit9OworCiBtb2R1bGUg
PSB7CiAgIG5hbWUgPSBhbGxfdmlkZW87CiAgIGNvbW1vbiA9IGxpYi9mYWtlX21vZHVsZS5jOwpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L3BncC5jCmluZGV4IGM2NzY2ZjA0NC4uYjA4NGRjOWEyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
Y29tbWFuZHMvcGdwLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCkBAIC0yNCw2ICsy
NCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+
CiAjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD4KKyNpbmNsdWRlIDxncnViL3BrY3MxX3YxNS5oPgog
I2luY2x1ZGUgPGdydWIvaTE4bi5oPgogI2luY2x1ZGUgPGdydWIvZ2NyeXB0L2djcnlwdC5oPgog
I2luY2x1ZGUgPGdydWIvcHVia2V5Lmg+CkBAIC00MTEsMzIgKzQxMiw3IEBAIHN0YXRpYyBpbnQK
IHJzYV9wYWQgKGdjcnlfbXBpX3QgKmhtcGksIGdydWJfdWludDhfdCAqaHZhbCwKIAkgY29uc3Qg
Z2NyeV9tZF9zcGVjX3QgKmhhc2gsIHN0cnVjdCBncnViX3B1YmxpY19zdWJrZXkgKnNrKQogewot
ICBncnViX3NpemVfdCB0bGVuLCBlbWxlbiwgZmZsZW47Ci0gIGdydWJfdWludDhfdCAqZW0sICpl
bXB0cjsKLSAgdW5zaWduZWQgbmJpdHMgPSBnY3J5X21waV9nZXRfbmJpdHMgKHNrLT5tcGlzWzBd
KTsKLSAgaW50IHJldDsKLSAgdGxlbiA9IGhhc2gtPm1kbGVuICsgaGFzaC0+YXNubGVuOwotICBl
bWxlbiA9IChuYml0cyArIDcpIC8gODsKLSAgaWYgKGVtbGVuIDwgdGxlbiArIDExKQotICAgIHJl
dHVybiAxOwotCi0gIGVtID0gZ3J1Yl9tYWxsb2MgKGVtbGVuKTsKLSAgaWYgKCFlbSkKLSAgICBy
ZXR1cm4gMTsKLQotICBlbVswXSA9IDB4MDA7Ci0gIGVtWzFdID0gMHgwMTsKLSAgZmZsZW4gPSBl
bWxlbiAtIHRsZW4gLSAzOwotICBmb3IgKGVtcHRyID0gZW0gKyAyOyBlbXB0ciA8IGVtICsgMiAr
IGZmbGVuOyBlbXB0cisrKQotICAgICplbXB0ciA9IDB4ZmY7Ci0gICplbXB0cisrID0gMHgwMDsK
LSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBoYXNoLT5hc25vaWQsIGhhc2gtPmFzbmxlbik7Ci0gIGVt
cHRyICs9IGhhc2gtPmFzbmxlbjsKLSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBodmFsLCBoYXNoLT5t
ZGxlbik7Ci0KLSAgcmV0ID0gZ2NyeV9tcGlfc2NhbiAoaG1waSwgR0NSWU1QSV9GTVRfVVNHLCBl
bSwgZW1sZW4sIDApOwotICBncnViX2ZyZWUgKGVtKTsKLSAgcmV0dXJuIHJldDsKKyAgcmV0dXJu
IGdydWJfY3J5cHRvX3JzYV9wYWQoaG1waSwgaHZhbCwgaGFzaCwgc2stPm1waXNbMF0pOwogfQog
CiBzdHJ1Y3QgZ3J1Yl9wdWJrZXlfY29udGV4dApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9w
a2NzMV92MTUuYyBiL2dydWItY29yZS9saWIvcGtjczFfdjE1LmMKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwLi5kYmFjZDU2M2QKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNv
cmUvbGliL3BrY3MxX3YxNS5jCkBAIC0wLDAgKzEsNTkgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdS
YW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAxMyAgRnJlZSBTb2Z0
d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91
IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAg
dGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGlj
ZW5zZSwgb3IKKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAq
ICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWws
CisgKiAgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQg
d2FycmFudHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNV
TEFSIFBVUlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9y
IG1vcmUgZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBv
ZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJ
ZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworI2luY2x1
ZGUgPGdydWIvZGwuaD4KKyNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQuaD4KKworR1JVQl9N
T0RfTElDRU5TRSAoIkdQTHYzKyIpOworCisvKgorICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFs
Jywgb2YgaGFzaCBzcGVjaWZpY2F0aW9uICdoYXNoJywgcGVyZm9ybQorICogdGhlIEVNU0EtUEtD
UzEtdjFfNSBwYWRkaW5nIHN1aXRhYmxlIGZvciBhIGtleSB3aXRoIG1vZHVsdXMgJ21vZCcKKyAq
IChzZWUgUkZDIDgwMTcgcyA5LjIpIGFuZCBwbGFjZSB0aGUgcmVzdWx0IGluICdobXBpJy4KKyAq
LworZ2NyeV9lcnJfY29kZV90CitncnViX2NyeXB0b19yc2FfcGFkIChnY3J5X21waV90ICogaG1w
aSwgZ3J1Yl91aW50OF90ICogaHZhbCwKKwkJICAgICBjb25zdCBnY3J5X21kX3NwZWNfdCAqIGhh
c2gsIGdjcnlfbXBpX3QgbW9kKQoreworICBncnViX3NpemVfdCB0bGVuLCBlbWxlbiwgZmZsZW47
CisgIGdydWJfdWludDhfdCAqZW0sICplbXB0cjsKKyAgdW5zaWduZWQgbmJpdHMgPSBnY3J5X21w
aV9nZXRfbmJpdHMgKG1vZCk7CisgIGludCByZXQ7CisgIHRsZW4gPSBoYXNoLT5tZGxlbiArIGhh
c2gtPmFzbmxlbjsKKyAgZW1sZW4gPSAobmJpdHMgKyA3KSAvIDg7CisgIGlmIChlbWxlbiA8IHRs
ZW4gKyAxMSkKKyAgICByZXR1cm4gR1BHX0VSUl9UT09fU0hPUlQ7CisKKyAgZW0gPSBncnViX21h
bGxvYyAoZW1sZW4pOworICBpZiAoIWVtKQorICAgIHJldHVybiAxOworCisgIGVtWzBdID0gMHgw
MDsKKyAgZW1bMV0gPSAweDAxOworICBmZmxlbiA9IGVtbGVuIC0gdGxlbiAtIDM7CisgIGZvciAo
ZW1wdHIgPSBlbSArIDI7IGVtcHRyIDwgZW0gKyAyICsgZmZsZW47IGVtcHRyKyspCisgICAgKmVt
cHRyID0gMHhmZjsKKyAgKmVtcHRyKysgPSAweDAwOworICBncnViX21lbWNweSAoZW1wdHIsIGhh
c2gtPmFzbm9pZCwgaGFzaC0+YXNubGVuKTsKKyAgZW1wdHIgKz0gaGFzaC0+YXNubGVuOworICBn
cnViX21lbWNweSAoZW1wdHIsIGh2YWwsIGhhc2gtPm1kbGVuKTsKKworICByZXQgPSBnY3J5X21w
aV9zY2FuIChobXBpLCBHQ1JZTVBJX0ZNVF9VU0csIGVtLCBlbWxlbiwgMCk7CisgIGdydWJfZnJl
ZSAoZW0pOworICByZXR1cm4gcmV0OworfQpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3BrY3Mx
X3YxNS5oIGIvaW5jbHVkZS9ncnViL3BrY3MxX3YxNS5oCm5ldyBmaWxlIG1vZGUgMTAwNjQ0Cmlu
ZGV4IDAwMDAwMDAwMC4uNWMzMzhjODRhCi0tLSAvZGV2L251bGwKKysrIGIvaW5jbHVkZS9ncnVi
L3BrY3MxX3YxNS5oCkBAIC0wLDAgKzEsMjcgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAxMyAgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiBy
ZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAgdGhlIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwg
b3IKKyAqICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAqICBHUlVC
IGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAg
YnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFu
dHkgb2YKKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBV
UlBPU0UuICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUg
ZGV0YWlscy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3Qs
IHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworLyoKKyAqIEdpdmVu
IGEgaGFzaCB2YWx1ZSAnaHZhbCcsIG9mIGhhc2ggc3BlY2lmaWNhdGlvbiAnaGFzaCcsIHBlcmZv
cm0KKyAqIHRoZSBFTVNBLVBLQ1MxLXYxXzUgcGFkZGluZyBzdWl0YWJsZSBmb3IgYSBrZXkgd2l0
aCBtb2R1bHVzICdtb2QnCisgKiAoU2VlIFJGQyA4MDE3IHMgOS4yKQorICovCitnY3J5X2Vycl9j
b2RlX3QKK2dydWJfY3J5cHRvX3JzYV9wYWQgKGdjcnlfbXBpX3QgKiBobXBpLCBncnViX3VpbnQ4
X3QgKiBodmFsLAorCQkgICAgIGNvbnN0IGdjcnlfbWRfc3BlY190ICogaGFzaCwgZ2NyeV9tcGlf
dCBtb2QpOworCi0tIAoyLjQzLjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
