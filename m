Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DBA91E7718A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 14:59:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvWA-0005a8-Kv; Wed, 18 Dec 2024 09:59:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvW7-0005LC-MI
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:15 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvW5-00060o-Ks
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:15 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIEHJUF027363;
 Wed, 18 Dec 2024 14:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=au8akKurzSjBcBbHf
 /KhXYCA9+K3RbsYhTSnjIDamkg=; b=ZFk7Vyqem3HtSQ+30XXukTaaG841h9lWd
 ihd9U2Gn3HHQQ8ZmvqLdbDatZzYabpr6nNg5zGIc3JeliD48KQyBKAckVSrzjYlc
 fVBiRMkrCLHQUV/YLJQGfjWQjjtR+10WSjXWmZCWv6oVAgF7O3kCaL+kWXhJLzwg
 KaEg3E0khoFMgnZVrCJVlhLWeErf9Jm6zEx26Mnxe/QfC2I1VdHFgLXkiSR29lzL
 6cwgz95ksYmylzoTdsIZhISJEy4sVrStlZFKx6KV3pEq94jTGpWPFMLFGfSnDNSY
 2YPDrJNWUpKdnIf9aVKGWsvNN53cDyLT+CovbocKVF8r3WnSXQ/2A==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43kpvbawxr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:09 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIDoqK8011295;
 Wed, 18 Dec 2024 14:59:04 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hpjk85a6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:04 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIEx1TY57082180
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:59:01 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E672C2004B;
 Wed, 18 Dec 2024 14:59:00 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AACD720040;
 Wed, 18 Dec 2024 14:58:58 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:58:58 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 14/21] ieee1275: Platform Keystore (PKS) Support
Date: Wed, 18 Dec 2024 20:26:40 +0530
Message-ID: <20241218145647.1390837-15-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: znOpm9byLaBw8TkcYmX-Wmm2C0ph0ulR
X-Proofpoint-ORIG-GUID: znOpm9byLaBw8TkcYmX-Wmm2C0ph0ulR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxscore=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 priorityscore=1501 mlxlogscore=999 clxscore=1015 impostorscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412180117
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

ZW5oYW5jaW5nIHRoZSBpbmZyYXN0cnVjdHVyZSB0byBlbmFibGUgdGhlIFBsYXRmb3JtIEtleXN0
b3JlIChQS1MpIGZlYXR1cmUsCndoaWNoIHByb3ZpZGVzIGFjY2VzcyB0byB0aGUgU0IgVkVSU0lP
TiwgREIsIGFuZCBEQlggc2VjdXJlIGJvb3QgdmFyaWFibGVzCmZyb20gUEtTLgoKU2lnbmVkLW9m
Zi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgotLS0KIGdy
dWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgfCAxMTcgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oICAgfCAgMTQgKysr
KwogMiBmaWxlcyBjaGFuZ2VkLCAxMzEgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
ZWVlMTI3NS5jCmluZGV4IDM2Y2EyZGJmYy4uOGQwMDQ4ODQ0IDEwMDY0NAotLS0gYS9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9pZWVlMTI3NS5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L2llZWUxMjc1LmMKQEAgLTgwNywzICs4MDcsMTIwIEBAIGdydWJfaWVlZTEyNzVfZ2V0X2Jsb2Nr
X3NpemUgKGdydWJfaWVlZTEyNzVfaWhhbmRsZV90IGloYW5kbGUpCiAKICAgcmV0dXJuIGFyZ3Mu
c2l6ZTsKIH0KKworaW50CitncnViX2llZWUxMjc1X3Rlc3QgKGNvbnN0IGNoYXIgKm5hbWUsIGdy
dWJfaWVlZTEyNzVfY2VsbF90ICptaXNzaW5nKQoreworICBzdHJ1Y3QgdGVzdF9hcmdzCisgIHsK
KyAgICBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9jb21tb25faGRyIGNvbW1vbjsKKyAgICBncnViX2ll
ZWUxMjc1X2NlbGxfdCBuYW1lOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IG1pc3Npbmc7Cisg
IH0gYXJnczsKKworICBJTklUX0lFRUUxMjc1X0NPTU1PTiAoJmFyZ3MuY29tbW9uLCAidGVzdCIs
IDEsIDEpOworICBhcmdzLm5hbWUgPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3QpIG5hbWU7CisKKyAg
aWYgKElFRUUxMjc1X0NBTExfRU5UUllfRk4gKCZhcmdzKSA9PSAtMSkKKyAgICByZXR1cm4gLTE7
CisKKyAgaWYgKGFyZ3MubWlzc2luZyA9PSBJRUVFMTI3NV9DRUxMX0lOVkFMSUQpCisgICAgcmV0
dXJuIC0xOworCisgICptaXNzaW5nID0gYXJncy5taXNzaW5nOworCisgIHJldHVybiAwOworfQor
CitpbnQKK2dydWJfaWVlZTEyNzVfcGtzX21heF9vYmplY3Rfc2l6ZSAoZ3J1Yl9zaXplX3QgKnJl
c3VsdCkKK3sKKyAgc3RydWN0IG1vc19hcmdzCisgIHsKKyAgICBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3
NV9jb21tb25faGRyIGNvbW1vbjsKKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBzaXplOworICB9
IGFyZ3M7CisKKyAgSU5JVF9JRUVFMTI3NV9DT01NT04gKCZhcmdzLmNvbW1vbiwgInBrcy1tYXgt
b2JqZWN0LXNpemUiLCAwLCAxKTsKKworICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFy
Z3MpID09IC0xKQorICAgIHJldHVybiAtMTsKKworICBpZiAoYXJncy5zaXplID09IElFRUUxMjc1
X0NFTExfSU5WQUxJRCkKKyAgICByZXR1cm4gLTE7CisKKyAgKnJlc3VsdCA9IGFyZ3Muc2l6ZTsK
KworICByZXR1cm4gMDsKK30KKworaW50CitncnViX2llZWUxMjc1X3Brc19yZWFkX29iamVjdCAo
Z3J1Yl91aW50OF90IGNvbnN1bWVyLCBncnViX3VpbnQ4X3QgKmxhYmVsLAorICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIGdydWJfc2l6ZV90IGxhYmVsX2xlbiwgZ3J1Yl91aW50OF90ICpi
dWZmZXIsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9zaXplX3QgYnVmZmVy
X2xlbiwgZ3J1Yl9zaXplX3QgKmRhdGFfbGVuLAorICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGdydWJfdWludDMyX3QgKnBvbGljaWVzKQoreworICBzdHJ1Y3QgcGtzX3JlYWRfYXJncwor
ICB7CisgICAgc3RydWN0IGdydWJfaWVlZTEyNzVfY29tbW9uX2hkciBjb21tb247CisgICAgZ3J1
Yl9pZWVlMTI3NV9jZWxsX3QgY29uc3VtZXI7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbGFi
ZWw7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbGFiZWxfbGVuOworICAgIGdydWJfaWVlZTEy
NzVfY2VsbF90IGJ1ZmZlcjsKKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBidWZmZXJfbGVuOwor
ICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGRhdGFfbGVuOworICAgIGdydWJfaWVlZTEyNzVfY2Vs
bF90IHBvbGljaWVzOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJjOworICB9IGFyZ3M7CisK
KyAgSU5JVF9JRUVFMTI3NV9DT01NT04gKCZhcmdzLmNvbW1vbiwgInBrcy1yZWFkLW9iamVjdCIs
IDUsIDMpOworICBhcmdzLmNvbnN1bWVyID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBjb25zdW1l
cjsKKyAgYXJncy5sYWJlbCA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgbGFiZWw7CisgIGFyZ3Mu
bGFiZWxfbGVuID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBsYWJlbF9sZW47CisgIGFyZ3MuYnVm
ZmVyID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBidWZmZXI7CisgIGFyZ3MuYnVmZmVyX2xlbiA9
IChncnViX2llZWUxMjc1X2NlbGxfdCkgYnVmZmVyX2xlbjsKKworICBpZiAoSUVFRTEyNzVfQ0FM
TF9FTlRSWV9GTiAoJmFyZ3MpID09IC0xKQorICAgIHJldHVybiAtMTsKKworICBpZiAoYXJncy5k
YXRhX2xlbiA9PSBJRUVFMTI3NV9DRUxMX0lOVkFMSUQpCisgICAgcmV0dXJuIC0xOworCisgICpk
YXRhX2xlbiA9IGFyZ3MuZGF0YV9sZW47CisgICpwb2xpY2llcyA9IGFyZ3MucG9saWNpZXM7CisK
KyAgcmV0dXJuIChpbnQpIGFyZ3MucmM7Cit9CisKK2ludAorZ3J1Yl9pZWVlMTI3NV9wa3NfcmVh
ZF9zYnZhciAoZ3J1Yl91aW50OF90IHNidmFyZmxhZ3MsIGdydWJfdWludDhfdCBzYnZhcnR5cGUs
CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX3VpbnQ4X3QgKmJ1ZmZlciwgZ3J1
Yl9zaXplX3QgYnVmZmVyX2xlbiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJf
c2l6ZV90ICpkYXRhX2xlbikKK3sKKyAgc3RydWN0IHBrc19yZWFkX3NidmFyX2FyZ3MKKyAgewor
ICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9uOworICAgIGdydWJfaWVl
ZTEyNzVfY2VsbF90IHNidmFyZmxhZ3M7CisgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qgc2J2YXJ0
eXBlOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGJ1ZmZlcjsKKyAgICBncnViX2llZWUxMjc1
X2NlbGxfdCBidWZmZXJfbGVuOworICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGRhdGFfbGVuOwor
ICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJjOworICB9IGFyZ3M7CisKKyAgSU5JVF9JRUVFMTI3
NV9DT01NT04gKCZhcmdzLmNvbW1vbiwgInBrcy1yZWFkLXNidmFyIiwgNCwgMik7CisgIGFyZ3Mu
c2J2YXJmbGFncyA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgc2J2YXJmbGFnczsKKyAgYXJncy5z
YnZhcnR5cGUgPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3QpIHNidmFydHlwZTsKKyAgYXJncy5idWZm
ZXIgPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3QpIGJ1ZmZlcjsKKyAgYXJncy5idWZmZXJfbGVuID0g
KGdydWJfaWVlZTEyNzVfY2VsbF90KSBidWZmZXJfbGVuOworCisgIGlmIChJRUVFMTI3NV9DQUxM
X0VOVFJZX0ZOICgmYXJncykgPT0gLTEpCisgICAgcmV0dXJuIC0xOworCisgIGlmIChhcmdzLmRh
dGFfbGVuID09IElFRUUxMjc1X0NFTExfSU5WQUxJRCkKKyAgICByZXR1cm4gLTE7CisKKyAgKmRh
dGFfbGVuID0gYXJncy5kYXRhX2xlbjsKKworICByZXR1cm4gKGludCkgYXJncy5yYzsKK30KZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oIGIvaW5jbHVkZS9ncnVi
L2llZWUxMjc1L2llZWUxMjc1LmgKaW5kZXggYzQ0NWQwNDk5Li5lZGQ4Y2QwZWIgMTAwNjQ0Ci0t
LSBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9p
ZWVlMTI3NS9pZWVlMTI3NS5oCkBAIC0yMzAsNiArMjMwLDIwIEBAIGNoYXIgKkVYUE9SVF9GVU5D
KGdydWJfaWVlZTEyNzVfZW5jb2RlX3VpbnQ0KSAoZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgaWhh
bmRsZSwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJf
c2l6ZV90ICpzaXplKTsKIGludCBFWFBPUlRfRlVOQyhncnViX2llZWUxMjc1X2dldF9ibG9ja19z
aXplKSAoZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgaWhhbmRsZSk7CiAKK2ludCBFWFBPUlRfRlVO
QyAoZ3J1Yl9pZWVlMTI3NV90ZXN0KSAoY29uc3QgY2hhciAqbmFtZSwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgKm1pc3NpbmcpOwor
CitpbnQgZ3J1Yl9pZWVlMTI3NV9wa3NfbWF4X29iamVjdF9zaXplIChncnViX3NpemVfdCAqcmVz
dWx0KTsKKworaW50IGdydWJfaWVlZTEyNzVfcGtzX3JlYWRfb2JqZWN0IChncnViX3VpbnQ4X3Qg
Y29uc3VtZXIsIGdydWJfdWludDhfdCAqbGFiZWwsCisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIGdydWJfc2l6ZV90IGxhYmVsX2xlbiwgZ3J1Yl91aW50OF90ICpidWZmZXIsCisg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfc2l6ZV90IGJ1ZmZlcl9sZW4s
IGdydWJfc2l6ZV90ICpkYXRhX2xlbiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZ3J1Yl91aW50MzJfdCAqcG9saWNpZXMpOworCitpbnQgZ3J1Yl9pZWVlMTI3NV9wa3NfcmVh
ZF9zYnZhciAoZ3J1Yl91aW50OF90IHNidmFyZmxhZ3MsIGdydWJfdWludDhfdCBzYnZhcnR5cGUs
CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl91aW50OF90ICpidWZmZXIs
IGdydWJfc2l6ZV90IGJ1ZmZlcl9sZW4sCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZ3J1Yl9zaXplX3QgKmRhdGFfbGVuKTsKKwogZ3J1Yl9lcnJfdCBFWFBPUlRfRlVOQyhncnVi
X2NsYWltbWFwKSAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSk7CiAKIGludAot
LSAKMi40My41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
