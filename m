Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71A47C4332F
	for <grub-devel@archiver.kernel.org>; Fri, 10 Nov 2023 14:24:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r1SQI-00013l-HK; Fri, 10 Nov 2023 09:23:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SQB-00010f-Rm
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:23:44 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r1SQ9-0003em-Mr
 for grub-devel@gnu.org; Fri, 10 Nov 2023 09:23:43 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AAEKdVR024865; Fri, 10 Nov 2023 14:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=jS6hdCMIQqvlqFfPly3n3JkN4Y7WYQZri9XRrjXUBoQ=;
 b=e13tSS0CJuT8JKlEcbuvpUvzCQVri1YETCm97bUsO9mEpTvYjbAFhYHgKjYun2QDUUcJ
 +B87WKaYbaVPrNCFwwkogrXi9/FYg0/6eTG9YQCqE/1U2CFvPPQuAtWby6ceC4SLOXGm
 3zC5JqAORqgoUBDYse0EpspeIPSw8YTi6AIx3d+sO29qJtOA6qSEZEUhaVo4WUWATVP0
 IaC0+OMJckNf+3unRMNtUKUAGdrsuHt3WaDifH3si2b82zjejZqjW6WSAlWsc8s0mAop
 mS03DrjWamTYNi0fkxrEoH3HT744JNCDHAjXFi3HVz5+GnAth0TKa8M4r60StalT+Xxq VA== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u9p3105ps-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:23:37 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AADlKHF003529; Fri, 10 Nov 2023 14:23:36 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w22bbnx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 Nov 2023 14:23:36 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AAENYCt49218000
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 Nov 2023 14:23:34 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9B80858056;
 Fri, 10 Nov 2023 14:23:34 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2138258052;
 Fri, 10 Nov 2023 14:23:34 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 10 Nov 2023 14:23:34 +0000 (GMT)
Message-ID: <c685dd2e-6129-45ee-b82f-d110dc0a2d3c@linux.ibm.com>
Date: Fri, 10 Nov 2023 09:23:33 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/9] kern/ieee1275/init: ppc64: Add support for alignment
 requirements
Content-Language: en-US
To: Hari Bathini <hbathini@linux.ibm.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, Pavithra Prakash <pavrampu@in.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Carolyn Scherrer
 <cpscherr@us.ibm.com>, Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-6-stefanb@linux.ibm.com>
 <35aaf2cb-cd55-9cac-30c3-5e53778b0c42@linux.ibm.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <35aaf2cb-cd55-9cac-30c3-5e53778b0c42@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: fAZq16fWC6utSSEisrgFsqUpFYuF9AW-
X-Proofpoint-ORIG-GUID: fAZq16fWC6utSSEisrgFsqUpFYuF9AW-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-10_11,2023-11-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 mlxlogscore=999
 priorityscore=1501 impostorscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 spamscore=0 mlxscore=0 clxscore=1015 suspectscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311100119
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

CgpPbiAxMS8xMC8yMyAwODowOSwgSGFyaSBCYXRoaW5pIHdyb3RlOgo+IAo+IAo+IE9uIDMxLzEw
LzIzIDExOjIwIHBtLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+PiBBZGQgc3VwcG9ydCBmb3IgbWVt
b3J5IGFsaWdubWVudCByZXF1aXJlbWVudHMgYW5kIGFkanVzdCBhIGNhbmRpZGF0ZQo+PiBhZGRy
ZXNzIHRvIGl0IGJlZm9yZSBjaGVja2luZyB3aGV0aGVyIHRoZSBibG9jayBpcyBsYXJnZSBlbm91
Z2guIFRoaXMKPj4gbXVzdCBiZSBkb25lIGluIHRoaXMgb3JkZXIgc2luY2UgdGhlIGFsaWdubWVu
dCBhZGp1c3RtZW50IGNhbiBtYWtlIGEKPj4gYmxvY2sgc21hbGxlciB0aGFuIHdoYXQgd2FzIHJl
cXVlc3RlZC4KPj4KPj4gTm9uZSBvZiB0aGUgY3VycmVudCBjYWxsZXJzIGhhcyBtZW1vcnkgYWxp
Z25tZW50IHJlcXVpcmVtZW50cyBidXQgdGhlCj4+IGllZWUxMjc1IGxvYWRlciBmb3Iga2VybmVs
IGFuZCBpbml0cmQgd2lsbCB1c2UgaXQgdG8gY29udmV5IHRoZW0uCj4+Cj4+IFNpZ25lZC1vZmYt
Ynk6IHN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPj4gQ2M6IEhhcmkgQmF0
aGluaSA8aGJhdGhpbmlAbGludXguaWJtLmNvbT4KPj4gQ2M6IFBhdml0aHJhIFByYWthc2ggPHBh
dnJhbXB1QGluLmlibS5jb20+Cj4+IENjOiBNaWNoYWVsIEVsbGVybWFuIDxtcGVAZWxsZXJtYW4u
aWQuYXU+Cj4+IENjOiBDYXJvbHluIFNjaGVycmVyIDxjcHNjaGVyckB1cy5pYm0uY29tPgo+PiBD
YzogTWFoZXNoIFNhbGdhb25rYXIgPG1haGVzaEBsaW51eC5pYm0uY29tPgo+PiBDYzogU291cmFi
aCBKYWluIDxzb3VyYWJoamFpbkBsaW51eC5pYm0uY29tPgo+PiAtLS0KPj4gwqAgZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jwqDCoMKgwqDCoMKgwqAgfCAxNCArKysrKysrKysrKysrKwo+
PiDCoCBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oIHzCoCAxICsKPj4gwqAg
MiBmaWxlcyBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspCj4+Cj4+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgCj4+IGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCj4+IGluZGV4IGEwY2U5ZDU1ZS4uNTQyYTRjNTk1IDEwMDY0NAo+PiAtLS0gYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvaW5pdC5jCj4+IEBAIC01MDYsNiArNTA2LDIwIEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWlu
dDY0X3QgYWRkciwgZ3J1Yl91aW50NjRfdCAKPj4gbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlw
ZSwKPj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfQo+PiDCoMKgwqDCoMKgwqDCoMKgwqAg
fQo+PiDCoMKgwqDCoMKgIH0KPj4gKwo+PiArwqAgLyogSG9ub3IgYWxpZ25tZW50IHJlc3RyaWN0
aW9ucyBvbiBjYW5kaWRhdGUgYWRkciAqLwo+PiArwqAgaWYgKHJjci0+YWxpZ24pCj4+ICvCoMKg
wqAgewo+PiArwqDCoMKgwqDCoCBncnViX3VpbnQ2NF90IGFsaWduX2FkZHIgPSBBTElHTl9VUCAo
YWRkciwgcmNyLT5hbGlnbik7Cj4+ICvCoMKgwqDCoMKgIGdydWJfdWludDY0X3QgZCA9IGFsaWdu
X2FkZHIgLSBhZGRyOwo+PiArCj4+ICvCoMKgwqDCoMKgIGlmIChkID4gbGVuKQo+PiArwqDCoMKg
wqDCoMKgwqAgcmV0dXJuIDA7Cj4+ICsKPiAKPj4gK8KgwqDCoMKgwqAgbGVuIC09IGQ7Cj4gCj4g
Q3VyaW91cy4uIElzICdsZW4nIGhlcmUgbGVuZ3RoIG9mIHRoZSByZWdpb24gb3IgdGhlIGNsYWlt
IHJlcXVlc3Qgc2l6ZT8KCmxlbiBpcyB0aGUgbGVuZ3RoIG9mIHRoZSByZXF1ZXN0ZWQgc2l6ZSBv
ZiBhIG1lbW9yeSByZWdpb24KCj4gSWYgbGF0dGVyLCB3aHkgc2hvdWxkICdsZW4nIGhhdmUgYW55
IGltcGFjdCBoZXJlPz8KPiAKPiBUaGFua3MKPiBIYXJpCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
