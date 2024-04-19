Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B9484C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 12:04:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxmy8-0003gj-KB; Fri, 19 Apr 2024 08:03:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxmy5-0003gF-Lx
 for grub-devel@gnu.org; Fri, 19 Apr 2024 08:03:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rxmy2-0003z7-19
 for grub-devel@gnu.org; Fri, 19 Apr 2024 08:03:49 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43JBvdOB009633; Fri, 19 Apr 2024 12:03:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=sfNiYspabQWjK32CDo6hzMddETxAHN7xNa3F0k8F2DM=;
 b=qEbMlOB2JflfacUFPXXYG+aoONNOAy+l6aEPzRik7Nyl+ut8ko7ivVAsWVAZ5JrFX+sN
 V4QUjJ6ZI64ry86WyLT/yHb52yBUmE0v+s+wyn472BlGAkVrUSAayZ242+W9Ctc8+zlg
 W79pWUuFMyu5SW/d2k+1TVdxmPIwDWuEhfgR//qOr5wYgt6mMJk/+5P/qnc+9Abe5ki7
 qp9j7gpz6QHMYqxBO4VzZdiyOxbvMelZeXGnSw0Dr6o6VpRwL0kriF3IIBCFp0oe3aYV
 jKVYblksWnj26LwYlLpV+vGbxCgKPPf2G3+mFEj/6P1SYKLRheTl9j3nJDx9ybTFKvdf GQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkr6sr2b1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 12:03:41 +0000
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43JBxf6T013454;
 Fri, 19 Apr 2024 12:03:40 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xkr6sr2ay-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 12:03:40 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43J8ulsV007835; Fri, 19 Apr 2024 12:03:39 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xkbmcuek2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Apr 2024 12:03:39 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43JC3bmU13959696
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Apr 2024 12:03:39 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E3A6858066;
 Fri, 19 Apr 2024 12:03:36 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 56E8A58055;
 Fri, 19 Apr 2024 12:03:35 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 19 Apr 2024 12:03:35 +0000 (GMT)
Message-ID: <4090fd7a-6944-4af9-9a66-a4ed5b0f1568@linux.ibm.com>
Date: Fri, 19 Apr 2024 08:03:34 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 16/20] cryptodisk: Fallback to passphrase
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240419083104.22350-1-glin@suse.com>
 <20240419083104.22350-17-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240419083104.22350-17-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: G90wcrhY_MYkWcsf7OROJ2nwqgxilQF1
X-Proofpoint-GUID: B0F6WcYVX5vj-yrwktSIWCsQQlJvrmQV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-19_08,2024-04-19_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 mlxscore=0 suspectscore=0
 adultscore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 mlxlogscore=999 bulkscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2404010000 definitions=main-2404190090
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiA0LzE5LzI0IDA0OjMxLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBGcm9t
OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgo+IAo+IElmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCj4gdG8gYXNraW5nIGZvciB0aGUgcGFzc3BocmFzZS4gSG93ZXZlciwgYW4gZXJyb3Igd2Fz
IHNldCBpbmRpY2F0aW5nIHRoYXQKPiB0aGUgcHJvdGVjdG9yKHMpIGZhaWxlZC4gTGF0ZXIgY29k
ZSAoZS5nLiwgTFVLUyBjb2RlKSBmYWlscyBhcwo+IGBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQ
cmludCB0aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCj4gcHJvY2VlZGluZyB3
aXRoIHRoZSBwYXNzcGhyYXNlLgo+IAo+IENjOiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4
LmlibS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3Jh
Y2xlLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmll
d2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+ICAg
Z3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIHwgNyArKysrKystCj4gICAxIGZpbGUgY2hhbmdl
ZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwo+IGlu
ZGV4IGI3NjQ4ZmZiNy4uOGYwMGYyMmE4IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYwo+ICsrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwo+IEBAIC0xMTkx
LDExICsxMTkxLDE2IEBAIGdydWJfY3J5cHRvZGlza19zY2FuX2RldmljZV9yZWFsIChjb25zdCBj
aGFyICpuYW1lLAo+ICAgCQkgIHNvdXJjZS0+bmFtZSwgc291cmNlLT5wYXJ0aXRpb24gIT0gTlVM
TCA/ICIsIiA6ICIiLAo+ICAgCQkgIHBhcnQgIT0gTlVMTCA/IHBhcnQgOiBOXygiVU5LTk9XTiIp
LCBkZXYtPnV1aWQpOwo+ICAgICAgICAgZ3J1Yl9mcmVlIChwYXJ0KTsKPiAtICAgICAgZ290byBl
cnJvcjsKPiAgICAgICB9Cj4gICAKPiAgICAgaWYgKCFjYXJncy0+a2V5X2xlbikKPiAgICAgICB7
Cj4gKyAgICAgIGlmIChncnViX2Vycm5vKQo+ICsJewo+ICsJICBncnViX3ByaW50X2Vycm9yICgp
Owo+ICsJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiArCX0KPiArCj4gICAgICAgICAv
KiBHZXQgdGhlIHBhc3NwaHJhc2UgZnJvbSB0aGUgdXNlciwgaWYgbm8ga2V5IGRhdGEuICovCj4g
ICAgICAgICBhc2twYXNzID0gMTsKPiAgICAgICAgIHBhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRf
bmFtZSAoc291cmNlLT5wYXJ0aXRpb24pOwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
