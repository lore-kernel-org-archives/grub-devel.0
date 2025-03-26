Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EE3DC36011
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 19:35:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txWVh-0001A7-29; Wed, 26 Mar 2025 15:33:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVV-00016h-Bg
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:46 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1txWVT-0004Tz-7c
 for grub-devel@gnu.org; Wed, 26 Mar 2025 15:33:45 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QHBrKu018592;
 Wed, 26 Mar 2025 19:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=BGaEP72MttfI+npPO
 9nOE5ewoCBgOyQODsJWGbhhY/c=; b=R6YoCSL3lJWxjj5kFgdieNnp5lEUfYM5n
 vhK/3AN3jq1m4Tc0JpKgjFsd0b6AEcD2FBkzWb4YzgjzrLLNhGdfNY8RZKUnFoC/
 8HtsL2iQq3WRq8RmBN9Vdap4OH8vkILFzYbX1HzKL5Zf5B5LxVbw3T9kpisZ/l4f
 wF2nlAjs/qhMUQ0IdygnilBUK8fhrRWvEk+9oJMcFpY7fWEVYeWg342NhQy1WLI6
 sjNVhJECeXJHiR7S79rm0Bte2XBgRfkMrq781VqyvPdLzV1Haz5afLGHR0XGLQxK
 wpjlknDXOwsWsCc41P/6QkOEZox1ypIjkDmzFqcT4Y/C30NRrx0eg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 45mnrwgref-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:39 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 52QH5DwE030352;
 Wed, 26 Mar 2025 19:33:38 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 45j7htj6ey-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 26 Mar 2025 19:33:38 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 52QJXZEb45285758
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 19:33:35 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EBF6A20043;
 Wed, 26 Mar 2025 19:33:34 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9A10C20040;
 Wed, 26 Mar 2025 19:33:32 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.40.42])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 26 Mar 2025 19:33:32 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v2 05/21] pgp: factor out rsa_pad
Date: Thu, 27 Mar 2025 01:02:26 +0530
Message-ID: <20250326193242.703506-6-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20250326193242.703506-1-sudhakar@linux.ibm.com>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: KSMSxV-47KOatfavhI2TirpbKYBukuf8
X-Proofpoint-ORIG-GUID: KSMSxV-47KOatfavhI2TirpbKYBukuf8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_09,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 malwarescore=0 spamscore=0 phishscore=0
 mlxlogscore=999 lowpriorityscore=0 suspectscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2502280000
 definitions=main-2503260119
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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
Y29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpS
ZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgotLS0KIGdy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiB8ICA4ICsrKysrCiBncnViLWNvcmUvY29tbWFuZHMv
cGdwLmMgICAgfCAyOCArKy0tLS0tLS0tLS0tLS0tLS0KIGdydWItY29yZS9saWIvcGtjczFfdjE1
LmMgICB8IDU5ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUv
Z3J1Yi9wa2NzMV92MTUuaCAgICB8IDI3ICsrKysrKysrKysrKysrKysrCiA0IGZpbGVzIGNoYW5n
ZWQsIDk2IGluc2VydGlvbnMoKyksIDI2IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9saWIvcGtjczFfdjE1LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dy
dWIvcGtjczFfdjE1LmgKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYg
Yi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggZjcwZTAyZTY5Li42MGRiMmFkYzUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYKQEAgLTI1NDAsNiArMjU0MCwxNCBAQCBtb2R1bGUgPSB7CiAgIGNw
cGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKIAorbW9kdWxlID0geworICBuYW1lID0g
cGtjczFfdjE1OworICBjb21tb24gPSBsaWIvcGtjczFfdjE1LmM7CisKKyAgY2ZsYWdzID0gJyQo
Q0ZMQUdTX0dDUlkpIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8tc2lnbi1jb21wYXJlJzsKKyAg
Y3BwZmxhZ3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7Cit9OworCiBtb2R1bGUgPSB7CiAgIG5hbWUg
PSBhbGxfdmlkZW87CiAgIGNvbW1vbiA9IGxpYi9mYWtlX21vZHVsZS5jOwpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCmluZGV4
IDVmYWRjMzNjNC4uNTUwM2QyOTFhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvcGdw
LmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCkBAIC0yNCw2ICsyNCw3IEBACiAjaW5j
bHVkZSA8Z3J1Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+CiAjaW5jbHVkZSA8
Z3J1Yi9jcnlwdG8uaD4KKyNpbmNsdWRlIDxncnViL3BrY3MxX3YxNS5oPgogI2luY2x1ZGUgPGdy
dWIvaTE4bi5oPgogI2luY2x1ZGUgPGdydWIvZ2NyeXB0L2djcnlwdC5oPgogI2luY2x1ZGUgPGdy
dWIvcHVia2V5Lmg+CkBAIC00MTEsMzIgKzQxMiw3IEBAIHN0YXRpYyBpbnQKIHJzYV9wYWQgKGdj
cnlfbXBpX3QgKmhtcGksIGdydWJfdWludDhfdCAqaHZhbCwKIAkgY29uc3QgZ2NyeV9tZF9zcGVj
X3QgKmhhc2gsIHN0cnVjdCBncnViX3B1YmxpY19zdWJrZXkgKnNrKQogewotICBncnViX3NpemVf
dCB0bGVuLCBlbWxlbiwgZmZsZW47Ci0gIGdydWJfdWludDhfdCAqZW0sICplbXB0cjsKLSAgdW5z
aWduZWQgbmJpdHMgPSBnY3J5X21waV9nZXRfbmJpdHMgKHNrLT5tcGlzWzBdKTsKLSAgaW50IHJl
dDsKLSAgdGxlbiA9IGhhc2gtPm1kbGVuICsgaGFzaC0+YXNubGVuOwotICBlbWxlbiA9IChuYml0
cyArIDcpIC8gODsKLSAgaWYgKGVtbGVuIDwgdGxlbiArIDExKQotICAgIHJldHVybiAxOwotCi0g
IGVtID0gZ3J1Yl9tYWxsb2MgKGVtbGVuKTsKLSAgaWYgKCFlbSkKLSAgICByZXR1cm4gMTsKLQot
ICBlbVswXSA9IDB4MDA7Ci0gIGVtWzFdID0gMHgwMTsKLSAgZmZsZW4gPSBlbWxlbiAtIHRsZW4g
LSAzOwotICBmb3IgKGVtcHRyID0gZW0gKyAyOyBlbXB0ciA8IGVtICsgMiArIGZmbGVuOyBlbXB0
cisrKQotICAgICplbXB0ciA9IDB4ZmY7Ci0gICplbXB0cisrID0gMHgwMDsKLSAgZ3J1Yl9tZW1j
cHkgKGVtcHRyLCBoYXNoLT5hc25vaWQsIGhhc2gtPmFzbmxlbik7Ci0gIGVtcHRyICs9IGhhc2gt
PmFzbmxlbjsKLSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBodmFsLCBoYXNoLT5tZGxlbik7Ci0KLSAg
cmV0ID0gZ2NyeV9tcGlfc2NhbiAoaG1waSwgR0NSWU1QSV9GTVRfVVNHLCBlbSwgZW1sZW4sIDAp
OwotICBncnViX2ZyZWUgKGVtKTsKLSAgcmV0dXJuIHJldDsKKyAgcmV0dXJuIGdydWJfY3J5cHRv
X3JzYV9wYWQoaG1waSwgaHZhbCwgaGFzaCwgc2stPm1waXNbMF0pOwogfQogCiBzdHJ1Y3QgZ3J1
Yl9wdWJrZXlfY29udGV4dApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9wa2NzMV92MTUuYyBi
L2dydWItY29yZS9saWIvcGtjczFfdjE1LmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAw
MDAwMDAwLi41MzViYTVjMTgKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL3BrY3Mx
X3YxNS5jCkBAIC0wLDAgKzEsNTkgQEAKKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQg
Qm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAxMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0
aW9uLCBJbmMuCisgKgorICogIEdSVUIgaXMgZnJlZSBzb2Z0d2FyZTogeW91IGNhbiByZWRpc3Ry
aWJ1dGUgaXQgYW5kL29yIG1vZGlmeQorICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05V
IEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisgKiAgdGhlIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKKyAq
ICAoYXQgeW91ciBvcHRpb24pIGFueSBsYXRlciB2ZXJzaW9uLgorICoKKyAqICBHUlVCIGlzIGRp
c3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCisgKiAgYnV0IFdJ
VEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YK
KyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
ICBTZWUgdGhlCisgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWls
cy4KKyAqCisgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdl
bmVyYWwgUHVibGljIExpY2Vuc2UKKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8
aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCisgKi8KKworI2luY2x1ZGUgPGdydWIvZGwu
aD4KKyNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQuaD4KKworR1JVQl9NT0RfTElDRU5TRSAo
IkdQTHYzKyIpOworCisvKgorICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFsJywgb2YgaGFzaCBz
cGVjaWZpY2F0aW9uICdoYXNoJywgcGVyZm9ybQorICogdGhlIEVNU0EtUEtDUzEtdjFfNSBwYWRk
aW5nIHN1aXRhYmxlIGZvciBhIGtleSB3aXRoIG1vZHVsdXMgJ21vZCcKKyAqIChzZWUgUkZDIDgw
MTcgcyA5LjIpIGFuZCBwbGFjZSB0aGUgcmVzdWx0IGluICdobXBpJy4KKyAqLworZ2NyeV9lcnJf
Y29kZV90CitncnViX2NyeXB0b19yc2FfcGFkIChnY3J5X21waV90ICogaG1waSwgZ3J1Yl91aW50
OF90ICogaHZhbCwKKyAgICAgICAgICAgICAgICAgICAgIGNvbnN0IGdjcnlfbWRfc3BlY190ICog
aGFzaCwgZ2NyeV9tcGlfdCBtb2QpCit7CisgIGdydWJfc2l6ZV90IHRsZW4sIGVtbGVuLCBmZmxl
bjsKKyAgZ3J1Yl91aW50OF90ICplbSwgKmVtcHRyOworICB1bnNpZ25lZCBuYml0cyA9IGdjcnlf
bXBpX2dldF9uYml0cyAobW9kKTsKKyAgaW50IHJldDsKKyAgdGxlbiA9IGhhc2gtPm1kbGVuICsg
aGFzaC0+YXNubGVuOworICBlbWxlbiA9IChuYml0cyArIDcpIC8gODsKKyAgaWYgKGVtbGVuIDwg
dGxlbiArIDExKQorICAgIHJldHVybiBHUEdfRVJSX1RPT19TSE9SVDsKKworICBlbSA9IGdydWJf
bWFsbG9jIChlbWxlbik7CisgIGlmICghZW0pCisgICAgcmV0dXJuIDE7CisKKyAgZW1bMF0gPSAw
eDAwOworICBlbVsxXSA9IDB4MDE7CisgIGZmbGVuID0gZW1sZW4gLSB0bGVuIC0gMzsKKyAgZm9y
IChlbXB0ciA9IGVtICsgMjsgZW1wdHIgPCBlbSArIDIgKyBmZmxlbjsgZW1wdHIrKykKKyAgICAq
ZW1wdHIgPSAweGZmOworICAqZW1wdHIrKyA9IDB4MDA7CisgIGdydWJfbWVtY3B5IChlbXB0ciwg
aGFzaC0+YXNub2lkLCBoYXNoLT5hc25sZW4pOworICBlbXB0ciArPSBoYXNoLT5hc25sZW47Cisg
IGdydWJfbWVtY3B5IChlbXB0ciwgaHZhbCwgaGFzaC0+bWRsZW4pOworCisgIHJldCA9IGdjcnlf
bXBpX3NjYW4gKGhtcGksIEdDUllNUElfRk1UX1VTRywgZW0sIGVtbGVuLCAwKTsKKyAgZ3J1Yl9m
cmVlIChlbSk7CisgIHJldHVybiByZXQ7Cit9CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvcGtj
czFfdjE1LmggYi9pbmNsdWRlL2dydWIvcGtjczFfdjE1LmgKbmV3IGZpbGUgbW9kZSAxMDA2NDQK
aW5kZXggMDAwMDAwMDAwLi43NjQ0YWM5ZTAKLS0tIC9kZXYvbnVsbAorKysgYi9pbmNsdWRlL2dy
dWIvcGtjczFfdjE1LmgKQEAgLTAsMCArMSwyNyBAQAorLyoKKyAqICBHUlVCICAtLSAgR1JhbmQg
VW5pZmllZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDEzICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2Fu
IHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9m
IHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUg
RnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNl
LCBvcgorICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdS
VUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAq
ICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJy
YW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIg
UFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9y
ZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRo
ZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5v
dCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisvKgorICogR2l2
ZW4gYSBoYXNoIHZhbHVlICdodmFsJywgb2YgaGFzaCBzcGVjaWZpY2F0aW9uICdoYXNoJywgcGVy
Zm9ybQorICogdGhlIEVNU0EtUEtDUzEtdjFfNSBwYWRkaW5nIHN1aXRhYmxlIGZvciBhIGtleSB3
aXRoIG1vZHVsdXMgJ21vZCcKKyAqIChTZWUgUkZDIDgwMTcgcyA5LjIpCisgKi8KK2djcnlfZXJy
X2NvZGVfdAorZ3J1Yl9jcnlwdG9fcnNhX3BhZCAoZ2NyeV9tcGlfdCAqIGhtcGksIGdydWJfdWlu
dDhfdCAqIGh2YWwsCisgICAgICAgICAgICAgICAgICAgICBjb25zdCBnY3J5X21kX3NwZWNfdCAq
IGhhc2gsIGdjcnlfbXBpX3QgbW9kKTsKKwotLSAKMi40My41CgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
