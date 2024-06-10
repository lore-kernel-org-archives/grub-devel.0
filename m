Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A570C27C5F
	for <grub-devel@archiver.kernel.org>; Mon, 10 Jun 2024 06:00:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGY4u-00027T-Jp; Mon, 10 Jun 2024 02:00:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1sGY4n-00026p-NX
 for grub-devel@gnu.org; Mon, 10 Jun 2024 02:00:18 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1sGY4l-000888-OB
 for grub-devel@gnu.org; Mon, 10 Jun 2024 02:00:17 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45A5PW1v002860
 for <grub-devel@gnu.org>; Mon, 10 Jun 2024 06:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding; s=pp1; bh=c/xWLqwHJH+ioOKLirMoH2pJ0O
 acVizJHXNCMQvUN28=; b=XeYJTaZKXpimPAS/eZWnRBqBO6qDOI3HyxhxmtQhEr
 oQYpH0puQJoUUMBB1IE2c2ej7IgAmw2yVdkVHl/R6msRz5nX2QtQCc8li7L2QtNE
 X3517et271kj3ahadmIYkiSWZUM1qWg9iZanV3b89E4PKhhTkJ3QWio+wtz0jrkF
 wqQ5I33eXRTxjBEci6HxkB3P64tHmcaHxy8DJVl8TWbMcySn6Ne68E1El1KSSn6c
 GsogTaahlYpeHrwjVCqqtnG5794bX0czt0dr4svBB6hUy7s04MJwAFwQkjB9/Lqw
 WYfWvHl8WPPfhdJOSjroZl0wOdYWNWwM53yQho48c0CA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ynt41878u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 10 Jun 2024 06:00:12 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 45A3wQvk020077
 for <grub-devel@gnu.org>; Mon, 10 Jun 2024 06:00:11 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3yn34mnpsr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 10 Jun 2024 06:00:11 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 45A605ZE34407008
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Jun 2024 06:00:07 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 353F02005A;
 Mon, 10 Jun 2024 06:00:05 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 758652004B;
 Mon, 10 Jun 2024 06:00:03 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.195.41.15]) by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 10 Jun 2024 06:00:03 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Subject: [RESEND V2] ieee1275/ofdisk: vscsi lun handling on lun len
Date: Mon, 10 Jun 2024 11:29:56 +0530
Message-ID: <20240610055956.242278-1-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.45.1
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 8_kWHyzljaz31choUrQFwmcyhEOUjzvS
X-Proofpoint-GUID: 8_kWHyzljaz31choUrQFwmcyhEOUjzvS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-10_02,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 mlxscore=0 malwarescore=0
 spamscore=0 bulkscore=0 impostorscore=0 mlxlogscore=923 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2405170001
 definitions=main-2406100044
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=mchauras@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

VGhlIGluZm9ybWF0aW9uIGFib3V0ICJ2c2NzaS1yZXBvcnQtbHVucyIgZGF0YSBpcyBhIGxpc3Qg
b2YgZGlzayBkZXRhaWxzCndpdGggcGFpcnMgb2YgbWVtb3J5IGFkZHJlc3NlcyBhbmQgbGVuZ3Ro
cy4KCiAgICAgICAgICAgICAgICAgIDggYnl0ZXMgICAgIDggYnl0ZXMKbHVuLWFkZHIgIC0tLT4g
ICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgICAgIDggYnl0ZXMKICAgICAgICBe
ICAgICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3VudHwgLS0tLS0tLS0+IC0tLS0tLS0tLS0tLS0K
ICAgICAgICB8ICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgICAgICAgIHwgICBs
dW4gICAgIHwKICAgICAgICB8ICAgICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3VudHwgLS0tLXwg
ICAgIC0tLS0tLS0tLS0tLS0KICAgICAibGVuIiAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0gICAgIHwgICAgIHwgIC4uLiAgICAgIHwKICAgICAgICB8ICAgICAgICB8ICAgIC4uLiAgICAg
ICAgICAgICAgIHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KICAgICAgICB8ICAgICAgICAtLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwgICAgIHwgICBsdW4gICAgIHwKICAgICAgICB8ICAg
ICAgICB8ICBidWYtYWRkciB8IGx1bi1jb3VudHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KICAg
ICAgICBWICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAgIHwKICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwtLS0+IC0tLS0tLS0tLS0tLS0KICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4g
ICAgIHwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IC0tLS0tLS0tLS0tLS0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgIC4uLiAgICAgIHwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICBsdW4gICAgIHwKICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KVGhlIHdh
eSB0aGUgZXhwcmVzc2lvbiAoYXJncy50YWJsZSArIDQgKyA4ICogaSkgaXMgdXNlZCBpcyBpbmNv
cnJlY3QgYW5kCmNhbiBiZSBjb25mdXNpbmcuIFRoZSBsaXN0IG9mIExVTnMgZG9lc24ndCBlbmQg
d2l0aCBOVUxMLCBpbmRpY2F0ZWQgYnkKd2hpbGUgKCpwdHIpLiBVc3VhbGx5LCB0aGlzIGxvb3Ag
ZG9lc24ndCBwcm9jZXNzIGFueSBMVU5zIGJlY2F1c2UgaXQgZW5kcwpiZWZvcmUgY2hlY2tpbmcg
YW55IGFzIGZpcnN0IHJlcG9ydGVkIExVTiBpcyBsaWtlbHkgdG8gYmUgMC4gVGhlIGxpc3Qgb2YK
TFVOcyBlbmRzIGJhc2VkIG9uIGl0cyBsZW5ndGgsIG5vdCBieSBhIE5VTEwgdmFsdWUuCgpTaWdu
ZWQtb2ZmLWJ5OiBNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YSA8bWNoYXVyYXNAbGludXguaWJtLmNv
bT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDI3ICsrKysrKysrKysr
KysrKystLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDExIGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5j
IGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKaW5kZXggYzZjYmEwYzhhLi4xNjE4
NTQ0YTggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCisrKyBi
L2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCkBAIC0yMjIsOCArMjIyLDEyIEBAIGRl
dl9pdGVyYXRlIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyAqYWxpYXMpCiAJ
Z3J1Yl9pZWVlMTI3NV9jZWxsX3QgdGFibGU7CiAgICAgICB9CiAgICAgICBhcmdzOworICAgICAg
c3RydWN0IGx1bl9idWYgeworICAgICAgICBncnViX3VpbnQ2NF90ICpidWZfYWRkcjsKKyAgICAg
ICAgZ3J1Yl91aW50NjRfdCBsdW5fY291bnQ7CisgICAgICB9ICp0Ymw7CiAgICAgICBjaGFyICpi
dWYsICpidWZwdHI7Ci0gICAgICB1bnNpZ25lZCBpOworICAgICAgdW5zaWduZWQgaW50IGksIGo7
CiAKICAgICAgIGlmIChncnViX2llZWUxMjc1X29wZW4gKGFsaWFzLT5wYXRoLCAmaWhhbmRsZSkp
CiAJcmV0dXJuOwpAQCAtMjQ4LDE3ICsyNTIsMTggQEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVj
dCBncnViX2llZWUxMjc1X2RldmFsaWFzICphbGlhcykKIAlyZXR1cm47CiAgICAgICBidWZwdHIg
PSBncnViX3N0cGNweSAoYnVmLCBhbGlhcy0+cGF0aCk7CiAKKyAgICAgIHRibCA9IChzdHJ1Y3Qg
bHVuX2xlbiAqKSBhcmdzLnRhYmxlOwogICAgICAgZm9yIChpID0gMDsgaSA8IGFyZ3MubmVudHJp
ZXM7IGkrKykKLQl7Ci0JICBncnViX3VpbnQ2NF90ICpwdHI7Ci0KLQkgIHB0ciA9ICooZ3J1Yl91
aW50NjRfdCAqKikgKGFyZ3MudGFibGUgKyA0ICsgOCAqIGkpOwotCSAgd2hpbGUgKCpwdHIpCi0J
ICAgIHsKLQkgICAgICBncnViX3NucHJpbnRmIChidWZwdHIsIDMyLCAiL2Rpc2tAJSIgUFJJeEdS
VUJfVUlOVDY0X1QsICpwdHIrKyk7Ci0JICAgICAgZGV2X2l0ZXJhdGVfcmVhbCAoYnVmLCBidWYp
OwotCSAgICB9Ci0JfQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl91aW50NjRfdCAqcHRyOwor
CisgICAgICAgICAgcHRyID0gKGdydWJfdWludDY0X3QgKikoZ3J1Yl9hZGRyX3QpIHRibFtpXS5i
dWZfYWRkcjsKKyAgICAgICAgICBmb3IgKGogPSAwOyBqIDwgdGJsW2ldLmx1bl9jb3VudDsgaisr
KQorICAgICAgICAgICB7CisgICAgICAgICAgICAgZ3J1Yl9zbnByaW50ZiAoYnVmcHRyLCAzMiwg
Ii9kaXNrQCUiIFBSSXhHUlVCX1VJTlQ2NF9ULCAqcHRyKyspOworICAgICAgICAgICAgIGRldl9p
dGVyYXRlX3JlYWwgKGJ1ZiwgYnVmKTsKKyAgICAgICAgICAgfQorICAgICAgICB9CiAgICAgICBn
cnViX2llZWUxMjc1X2Nsb3NlIChpaGFuZGxlKTsKICAgICAgIGdydWJfZnJlZSAoYnVmKTsKICAg
ICAgIHJldHVybjsKLS0gCjIuNDUuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
