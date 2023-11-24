Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4917EC61DF4
	for <grub-devel@archiver.kernel.org>; Fri, 24 Nov 2023 19:10:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r6bZN-0004xe-QW; Fri, 24 Nov 2023 14:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r6bZG-0004tW-Vo
 for grub-devel@gnu.org; Fri, 24 Nov 2023 14:10:23 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r6bZC-00059J-Uq
 for grub-devel@gnu.org; Fri, 24 Nov 2023 14:10:22 -0500
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AOIPadH020665; Fri, 24 Nov 2023 19:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=zkA0SYgJJzRK4E0AV8QOcTD+7w7/AlHCeyNIm2446Sc=;
 b=S8l1aTBauaqHFXUwjJ4WNpcELGz+qCFQ+tKsyXR85Olo6l6p9fL99JQL/4TJPHWJqjhO
 yE86b1j/tkei3vgrputROtgNpVjOFOpU6YpV3+k0YA160ojB3ycB/F/Rwhh/B1eR5GdP
 Qg/LmDwID4i4BHJmuuJqpILYrFkfEpS7XUgTEtdWlOU8w2lRI7bCxlTbCTd8BeOPVy7R
 a1ubm0ZPZae/sXjY6X7iJCFGMMskurgo6KDca1uBU8wI93PG2M6eIXcaD2+9gT2Xm7Br
 eNv+H+HEXcy01VgS7Ey9tyZ+lv5vyPUxg+ynLMDvIqtdDo/S0pNps2zPhKXV3HU1YvI+ SQ== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3uk13q0vgt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Nov 2023 19:10:10 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AOIn96P001392; Fri, 24 Nov 2023 19:10:10 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ufaa2q1ja-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Nov 2023 19:10:10 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AOJA6ui12321434
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Nov 2023 19:10:07 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C8D5F58059;
 Fri, 24 Nov 2023 19:10:06 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D22615805B;
 Fri, 24 Nov 2023 19:10:05 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 24 Nov 2023 19:10:05 +0000 (GMT)
Message-ID: <4afcfa7c-02b3-4970-9dfa-e8e4bae8fc37@linux.ibm.com>
Date: Fri, 24 Nov 2023 14:10:05 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: hbathini@linux.ibm.com, pavrampu@in.ibm.com, mpe@ellerman.id.au,
 cpscherr@us.ibm.com, mahesh@linux.ibm.com, sourabhjain@linux.ibm.com,
 avnish.chouhan@ibm.com
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
 <20231123163852.37q2gqvfo6ub5ded@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231123163852.37q2gqvfo6ub5ded@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 9kkEBXISx-wnUQzqXnvXrHEU5qeeAzq3
X-Proofpoint-GUID: 9kkEBXISx-wnUQzqXnvXrHEU5qeeAzq3
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-24_06,2023-11-22_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0
 lowpriorityscore=0 mlxlogscore=999 bulkscore=0 spamscore=0 malwarescore=0
 suspectscore=0 phishscore=0 priorityscore=1501 clxscore=1015 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2311240148
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxMS8yMy8yMyAxMTozOCwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9uIE1vbiwgTm92IDIw
LCAyMDIzIGF0IDA5OjQ5OjU3QU0gLTA1MDAsIFN0ZWZhbiBCZXJnZXIgd3JvdGU6Cj4+IFRoaXMg
c2VyaWVzIG9mIHBhdGNoZXMgY29udmVydHMgdGhlIFBvd2VyUEMgaWVlZTEyNzUgbWVtb3J5IGFs
bG9jYXRvcgo+PiBmb3Iga2VybmVsIGFuZCBpbml0cmQgdG8gdXNlIHRoZSAoUG93ZXJQQykgcmVn
aW9uc19jbGFpbSBtZW1vcnkgYWxsb2NhdG9yCj4+IHRoYXQgdGFrZXMgaW50byBhY2NvdW50IG1l
bW9yeSByZWdpb25zIHRoYXQgYXJlIG5vdCBhbGxvd2VkIHRvIGJlIHVzZWQsCj4+IHN1Y2ggYXMg
dGhlIGdhcCBiZXR3ZWVuIDY0ME1CIGFuZCA3NjhNQiBhcyB3ZWxsIGFzIG1lbW9yeSByZWdpb25z
IGJleW9uZAo+PiBhbiBhZGRyZXNzIGluIGNhc2UgYW4gZmFkdW1wIGlzIHByZXNlbnQuIE90aGVy
d2lzZSB0aG9zZSB0d28gY291bGQgYmUKPj4gbG9hZGVkIGludG8gcmVzdHJpY3RlZCBtZW1vcnkg
cmVnaW9ucyBhbmQgZWl0aGVyIGNhdXNlIGEgY3Jhc2ggb3IKPj4gY29ycnVwdGlvbiBvZiB0aGUg
ZmFkdW1wLgo+Pgo+PiBJIGFkanVzdGVkIHRoZSBrZXJuZWwgYW5kIGluaXRyZCBsb2FkIGluIGxv
YWRlci9wb3dlcnBjL2llZWUxMjc1IHRvIHVzZSB0aGUKPj4gbmV3IG1lbW9yeSBhbGxvY2F0b3Ig
b25seSBvbiBQb3dlclZNIGFuZCBQb3dlcktWTSBzaW5jZSB0aGlzIGNvZGUgaXMgc2hhcmVkCj4+
IHdpdGggb3RoZXIgcGxhdGZvcm1zLCBzdWNoIGFzIG9sZCBQb3dlck1BQ3MuCj4gCj4gU2FkbHkg
eW91ciBwYXRjaCBzZXQgYnJlYWtzIGF0IGxlYXN0IGkzODYvaWVlZTEyNzUgYnVpbGQuLi4KPiAK
PiAgICAuL2NvbmZpZ3VyZSAtLXRhcmdldD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1pZWVlMTI3NSAu
Li4KPiAgICBtYWtlCj4gCj4gICAga2Vybi9pZWVlMTI3NS9jbWFpbi5jOiBJbiBmdW5jdGlvbiDi
gJhncnViX2llZWUxMjc1X2ZpbmRfb3B0aW9uc+KAmToKPiAgICBrZXJuL2llZWUxMjc1L2NtYWlu
LmM6MTk5OjMxOiBlcnJvcjog4oCYR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTeKAmSB1bmRl
Y2xhcmVkIChmaXJzdCB1c2UgaW4gdGhpcyBmdW5jdGlvbikKPiAgICAgICAgICAgZ3J1Yl9pZWVl
MTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSk7Cj4gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIF5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn5+fn4KPiAK
PiAuLi4gb3IuLi4KPiAKPiAgICBrZXJuL2llZWUxMjc1L2luaXQuYzozMjI6MTogZXJyb3I6IG5v
IHByZXZpb3VzIHByb3RvdHlwZSBmb3Ig4oCYZ3J1Yl9yZWdpb25zX2NsYWlt4oCZIFstV2Vycm9y
PW1pc3NpbmctcHJvdG90eXBlc10KPiAgICAgIDMyMiB8IGdydWJfcmVnaW9uc19jbGFpbSAoZ3J1
Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwKPiAgICAgICAgICB8IF5+fn5+fn5+
fn5+fn5+fn5+fgo+ICAgIGtlcm4vaWVlZTEyNzUvaW5pdC5jOiBJbiBmdW5jdGlvbiDigJhncnVi
X3JlZ2lvbnNfY2xhaW3igJk6Cj4gICAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTEwOjEwOiBlcnJv
cjogaW52YWxpZCB1c2Ugb2YgdW5kZWZpbmVkIHR5cGUg4oCYc3RydWN0IHJlZ2lvbnNfY2xhaW1f
cmVxdWVzdOKAmQo+ICAgICAgNTEwIHwgICBpZiAocmNyLT5hbGlnbikKPiAgICAgICAgICB8ICAg
ICAgICAgIF5+Cj4gICAgSW4gZmlsZSBpbmNsdWRlZCBmcm9tIC4uL2luY2x1ZGUvZ3J1Yi9kbC5o
OjI5LAo+ICAgICAgICAgICAgICAgICAgICAgZnJvbSBrZXJuL2llZWUxMjc1L2luaXQuYzoyMzoK
PiAgICBrZXJuL2llZWUxMjc1L2luaXQuYzo1MTI6NTM6IGVycm9yOiBpbnZhbGlkIHVzZSBvZiB1
bmRlZmluZWQgdHlwZSDigJhzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN04oCZCj4gICAgICA1
MTIgfCAgICAgICBncnViX3VpbnQ2NF90IGFsaWduX2FkZHIgPSBBTElHTl9VUCAoYWRkciwgcmNy
LT5hbGlnbik7Cj4gICAgICAgICAgfCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgXn4KPiAgICAuLi9pbmNsdWRlL2dydWIvbWlzYy5oOjMxOjM3OiBu
b3RlOiBpbiBkZWZpbml0aW9uIG9mIG1hY3JvIOKAmEFMSUdOX1VQ4oCZCj4gICAgICAgMzEgfCAg
ICAgICAgICgoKGFkZHIpICsgKHR5cGVvZiAoYWRkcikpIChhbGlnbikgLSAxKSAmIH4oKHR5cGVv
ZiAoYWRkcikpIChhbGlnbikgLSAxKSkKPiAgICAgICAgICB8ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIF5+fn5+Cj4gICAgLi4uCj4gCj4gUGxlYXNlIGZpeCB0aGVzZSBpc3N1
ZXMuLi4KClRoaXMgcmVxdWlyZWQgdHdvIGZpeGVzOgotIG1vdmUgaW5jbHVkZS9ncnViL3Bvd2Vy
cGMvaWVlZTEyNzUvYWxsb2MuaCB0byAKaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKLSBt
b3ZlIHRoZSAyIG5ldyAjZGVmaW5lcyBmb3IgUE9XRVJfVk0gYW5kIEtWTSBvdXQgb2YgI2lmZGVm
IF9fcG93ZXJwY19fCgogIENhbiBJIGtlZXAgeW91ciBSZXZpZXdlZC1ieSB0YWdzPwoKICAgIFN0
ZWZhbgoKPiAKPiBEYW5pZWwKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUu
b3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
