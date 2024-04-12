Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43DEAC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 21:05:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvO4x-0002tA-Mt; Fri, 12 Apr 2024 17:05:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvO4n-0002sZ-TK
 for grub-devel@gnu.org; Fri, 12 Apr 2024 17:04:50 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvO4m-0000m1-4P
 for grub-devel@gnu.org; Fri, 12 Apr 2024 17:04:49 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CGw08B007928; Fri, 12 Apr 2024 21:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=t/zYlFOzrjYTRus6R8CPD9tiWxOjVPbqrHgEwFOgnME=;
 b=MeZENRdKwxbGsxGyXzPNoYHpnVD41IgUXV4U1W6UvFgnmb+U09sTmTUm+6ipykqDVtCN
 FazclnvJGwFFdSnRMBUSGN6T1A25YIaLEqD6waN7Jlhv6/7V+8Sd47ptKHNzmrG0dA0a
 aYzm8bZDfF0dfTF9wWogRHlaN95xajSkERnKoryhtzPN0MPDh+fac/cLnXuZ0DVYqLuv
 gv+JXcL+0TGGQY0o5IQ15DJN/Yut1wkk7pH5f+6K9ApJmbSR6K6Z2D9fxrbtBNAE/JPL
 kkEU5l3qRWJJ5d71snjUeI561/miuNeg1mwV4ZPJFbB+3oXYUiumj0rgiVKQsUpFMlN3 ZQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf8wsgems-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:04:45 +0000
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CL4jMF006937;
 Fri, 12 Apr 2024 21:04:45 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf8wsgemq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:04:45 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CIAvdU021479; Fri, 12 Apr 2024 21:04:44 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xbjxmbxjh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:04:44 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CL4fL827460184
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 21:04:44 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AF6BF58066;
 Fri, 12 Apr 2024 21:04:41 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7E0CB58065;
 Fri, 12 Apr 2024 21:04:40 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 21:04:40 +0000 (GMT)
Message-ID: <d46845d5-925c-419b-beb9-add946c61248@linux.ibm.com>
Date: Fri, 12 Apr 2024 17:04:40 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 17/20] cryptodisk: wipe out the cached keys from
 protectors
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com, Fabian Vogt <fvogt@suse.com>
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-18-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-18-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: KirTMYh0Q726Z_qRZEizAoD5uZ5LCWLy
X-Proofpoint-GUID: clwpOndvcwCLhEUn87U3F_jYYJRhQkON
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_17,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 mlxlogscore=999
 phishscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0 impostorscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120151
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

CgpPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBbiBh
dHRhY2tlciBtYXkgaW5zZXJ0IGEgbWFsaWNpb3VzIGRpc2sgd2l0aCB0aGUgc2FtZSBjcnlwdG8g
VVVJRCBhbmQKPiB0cmljayBncnViMiB0byBtb3VudCB0aGUgZmFrZSByb290LiBFdmVuIHRob3Vn
aCB0aGUga2V5IGZyb20gdGhlIGtleQo+IHByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KPiB0aGUgYXR0YWNrZXIgY291
bGQgZHVtcCB0aGUgbWVtb3J5IHRvIHJldHJpZXZlIHRoZSBzZWNyZXQga2V5LiBUbyBkZWZlbmQK
PiBzdWNoIGF0dGFjaywgd2lwZSBvdXQgdGhlIGNhY2hlZCBrZXkgd2hlbiB3ZSBkb24ndCBuZWVk
IGl0Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgo+IENjOiBG
YWJpYW4gVm9ndCA8ZnZvZ3RAc3VzZS5jb20+CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8
c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCj4gLS0tCj4gICBncnViLWNvcmUvZGlzay9jcnlwdG9k
aXNrLmMgfCA2ICsrKysrLQo+ICAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMg
Yi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKPiBpbmRleCAwZGJmNjAxYzQuLjk0NTA3ZWM2
NSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKPiArKysgYi9ncnVi
LWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKPiBAQCAtMTM0OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5
cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBncnViX2NyeXB0b21vdW50X2FyZ3MgKmNh
cmdzKQo+ICAgICAgIHJldHVybjsKPiAgIAo+ICAgICBmb3IgKGkgPSAwOyBjYXJncy0+cHJvdGVj
dG9yc1tpXTsgaSsrKQo+IC0gICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSk7
Cj4gKyAgICB7Cj4gKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkKPiArCWdydWJf
bWVtc2V0IChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSwgMCwgY2FyZ3MtPmtleV9jYWNoZVtpXS5r
ZXlfbGVuKTsKPiArICAgICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSk7Cj4g
KyAgICB9Cj4gICAKPiAgICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKPiAgIH0KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
