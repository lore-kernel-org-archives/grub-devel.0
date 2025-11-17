Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECC59CE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 11:42:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKxcN-0004jU-Ak; Mon, 17 Nov 2025 06:41:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vKxcJ-0004ge-FM
 for grub-devel@gnu.org; Mon, 17 Nov 2025 06:41:56 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vKxcF-0002Sc-PM
 for grub-devel@gnu.org; Mon, 17 Nov 2025 06:41:55 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AH9fOQ7028653;
 Mon, 17 Nov 2025 11:41:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=h/THr4
 dmaybmI40jqzjIj2GB7cT9LrlManfD1oARXSM=; b=Tdz2nEwCIS8KGmQWTCXaag
 r19yWCbzN0IQcr0QMSSL7DPqKGgpQWEQvAwSv190FYIq24ApAD9usg6hzL70gJj3
 1++wR0ZofaVk11jzl6vcyMiyIS2nfpNc2F0EccvaWKwZlG0HJu03DcD7MInw5+yi
 SAybVaOmmyhjyO3bjsCVCb5dYsYhZymTJnvUFwoMPsiEnAwq17dgrBBvDU7dSU5f
 MWpFF5iGLSHgWl/y3qGvKTL8DHWhDwKB6ifunuzsdsNhOGM835uvpHEJ+vpDkp0D
 b4DuHgqLZ63gwbTDY+nheRW4chfTDvWyaY+dgamranshzrt0PVRAyqbnU0+MrDbg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejmsdq44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Nov 2025 11:41:49 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AHBMetu022042;
 Mon, 17 Nov 2025 11:41:48 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af4umngqh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Nov 2025 11:41:48 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AHBfkTI25690736
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Nov 2025 11:41:46 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8A88620049;
 Mon, 17 Nov 2025 11:41:46 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3D02A20040;
 Mon, 17 Nov 2025 11:41:45 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.213.119])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 17 Nov 2025 11:41:45 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 2/2] fs/zfs: Avoid pointer downcasting in dnode_get()
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251117071115.4029271-3-alec.r.brown@oracle.com>
Date: Mon, 17 Nov 2025 17:11:33 +0530
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com
Message-Id: <5551AF45-4DC3-4077-BCB1-7D582E62E13C@linux.ibm.com>
References: <20251117071115.4029271-1-alec.r.brown@oracle.com>
 <20251117071115.4029271-3-alec.r.brown@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: uGfo6KdbbFmfKxa7MuXLNE5BRWyUxQNF
X-Authority-Analysis: v=2.4 cv=Rv3I7SmK c=1 sm=1 tr=0 ts=691b09fd cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=enLKmpXrQqGYZZZaNtQA:9
 a=QEXdDO2ut3YA:10 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: uGfo6KdbbFmfKxa7MuXLNE5BRWyUxQNF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX74n0um/x6BVW
 35Hs1qikA+LcVr9MuYSoI51jO8C5OM2Aj0a870dm2JFN6MurHsTn1hzI7+PN4veJ7n7zCFzeo+d
 HPvOdX2eMyA6bDNW+NTsqJl7nYX0jPEmLc6odNOX1D6DH+ECGdfa+cJhNvF9lL/WruKZTG+F1rp
 t58jyz1JiucjDjj1vx2FTKf7hYnER+i432hJ/45ppwwph1+CccPZxBerTvy2tZSkAowOOdWWVQu
 is1SrT1+z/+LXukzcJ3XdLud5YmSHcMWynDcejs3iMy5NohWqDnppLsW0IyriQFumtBAoMdOkHy
 mMDBitbJLbLTZsJpJNxbmE3KBq/jlvXxo0tuAG+w2K2g4OnXSFhsl1XxewjYcsG3Ia85wNbPlAA
 avvHHSbC5AX2GkvKEiFpe433rRaSgw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_02,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 clxscore=1011 phishscore=0 priorityscore=1501
 spamscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Cgo+IE9uIDE3IE5vdiAyMDI1LCBhdCAxMjo0MeKAr1BNLCBBbGVjIEJyb3duIHZpYSBHcnViLWRl
dmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+IAo+IENvdmVyaXR5IG1hcmtzIG11bHRp
cGxlIGlzc3VlcyBpbiBncnViLWNvcmUvZnMvemZzL3pmcy5jIGFzIGVpdGhlciAiVW50cnVzdGVk
Cj4gdmFsdWUgYXMgYXJndW1lbnQiLCAiVW50cnVzdGVkIHBvaW50ZXIgcmVhZCIsIG9yICJVbnRy
dXN0ZWQgbG9vcCBib3VuZCIuIEVhY2gKPiBvZiB0aGVzZSBpc3N1ZXMgc2hhcmUgYSBjb21tb24g
Y2F1c2Ugd2hlcmUgQ292ZXJpdHkgZmluZHMgdGhhdCBkYXRhLT5kbm9kZV9idWYKPiBnZXRzIHRh
aW50ZWQgYnkgZG5idWYgc2luY2UgaXQgaXMgZG93bmNhc3RpbmcgZnJvbSAodm9pZCAqKSB0byAo
ZG5vZGVfcGh5c190ICopCj4gYW5kIGNvdWxkIGltcGx5IHRoYXQgdGhlIGRhdGEgdGhlIHBvaW50
ZXIgcG9pbnRzIHRvIGlzIHRhaW50ZWQuIEhvd2V2ZXIsIHRoZQo+IGZ1bmN0aW9uIHppb19yZWFk
KCksIHdoaWNoIHJlYWRzIHRoaXMgZGF0YSBmcm9tIGRpc2ssIHNhbml0aXplcyB0aGlzIGRhdGEg
YnkKPiB2ZXJpZnlpbmcgaXRzIGNoZWNrc3VtLiBUbyByZXNvbHZlIHRoZSBpc3N1ZXMgZm9yIENv
dmVyaXR5LCBzZXR0aW5nIGRuYnVmIHRvCj4gKGRub2RlX3BoeXNfdCAqKSBhdCB0aGUgc3RhcnQg
b2YgdGhlIGZ1bmN0aW9uIGRub2RlX2dldCgpIHNlZW1zIHRvIGRvIHRoZQo+IHRyaWNrLgo+IAo+
IEZpeGVzOiBDSUQgODk2MzMwCj4gRml4ZXM6IENJRCA4OTYzMzEKPiBGaXhlczogQ0lEIDg5NjMz
NAo+IEZpeGVzOiBDSUQgODk2MzM2Cj4gRml4ZXM6IENJRCA4OTczMzcKPiBGaXhlczogQ0lEIDg5
NjM0MAo+IEZpeGVzOiBDSUQgMzE0MDIwCj4gCj4gU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8
YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCgpUaGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiBn
cnViLWNvcmUvZnMvemZzL3pmcy5jIHwgNiArKystLS0KPiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
emZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwo+IGluZGV4IGFmZTgyMWY5Yi4uODNk
ZmE2ZDUyIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzLmMKPiArKysgYi9ncnVi
LWNvcmUvZnMvemZzL3pmcy5jCj4gQEAgLTI3NDMsNyArMjc0Myw3IEBAIGRub2RlX2dldCAoZG5v
ZGVfZW5kX3QgKiBtZG4sIGdydWJfdWludDY0X3Qgb2JqbnVtLCBncnViX3VpbnQ4X3QgdHlwZSwK
PiAgIGdydWJfdWludDY0X3QgYmxraWQsIGJsa3N6OyAvKiB0aGUgYmxvY2sgaWQgdGhpcyBvYmpl
Y3QgZG5vZGUgaXMgaW4gKi8KPiAgIGludCBlcGJzOyAvKiBzaGlmdCBvZiBudW1iZXIgb2YgZG5v
ZGVzIGluIGEgYmxvY2sgKi8KPiAgIGludCBpZHg7IC8qIGluZGV4IHdpdGhpbiBhIGJsb2NrICov
Cj4gLSAgdm9pZCAqZG5idWY7Cj4gKyAgZG5vZGVfcGh5c190ICpkbmJ1ZjsKPiAgIGdydWJfZXJy
X3QgZXJyOwo+ICAgZ3J1Yl96ZnNfZW5kaWFuX3QgZW5kaWFuOwo+IAo+IEBAIC0yNzczLDcgKzI3
NzMsNyBAQCBkbm9kZV9nZXQgKGRub2RlX2VuZF90ICogbWRuLCBncnViX3VpbnQ2NF90IG9iam51
bSwgZ3J1Yl91aW50OF90IHR5cGUsCj4gCj4gICBncnViX2RwcmludGYgKCJ6ZnMiLCAiZW5kaWFu
ID0gJWQsIGJsa2lkPSVsbHhcbiIsIG1kbi0+ZW5kaWFuLAo+ICh1bnNpZ25lZCBsb25nIGxvbmcp
IGJsa2lkKTsKPiAtICBlcnIgPSBkbXVfcmVhZCAobWRuLCBibGtpZCwgJmRuYnVmLCAmZW5kaWFu
LCBkYXRhKTsKPiArICBlcnIgPSBkbXVfcmVhZCAobWRuLCBibGtpZCwgKHZvaWQgKiopICZkbmJ1
ZiwgJmVuZGlhbiwgZGF0YSk7Cj4gICBpZiAoZXJyKQo+ICAgICByZXR1cm4gZXJyOwo+ICAgZ3J1
Yl9kcHJpbnRmICgiemZzIiwgImFsaXZlXG4iKTsKPiBAQCAtMjc5NSw3ICsyNzk1LDcgQEAgZG5v
ZGVfZ2V0IChkbm9kZV9lbmRfdCAqIG1kbiwgZ3J1Yl91aW50NjRfdCBvYmpudW0sIGdydWJfdWlu
dDhfdCB0eXBlLAo+ICAgICAgIGRhdGEtPmRub2RlX2VuZGlhbiA9IGVuZGlhbjsKPiAgICAgfQo+
IAo+IC0gIGdydWJfbWVtbW92ZSAoJihidWYtPmRuKSwgKGRub2RlX3BoeXNfdCAqKSBkbmJ1ZiAr
IGlkeCwgRE5PREVfU0laRSk7Cj4gKyAgZ3J1Yl9tZW1tb3ZlICgmKGJ1Zi0+ZG4pLCBkbmJ1ZiAr
IGlkeCwgRE5PREVfU0laRSk7Cj4gICBpZiAoZGF0YS0+ZG5vZGVfYnVmID09IDApCj4gIC8qIGRu
YnVmIG5vdCB1c2VkIGFueW1vcmUgaWYgZGF0YS0+ZG5vZGVfbWRuIG1hbGxvYyBmYWlsZWQgKi8K
PiAgZ3J1Yl9mcmVlIChkbmJ1Zik7Cj4gLS0gCj4gMi4yNy4wCj4gCj4gCj4gX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
