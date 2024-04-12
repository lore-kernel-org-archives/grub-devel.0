Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5195DC4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 17:30:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvKjR-0001Eg-Nt; Fri, 12 Apr 2024 13:30:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvKjO-00016v-Vf
 for grub-devel@gnu.org; Fri, 12 Apr 2024 13:30:30 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvKjL-0003jx-Lx
 for grub-devel@gnu.org; Fri, 12 Apr 2024 13:30:30 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CHUK1l006151; Fri, 12 Apr 2024 17:30:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=fUjoSAWguL+quddu/VS+xo0ZBm1ktoO3uecZXbxif/Y=;
 b=jMLknoYqcBxee3jM7oU6An8od6hNKaUB4kSkVdh2ldoOYlXERxWCZ1ofa6VOpEBNjbHv
 pA0vTd8sdRWjZFvTXjzGvUdgfM86whnXggZVBTTiL7IK17wxU178mPD41WstSjMAdqYD
 qDVLghK3KSraz2TYEO44fbXk1g9L5EZN0RrmC93i8h5Cj1M7Zyj0bXwP+y7lGxsayrMO
 UjnYzBmvpmG2HrgO7QwCZlaLVxQ+35v+krG9tpDNWB1CNoZWW8/EaZOBShLFDm8JXDvt
 O83kUCeXKgr1/AgROuNVX+ZWYIKmsSiZF8La4zkX8+DzvF0lN1JiamUjmOkYtsn8Mom6 xQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf90fg1r3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 17:30:22 +0000
Received: from m0356517.ppops.net (m0356517.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CHULAZ006195;
 Fri, 12 Apr 2024 17:30:21 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf90fg1p3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 17:30:21 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CHDo30019089; Fri, 12 Apr 2024 17:25:58 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xbh40ubtt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 17:25:58 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CHPuUl49611054
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 17:25:58 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EDFB958059;
 Fri, 12 Apr 2024 17:25:55 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6BF9C5804B;
 Fri, 12 Apr 2024 17:25:54 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 17:25:54 +0000 (GMT)
Message-ID: <c07b3802-8a32-42dc-9484-7f18b7bc4433@linux.ibm.com>
Date: Fri, 12 Apr 2024 13:25:53 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 09/20] key_protector: Add key protectors framework
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com,
 Vladimir Serbinenko <phcoder@gmail.com>
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-10-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-10-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: jlLHP-vjIDu22xhjD6maMEHWqJJCeY4U
X-Proofpoint-ORIG-GUID: dU1e8W1xyD7JXWWdb4kGfdwL9fQYWPdT
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_14,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0
 lowpriorityscore=0 malwarescore=0 bulkscore=0 mlxlogscore=999 phishscore=0
 mlxscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2404010000
 definitions=main-2404120128
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
OiBIZXJuYW4gR2F0dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiAKPiBBIGtleSBw
cm90ZWN0b3IgZW5jYXBzdWxhdGVzIGZ1bmN0aW9uYWxpdHkgdG8gcmV0cmlldmUgYW4gdW5sb2Nr
aW5nIGtleQo+IGZvciBhIGZ1bGx5LWVuY3J5cHRlZCBkaXNrIGZyb20gYSBzcGVjaWZpYyBzb3Vy
Y2UuIEEga2V5IHByb3RlY3Rvcgo+IG1vZHVsZSByZWdpc3RlcnMgaXRzZWxmIHdpdGggdGhlIGtl
eSBwcm90ZWN0b3JzIGZyYW1ld29yayB3aGVuIGl0IGlzCj4gbG9hZGVkIGFuZCB1bnJlZ2lzdGVy
cyB3aGVuIHVubG9hZGVkLiBBZGRpdGlvbmFsbHksIGEga2V5IHByb3RlY3RvciBtYXkKPiBhY2Nl
cHQgcGFyYW1ldGVycyB0aGF0IGRlc2NyaWJlIGhvdyBpdCBzaG91bGQgb3BlcmF0ZS4KPiAKPiBU
aGUga2V5IHByb3RlY3RvcnMgZnJhbWV3b3JrLCBiZXNpZGVzIG9mZmVyaW5nIHJlZ2lzdHJhdGlv
biBhbmQKPiB1bnJlZ2lzdHJhdGlvbiBmdW5jdGlvbnMsIGFsc28gb2ZmZXJzIGEgb25lLXN0b3Ag
cm91dGluZSBmb3IgZmluZGluZyBhbmQKPiBpbnZva2luZyBhIGtleSBwcm90ZWN0b3IgYnkgbmFt
ZS4gSWYgYSBrZXkgcHJvdGVjdG9yIHdpdGggdGhlIHNwZWNpZmllZAo+IG5hbWUgZXhpc3RzIGFu
ZCBpZiBhbiB1bmxvY2tpbmcga2V5IGlzIHN1Y2Nlc3NmdWxseSByZXRyaWV2ZWQgYnkgaXQsIHRo
ZQo+IGZ1bmN0aW9uIHJldHVybnMgdG8gdGhlIGNhbGxlciB0aGUgcmV0cmlldmVkIGtleSBhbmQg
aXRzIGxlbmd0aC4KPiAKPiBDYzogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5j
b20+Cj4gU2lnbmVkLW9mZi1ieTogSGVybmFuIEdhdHRhIDxoZWdhdHRhQGxpbnV4Lm1pY3Jvc29m
dC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4g
ICBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgICAgfCAgMSArCj4gICBncnViLWNvcmUvTWFr
ZWZpbGUuY29yZS5kZWYgICAgfCAgNSArKysKPiAgIGdydWItY29yZS9kaXNrL2tleV9wcm90ZWN0
b3IuYyB8IDc4ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgIGluY2x1ZGUv
Z3J1Yi9rZXlfcHJvdGVjdG9yLmggICB8IDQ2ICsrKysrKysrKysrKysrKysrKysrCj4gICA0IGZp
bGVzIGNoYW5nZWQsIDEzMCBpbnNlcnRpb25zKCspCj4gICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1
Yi1jb3JlL2Rpc2sva2V5X3Byb3RlY3Rvci5jCj4gICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9ncnViL2tleV9wcm90ZWN0b3IuaAo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZp
bGUuYW0gYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0KPiBpbmRleCBmMTg1NTBjMWMuLjlkM2Q1ZjUx
OSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuYW0KPiArKysgYi9ncnViLWNvcmUv
TWFrZWZpbGUuYW0KPiBAQCAtOTAsNiArOTAsNyBAQCBlbmRpZgo+ICAgS0VSTkVMX0hFQURFUl9G
SUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9tbS5oCj4gICBLRVJORUxfSEVBREVS
X0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL3BhcnNlci5oCj4gICBLRVJORUxf
SEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL3BhcnRpdGlvbi5oCj4g
K0tFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9pbmNsdWRlL2dydWIva2V5X3By
b3RlY3Rvci5oCj4gICBLRVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVk
ZS9ncnViL3N0YWNrX3Byb3RlY3Rvci5oCj4gICBLRVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9w
X3NyY2RpcikvaW5jbHVkZS9ncnViL3Rlcm0uaAo+ICAgS0VSTkVMX0hFQURFUl9GSUxFUyArPSAk
KHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi90aW1lLmgKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gaW5kZXgg
ZmUyYTJkYTkwLi4yZDY4NzFlN2MgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmCj4gKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gQEAgLTEyNzgsNiAr
MTI3OCwxMSBAQCBtb2R1bGUgPSB7Cj4gICAgIGNvbW1vbiA9IGRpc2svcmFpZDZfcmVjb3Zlci5j
Owo+ICAgfTsKPiAgIAo+ICttb2R1bGUgPSB7Cj4gKyAgbmFtZSA9IGtleV9wcm90ZWN0b3I7Cj4g
KyAgY29tbW9uID0gZGlzay9rZXlfcHJvdGVjdG9yLmM7Cj4gK307Cj4gKwo+ICAgbW9kdWxlID0g
ewo+ICAgICBuYW1lID0gc2NzaTsKPiAgICAgY29tbW9uID0gZGlzay9zY3NpLmM7Cj4gZGlmZiAt
LWdpdCBhL2dydWItY29yZS9kaXNrL2tleV9wcm90ZWN0b3IuYyBiL2dydWItY29yZS9kaXNrL2tl
eV9wcm90ZWN0b3IuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi4z
MWRlNzk4ZDYKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2Rpc2sva2V5X3Byb3Rl
Y3Rvci5jCj4gQEAgLTAsMCArMSw3OCBAQAo+ICsvKgo+ICsgKiAgR1JVQiAgLS0gIEdSYW5kIFVu
aWZpZWQgQm9vdGxvYWRlcgo+ICsgKiAgQ29weXJpZ2h0IChDKSAyMDIyIE1pY3Jvc29mdCBDb3Jw
b3JhdGlvbgo+ICsgKgo+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+ICsgKiAgdGhlIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwg
b3IKPiArICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4gKyAqCj4gKyAq
ICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWws
Cj4gKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGll
ZCB3YXJyYW50eSBvZgo+ICsgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFS
VElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQo+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgZm9yIG1vcmUgZGV0YWlscy4KPiArICoKPiArICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZl
ZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCj4gKyAqICBhbG9uZyB3
aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4g
KyAqLwo+ICsKPiArI2luY2x1ZGUgPGdydWIvZGwuaD4KPiArI2luY2x1ZGUgPGdydWIvbGlzdC5o
Pgo+ICsjaW5jbHVkZSA8Z3J1Yi9taXNjLmg+Cj4gKyNpbmNsdWRlIDxncnViL21tLmg+Cj4gKyNp
bmNsdWRlIDxncnViL2tleV9wcm90ZWN0b3IuaD4KPiArCj4gK0dSVUJfTU9EX0xJQ0VOU0UgKCJH
UEx2MysiKTsKPiArCj4gK3N0cnVjdCBncnViX2tleV9wcm90ZWN0b3IgKmdydWJfa2V5X3Byb3Rl
Y3RvcnMgPSBOVUxMOwo+ICsKPiArZ3J1Yl9lcnJfdAo+ICtncnViX2tleV9wcm90ZWN0b3JfcmVn
aXN0ZXIgKHN0cnVjdCBncnViX2tleV9wcm90ZWN0b3IgKnByb3RlY3RvcikKPiArewo+ICsgIGlm
IChwcm90ZWN0b3IgPT0gTlVMTCB8fCBwcm90ZWN0b3ItPm5hbWUgPT0gTlVMTCB8fCBncnViX3N0
cmxlbihwcm90ZWN0b3ItPm5hbWUpID09IDApCgpmb3Jnb3Qgc3BhY2U6IGdydWJfc3RybGVuICgu
Li4pCgo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiArCj4gKyAgaWYgKGdy
dWJfa2V5X3Byb3RlY3RvcnMgJiYKPiArICAgICAgZ3J1Yl9uYW1lZF9saXN0X2ZpbmQgKEdSVUJf
QVNfTkFNRURfTElTVCAoZ3J1Yl9rZXlfcHJvdGVjdG9ycyksCj4gKwkJCSAgICBwcm90ZWN0b3It
Pm5hbWUpKQo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiArCj4gKyAgZ3J1
Yl9saXN0X3B1c2ggKEdSVUJfQVNfTElTVF9QICgmZ3J1Yl9rZXlfcHJvdGVjdG9ycyksCj4gKwkJ
ICBHUlVCX0FTX0xJU1QgKHByb3RlY3RvcikpOwo+ICsKPiArICByZXR1cm4gR1JVQl9FUlJfTk9O
RTsKPiArfQo+ICsKPiArZ3J1Yl9lcnJfdAo+ICtncnViX2tleV9wcm90ZWN0b3JfdW5yZWdpc3Rl
ciAoc3RydWN0IGdydWJfa2V5X3Byb3RlY3RvciAqcHJvdGVjdG9yKQo+ICt7Cj4gKyAgaWYgKHBy
b3RlY3RvciA9PSBOVUxMKQo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiAr
Cj4gKyAgZ3J1Yl9saXN0X3JlbW92ZSAoR1JVQl9BU19MSVNUIChwcm90ZWN0b3IpKTsKPiArCj4g
KyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30KPiArCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl9r
ZXlfcHJvdGVjdG9yX3JlY292ZXJfa2V5IChjb25zdCBjaGFyICpwcm90ZWN0b3IsIGdydWJfdWlu
dDhfdCAqKmtleSwKPiArCQkJCWdydWJfc2l6ZV90ICprZXlfc2l6ZSkKPiArewo+ICsgIHN0cnVj
dCBncnViX2tleV9wcm90ZWN0b3IgKmtwID0gTlVMTDsKPiArCj4gKyAgaWYgKGdydWJfa2V5X3By
b3RlY3RvcnMgPT0gTlVMTCkKPiArICAgIHJldHVybiBHUlVCX0VSUl9PVVRfT0ZfUkFOR0U7Cj4g
Kwo+ICsgIGlmIChwcm90ZWN0b3IgPT0gTlVMTCB8fCBncnViX3N0cmxlbiAocHJvdGVjdG9yKSA9
PSAwKQo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiArCj4gKyAga3AgPSBn
cnViX25hbWVkX2xpc3RfZmluZCAoR1JVQl9BU19OQU1FRF9MSVNUIChncnViX2tleV9wcm90ZWN0
b3JzKSwKPiArCQkJICAgICBwcm90ZWN0b3IpOwo+ICsgIGlmIChrcCA9PSBOVUxMKQo+ICsgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwKPiArCQkgICAgICAgTl8o
IkEga2V5IHByb3RlY3RvciB3aXRoIG5hbWUgJyVzJyBjb3VsZCBub3QgYmUgZm91bmQuICIKPiAr
CQkJICAiSXMgdGhlIG5hbWUgc3BlbGxlZCBjb3JyZWN0bHkgYW5kIGlzIHRoZSAiCj4gKwkJCSAg
ImNvcnJlc3BvbmRpbmcgbW9kdWxlIGxvYWRlZD8iKSwgcHJvdGVjdG9yKTsKPiArCj4gKyAgcmV0
dXJuIGtwLT5yZWNvdmVyX2tleSAoa2V5LCBrZXlfc2l6ZSk7Cj4gK30KPiBkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2tleV9wcm90ZWN0b3IuaCBiL2luY2x1ZGUvZ3J1Yi9rZXlfcHJvdGVjdG9y
LmgKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMC4uNmU2YTZmYjI0Cj4g
LS0tIC9kZXYvbnVsbAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9rZXlfcHJvdGVjdG9yLmgKPiBAQCAt
MCwwICsxLDQ2IEBACj4gKy8qCj4gKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9h
ZGVyCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMjIgTWljcm9zb2Z0IENvcnBvcmF0aW9uCj4gKyAq
Cj4gKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFu
ZC9vciBtb2RpZnkKPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwg
UHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgo+ICsgKiAgKGF0
IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiArICoKPiArICogIEdSVUIgaXMgZGlz
dHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKPiArICogIGJ1dCBX
SVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9m
Cj4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBP
U0UuICBTZWUgdGhlCj4gKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBk
ZXRhaWxzLgo+ICsgKgo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0
aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiArICogIGFsb25nIHdpdGggR1JVQi4gIElm
IG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KPiArICovCj4gKwo+ICsj
aWZuZGVmIEdSVUJfUFJPVEVDVE9SX0hFQURFUgo+ICsjZGVmaW5lIEdSVUJfUFJPVEVDVE9SX0hF
QURFUiAxCj4gKwo+ICsjaW5jbHVkZSA8Z3J1Yi9lcnIuaD4KPiArI2luY2x1ZGUgPGdydWIvdHlw
ZXMuaD4KPiArCj4gK3N0cnVjdCBncnViX2tleV9wcm90ZWN0b3IKPiArewo+ICsgIHN0cnVjdCBn
cnViX2tleV9wcm90ZWN0b3IgKm5leHQ7Cj4gKyAgc3RydWN0IGdydWJfa2V5X3Byb3RlY3RvciAq
KnByZXY7Cj4gKwo+ICsgIGNvbnN0IGNoYXIgKm5hbWU7Cj4gKwo+ICsgIGdydWJfZXJyX3QgKCpy
ZWNvdmVyX2tleSkgKGdydWJfdWludDhfdCAqKmtleSwgZ3J1Yl9zaXplX3QgKmtleV9zaXplKTsK
PiArfTsKPiArCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl9rZXlfcHJvdGVjdG9yX3JlZ2lzdGVyIChz
dHJ1Y3QgZ3J1Yl9rZXlfcHJvdGVjdG9yICpwcm90ZWN0b3IpOwo+ICsKPiArZ3J1Yl9lcnJfdAo+
ICtncnViX2tleV9wcm90ZWN0b3JfdW5yZWdpc3RlciAoc3RydWN0IGdydWJfa2V5X3Byb3RlY3Rv
ciAqcHJvdGVjdG9yKTsKPiArCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl9rZXlfcHJvdGVjdG9yX3Jl
Y292ZXJfa2V5IChjb25zdCBjaGFyICpwcm90ZWN0b3IsCj4gKwkJCQlncnViX3VpbnQ4X3QgKipr
ZXksCj4gKwkJCQlncnViX3NpemVfdCAqa2V5X3NpemUpOwo+ICsKPiArI2VuZGlmIC8qICEgR1JV
Ql9QUk9URUNUT1JfSEVBREVSICovCgp3aXRoIG5pdCBmaXhlZDoKClJldmlld2VkLWJ5OiBTdGVm
YW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
