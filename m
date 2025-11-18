Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8209BCCD19A
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 06:37:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLFL6-00071o-BJ; Tue, 18 Nov 2025 01:37:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLFKu-0006vW-3G
 for grub-devel@gnu.org; Tue, 18 Nov 2025 01:37:08 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLFKr-0007Je-KS
 for grub-devel@gnu.org; Tue, 18 Nov 2025 01:37:07 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AI107BQ023594
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 06:37:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=LhF380
 1MurOn7ZoMWvsiTGgI5HQua/B7jTykyQYFpOI=; b=gA3j5PoW39ok9iNqkChQA1
 gQJaH4XZk+YyOEtWwCojJGdMzd9HhFTSeF85GcEmRYA+QweuI/wsRa3dR15VMJYD
 /3Tv1QIcJmMyPL6qO07S3TDCLooM/Y+WxRXoP5mlkf3TLmHCXgxuIyk9OpLMpoIM
 mV89CCzTpfP+dBiHhqd+tkl2+tSxIu+dmVrhG+VNRWAE+Lf/YDJr/1qbyFLMpgDa
 eygQV6uENZIjuMsD7mg3mNZYL570SroWTj9KYW2+GffzW2sJuK1NBwnESl2xllau
 cQ21kdP8lpcsTSeuUG3fF6unhcWuAHZ+RyTtHAVYrHWmpNpuYkoocS4vahYKoZeA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejgws6eg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Tue, 18 Nov 2025 06:37:04 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5AI6b3Ja029206;
 Tue, 18 Nov 2025 06:37:03 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejgws6ee-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 18 Nov 2025 06:37:03 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AI2K6IY030851;
 Tue, 18 Nov 2025 06:37:03 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af47xsuvq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 18 Nov 2025 06:37:02 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AI6b19V44106204
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 06:37:01 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E8BCB20043;
 Tue, 18 Nov 2025 06:37:00 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5631720040;
 Tue, 18 Nov 2025 06:37:00 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.214.72])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 18 Nov 2025 06:37:00 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] Check linker for --image-base support
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <7de3d067a244eccc2844b7ebe6fc22a50b4ec2c8.1763319692.git.nvinson234@gmail.com>
Date: Tue, 18 Nov 2025 12:06:48 +0530
Cc: Nicholas Vinson <nvinson234@gmail.com>
Message-Id: <594433C2-6206-4DE0-899F-AE3D4AC5652D@linux.ibm.com>
References: <7de3d067a244eccc2844b7ebe6fc22a50b4ec2c8.1763319692.git.nvinson234@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Lcglsld6oOq5KHsO9BTanzMBMSjhM0nl
X-Authority-Analysis: v=2.4 cv=YqwChoYX c=1 sm=1 tr=0 ts=691c1410 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=l2D77BuckQ1IuicdX3sA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: G5qYbS97QH_1uhjV2MuEaiRZN8arOweT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX56BYWOK73Pnc
 FXdMyprKABO2mxJIYZKlC2XIiDXsebVo/PUebW0gH6pUweJJ2tBZE2gUryiXkYgPIxc89w3yi5N
 IElxLjGjQD+LW+LL1Jd/sHnZ6MFVZJJ/8sP02mNEsb6XlGd/hbLIaWIq0UKaIY03Qb3XyjgpSFE
 68I3LGiKUpkdFFP600wraHL1V1W9PXBNIEAbewuSLje5psPZf8Nx4vfhGWMWtfyLeKThCOZT4VD
 S77VxJ/ZbaD6rFUF6sDgPKowfX6RdHvzDs1xmua097NHT5aCK8af6ZUWBscbUMbjmXXGzuqO4J6
 JLQoQORGITJfrTeRPcr1+MEuTTZ7NysTGnhFayi9kkZpMlqVTPLXvEetGzIF4IJgFTr28IoasD9
 eWeXmneoY1IrJk/d7TC5khy93HReHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_04,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 malwarescore=0
 clxscore=1015 adultscore=0 bulkscore=0 phishscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2510240000
 definitions=main-2511150032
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

Cgo+IE9uIDE3IE5vdiAyMDI1LCBhdCAxMjozMuKAr0FNLCBOaWNob2xhcyBWaW5zb24gPG52aW5z
b24yMzRAZ21haWwuY29tPiB3cm90ZToKPiAKPiBJbiBzZXZlcmFsIHNjZW5hcmlvcywgY29uZmln
dXJlIHRlc3RzIGFzc3VtZSBpdCdzIHNhZmUgdG8gdXNlCj4gJy1XbCwtVHRleHQsPGFkZHJlc3M+
JywgYnV0IHN0YXJ0aW5nIHdpdGggbGQubGxkLTIxLCBibGluZGx5IHVzaW5nIHRoYXQKPiBmbGFn
IG1heSByZXN1bHQgaW4gY29uZmlndXJlLXRlc3QgZmFpbHVyZXMgZHVlIHRvIGxkLmxsZCBmYWls
aW5nIHRvCj4gbGluay4gVGhlIGZhaWx1cmUgaXMgYmVjYXVzZSBsZC5sbGQtMjEgbm8gbG9uZ2Vy
IGFsbG93cyB0aGUgc3BlY2lmaWVkCj4gYWRkcmVzcyBpcyBsZXNzIHRoYW4gdGhlIGJhc2UgYWRk
cmVzcy4KPiAKPiBIb3dldmVyLCBsZC5sbGQtMjErIGFuZCBsZC5iZmQtMi40NCsgYm90aCBwcm92
aWRlIHN1cHBvcnQgZm9yIHRoZQo+IC0taW1hZ2UtYmFzZSBmbGFnIG1ha2luZyBpdCBwcmVmZXJh
YmxlIG92ZXIgdGhlIG9sZGVyIGAtVHRleHRgIGZsYWcuCj4gCj4gRml4ZXM6IDY3NjYyCj4gU2ln
bmVkLW9mZi1ieTogTmljaG9sYXMgVmluc29uIDxudmluc29uMjM0QGdtYWlsLmNvbT4KClJldmll
d2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgoKVGhh
bmtzLApTdWRoYWthciAgCj4gLS0tCj4gYWNpbmNsdWRlLm00IHwgIDUgKysrKysKPiBjb25maWd1
cmUuYWMgfCAxNCArKysrKysrKysrKystLQo+IDIgZmlsZXMgY2hhbmdlZCwgMTcgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYWNpbmNsdWRlLm00IGIvYWNp
bmNsdWRlLm00Cj4gaW5kZXggZmE3ODQwZjA5Li43MGMxOTEyZjggMTAwNjQ0Cj4gLS0tIGEvYWNp
bmNsdWRlLm00Cj4gKysrIGIvYWNpbmNsdWRlLm00Cj4gQEAgLTc5LDYgKzc5LDExIEBAIEFDX0RF
RlVOKFtncnViX1BST0dfT0JKQ09QWV9BQlNPTFVURV0sCj4gW0FDX01TR19DSEVDS0lORyhbd2hl
dGhlciAke1RBUkdFVF9PQkpDT1BZfSB3b3JrcyBmb3IgYWJzb2x1dGUgYWRkcmVzc2VzXSkKPiBB
Q19DQUNIRV9WQUwoZ3J1Yl9jdl9wcm9nX29iamNvcHlfYWJzb2x1dGUsCj4gW2NhdCA+IGNvbmZ0
ZXN0LmMgPDxcRU9GCj4gK2FzbSAoCj4gKyAgICAiLmdsb2JsIHN0YXJ0LCBfc3RhcnQsIF9fc3Rh
cnRcbiIKPiArICAgICIuaWZkZWYgY21haW47IC5zZXQgc3RhcnQgPSBfc3RhcnQgPSBfX3N0YXJ0
ID0gY21haW5cbi5lbmRpZlxuIgo+ICsgICAgIi5pZmRlZiBfY21haW47IC5zZXQgc3RhcnQgPSBf
c3RhcnQgPSBfX3N0YXJ0ID0gX2NtYWluXG4uZW5kaWZcbiIKPiArKTsKPiB2b2lkIGNtYWluICh2
b2lkKTsKPiB2b2lkCj4gY21haW4gKHZvaWQpCj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBi
L2NvbmZpZ3VyZS5hYwo+IGluZGV4IDE3OTM3YmFmNC4uYzllMmM1YjhjIDEwMDY0NAo+IC0tLSBh
L2NvbmZpZ3VyZS5hYwo+ICsrKyBiL2NvbmZpZ3VyZS5hYwo+IEBAIC0xNDYxLDcgKzE0NjEsNiBA
QCBlbGlmIHRlc3QgeCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkzODZwZSB8
fCB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfYwo+ICAgVEFSR0VUX0lNR19MRFNDUklQVD0nJCh0b3Bf
c3JjZGlyKSciL2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjIgo+ICAgVEFSR0VUX0lNR19MREZM
QUdTPSItV2wsLVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9Igo+ICAgVEFSR0VUX0lNR19MREZMQUdT
X0FDPSItV2wsLVQke3NyY2Rpcn0vY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MiCj4gLSAgVEFS
R0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0Igo+ICAgVEFSR0VUX0lNR19DRkxBR1M9Cj4g
ZWxzZQo+ICAgVEFSR0VUX0FQUExFX0xJTktFUj0wCj4gQEAgLTE0NjksNyArMTQ2OCw2IEBAIGVs
c2UKPiAgIFRBUkdFVF9JTUdfTERTQ1JJUFQ9Cj4gICBUQVJHRVRfSU1HX0xERkxBR1M9Jy1XbCwt
TicKPiAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0nLVdsLC1OJwo+IC0gIFRBUkdFVF9JTUdfQkFT
RV9MRE9QVD0iLVdsLC1UdGV4dCIKPiAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQo+IGZpCj4gCj4gQEAg
LTE3OTUsNiArMTc5MywxOCBAQCBMSUJTPSIiCj4gZ3J1Yl9BU01fVVNDT1JFCj4gZ3J1Yl9QUk9H
X1RBUkdFVF9DQwo+IGlmIHRlc3QgIngkVEFSR0VUX0FQUExFX0xJTktFUiIgIT0geDEgOyB0aGVu
Cj4gK0FYX0NIRUNLX0xJTktfRkxBRyhbLVdsLC0taW1hZ2UtYmFzZSwweDQwMDAwMF0sCj4gKyAg
ICBbVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1pbWFnZS1iYXNlIl0sCj4gKyAgICBbVEFS
R0VUX0lNR19CQVNFX0xET1BUPSItV2wsLVR0ZXh0Il0sCj4gKyAgICBbXSwKPiArICAgIFtbCj4g
K2FzbSAoIi5nbG9ibCBzdGFydDsgc3RhcnQ6Iik7Cj4gK2FzbSAoIi5nbG9ibCBfc3RhcnQ7IF9z
dGFydDoiKTsKPiArYXNtICgiLmdsb2JsIF9fc3RhcnQ7IF9fc3RhcnQ6Iik7Cj4gK3ZvaWQgX19t
YWluICh2b2lkKTsKPiArdm9pZCBfX21haW4gKHZvaWQpIHt9Cj4gK2ludCBtYWluICh2b2lkKTsK
PiArXV0pCj4gZ3J1Yl9QUk9HX09CSkNPUFlfQUJTT0xVVEUKPiBmaQo+IGdydWJfUFJPR19MRF9C
VUlMRF9JRF9OT05FCj4gLS0gCj4gMi41MS4yCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdy
dWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
