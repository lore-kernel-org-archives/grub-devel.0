Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A93BD2E9C3
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 09:16:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAQWw-0004zV-Mx; Mon, 11 Nov 2024 04:16:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1tAQUg-0004WT-DA
 for grub-devel@gnu.org; Mon, 11 Nov 2024 04:14:01 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1tAQUe-0006q1-O2
 for grub-devel@gnu.org; Mon, 11 Nov 2024 04:13:58 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AB85Nxc012018
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 09:13:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=BHge5UIitSOO9liVsXpoh6HREqBF1xc4tnNoYjGi6
 ck=; b=pQswh74ipxP6q9YXGJ825DXHfNeXi9kplyAwu8/1QTf2Xn8gOlILVaH2Y
 By/6DA+zFocnfXU9vvmLcHGZWRdAqvzuu22703KxU2nZFuGwKbLhJQMQRzEKlEaD
 0gTeilG4zWyuWIfQYi4wsE3obmb5KBKRMq2Qd+ytGNVrjrvIMpszKdA7qVWHnQdJ
 9k20Co3C1rpk58zfYczFIOGSDh0WKRcmFVnGgDaGRoJEL9VToSmboY55F5P426+z
 ful4t9Ni2oxVLr3k9BvWZjFPOiPyXltSuTx8ArcZop5S+zj/OFyzEIr2mTE98auO
 /53JES+HkEtAoiLlBwGg8D9H4EbQg==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42tpvmurb5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 09:13:50 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AB8QUAw008392
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 09:13:49 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42tjey4mtr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Mon, 11 Nov 2024 09:13:49 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AB9Djjs35127858
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Nov 2024 09:13:45 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4FF6920043;
 Mon, 11 Nov 2024 09:13:45 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E05DB20040;
 Mon, 11 Nov 2024 09:13:43 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com.com (unknown
 [9.43.39.116]) by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 11 Nov 2024 09:13:43 +0000 (GMT)
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com,
 Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
Subject: [PATCH V4] ieee1275/ofdisk: vscsi lun handling on lun len
Date: Mon, 11 Nov 2024 14:42:55 +0530
Message-ID: <20241111091254.775590-2-mchauras@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: mfIwElYK8KbPpYBOg8BKmXPVhShT7Uic
X-Proofpoint-GUID: mfIwElYK8KbPpYBOg8BKmXPVhShT7Uic
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 phishscore=0
 priorityscore=1501 malwarescore=0 clxscore=1011 suspectscore=0
 adultscore=0 spamscore=0 mlxscore=0 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411110077
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
bT4KLS0tCiBncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyB8IDMwICsrKysrKysrKysr
KysrKysrKystLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKyksIDEx
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlz
ay5jIGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKaW5kZXggYzZjYmEwYzhhLi5i
NDQ2YmIxZTcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCisr
KyBiL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCkBAIC00Myw2ICs0MywxMiBAQCBz
dHJ1Y3Qgb2ZkaXNrX2hhc2hfZW50CiAgIHN0cnVjdCBvZmRpc2tfaGFzaF9lbnQgKm5leHQ7CiB9
OwogCitzdHJ1Y3QgbHVuX2J1ZgoreworICBncnViX3VpbnQ2NF90IGJ1Zl9hZGRyOworICBncnVi
X3VpbnQ2NF90IGx1bl9jb3VudDsKK307CisKIHN0YXRpYyBncnViX2Vycl90CiBncnViX29mZGlz
a19nZXRfYmxvY2tfc2l6ZSAoY29uc3QgY2hhciAqZGV2aWNlLCBncnViX3VpbnQzMl90ICpibG9j
a19zaXplLAogCQkJICAgIHN0cnVjdCBvZmRpc2tfaGFzaF9lbnQgKm9wKTsKQEAgLTIyMiw4ICsy
MjgsOSBAQCBkZXZfaXRlcmF0ZSAoY29uc3Qgc3RydWN0IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMg
KmFsaWFzKQogCWdydWJfaWVlZTEyNzVfY2VsbF90IHRhYmxlOwogICAgICAgfQogICAgICAgYXJn
czsKKyAgICAgIHN0cnVjdCBsdW5fYnVmICp0Ymw7CiAgICAgICBjaGFyICpidWYsICpidWZwdHI7
Ci0gICAgICB1bnNpZ25lZCBpOworICAgICAgdW5zaWduZWQgaW50IGksIGo7CiAKICAgICAgIGlm
IChncnViX2llZWUxMjc1X29wZW4gKGFsaWFzLT5wYXRoLCAmaWhhbmRsZSkpCiAJcmV0dXJuOwpA
QCAtMjQ4LDE3ICsyNTUsMTggQEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUx
Mjc1X2RldmFsaWFzICphbGlhcykKIAlyZXR1cm47CiAgICAgICBidWZwdHIgPSBncnViX3N0cGNw
eSAoYnVmLCBhbGlhcy0+cGF0aCk7CiAKKyAgICAgIHRibCA9IChzdHJ1Y3QgbHVuX2xlbiAqKSBh
cmdzLnRhYmxlOwogICAgICAgZm9yIChpID0gMDsgaSA8IGFyZ3MubmVudHJpZXM7IGkrKykKLQl7
Ci0JICBncnViX3VpbnQ2NF90ICpwdHI7Ci0KLQkgIHB0ciA9ICooZ3J1Yl91aW50NjRfdCAqKikg
KGFyZ3MudGFibGUgKyA0ICsgOCAqIGkpOwotCSAgd2hpbGUgKCpwdHIpCi0JICAgIHsKLQkgICAg
ICBncnViX3NucHJpbnRmIChidWZwdHIsIDMyLCAiL2Rpc2tAJSIgUFJJeEdSVUJfVUlOVDY0X1Qs
ICpwdHIrKyk7Ci0JICAgICAgZGV2X2l0ZXJhdGVfcmVhbCAoYnVmLCBidWYpOwotCSAgICB9Ci0J
fQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl91aW50NjRfdCAqcHRyOworCisgICAgICAgICAg
cHRyID0gKGdydWJfdWludDY0X3QgKikoZ3J1Yl9hZGRyX3QpIHRibFtpXS5idWZfYWRkcjsKKyAg
ICAgICAgICBmb3IgKGogPSAwOyBqIDwgdGJsW2ldLmx1bl9jb3VudDsgaisrKQorICAgICAgICAg
ICB7CisgICAgICAgICAgICAgZ3J1Yl9zbnByaW50ZiAoYnVmcHRyLCAzMiwgIi9kaXNrQCUiIFBS
SXhHUlVCX1VJTlQ2NF9ULCAqcHRyKyspOworICAgICAgICAgICAgIGRldl9pdGVyYXRlX3JlYWwg
KGJ1ZiwgYnVmKTsKKyAgICAgICAgICAgfQorICAgICAgICB9CiAgICAgICBncnViX2llZWUxMjc1
X2Nsb3NlIChpaGFuZGxlKTsKICAgICAgIGdydWJfZnJlZSAoYnVmKTsKICAgICAgIHJldHVybjsK
LS0gCjIuNDcuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
