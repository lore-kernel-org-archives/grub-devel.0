Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6AD8C25B5C
	for <grub-devel@archiver.kernel.org>; Tue, 30 Apr 2024 13:15:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s1nJu-00053x-Px; Tue, 30 Apr 2024 09:14:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1s1nJp-00053i-Qa
 for grub-devel@gnu.org; Tue, 30 Apr 2024 09:14:49 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1s1nJn-0001R2-OF
 for grub-devel@gnu.org; Tue, 30 Apr 2024 09:14:49 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43UCjFpt019740; Tue, 30 Apr 2024 13:14:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=OSFmd85vElvJG1MJJ8zPrp78T5avD5rYooEZxi5PfHk=;
 b=Ckg9OS+5M5UDzz/Gesz3s99LNDpgEhOsPBYhJnuGpqSQKcWbzzmWm115L4DClF5Gwplw
 OWbwcXeH//HSnyPGCYWcd+ASq9b0JFPONx6jp8Q8S7S/IBFSqY8ireWelbSp+Wdqbwis
 hJsL0TLPgTTsjue2Kj7XqARkHbnsWoZg0En6cHV4ut0N6r5RmTQOfsgOfVJtDNjSaUbH
 ce5i1o35g4Nv02EZdUHEIr2/YWl+XJ15dYacogyH4HrmbYi0VOUzkq4B9YEi0959/JO0
 UtdPHG13Bd4qKbsxB95aQJrBs9pfhd0KkahtTaCcsoA/5UBQONylD0vY9ugtECvaumRI dQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xu0wfg2ub-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 30 Apr 2024 13:14:43 +0000
Received: from m0353724.ppops.net (m0353724.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43UDEg8o001471;
 Tue, 30 Apr 2024 13:14:42 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xu0wfg2u4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 30 Apr 2024 13:14:42 +0000
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43UA2WQW022190; Tue, 30 Apr 2024 13:14:41 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xsd6mn0nb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 30 Apr 2024 13:14:41 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43UDEdni9568886
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 30 Apr 2024 13:14:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0E8F158057;
 Tue, 30 Apr 2024 13:14:39 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 228CD58058;
 Tue, 30 Apr 2024 13:14:38 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 30 Apr 2024 13:14:38 +0000 (GMT)
Message-ID: <068e4426-0e14-45c6-b0ff-2ff41ab14ea1@linux.ibm.com>
Date: Tue, 30 Apr 2024 09:14:37 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 04/20] libtasn1: changes for grub compatibility
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com,
 Vladimir Serbinenko <phcoder@gmail.com>
References: <20240425080206.23902-1-glin@suse.com>
 <20240425080206.23902-5-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240425080206.23902-5-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: FxS_O9wLxikmVbRjsrZZIWhclcZ4NAET
X-Proofpoint-ORIG-GUID: REjYM8KddTxImRMg70fj1aR-5pqCSlPo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1011,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-04-30_06,2024-04-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0
 mlxlogscore=999 lowpriorityscore=0 spamscore=0 bulkscore=0 adultscore=0
 suspectscore=0 mlxscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404300094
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

CgpPbiA0LzI1LzI0IDA0OjAxLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBGcm9t
OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiAKPiBEbyBhIGZldyB0aGluZ3MgdG8g
bWFrZSBsaWJ0YXNuMSBjb21waWxlIGFzIHBhcnQgb2YgZ3J1YjoKPiAKPiAgIC0gcmVtb3ZlIF9h
c24xX3N0cmNhdCBhbmQgcmVwbGFjZSBzdHJjYXQgd2l0aCB0aGUgYm91bmQtY2hlY2tlZAo+ICAg
ICBfYXNuMV9zdHJfY2F0IGV4Y2VwdCB0aGUgb25lIGluc2lkZSBfYXNuMV9zdHJfY2F0LiBUaGF0
IHN0cmNhdCBpcwo+ICAgICByZXBsYWNlZCB3aXRoIHN0cmNweS4KPiAKPiAgIC0gYWRqdXN0IGhl
YWRlciBwYXRocyBpbiBsaWJ0YXNuMS5oCj4gCj4gICAtIGFkanVzdCBoZWFkZXIgcGF0aHMgdG8g
ImdydWIvbGlidGFzbjEuaCIuCj4gCj4gICAtIHJlcGxhY2UgYSA2NCBiaXQgZGl2aXNpb24gd2l0
aCBhIGNhbGwgdG8gZ3J1Yl9kaXZtb2Q2NCwgcHJldmVudGluZwo+ICAgICBjcmVhdGlvbiBvZiBf
X3VkaXZkaTMgY2FsbHMgb24gMzIgYml0IHBsYXRmb3Jtcy4KPiAKPiBDYzogVmxhZGltaXIgU2Vy
YmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVu
cyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5j
b20+CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoK
PiAtLS0KPiAgIGdydWItY29yZS9saWIvbGlidGFzbjEvbGliL2RlY29kaW5nLmMgICB8IDggKysr
Ky0tLS0KPiAgIGdydWItY29yZS9saWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYyAgICB8IDIgKy0K
PiAgIGdydWItY29yZS9saWIvbGlidGFzbjEvbGliL2dzdHIuYyAgICAgICB8IDIgKy0KPiAgIGdy
dWItY29yZS9saWIvbGlidGFzbjEvbGliL2ludC5oICAgICAgICB8IDMgKy0tCj4gICBncnViLWNv
cmUvbGliL2xpYnRhc24xL2xpYi9wYXJzZXJfYXV4LmMgfCAyICstCj4gICBpbmNsdWRlL2dydWIv
bGlidGFzbjEuaCAgICAgICAgICAgICAgICAgfCA1ICsrLS0tCj4gICA2IGZpbGVzIGNoYW5nZWQs
IDEwIGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL2xpYnRhc24xL2xpYi9kZWNvZGluZy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS9saWIvZGVjb2RpbmcuYwo+IGluZGV4IGJmOWNiMTNhYy4uNTE4NTlmZTM2IDEwMDY0NAo+IC0t
LSBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2RlY29kaW5nLmMKPiArKysgYi9ncnViLWNv
cmUvbGliL2xpYnRhc24xL2xpYi9kZWNvZGluZy5jCj4gQEAgLTIwMTYsOCArMjAxNiw4IEBAIGFz
bjFfZXhwYW5kX29jdGV0X3N0cmluZyAoYXNuMV9ub2RlX2NvbnN0IGRlZmluaXRpb25zLCBhc24x
X25vZGUgKiBlbGVtZW50LAo+ICAgCSAgKHAyLT50eXBlICYgQ09OU1RfQVNTSUdOKSkKPiAgIAl7
Cj4gICAJICBzdHJjcHkgKG5hbWUsIGRlZmluaXRpb25zLT5uYW1lKTsKPiAtCSAgc3RyY2F0IChu
YW1lLCAiLiIpOwo+IC0JICBzdHJjYXQgKG5hbWUsIHAyLT5uYW1lKTsKPiArCSAgX2FzbjFfc3Ry
X2NhdCAobmFtZSwgc2l6ZW9mIChuYW1lKSwgIi4iKTsKPiArCSAgX2FzbjFfc3RyX2NhdCAobmFt
ZSwgc2l6ZW9mIChuYW1lKSwgcDItPm5hbWUpOwo+ICAgCj4gICAJICBsZW4gPSBzaXplb2YgKHZh
bHVlKTsKPiAgIAkgIHJlc3VsdCA9IGFzbjFfcmVhZF92YWx1ZSAoZGVmaW5pdGlvbnMsIG5hbWUs
IHZhbHVlLCAmbGVuKTsKPiBAQCAtMjAzNCw4ICsyMDM0LDggQEAgYXNuMV9leHBhbmRfb2N0ZXRf
c3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMsIGFzbjFfbm9kZSAqIGVsZW1lbnQs
Cj4gICAJICAgICAgaWYgKHAyKQo+ICAgCQl7Cj4gICAJCSAgc3RyY3B5IChuYW1lLCBkZWZpbml0
aW9ucy0+bmFtZSk7Cj4gLQkJICBzdHJjYXQgKG5hbWUsICIuIik7Cj4gLQkJICBzdHJjYXQgKG5h
bWUsIHAyLT5uYW1lKTsKPiArCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSks
ICIuIik7Cj4gKwkJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2YgKG5hbWUpLCBwMi0+bmFt
ZSk7Cj4gICAKPiAgIAkJICByZXN1bHQgPSBhc24xX2NyZWF0ZV9lbGVtZW50IChkZWZpbml0aW9u
cywgbmFtZSwgJmF1eCk7Cj4gICAJCSAgaWYgKHJlc3VsdCA9PSBBU04xX1NVQ0NFU1MpCj4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYyBiL2dydWItY29y
ZS9saWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYwo+IGluZGV4IGJjNGMzYzhkNy4uODY5NGZlY2I5
IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYwo+ICsr
KyBiL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2VsZW1lbnQuYwo+IEBAIC02ODgsNyArNjg4
LDcgQEAgYXNuMV93cml0ZV92YWx1ZSAoYXNuMV9ub2RlIG5vZGVfcm9vdCwgY29uc3QgY2hhciAq
bmFtZSwKPiAgICAgICAgICAgICAgICAgICByZXR1cm4gQVNOMV9NRU1fRVJST1I7IFwKPiAgICAg
ICAgICAgfSBlbHNlIHsgXAo+ICAgICAgICAgICAgICAgICAgIC8qIHRoaXMgc3RyY2F0IGlzIGNo
ZWNrZWQgKi8gXAo+IC0gICAgICAgICAgICAgICAgaWYgKHB0cikgX2FzbjFfc3RyY2F0IChwdHIs
IGRhdGEpOyBcCj4gKyAgICAgICAgICAgICAgICBpZiAocHRyKSBfYXNuMV9zdHJfY2F0ICgoY2hh
ciAqKXB0ciwgcHRyX3NpemUsIChjb25zdCBjaGFyICopZGF0YSk7IFwKPiAgICAgICAgICAgfQo+
ICAgCj4gICAvKioKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0
ci5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0ci5jCj4gaW5kZXggZWVmNDE5NTU0
Li5hOWMxNmY1ZDMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0
ci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvZ3N0ci5jCj4gQEAgLTM2LDcg
KzM2LDcgQEAgX2FzbjFfc3RyX2NhdCAoY2hhciAqZGVzdCwgc2l6ZV90IGRlc3RfdG90X3NpemUs
IGNvbnN0IGNoYXIgKnNyYykKPiAgIAo+ICAgICBpZiAoZGVzdF90b3Rfc2l6ZSAtIGRlc3Rfc2l6
ZSA+IHN0cl9zaXplKQo+ICAgICAgIHsKPiAtICAgICAgc3RyY2F0IChkZXN0LCBzcmMpOwo+ICsg
ICAgICBzdHJjcHkgKGRlc3QgKyBkZXN0X3NpemUsIHNyYyk7Cj4gICAgICAgfQo+ICAgICBlbHNl
Cj4gICAgICAgewo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9pbnQu
aCBiL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2ludC5oCj4gaW5kZXggZDk0ZDUxYzhjLi43
NDA5Yzc2NTUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS9saWIvaW50LmgK
PiArKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9pbnQuaAo+IEBAIC0zNSw3ICszNSw3
IEBACj4gICAjICBpbmNsdWRlIDxzeXMvdHlwZXMuaD4KPiAgICMgZW5kaWYKPiAgIAo+IC0jIGlu
Y2x1ZGUgPGxpYnRhc24xLmg+Cj4gKyMgaW5jbHVkZSAiZ3J1Yi9saWJ0YXNuMS5oIgo+ICAgCj4g
ICAjIGRlZmluZSBBU04xX1NNQUxMX1ZBTFVFX1NJWkUgMTYKPiAgIAo+IEBAIC0xMTUsNyArMTE1
LDYgQEAgZXh0ZXJuIGNvbnN0IHRhZ19hbmRfY2xhc3Nfc3QgX2FzbjFfdGFnc1tdOwo+ICAgIyBk
ZWZpbmUgX2FzbjFfc3RydG91bChuLGUsYikgc3RydG91bCgoY29uc3QgY2hhciAqKSBuLCBlLCBi
KQo+ICAgIyBkZWZpbmUgX2FzbjFfc3RyY21wKGEsYikgc3RyY21wKChjb25zdCBjaGFyICopYSwg
KGNvbnN0IGNoYXIgKiliKQo+ICAgIyBkZWZpbmUgX2FzbjFfc3RyY3B5KGEsYikgc3RyY3B5KChj
aGFyICopYSwgKGNvbnN0IGNoYXIgKiliKQo+IC0jIGRlZmluZSBfYXNuMV9zdHJjYXQoYSxiKSBz
dHJjYXQoKGNoYXIgKilhLCAoY29uc3QgY2hhciAqKWIpCj4gICAKPiAgICMgaWYgU0laRU9GX1VO
U0lHTkVEX0xPTkdfSU5UID09IDgKPiAgICMgIGRlZmluZSBfYXNuMV9zdHJ0b3U2NChuLGUsYikg
c3RydG91bCgoY29uc3QgY2hhciAqKSBuLCBlLCBiKQo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bGliL2xpYnRhc24xL2xpYi9wYXJzZXJfYXV4LmMgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xL2xp
Yi9wYXJzZXJfYXV4LmMKPiBpbmRleCBjMDViZDIzMzkuLmU0ZTRjMDU1NiAxMDA2NDQKPiAtLS0g
YS9ncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9wYXJzZXJfYXV4LmMKPiArKysgYi9ncnViLWNv
cmUvbGliL2xpYnRhc24xL2xpYi9wYXJzZXJfYXV4LmMKPiBAQCAtNjMyLDcgKzYzMiw3IEBAIF9h
c24xX2x0b3N0ciAoaW50NjRfdCB2LCBjaGFyIHN0cltMVE9TVFJfTUFYX1NJWkVdKQo+ICAgICBj
b3VudCA9IDA7Cj4gICAgIGRvCj4gICAgICAgewo+IC0gICAgICBkID0gdmFsIC8gMTA7Cj4gKyAg
ICAgIGQgPSBncnViX2Rpdm1vZDY0KHZhbCwgMTAsIE5VTEwpOwo+ICAgICAgICAgciA9IHZhbCAt
IGQgKiAxMDsKPiAgICAgICAgIHRlbXBbc3RhcnQgKyBjb3VudF0gPSAnMCcgKyAoY2hhcikgcjsK
PiAgICAgICAgIGNvdW50Kys7Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9saWJ0YXNuMS5o
IGIvaW5jbHVkZS9ncnViL2xpYnRhc24xLmgKPiBpbmRleCAwNThhYjI3YjAuLjdkNjRiNmFiNyAx
MDA2NDQKPiAtLS0gYS9pbmNsdWRlL2dydWIvbGlidGFzbjEuaAo+ICsrKyBiL2luY2x1ZGUvZ3J1
Yi9saWJ0YXNuMS5oCj4gQEAgLTU0LDkgKzU0LDggQEAKPiAgICMgIGRlZmluZSBfX0xJQlRBU04x
X1BVUkVfXwo+ICAgIyBlbmRpZgo+ICAgCj4gLSMgaW5jbHVkZSA8c3lzL3R5cGVzLmg+Cj4gLSMg
aW5jbHVkZSA8dGltZS5oPgo+IC0jIGluY2x1ZGUgPHN0ZGlvLmg+CQkvKiBmb3IgRklMRSogKi8K
PiArIyBpbmNsdWRlIDxncnViL3R5cGVzLmg+Cj4gKyMgaW5jbHVkZSA8Z3J1Yi90aW1lLmg+Cj4g
ICAKPiAgICMgaWZkZWYgX19jcGx1c3BsdXMKPiAgIGV4dGVybiAiQyIKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
