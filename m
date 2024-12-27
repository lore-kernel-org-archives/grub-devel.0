Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53F95E7718B
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 15:05:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tRBtc-0005ze-Ea; Fri, 27 Dec 2024 10:05:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRBta-0005yI-6S
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:04:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRBtY-0007uL-HP
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:04:57 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BR3sUQH016241;
 Fri, 27 Dec 2024 15:04:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=2dAz3G
 u355UD0Mpu0K+wYkKcXikQ3edrN6QLFj5FZ68=; b=QVYLVRocfIatOl8fB8MHWA
 yzZwtIp7OpRqQg4ieynceAnbvnZ5BOvSxjs4rkD0Ly7J/Q+ahEL1RhkCluc2sk9l
 OZGzh93B2cuTN6b34K+2+nAJKBltf5tRaoyCQmB3gykJ1RAWINRNGUt81DTL4Yra
 6bVn2DVdjKriACYiWR31VynW2Mo2rBrDjQp0E+CBtUQ1s98FZcC2LXNbiHR5lZ0J
 WMtMkWS6jyUtkeUmGMlngz/Kh8bozV6OOqnZDp1bEsp2SpvTAOfKzXJdzt5kKAiB
 /cLhaZMduMfJO5/+9xwGzTjuSmr0x8ZWX/HKxeFys6x25dD6epF1k41AY6Sh3WbQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43smqgt20v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:04:51 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BRC4hvu020197;
 Fri, 27 Dec 2024 15:04:50 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43p8cypccc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:04:50 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BRF4nI05374466
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Dec 2024 15:04:49 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 59CC55805E;
 Fri, 27 Dec 2024 15:04:49 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9B1075805C;
 Fri, 27 Dec 2024 15:04:48 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 27 Dec 2024 15:04:48 +0000 (GMT)
Message-ID: <1d1d81e9-a01b-425d-bba5-f7cb44745632@linux.ibm.com>
Date: Fri, 27 Dec 2024 10:04:48 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 03/21] docs/grub: Document signing grub with an
 appended signature
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-4-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-4-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: dKl2CeX_2yEkothYlaBZu6fR4bXuJaTB
X-Proofpoint-ORIG-GUID: dKl2CeX_2yEkothYlaBZu6fR4bXuJaTB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 malwarescore=0 adultscore=0 clxscore=1011 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 mlxlogscore=999 priorityscore=1501
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412270127
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gRnJvbTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gU2lnbmluZyBncnViIGZvciBmaXJt
d2FyZSB0aGF0IHZlcmlmaWVzIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSBpcyBhCj4gYml0IGZpZGRs
eS4gSSBkb24ndCB3YW50IHBlb3BsZSB0byBoYXZlIHRvIGZpZ3VyZSBpdCBvdXQgZnJvbSBzY3Jh
dGNoCj4gc28gZG9jdW1lbnQgaXQgaGVyZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0
ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkg
PHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gICBkb2NzL2dydWIudGV4aSB8IDQyICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAgMSBmaWxlIGNoYW5n
ZWQsIDQyIGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9k
b2NzL2dydWIudGV4aQo+IGluZGV4IGMwN2Q1ZDBkYy4uNmU0ODMyOThkIDEwMDY0NAo+IC0tLSBh
L2RvY3MvZ3J1Yi50ZXhpCj4gKysrIGIvZG9jcy9ncnViLnRleGkKPiBAQCAtOTEzNSw2ICs5MTM1
LDQ4IEBAIGltYWdlIHdvcmtzIHVuZGVyIFVFRkkgc2VjdXJlIGJvb3QgYW5kIGNhbiBtYWludGFp
biB0aGUgc2VjdXJlLWJvb3QgY2hhaW4uIEl0Cj4gICB3aWxsIGFsc28gYmUgbmVjZXNzYXJ5IHRv
IGVucm9sIHRoZSBwdWJsaWMga2V5IHVzZWQgaW50byBhIHJlbGV2YW50IGZpcm13YXJlCj4gICBr
ZXkgZGF0YWJhc2UuCj4gICAKPiArQHNlY3Rpb24gU2lnbmluZyBHUlVCIHdpdGggYW4gYXBwZW5k
ZWQgc2lnbmF0dXJlCj4gKwo+ICtUaGUgQGZpbGV7Y29yZS5pbWd9IGl0c2VsZiBjYW4gYmUgc2ln
bmVkIHdpdGggYSBMaW51eCBrZXJuZWwgbW9kdWxlLXN0eWxlCj4gK2FwcGVuZGVkIHNpZ25hdHVy
ZS4KPiArCj4gK1RvIHN1cHBvcnQgSUVFRTEyNzUgcGxhdGZvcm1zIHdoZXJlIHRoZSBib290IGlt
YWdlIGlzIG9mdGVuIGxvYWRlZCBkaXJlY3RseQo+ICtmcm9tIGEgZGlzayBwYXJ0aXRpb24gcmF0
aGVyIHRoYW4gZnJvbSBhIGZpbGUgc3lzdGVtLCB0aGUgQGZpbGV7Y29yZS5pbWd9Cj4gK2NhbiBz
cGVjaWZ5IHRoZSBzaXplIGFuZCBsb2NhdGlvbiBvZiB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlIHdp
dGggYW4gRUxGCj4gK25vdGUgYWRkZWQgYnkgQGNvbW1hbmR7Z3J1Yi1pbnN0YWxsfS4KPiArCj4g
K0FuIGltYWdlIGNhbiBiZSBzaWduZWQgdGhpcyB3YXkgdXNpbmcgdGhlIEBjb21tYW5ke3NpZ24t
ZmlsZX0gY29tbWFuZCBmcm9tCj4gK3RoZSBMaW51eCBrZXJuZWw6Cj4gKwo+ICtAZXhhbXBsZQo+
ICtAZ3JvdXAKPiArIyBncnViLmtleSBpcyB5b3VyIHByaXZhdGUga2V5IGFuZCBjZXJ0aWZpY2F0
ZS5kZXIgaXMgeW91ciBwdWJsaWMga2V5Cj4gKwo+ICsjIERldGVybWluZSB0aGUgc2l6ZSBvZiB0
aGUgYXBwZW5kZWQgc2lnbmF0dXJlLiBJdCBkZXBlbmRzIG9uIHRoZSBzaWduaW5nCj4gKyMgY2Vy
dGlmaWNhdGUgYW5kIHRoZSBoYXNoIGFsZ29yaXRobQo+ICt0b3VjaCBlbXB0eQo+ICtzaWduLWZp
bGUgU0hBMjU2IGdydWIua2V5IGNlcnRpZmljYXRlLmRlciBlbXB0eSBlbXB0eS5zaWcKPiArU0lH
X1NJWkU9YHN0YXQgLWMgJyVzJyBlbXB0eS5zaWdgCj4gK3JtIGVtcHR5IGVtcHR5LnNpZwo+ICsK
PiArIyBCdWlsZCBhIGdydWIgaW1hZ2Ugd2l0aCAkU0lHX1NJWkUgcmVzZXJ2ZWQgZm9yIHRoZSBz
aWduYXR1cmUKPiArZ3J1Yi1pbnN0YWxsIC0tYXBwZW5kZWQtc2lnbmF0dXJlLXNpemUgJFNJR19T
SVpFIC0tbW9kdWxlcz0iLi4uIiAuLi4KPiArCj4gKyMgUmVwbGFjZSB0aGUgcmVzZXJ2ZWQgc2l6
ZSB3aXRoIGEgc2lnbmF0dXJlOgo+ICsjIGN1dCBvZmYgdGhlIGxhc3QgJFNJR19TSVpFIGJ5dGVz
IHdpdGggdHJ1bmNhdGUncyBtaW51cyBtb2RpZmllcgo+ICt0cnVuY2F0ZSAtcyAtJFNJR19TSVpF
IC9ib290L2dydWIvcG93ZXJwYy1pZWVlMTI3NS9jb3JlLmVsZiBjb3JlLmVsZi51bnNpZ25lZAo+
ICsjIHNpZ24gdGhlIHRyaW1tZWQgZmlsZSB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZSwgcmVz
dG9yaW5nIHRoZSBjb3JyZWN0IHNpemUKPiArc2lnbi1maWxlIFNIQTI1NiBncnViLmtleSBjZXJ0
aWZpY2F0ZS5kZXIgY29yZS5lbGYudW5zaWduZWQgY29yZS5lbGYuc2lnbmVkCj4gKwo+ICsjIERv
bid0IGZvcmdldCB0byBpbnN0YWxsIHRoZSBzaWduZWQgaW1hZ2UgYXMgcmVxdWlyZWQKPiArIyAo
ZS5nLiBvbiBwb3dlcnBjLWllZWUxMjc1LCB0byB0aGUgUFJlUCBwYXJ0aXRpb24pCj4gK0BlbmQg
Z3JvdXAKPiArQGVuZCBleGFtcGxlCj4gKwo+ICtBcyB3aXRoIFVFRkkgc2VjdXJlIGJvb3QsIGl0
IGlzIG5lY2Vzc2FyeSB0byBidWlsZCBpbiB0aGUgcmVxdWlyZWQgbW9kdWxlcywKCnRvIGJ1aWxk
LWluICg/KQoKPiArb3Igc2lnbiB0aGVtIHNlcGFyYXRlbHkuCj4gKwo+ICsKPiAgIEBub2RlIFBs
YXRmb3JtIGxpbWl0YXRpb25zCj4gICBAY2hhcHRlciBQbGF0Zm9ybSBsaW1pdGF0aW9ucwo+ICAg
CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
