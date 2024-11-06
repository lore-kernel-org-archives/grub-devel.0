Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DA467D44D4F
	for <grub-devel@archiver.kernel.org>; Wed,  6 Nov 2024 11:11:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t8dwh-0008AN-N5; Wed, 06 Nov 2024 06:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t8dwf-0008A3-5H
 for grub-devel@gnu.org; Wed, 06 Nov 2024 06:11:29 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1t8dwd-00077z-Hx
 for grub-devel@gnu.org; Wed, 06 Nov 2024 06:11:28 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4A6BAahn006488
 for <grub-devel@gnu.org>; Wed, 6 Nov 2024 11:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=yiMHxh
 uh40t6XSSq8RuM9C8TM1csee2eTHV21YRNsFk=; b=UGQSy7CyCnnjwKZ4hOPytB
 T9vvoSz3ytc9uKO8QLz4aSQgLujMJs6UP8zgjejvJDLVbFVx575zdzi3lzeDkFOF
 5caEuD/KU69tYRse5ZsSsWJfxlNuKg2vuhVP1JPW2RbQpjzdB2g7Yiacn7nUc1bI
 3wi9wZ0QZSCAAAX9iDjMekM3e/5Svq5+g/nWhRsmnewJJ0sWjMr2M2TyFT7zM6bS
 37WOa6nkHKK3mpSEJsGTZ+Pu0EomAzEfCs4bRurCh31jhiq8MR+jNW5u/BnKhHUL
 JJvaJsdz9aFgERR5b9JHaFYaYmzwTZy0X+jXf0k3YBcTHPSvd0vETY6+r+Cuh3eg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42r7bgr02p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 06 Nov 2024 11:11:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4A6ASJAc023919
 for <grub-devel@gnu.org>; Wed, 6 Nov 2024 11:11:25 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42nxsyjtqb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 06 Nov 2024 11:11:25 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4A6BBOAl62849336
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 6 Nov 2024 11:11:24 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2D03E58056;
 Wed,  6 Nov 2024 11:11:24 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D0DFA58052;
 Wed,  6 Nov 2024 11:11:23 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  6 Nov 2024 11:11:23 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 06 Nov 2024 16:41:23 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: grub-devel@gnu.org
Cc: meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, Mukesh Kumar Chaurasiya
 <mchauras@linux.ibm.com>
Subject: Re: [RESEND V3] ieee1275/ofdisk: vscsi lun handling on lun len
In-Reply-To: <20240909082345.390782-2-mchauras@linux.ibm.com>
References: <20240909082345.390782-2-mchauras@linux.ibm.com>
Message-ID: <c7b04ab1820c2c343e2f118d541b2513@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: L_2eFQWtcRRZD3Dqg-Xqdn2gUC0VxGbH
X-Proofpoint-GUID: L_2eFQWtcRRZD3Dqg-Xqdn2gUC0VxGbH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxlogscore=999
 suspectscore=0 bulkscore=0 phishscore=0 priorityscore=1501 clxscore=1034
 mlxscore=0 impostorscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411060090
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNC0wOS0wOSAxMzo1MywgTXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgd3JvdGU6Cj4gVGhl
IGluZm9ybWF0aW9uIGFib3V0ICJ2c2NzaS1yZXBvcnQtbHVucyIgZGF0YSBpcyBhIGxpc3Qgb2Yg
ZGlzayAKPiBkZXRhaWxzCj4gd2l0aCBwYWlycyBvZiBtZW1vcnkgYWRkcmVzc2VzIGFuZCBsZW5n
dGhzLgo+IAo+ICAgICAgICAgICAgICAgICAgIDggYnl0ZXMgICAgIDggYnl0ZXMKPiBsdW4tYWRk
ciAgLS0tPiAgIC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLSAgICAgICAgICAgICAgOCBieXRlcwo+
ICAgICAgICAgXiAgICAgICAgfCAgYnVmLWFkZHIgfCBsdW4tY291bnR8IC0tLS0tLS0tPiAtLS0t
LS0tLS0tLS0tCj4gICAgICAgICB8ICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0gICAg
ICAgICAgIHwgICBsdW4gICAgIHwKPiAgICAgICAgIHwgICAgICAgIHwgIGJ1Zi1hZGRyIHwgbHVu
LWNvdW50fCAtLS0tfCAgICAgLS0tLS0tLS0tLS0tLQo+ICAgICAgImxlbiIgICAgICAgLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tICAgICB8ICAgICB8ICAuLi4gICAgICB8Cj4gICAgICAgICB8ICAg
ICAgICB8ICAgIC4uLiAgICAgICAgICAgICAgIHwgICAgIHwgICAgIC0tLS0tLS0tLS0tLS0KPiAg
ICAgICAgIHwgICAgICAgIC0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLSAgICAgfCAgICAgfCAgIGx1
biAgICAgfAo+ICAgICAgICAgfCAgICAgICAgfCAgYnVmLWFkZHIgfCBsdW4tY291bnR8ICAgICB8
ICAgICAtLS0tLS0tLS0tLS0tCj4gICAgICAgICBWICAgICAgICAtLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0gICAgIHwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgfC0tLT4gLS0tLS0tLS0tLS0tLQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAgbHVuICAgICB8Cj4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC0tLS0tLS0tLS0tLS0KPiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgLi4uICAgICAgfAo+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtLS0t
LS0tLS0tLS0tCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgICBsdW4gICAgIHwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgLS0tLS0tLS0tLS0tLQo+IFRoZSB3YXkgdGhlIGV4cHJlc3Npb24g
KGFyZ3MudGFibGUgKyA0ICsgOCAqIGkpIGlzIHVzZWQgaXMgaW5jb3JyZWN0IAo+IGFuZAo+IGNh
biBiZSBjb25mdXNpbmcuIFRoZSBsaXN0IG9mIExVTnMgZG9lc24ndCBlbmQgd2l0aCBOVUxMLCBp
bmRpY2F0ZWQgYnkKPiB3aGlsZSAoKnB0cikuIFVzdWFsbHksIHRoaXMgbG9vcCBkb2Vzbid0IHBy
b2Nlc3MgYW55IExVTnMgYmVjYXVzZSBpdCAKPiBlbmRzCj4gYmVmb3JlIGNoZWNraW5nIGFueSBh
cyBmaXJzdCByZXBvcnRlZCBMVU4gaXMgbGlrZWx5IHRvIGJlIDAuIFRoZSBsaXN0IAo+IG9mCj4g
TFVOcyBlbmRzIGJhc2VkIG9uIGl0cyBsZW5ndGgsIG5vdCBieSBhIE5VTEwgdmFsdWUuCj4gCj4g
U2lnbmVkLW9mZi1ieTogTXVrZXNoIEt1bWFyIENoYXVyYXNpeWEgPG1jaGF1cmFzQGxpbnV4Lmli
bS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIHwgMjkgKysr
KysrKysrKysrKysrKysrLS0tLS0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDE4IGluc2VydGlv
bnMoKyksIDExIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9p
ZWVlMTI3NS9vZmRpc2suYyAKPiBiL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4g
aW5kZXggYzZjYmEwYzhhLi42OTY1NWViMzcgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2sv
aWVlZTEyNzUvb2ZkaXNrLmMKPiArKysgYi9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2su
Ywo+IEBAIC00Myw2ICs0MywxMSBAQCBzdHJ1Y3Qgb2ZkaXNrX2hhc2hfZW50Cj4gICAgc3RydWN0
IG9mZGlza19oYXNoX2VudCAqbmV4dDsKPiAgfTsKPiAKPiArc3RydWN0IGx1bl9idWYgewo+ICsg
IGdydWJfdWludDY0X3QgYnVmX2FkZHI7Cj4gKyAgZ3J1Yl91aW50NjRfdCBsdW5fY291bnQ7Cj4g
K307Cj4gKwoKSGkgTXVrZXNoLAoKQ29kaW5nIHN0eWxlIGxvb2tzIG9mZiBpbiBzdHJ1Y3R1cmUg
ZGVmaW5pdGlvbi4gJ3snIG5lZWRzIHRvIGJlIG1vdmVkIHRvIApuZXh0IGxpbmUuClRoYW5rIHlv
dSEKClJlZ2FyZHMsCkF2bmlzaCBDaG91aGFuCgo+ICBzdGF0aWMgZ3J1Yl9lcnJfdAo+ICBncnVi
X29mZGlza19nZXRfYmxvY2tfc2l6ZSAoY29uc3QgY2hhciAqZGV2aWNlLCBncnViX3VpbnQzMl90
IAo+ICpibG9ja19zaXplLAo+ICAJCQkgICAgc3RydWN0IG9mZGlza19oYXNoX2VudCAqb3ApOwo+
IEBAIC0yMjIsOCArMjI3LDkgQEAgZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUx
Mjc1X2RldmFsaWFzIAo+ICphbGlhcykKPiAgCWdydWJfaWVlZTEyNzVfY2VsbF90IHRhYmxlOwo+
ICAgICAgICB9Cj4gICAgICAgIGFyZ3M7Cj4gKyAgICAgIHN0cnVjdCBsdW5fYnVmICp0Ymw7Cj4g
ICAgICAgIGNoYXIgKmJ1ZiwgKmJ1ZnB0cjsKPiAtICAgICAgdW5zaWduZWQgaTsKPiArICAgICAg
dW5zaWduZWQgaW50IGksIGo7Cj4gCj4gICAgICAgIGlmIChncnViX2llZWUxMjc1X29wZW4gKGFs
aWFzLT5wYXRoLCAmaWhhbmRsZSkpCj4gIAlyZXR1cm47Cj4gQEAgLTI0OCwxNyArMjU0LDE4IEBA
IGRldl9pdGVyYXRlIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyAKPiAqYWxp
YXMpCj4gIAlyZXR1cm47Cj4gICAgICAgIGJ1ZnB0ciA9IGdydWJfc3RwY3B5IChidWYsIGFsaWFz
LT5wYXRoKTsKPiAKPiArICAgICAgdGJsID0gKHN0cnVjdCBsdW5fbGVuICopIGFyZ3MudGFibGU7
Cj4gICAgICAgIGZvciAoaSA9IDA7IGkgPCBhcmdzLm5lbnRyaWVzOyBpKyspCj4gLQl7Cj4gLQkg
IGdydWJfdWludDY0X3QgKnB0cjsKPiAtCj4gLQkgIHB0ciA9ICooZ3J1Yl91aW50NjRfdCAqKikg
KGFyZ3MudGFibGUgKyA0ICsgOCAqIGkpOwo+IC0JICB3aGlsZSAoKnB0cikKPiAtCSAgICB7Cj4g
LQkgICAgICBncnViX3NucHJpbnRmIChidWZwdHIsIDMyLCAiL2Rpc2tAJSIgUFJJeEdSVUJfVUlO
VDY0X1QsIAo+ICpwdHIrKyk7Cj4gLQkgICAgICBkZXZfaXRlcmF0ZV9yZWFsIChidWYsIGJ1Zik7
Cj4gLQkgICAgfQo+IC0JfQo+ICsgICAgICAgIHsKPiArICAgICAgICAgIGdydWJfdWludDY0X3Qg
KnB0cjsKPiArCj4gKyAgICAgICAgICBwdHIgPSAoZ3J1Yl91aW50NjRfdCAqKShncnViX2FkZHJf
dCkgdGJsW2ldLmJ1Zl9hZGRyOwo+ICsgICAgICAgICAgZm9yIChqID0gMDsgaiA8IHRibFtpXS5s
dW5fY291bnQ7IGorKykKPiArICAgICAgICAgICB7Cj4gKyAgICAgICAgICAgICBncnViX3NucHJp
bnRmIChidWZwdHIsIDMyLCAiL2Rpc2tAJSIgUFJJeEdSVUJfVUlOVDY0X1QsIAo+ICpwdHIrKyk7
Cj4gKyAgICAgICAgICAgICBkZXZfaXRlcmF0ZV9yZWFsIChidWYsIGJ1Zik7Cj4gKyAgICAgICAg
ICAgfQo+ICsgICAgICAgIH0KPiAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jbG9zZSAoaWhhbmRsZSk7
Cj4gICAgICAgIGdydWJfZnJlZSAoYnVmKTsKPiAgICAgICAgcmV0dXJuOwoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
