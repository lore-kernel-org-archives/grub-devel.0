Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4E096C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 21:14:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvODm-00053L-TG; Fri, 12 Apr 2024 17:14:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvODg-00051Y-Pc
 for grub-devel@gnu.org; Fri, 12 Apr 2024 17:14:00 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvODe-0002PW-2R
 for grub-devel@gnu.org; Fri, 12 Apr 2024 17:14:00 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CGvX8O007554; Fri, 12 Apr 2024 21:13:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=VXs1tbBCYpb2trKXUq9VBltj25bW9g9z5xGDgJD+v1A=;
 b=rOS9gBX1Pk4p7gwO2M1RjZ4K+ivnYFqPWD6iBgT+5HVXYeQXM+iZIGWTtqzXoW19646r
 7ULXm1UsG/S8ZNkLbnqFVOzA8+fdzZA0TPhy1jcihsodlMzcUbiCk/TBuPp+ydQucJeC
 0xN24gE5yn8yRA1y3EydPy9hg0n7MCZ8HuxSxCRfxuVvI7JrtUt3ZQtHruSke8RhaXr4
 1FJG7OEfqcYN8FVTGqvIbwKz44VywOHU2XUZV9KROLVPnDzHM1aWIG38zn/YmXNBjYf1
 wCJW/BZPCze7rQWbcimm38CkdygiXHHs3fM+I6VZonzupqN8DiYnomQSTe5LpXnyiG+T 6Q== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf8wsgf1d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:13:55 +0000
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CLDsKm018184;
 Fri, 12 Apr 2024 21:13:54 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf8wsgf1b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:13:54 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CJh3p4019092; Fri, 12 Apr 2024 21:13:53 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xbh40vee7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:13:53 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CLDpmR49349244
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 21:13:53 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 48D735804B;
 Fri, 12 Apr 2024 21:13:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8C42158055;
 Fri, 12 Apr 2024 21:13:49 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 21:13:49 +0000 (GMT)
Message-ID: <222d9b40-3eb3-4a38-89d4-0f0f5f10a734@linux.ibm.com>
Date: Fri, 12 Apr 2024 17:13:49 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 16/20] cryptodisk: Fallback to passphrase
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-17-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-17-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: aZ7G22g0_-p1ITrQTSDWeGfjV6UxcWVd
X-Proofpoint-GUID: QidLT43fY_oYxFvUeI37b6PxurotgJi2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_17,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 mlxlogscore=999
 phishscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0 impostorscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120152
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

CgpPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBGcm9t
OiBQYXRyaWNrIENvbHAgPHBhdHJpY2suY29scEBvcmFjbGUuY29tPgo+IAo+IElmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCj4gdG8gYXNraW5nIGZvciB0aGUgcGFzc3BocmFzZS4gSG93ZXZlciwgYW4gZXJyb3Igd2Fz
IHNldCBpbmRpY2F0aW5nIHRoYXQKPiB0aGUgcHJvdGVjdG9yKHMpIGZhaWxlZC4gTGF0ZXIgY29k
ZSAoZS5nLiwgTFVLUyBjb2RlKSBmYWlscyBhcwo+IGBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQ
cmludCB0aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCgpUaG91Z2ggeW91IGFy
ZSByZXNldHRpbmcgZ3J1Yl9lcnJubyBub3cgc28gdGhhdCBMVUtTIGNvZGUgdGhlbiBkb2VzIG5v
dCAKZmFpbCB1bm5lY2Vzc2FyaWx5PyBJdCdzIG5vdCBxdWl0ZSBjbGVhciB3aGF0IHRoZSBhYm92
ZSB3YW50cyB0byBjb252ZXkuCgo+IHByb2NlZWRpbmcgd2l0aCB0aGUgcGFzc3BocmFzZS4KCgo+
IAo+IFNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9yYWNsZS5jb20+
Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gICBncnVi
LWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA3ICsrKysrKy0KPiAgIDEgZmlsZSBjaGFuZ2VkLCA2
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gaW5kZXgg
MGNhMWE1YzRkLi4wZGJmNjAxYzQgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRv
ZGlzay5jCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCj4gQEAgLTExOTEsMTEg
KzExOTEsMTYgQEAgZ3J1Yl9jcnlwdG9kaXNrX3NjYW5fZGV2aWNlX3JlYWwgKGNvbnN0IGNoYXIg
Km5hbWUsCj4gICAJCSAgc291cmNlLT5uYW1lLCBzb3VyY2UtPnBhcnRpdGlvbiAhPSBOVUxMID8g
IiwiIDogIiIsCj4gICAJCSAgcGFydCAhPSBOVUxMID8gcGFydCA6IE5fKCJVTktOT1dOIiksIGRl
di0+dXVpZCk7Cj4gICAgICAgICBncnViX2ZyZWUgKHBhcnQpOwo+IC0gICAgICBnb3RvIGVycm9y
Owo+ICAgICAgIH0KPiAgIAo+ICAgICBpZiAoIWNhcmdzLT5rZXlfbGVuKQo+ICAgICAgIHsKPiAr
ICAgICAgaWYgKGdydWJfZXJybm8pCj4gKwl7Cj4gKwkgIGdydWJfcHJpbnRfZXJyb3IgKCk7Cj4g
KwkgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwo+ICsJfQo+ICsKPiAgICAgICAgIC8qIEdl
dCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8KPiAgICAg
ICAgIGFza3Bhc3MgPSAxOwo+ICAgICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1l
IChzb3VyY2UtPnBhcnRpdGlvbik7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
