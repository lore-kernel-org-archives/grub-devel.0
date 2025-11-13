Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0EE61CD8CA4
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 17:05:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJakz-000541-P4; Thu, 13 Nov 2025 12:05:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJak3-0004TI-2T
 for grub-devel@gnu.org; Thu, 13 Nov 2025 12:04:29 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vJajy-000103-Ou
 for grub-devel@gnu.org; Thu, 13 Nov 2025 12:04:12 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AD6vmIR030536;
 Thu, 13 Nov 2025 17:04:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=pw2gsn
 cOARpf0mWbFfWA73PSqVh6sWqtwpzgnVSejak=; b=NrpKZEs+3sPQk5TnhL22bo
 QZ1+5Zyu4MCg8qcQg9VI0uU1oh9i7B75IkrEgFNPRqMhgACrZzrvBMACS5h0avxz
 A6Mn+XX8YPmPNSkyfFvgjJ2B7RG098yCAMoKWI80GLY4nnynz2sMJqcLJFzZ4WAI
 fBl19zxIAf86/6nCaNv4JtUFtLG/And308k3OF4+rLs9Cdp6Bn+dySXpj/kzMagH
 s7JllqY/zKl5XrTOiq9MGDZwEfT9FBE4P7Xbbqb9ZTh6teTh4riHmUBDSesLtkBZ
 ARkpkqeG7eKVQ3p4RFfGrFkHktbC8qjvCxoW+/Gt18ry04U6qaqYwD3LT1km0pfA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wc7hccb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 13 Nov 2025 17:04:05 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5ADH1XxV024197;
 Thu, 13 Nov 2025 17:04:04 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a9wc7hcc6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 13 Nov 2025 17:04:04 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5ADGFf6O014773;
 Thu, 13 Nov 2025 17:04:03 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4aahpkey60-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 13 Nov 2025 17:04:03 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5ADH41Zr13828588
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 13 Nov 2025 17:04:01 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 97CE720043;
 Thu, 13 Nov 2025 17:04:01 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5E60E20040;
 Thu, 13 Nov 2025 17:04:00 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.21.56])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 13 Nov 2025 17:04:00 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH v3 0/4] EROFS test fixes and improvements
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <cover.1763003164.git.development@efficientek.com>
Date: Thu, 13 Nov 2025 22:33:47 +0530
Cc: Daniel Kiper <dkiper@net-space.pl>, Leo Sandoval <lsandova@redhat.com>,
 Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Message-Id: <6021649F-E2E9-4EFE-AA77-CE4C9725A497@linux.ibm.com>
References: <cover.1763003164.git.development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDAxOCBTYWx0ZWRfX/sV6pysrt3jQ
 8TzSiUCUP09r8Tlgg921M0Q7z7CZxD86LWfeOkOX8AOxENWksXAtnaL+DI1S+HD08Exr8v7ajnO
 LRYowIqGuGgrd/2W0ZLLEjVmFEZj6TDsB/7DTk+w6CJX0kT0azw1vrmyNaVMP02jx2Ok0Fy/QdG
 C/JBw2epM/7JpWjtjPxFBJ4DVFiJtVIyfsFkuREpabLarB7B0eJ9g9Gwap6TMoHQyij2bDSzFz8
 AMzP1XKF3CQroyCGU8O47DC2YJl0PdRofehcH14vAC4255gSa146u01B3pJyKmhKtUoOPILgkzV
 5l62rnRRy2tp65vufi2eiuLD6JGcIkFBTAOX+l1norowJ6ZKXZysPcJu9LzI/KUEtm0l+IKRPUB
 UBIsMJpEObBgFN/IuAWwlZT1nBdIyA==
X-Authority-Analysis: v=2.4 cv=GcEaXAXL c=1 sm=1 tr=0 ts=69160f85 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=mDawjr_wAAAA:8 a=VnNF1IyMAAAA:8 a=9guqlN9zcy4zs3SUG2oA:9
 a=QEXdDO2ut3YA:10 a=PQcbNEmgcmiE31l78FTG:22
X-Proofpoint-GUID: C5cJBDa_vE1WnDNo6OnS6zpMIgqvy1kf
X-Proofpoint-ORIG-GUID: XFuVPcPVAgoCnFFnfA1qFeA-v9wtc7oM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-13_03,2025-11-13_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080018
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

Cgo+IE9uIDEzIE5vdiAyMDI1LCBhdCA4OjQw4oCvQU0sIEdsZW5uIFdhc2hidXJuIDxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+IAo+IHYzOgo+ICogVXBkYXRlIHBhdGNoICMx
IHRvIGluY2x1ZGUgRGFuaWVsJ3Mgc3VnZ2VzdGlvbnMKPiB2MjoKPiAqIFRoZSBmaXJzdCBwYXRj
aCB3YXMgZnJvbSB0aGUgd3JvbmcgYnJhbmNoIGFuZCBuZWVkZWQgdG8gYmUgbW9kaWZpZWQuCj4g
Cj4gR2xlbm4KPiAKPiBHbGVubiBXYXNoYnVybiAoNCk6Cj4gIHRlc3RzL2Vyb2ZzX3Rlc3Q6IEZp
eCBta2ZzLmVyb2ZzIHZlcnNpb24gdGVzdCB0byBub3QgdXNlIHByb2Nlc3MKPiAgICBzdWJzdGl0
dXRpb24gYmFzaGlzbQo+ICB0ZXN0cy9lcm9mc190ZXN0OiBSZW1vdmUgcm9vdCBjaGVjawo+ICB0
ZXN0cy9lcm9mc190ZXN0OiBEaXNhYmxlIGZpbGV0aW1lIGNoZWNrIGZvciBlcm9mc19jb21wYWN0
Cj4gIHRlc3RzL2Vyb2ZzX3Rlc3Q6IEltcHJvdmUgYWNjdXJhY3kgb2YgRlNUSU1FIGNoZWNrCj4g
Cj4gdGVzdHMvZXJvZnNfdGVzdC5pbiAgICAgICAgICB8ICA4IC0tLS0tLS0tCj4gdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbiB8IDE3ICsrKysrKysrKysrKysrLS0tCj4gMiBmaWxlcyBjaGFu
Z2VkLCAxNCBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkKPiAKPiBSYW5nZS1kaWZmIGFn
YWluc3QgdjI6Cj4gMTogIGViNjFhNzM5NDJmNSAhIDE6ICAxMTI2Y2Y4N2NjMTcgdGVzdHMvZXJv
ZnNfdGVzdDogRml4IG1rZnMuZXJvZnMgdmVyc2lvbiB0ZXN0IHRvIG5vdCB1c2UgcHJvY2VzcyBz
dWJzdGl0dXRpb24gYmFzaGlzbQo+ICAgIEBAIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW46
IGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPCj4gICAg
ICAgICAgTk9GU0xBQkVMPXk7Owo+ICAgICAgIHgiZXJvZnNfIiopCj4gICAgIC0gICAgTUtGU19F
Uk9GU19WRVJTSU9OPSQobWtmcy5lcm9mcyAtViAyPi9kZXYvbnVsbCB8IHRyICcgJyAnXG4nIHwg
Z3JlcCAnXlswLTldJykKPiAgICAtLSAgICAjIGNoZWNrIGlmIHRoZSB2ZXJzaW9uIGlzIGF0IGxl
YXN0IDEuNgo+ICAgICsrICAgIE1LRlNfRVJPRlNfVkVSU0lPTj0kKG1rZnMuZXJvZnMgMj4vZGV2
L251bGwgfCBoZWFkIC1uIDEgfCAocmVhZCBfIFY7IGVjaG8gJFYpKQo+ICAgICsgICAgIyBjaGVj
ayBpZiB0aGUgdmVyc2lvbiBpcyBhdCBsZWFzdCAxLjYKPiAgICAgLSAgICBpZiBbICQoc29ydCAt
ViA8KGVjaG8gIiRNS0ZTX0VST0ZTX1ZFUlNJT04iKSA8KGVjaG8gIjEuNiIpIHwgaGVhZCAtbiAx
KSAhPSAiMS42IiBdOyB0aGVuCj4gICAgLSsgICAgVkVSPSQobWtmcy5lcm9mcyAyPi9kZXYvbnVs
bCB8IGhlYWQgLW4xIHwgKHJlYWQgXyBWOyBlY2hvICRWKSkKPiAgICAtKyAgICBpZiBbICIkKGVj
aG8gLWUgIiR7VkVSfVxuMS42IiB8IHNvcnQgLVYgfCBoZWFkIC1uMSkiICE9ICIxLjYiIF07IHRo
ZW4KPiAgICArKyAgICBpZiBbICIkKGVjaG8gLWUgIiR7TUtGU19FUk9GU19WRVJTSU9OfVxuMS42
IiB8IHNvcnQgLVYgfCBoZWFkIC1uIDEpIiAhPSAiMS42IiBdOyB0aGVuCj4gICAgICAgTk9GU0xB
QkVMPXkKPiAgICAgLSAgICBmaQo+ICAgICArIHVuc2V0IEZTTEFCRUwKPiAyOiAgYTFkOGI2ZDNi
NmZhID0gMjogIDc0MmUxZTZhYmU0OSB0ZXN0cy9lcm9mc190ZXN0OiBSZW1vdmUgcm9vdCBjaGVj
awo+IDM6ICA3ODgzYTlmM2IyM2MgPSAzOiAgYWZiYzU1MzJiNjYxIHRlc3RzL2Vyb2ZzX3Rlc3Q6
IERpc2FibGUgZmlsZXRpbWUgY2hlY2sgZm9yIGVyb2ZzX2NvbXBhY3QKPiA0OiAgOWI4MmZjNGVk
NjVlID0gNDogIDQ2ZGQxODQ5OWE4MSB0ZXN0cy9lcm9mc190ZXN0OiBJbXByb3ZlIGFjY3VyYWN5
IG9mIEZTVElNRSBjaGVjawo+IC0tIAo+IDIuMzQuMQoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1
cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClRoYW5rcywKU3VkaGFrYXIKICAKPiAK
PiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
