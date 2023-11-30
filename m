Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1CCEC4167B
	for <grub-devel@archiver.kernel.org>; Thu, 30 Nov 2023 14:19:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8hsX-0002A3-HE; Thu, 30 Nov 2023 09:18:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hsJ-0001ny-VH
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:18:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r8hsH-0006oS-4R
 for grub-devel@gnu.org; Thu, 30 Nov 2023 09:18:43 -0500
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDgpv5025268; Thu, 30 Nov 2023 14:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : content-transfer-encoding
 : mime-version; s=pp1; bh=VhW40ILoHcK1AmT0np9DsfAIyC+eKg/tHHe9SWhCb2s=;
 b=BTJ+hG5eTiS5H6Qw84C7wq+g+J7Kw3GbbUI/LFHRxB4Mc04A1bdJ4gPzXNvMeShblkI4
 GVT799d9zvIHd9DZhLu6T50E4LGyVR2M5of82hzuLaIorb3O/1Uhkpir5kwFh1V29X38
 Y+enZR1QLu2X15zCuibuI9S+iOL2zP9xEbIUAZVTlJBnOmuol3AMfvvOBk2EJhOR28wI
 AlUncj6L3SMB1awPNs009rUCQB2D9vnkWd0zRtCqq4RoAATyoz97z/sNxlU/VsFa3X9q
 GI9GpUH9da+ZsKYePeUs68RDtwQu0G6Gd55R3HhvWm1ZULXWDW8QpIUJDAyhmvB9VEq/ Rg== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3upugx96au-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:32 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AUDn2Ym021292; Thu, 30 Nov 2023 14:17:31 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukumyxqn1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 30 Nov 2023 14:17:31 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AUEHSMY40698218
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 30 Nov 2023 14:17:28 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 410EB58067;
 Thu, 30 Nov 2023 14:17:28 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 436CF58055;
 Thu, 30 Nov 2023 14:17:27 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 30 Nov 2023 14:17:27 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 01/10] kern/ieee1275/init: ppc64: Introduce a request for
 regions_claim
Date: Thu, 30 Nov 2023 09:17:15 -0500
Message-ID: <20231130141724.1803616-2-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231130141724.1803616-1-stefanb@linux.ibm.com>
References: <20231130141724.1803616-1-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: zT3T3tICvwdAreSvoCMI0inMQ6-G2lij
X-Proofpoint-GUID: zT3T3tICvwdAreSvoCMI0inMQ6-G2lij
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-30_12,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 priorityscore=1501 mlxscore=0 spamscore=0 bulkscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311300103
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIHJlZ2lvbnNfY2xhaW0oKSBmdW5jdGlvbiBsaW1pdHMgdGhlIGFsbG9jYXRpb24gb2YgbWVt
b3J5IHJlZ2lvbnMKYnkgZXhjbHVkaW5nIGNlcnRhaW4gbWVtb3J5IGFyZWFzIGZyb20gYmVpbmcg
dXNlZCBieSBHUlVCLiBUaGlzIGZvcgpleGFtcGxlIGluY2x1ZGVzIGEgZ2FwIGJldHdlZW4gNjQw
TUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgYW4gdXBwZXIKbGltaXQgYmV5b25kIHdoaWNoIG5vIG1l
bW9yeSBtYXkgYmUgdXNlZCB3aGVuIGFuIGZhZHVtcCBpcyBwcmVzZW50LgpIb3dldmVyLCB0aGUg
aWVlZTEyNzUgbG9hZGVyIGZvciBrZXJuZWwgYW5kIGluaXRyZCBjdXJyZW50bHkgZG9lcyBub3QK
dXNlIHJlZ2lvbnNfY2xhaW0oKSBmb3IgbWVtb3J5IGFsbG9jYXRpb24gb24gUG93ZXJWTSBhbmQg
S1ZNIG9uIFBvd2VyCmFuZCB0aGVyZWZvcmUgbWF5IGFsbG9jYXRlIG1lbW9yeSBpbiB0aG9zZSBh
cmVhcyB0aGF0IGl0IHNob3VsZCBub3QgdXNlLgoKVG8gbWFrZSB0aGUgcmVnaW9uc19jbGFpbSgp
IGZ1bmN0aW9uIG1vcmUgZmxleGlibGUgYW5kIHVsaW1hdGVseSB1c2FibGUKZm9yIHRoZSBpZWVl
MTI3NSBsb2FkZXIsIGludHJvZHVjZSBhIHJlcXVlc3Qgc3RydWN0dXJlIHRvIHBhc3MgdmFyaW91
cwpwYXJhbWV0ZXJzIHRvIHRoZSByZWdpb25zX2NsYWltKCkgZnVuY3Rpb24gdGhhdCBkZXNjcmli
ZSB0aGUgcHJvcGVydGllcwpvZiByZXF1ZXN0ZWQgbWVtb3J5IGNodW5rcy4gSW4gYSBmaXJzdCBz
dGVwLCBtb3ZlIHRoZSB0b3RhbCBhbmQgZmxhZ3MKdmFyaWFibGVzIGludG8gdGhpcyBzdHJ1Y3R1
cmUuCgpTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzog
SGFyaSBCYXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2Fz
aCA8cGF2cmFtcHVAaW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1h
bi5pZC5hdT4KQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBN
YWhlc2ggU2FsZ2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4g
PHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAg
ICAgICAgIHwgIDIgKysKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyB8IDQzICsrKysr
KysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxv
Yy5oICB8IDMxICsrKysrKysrKysrKysrKysrKysrKysrKwogMyBmaWxlcyBjaGFuZ2VkLCA2NiBp
bnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRl
L2dydWIvaWVlZTEyNzUvYWxsb2MuaAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5h
bSBiL2dydWItY29yZS9NYWtlZmlsZS5hbQppbmRleCBmMGNiMmYyY2MuLmZjOWZjNmE5MCAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCisrKyBiL2dydWItY29yZS9NYWtlZmlsZS5h
bQpAQCAtMTUzLDYgKzE1Myw3IEBAIGVuZGlmCiBpZiBDT05EX2kzODZfaWVlZTEyNzUKIEtFUk5F
TF9IRUFERVJfRklMRVMgKz0gJCh0b3BfYnVpbGRkaXIpL2luY2x1ZGUvZ3J1Yi9tYWNoaW5lL2tl
cm5lbC5oCiBLRVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnVi
L2llZWUxMjc1L2llZWUxMjc1LmgKK0tFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGly
KS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaAogS0VSTkVMX0hFQURFUl9GSUxFUyArPSAk
KHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi90ZXJtaW5mby5oCiBLRVJORUxfSEVBREVSX0ZJTEVT
ICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2V4dGNtZC5oCiBLRVJORUxfSEVBREVSX0ZJ
TEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2xpYi9hcmcuaApAQCAtMjQwLDYgKzI0
MSw3IEBAIGVuZGlmCiAKIGlmIENPTkRfcG93ZXJwY19pZWVlMTI3NQogS0VSTkVMX0hFQURFUl9G
SUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCitL
RVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2llZWUxMjc1
L2FsbG9jLmgKIEtFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9pbmNsdWRlL2dy
dWIvdGVybWluZm8uaAogS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1
ZGUvZ3J1Yi9leHRjbWQuaAogS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2lu
Y2x1ZGUvZ3J1Yi9saWIvYXJnLmgKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L2luaXQuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBkNmM5YzkwNDku
LmI2NWZjOWJlNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisr
KyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwpAQCAtNDYsNiArNDYsOSBAQAogI2lm
ZGVmIF9fc3BhcmNfXwogI2luY2x1ZGUgPGdydWIvbWFjaGluZS9rZXJuZWwuaD4KICNlbmRpZgor
I2lmIGRlZmluZWQoX19wb3dlcnBjX18pIHx8IGRlZmluZWQoX19pMzg2X18pCisjaW5jbHVkZSA8
Z3J1Yi9pZWVlMTI3NS9hbGxvYy5oPgorI2VuZGlmCiAKIC8qIFRoZSBtYXhpbXVtIGhlYXAgc2l6
ZSB3ZSdyZSBnb2luZyB0byBjbGFpbSBhdCBib290LiBOb3QgdXNlZCBieSBzcGFyYy4gKi8KICNp
ZmRlZiBfX2kzODZfXwpAQCAtMzE3LDkgKzMyMCw5IEBAIGNvdW50X2ZyZWUgKGdydWJfdWludDY0
X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogCiBz
dGF0aWMgaW50CiByZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0
X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKLQkgICAgICB1bnNpZ25lZCBpbnQgZmxh
Z3MsIHZvaWQgKmRhdGEpCisJICAgICAgIHZvaWQgKmRhdGEpCiB7Ci0gIGdydWJfdWludDMyX3Qg
dG90YWwgPSAqKGdydWJfdWludDMyX3QgKikgZGF0YTsKKyAgc3RydWN0IHJlZ2lvbnNfY2xhaW1f
cmVxdWVzdCAqcmNyID0gZGF0YTsKICAgZ3J1Yl91aW50NjRfdCBsaW51eF9ybW9fc2F2ZTsKIAog
ICBpZiAodHlwZSAhPSBHUlVCX01FTU9SWV9BVkFJTEFCTEUpCkBAIC00OTksMTEgKzUwMiwxMSBA
QCByZWdpb25zX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVuLCBn
cnViX21lbW9yeV90eXBlX3QgdHlwZSwKICAgICAgICAgICAgIH0KICAgICAgICAgfQogICAgIH0K
LSAgaWYgKGZsYWdzICYgR1JVQl9NTV9BRERfUkVHSU9OX0NPTlNFQ1VUSVZFICYmIGxlbiA8IHRv
dGFsKQorICBpZiAocmNyLT5mbGFncyAmIEdSVUJfTU1fQUREX1JFR0lPTl9DT05TRUNVVElWRSAm
JiBsZW4gPCByY3ItPnRvdGFsKQogICAgIHJldHVybiAwOwogCi0gIGlmIChsZW4gPiB0b3RhbCkK
LSAgICBsZW4gPSB0b3RhbDsKKyAgaWYgKGxlbiA+IHJjci0+dG90YWwpCisgICAgbGVuID0gcmNy
LT50b3RhbDsKIAogICBpZiAobGVuKQogICAgIHsKQEAgLTUxMywxMiArNTE2LDEyIEBAIHJlZ2lv
bnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVt
b3J5X3R5cGVfdCB0eXBlLAogICAgICAgaWYgKGVycikKIAlyZXR1cm4gZXJyOwogICAgICAgZ3J1
Yl9tbV9pbml0X3JlZ2lvbiAoKHZvaWQgKikgKGdydWJfYWRkcl90KSBhZGRyLCBsZW4pOwotICAg
ICAgdG90YWwgLT0gbGVuOworICAgICAgcmNyLT50b3RhbCAtPSBsZW47CiAgICAgfQogCi0gICoo
Z3J1Yl91aW50MzJfdCAqKSBkYXRhID0gdG90YWw7CisgICooZ3J1Yl91aW50MzJfdCAqKSBkYXRh
ID0gcmNyLT50b3RhbDsKIAotICBpZiAodG90YWwgPT0gMCkKKyAgaWYgKHJjci0+dG90YWwgPT0g
MCkKICAgICByZXR1cm4gMTsKIAogICByZXR1cm4gMDsKQEAgLTUyOCwxNCArNTMxLDM0IEBAIHN0
YXRpYyBpbnQKIGhlYXBfaW5pdCAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxl
biwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAJICAgdm9pZCAqZGF0YSkKIHsKLSAgcmV0dXJu
IHJlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgR1JVQl9NTV9BRERfUkVHSU9OX05PTkUs
IGRhdGEpOworICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsKKyAgICAuZmxh
Z3MgPSBHUlVCX01NX0FERF9SRUdJT05fTk9ORSwKKyAgICAudG90YWwgPSAqKGdydWJfdWludDMy
X3QgKikgZGF0YSwKKyAgfTsKKyAgaW50IHJldDsKKworICByZXQgPSByZWdpb25zX2NsYWltIChh
ZGRyLCBsZW4sIHR5cGUsICZyY3IpOworCisgICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhID0gcmNy
LnRvdGFsOworCisgIHJldHVybiByZXQ7CiB9CiAKIHN0YXRpYyBpbnQKIHJlZ2lvbl9jbGFpbSAo
Z3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90
IHR5cGUsCiAJICAgdm9pZCAqZGF0YSkKIHsKLSAgcmV0dXJuIHJlZ2lvbnNfY2xhaW0gKGFkZHIs
IGxlbiwgdHlwZSwgR1JVQl9NTV9BRERfUkVHSU9OX0NPTlNFQ1VUSVZFLCBkYXRhKTsKKyAgc3Ry
dWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCByY3IgPSB7CisgICAgLmZsYWdzID0gR1JVQl9NTV9B
RERfUkVHSU9OX0NPTlNFQ1VUSVZFLAorICAgIC50b3RhbCA9ICooZ3J1Yl91aW50MzJfdCAqKSBk
YXRhLAorICB9OworICBpbnQgcmV0OworCisgIHJldCA9IHJlZ2lvbnNfY2xhaW0gKGFkZHIsIGxl
biwgdHlwZSwgJnJjcik7CisKKyAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSByY3IudG90YWw7
CisKKyAgcmV0dXJuIHJldDsKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9pZWVlMTI3NS9hbGxvYy5oIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9j
LmgKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi4xMmZhZGU1ZTQKLS0tIC9k
ZXYvbnVsbAorKysgYi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvYWxsb2MuaApAQCAtMCwwICsxLDMx
IEBACisvKiBhbGxvYy5oIC0gTWVtb3J5IGFsbG9jYXRpb24gZm9yIFBvd2VyVk0sIEtWTSBvbiBQ
b3dlciwgYW5kIGkzODYgKi8KKy8qCisgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxv
YWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJ
bmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDIzICBJQk0gQ29ycG9yYXRpb24KKyAqCisgKiAgR1JV
QiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5
CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRo
ZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9wdGlvbikgYW55
IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUg
dGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdp
dGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBv
ciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2Vu
ZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hvdWxk
IGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQor
ICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGlj
ZW5zZXMvPi4KKyAqLworCisjaWZuZGVmIEdSVUJfSUVFRTEyNzVfQUxMT0NfSEVBREVSCisjZGVm
aW5lIEdSVUJfSUVFRTEyNzVfQUxMT0NfSEVBREVSCTEKKworI2luY2x1ZGUgPGdydWIvbWVtb3J5
Lmg+CisKK3N0cnVjdCByZWdpb25zX2NsYWltX3JlcXVlc3QgeworICB1bnNpZ25lZCBpbnQgZmxh
Z3M7ICAgICAvKiBHUlVCX01NX0FERF9SRUdJT05fKE5PTkV8Q09OU0VDVVRJVkUpICovCisgIGdy
dWJfdWludDMyX3QgdG90YWw7ICAgIC8qIG51bWJlciBvZiByZXF1ZXN0ZWQgYnl0ZXMgKi8KK307
CisKKyNlbmRpZiAvKiBHUlVCX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLwotLSAKMi40My4wCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
