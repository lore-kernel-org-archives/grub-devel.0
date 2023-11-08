Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04928C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 17:52:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0mj1-0007Z2-3r; Wed, 08 Nov 2023 12:52:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r0miz-0007Yt-25
 for grub-devel@gnu.org; Wed, 08 Nov 2023 12:52:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r0miw-0003T9-QZ
 for grub-devel@gnu.org; Wed, 08 Nov 2023 12:52:20 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8Hdibl021621; Wed, 8 Nov 2023 17:52:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=lkEzr6c13PSJ61+TgJ5vvxl7thGGxhaF1H3KUIGQlzQ=;
 b=C7R39b5cV1KxV2RqioB9Xk6cf6kqP43DniOXmLUE1FphCCsex1qCao49L1HUjhONYh31
 /ytu3lMLe9gf93TmjcXfVJzYO+flQrv8wjQMn/KnoxdAqOf+69zlG0nR/nrnMy10PSBE
 5PtdPAd9Ggt1mny5QdTBA06LgneD4wamYOQ14IPaT2a50jT2k85I0Z5KoSw1JVJKROI7
 yWq9BL1UgA3uDfHMx2URsF5LwL1zFm/zB5SDlekxEPvq153TKUofwJjJFjO8yk04mXD8
 LVPUm37bbWtLQq+XKN2XUw/57IqGd/rvOnIRkYjMvYCzJJzdaIEri/o1x1khtAXLn6f8 ow== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u8ex10g74-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 08 Nov 2023 17:52:11 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8GWpsv019231; Wed, 8 Nov 2023 17:52:11 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w23xgug-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 08 Nov 2023 17:52:11 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3A8Hq6kV19792546
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 8 Nov 2023 17:52:06 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 182D858067;
 Wed,  8 Nov 2023 17:52:06 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 79FCC58056;
 Wed,  8 Nov 2023 17:52:05 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Wed,  8 Nov 2023 17:52:05 +0000 (GMT)
Message-ID: <8d4994f2-ceb9-4bef-aead-e623ff44b250@linux.ibm.com>
Date: Wed, 8 Nov 2023 12:52:04 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/9] kern/ieee1275/init: ppc64: Check early for
 sufficiently large chunk
Content-Language: en-US
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Hari Bathini <hbathini@linux.ibm.com>,
 Pavithra Prakash <pavrampu@in.ibm.com>, Michael Ellerman
 <mpe@ellerman.id.au>, Carolyn Scherrer <cpscherr@us.ibm.com>,
 Mahesh Salgaonkar <mahesh@linux.ibm.com>,
 Sourabh Jain <sourabhjain@linux.ibm.com>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231031175031.370824-5-stefanb@linux.ibm.com>
 <20231108161114.ftj2t4ktbielhdod@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231108161114.ftj2t4ktbielhdod@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 9VKmMhQhaOh7zpFykhNFPdlCKQwtTU6N
X-Proofpoint-ORIG-GUID: 9VKmMhQhaOh7zpFykhNFPdlCKQwtTU6N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-08_06,2023-11-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 spamscore=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 mlxlogscore=771
 bulkscore=0 impostorscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2311060000 definitions=main-2311080147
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

CgpPbiAxMS84LzIzIDExOjExLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gVHVlLCBPY3QgMzEs
IDIwMjMgYXQgMDE6NTA6MjZQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4gSWYgYSBz
aW5nbGUgbWVtb3J5IGJsb2NrIGlzIHJlcXVlc3RlZCAoR1JVQl9NTV9BRERfUkVHSU9OX0NPTlNF
Q1VUSVZFKQo+PiB0aGVuIGNoZWNrIGVhcmx5IG9uIHdoZXRoZXIgdGhlIGdpdmVuIGJsb2NrIGZy
b20gdGhlIG1lbW9yeSBtYXAgaXMKPj4gYmlnIGVub3VnaCB0byBzYXRpc2Z5IHRoZSByZXF1ZXN0
Lgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5j
b20+Cj4+IENjOiBIYXJpIEJhdGhpbmkgPGhiYXRoaW5pQGxpbnV4LmlibS5jb20+Cj4+IENjOiBQ
YXZpdGhyYSBQcmFrYXNoIDxwYXZyYW1wdUBpbi5pYm0uY29tPgo+PiBDYzogTWljaGFlbCBFbGxl
cm1hbiA8bXBlQGVsbGVybWFuLmlkLmF1Pgo+PiBDYzogQ2Fyb2x5biBTY2hlcnJlciA8Y3BzY2hl
cnJAdXMuaWJtLmNvbT4KPj4gQ2M6IE1haGVzaCBTYWxnYW9ua2FyIDxtYWhlc2hAbGludXguaWJt
LmNvbT4KPj4gQ2M6IFNvdXJhYmggSmFpbiA8c291cmFiaGphaW5AbGludXguaWJtLmNvbT4KPj4g
LS0tCj4+ICAgZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgNCArKysrCj4+ICAgMSBm
aWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4+
IGluZGV4IGUwOWRiNDE5Mi4uYTBjZTlkNTVlIDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9pbml0LmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5j
Cj4+IEBAIC0zMjgsNiArMzI4LDEwIEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRk
ciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAo+PiAgICAgaWYg
KHR5cGUgIT0gR1JVQl9NRU1PUllfQVZBSUxBQkxFKQo+PiAgICAgICByZXR1cm4gMDsKPj4KPj4g
KyAgLyogSWYgYSBzcGVjaWZpYyBzaXplIHdhcyByZXF1ZXN0ZWQ6IGlzIHRoaXMgY2h1bmsgYmln
IGVub3VnaD8gKi8KPj4gKyAgaWYgKHJjci0+ZmxhZ3MgJiBHUlVCX01NX0FERF9SRUdJT05fQ09O
U0VDVVRJVkUgJiYgbGVuIDwgcmNyLT50b3RhbCkKPj4gKyAgICByZXR1cm4gMDsKPiAKPiBEbyB3
ZSByZWFsbHkgbmVlZCB0aGF0PyBTYW1lIGNoZWNrIGlzIGEgZmV3IGxpbmVzIGJlbG93LiBJZiB3
ZSBuZWVkIGJvdGgKPiBjaGVja3MgdGhlIGNvbW1pdCBtZXNzYWdlIHNob3VsZCBleHBsYWluIHdo
eS4gQW5kIEkgd291bGQgYWRkIGNvbW1lbnRzCj4gYmVmb3JlIGlmcyBleHBsYWluaW5nIHdoYXQg
dGhleSBkbyBhbmQgd2h5IHRoZXkgYXJlIG5lZWRlZC9kaWZmZXJlbnQvLi4uCgpJIGNvdWxkIGRy
b3AgdGhpcyBvbmUuIEl0J3MgYW4gb3B0aW1pemF0aW9uIHRvIG5vdCBldmVuIGxvb2sgYXQgYSBm
cmVlIAptZW1vcnkgY2h1bmsgaWYgaXQncyB0b28gc21hbGwgdG8gZnVsZmlsbCB0aGUgcmVxdWVz
dCBqdXN0IHRvIGJlZ2luIAp3aXRoLiBUaGUgY2hlY2sgbGF0ZXIgb24gd2lsbCBjYXRjaCBpdCB0
aGVuIGFzIHdlbGwuCgogICBTdGVmYW4KCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
