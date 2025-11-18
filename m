Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45A6DCEBF93
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 06:36:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLFJY-0005Xh-Ay; Tue, 18 Nov 2025 01:35:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLFJW-0005Wl-0K
 for grub-devel@gnu.org; Tue, 18 Nov 2025 01:35:42 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLFJT-0007Av-PR
 for grub-devel@gnu.org; Tue, 18 Nov 2025 01:35:41 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AI6U9NF006798;
 Tue, 18 Nov 2025 06:35:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=/z6Azo
 gmWW7sJdSA2TRmuu+k8wzterD9go608SQcqkE=; b=UfgJFD4IlpBI3wah4odPCz
 CYy9WwMxsPH8mVXi08AY2ZPOgnZ+VtK7jC7tmiGEf4SApDq5A7u6FvqfYbirJ3N6
 bXUVf7KwaP1+FDrW5OUhagXnBiCNlUzAqU3d/hfT1mYFk7TIqx0zk4I5X8XdLxif
 3ReaMJuxhM1PM5ZMm4+SJZNlNc4xMx9X2l1bNPt0YBRWoKv+K/gYxHvz/F81ALdl
 /tn72eLPJbHHUpCJ2Zp4a6ohCgGU6kBjA9EMRJ0JdkEfRXEJBPO6oy5CNU6uO9z7
 IrX1WFW+AIMNjsRnrEw1e0G7ialEc/24tyazbzwYBrnIH8b+xGQ/xdXjcueNG4ww
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejk9sc8r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 18 Nov 2025 06:35:36 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AI2oDda022042;
 Tue, 18 Nov 2025 06:35:35 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af4umsqsk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 18 Nov 2025 06:35:35 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AI6ZXfb32768290
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 06:35:33 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3919C20043;
 Tue, 18 Nov 2025 06:35:33 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F05420040;
 Tue, 18 Nov 2025 06:35:32 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.214.72])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue, 18 Nov 2025 06:35:32 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH 1/2] tests/grub_cmd_cryptomount: Expect test success, now
 that GRUB supports Argon2
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <bb8267c5e880cec218fc2a535ba3fbbe23f5dcb9.1763360459.git.development@efficientek.com>
Date: Tue, 18 Nov 2025 12:05:20 +0530
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Message-Id: <686212F4-DD58-4243-A7AD-A1D702FE4D23@linux.ibm.com>
References: <cover.1763360459.git.development@efficientek.com>
 <bb8267c5e880cec218fc2a535ba3fbbe23f5dcb9.1763360459.git.development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Pf0uEKk1ofklOuRCK5DzsP6evKJXzGLb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX3vC5BT9HOuaY
 K50Cw3zdfBCZZre8cn7lKSjfCXKyzYugYPrPSkltUgtDzaVaMg64Cwm5m2MpePQkgU+D1OXKfH8
 0P26HTk2ty2YZT9MoyHa9O5t5oEjRwNCj4SMtStGjVfPzfbOmSzMrD8feNvtVFmbx3nK4+5zvmd
 byHL8sEpjbqc+c5gZFvMn2D8rPS1n7gNYVir0EwgLx9fKhEdsFKY5HIe4byKK1r1vFvghY2pJXA
 QW2JYpuuHHA70wPv0NCxD+aw6GiRAYex1dx6M0OK5brcNdtL/AQ3YLb2PrzmSkN1/IUHp8Ait9Y
 yxQJO2PlFoiCe7dJQGCzLxFj2ZPU8/gSD911/u9EKhoyFq5AUECipFuSNmxGkwonTmUmFbXjcqO
 sXuRvB9PcjvVCJLpWyNjjSD25+Fyow==
X-Proofpoint-ORIG-GUID: Pf0uEKk1ofklOuRCK5DzsP6evKJXzGLb
X-Authority-Analysis: v=2.4 cv=XtL3+FF9 c=1 sm=1 tr=0 ts=691c13b8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=mDawjr_wAAAA:8 a=VnNF1IyMAAAA:8 a=9IbM-yvtD2GA7TGQnA0A:9
 a=QEXdDO2ut3YA:10 a=PQcbNEmgcmiE31l78FTG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_04,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

Cgo+IE9uIDE3IE5vdiAyMDI1LCBhdCAxMjoxMOKAr1BNLCBHbGVubiBXYXNoYnVybiA8ZGV2ZWxv
cG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKPiAKPiBUaGlzIHRlc3Qgd2FzIGluY2x1ZGVk
IHRvIHZlcmlmeSB0aGF0LCB3aGlsZSBHUlVCIGRpZCBub3QgaGF2ZSBBcmdvbjIKPiBzdXBwb3J0
LCB0cnlpbmcgdG8gb3BlbiBhIExVS1MyIHZvbHVtZSB3aXRoIGFuIEFyZ29uMiBrZXlzbG90IHdv
dWxkIGZhaWwKPiBOb3cgdGhhdCBBcmdvbjIgc3VwcG9ydCBpcyBpbmNsdWRlZCwgdGhlIHRlc3Qg
aXMgZmFpbGluZyBiZWNhdXNlIGl0Cj4gZXhwZWN0ZWQgYSBmYWlsdXJlLCBidXQgaXMgbm93IGdl
dHRpbmcgc3VjY2Vzcy4gQ2hhbmdlIHRoZSB0ZXN0IHRvIGV4cGVjdAo+IHN1Y2Nlc3MuCj4gCj4g
U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+CgpUaGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3Vu
dC5pbiB8IDMgKy0tCj4gMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAyIGRlbGV0aW9u
cygtKQo+IAo+IGRpZmYgLS1naXQgYS90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbiBiL3Rl
c3RzL2dydWJfY21kX2NyeXB0b21vdW50LmluCj4gaW5kZXggZWFhMTg3ZWZhZDBhLi5hNGZhYmFi
YTBhODAgMTAwNjQ0Cj4gLS0tIGEvdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91bnQuaW4KPiArKysg
Yi90ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgo+IEBAIC0xNzgsOCArMTc4LDcgQEAgZXZh
bCB0ZXN0Y2FzZSAiJ0xVS1MyIHRlc3Qgd2l0aCBkaWZmZXJlbnQgbWV0YWRhdGEgc2l6ZTonIiBc
Cj4gICAgIEBidWlsZGRpckAvZ3J1Yi1zaGVsbC1sdWtzLXRlc3RlciAkTFVLUzJfQ09NTU9OX09Q
VFMgJENPTU1PTl9PUFRTIFwKPiAgICAgICAgICItLWNzLW9wdHM9Jy0tbHVrczItbWV0YWRhdGEt
c2l6ZSA1MTJrJyIKPiAKPiAtIyBUT0RPOiBFeHBlY3QgYSBmYWlsdXJlIHdpdGggTFVLUzIgdm9s
dW1lcyB3aXRoIGFyZ29uMiBrZXkgZGVyaXZhdGlvbgo+IC1ldmFsIHRlc3RjYXNlX2ZhaWwgIidM
VUtTMiB0ZXN0IHdpdGggYXJnb24yIHBia2RmOiciIFwKPiArZXZhbCB0ZXN0Y2FzZSAiJ0xVS1My
IHRlc3Qgd2l0aCBhcmdvbjIgcGJrZGY6JyIgXAo+ICAgICBAYnVpbGRkaXJAL2dydWItc2hlbGwt
bHVrcy10ZXN0ZXIgLS1sdWtzPTIgJENPTU1PTl9PUFRTIFwKPiAgICAgICAgICItLWNzLW9wdHM9
Jy0tcGJrZGYtbWVtb3J5IDMyJyIgIi0tY3Mtb3B0cz0nLS1wYmtkZi1wYXJhbGxlbCAxJyIKPiAK
PiAtLSAKPiAyLjM0LjEKPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUu
b3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
