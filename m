Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D4C3E7718B
	for <grub-devel@archiver.kernel.org>; Fri, 27 Dec 2024 15:11:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tRC04-0008NA-TH; Fri, 27 Dec 2024 10:11:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRC02-0008Mm-Qn
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:11:39 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tRC00-0000vw-KG
 for grub-devel@gnu.org; Fri, 27 Dec 2024 10:11:38 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BR3rUwX009856;
 Fri, 27 Dec 2024 15:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ila557
 S3dhPXlTz92QiiGPCL8/7q10+ONG24gwMdiGA=; b=RYqlv63xH0F4k0lOVAmE0v
 +THEF9m7NAS1n9i8NDvUVO2NIqjDFMnDyJw4OpAWGTjGhWYPL90/kWajRky61cr2
 XaIW6p/demtS5XVOB6bBRFOlvlnvk6c0BU5vGYbuP5Pzy0zy5zXTcRr3DzM9X8e1
 I5WltM20CUkvzio0gnGWe1byXscskabFVSrL03Ikw2fGRAL6XSKAnTHkl5IxfWWI
 qDLJnq5qTPmgAzEaP4FUJjdAOPSfaQvTT56/oU/wM4ESFhChBgS3wGplJF6zvcXx
 hOF68ryoTXZjagqqaRjseaW5PfcfIAUl7bwQusPOa08bhBHpe8/MpDn/0CQlYyZg
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43smqc22k4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:11:32 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BRAFHxl012172;
 Fri, 27 Dec 2024 15:11:31 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 43paq1wwx9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 27 Dec 2024 15:11:31 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BRFBTM021562018
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 27 Dec 2024 15:11:29 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5EEFA5805A;
 Fri, 27 Dec 2024 15:11:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CC29058051;
 Fri, 27 Dec 2024 15:11:28 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 27 Dec 2024 15:11:28 +0000 (GMT)
Message-ID: <80d2b2fb-8bc4-4bbd-98d4-b1a7f32aab6a@linux.ibm.com>
Date: Fri, 27 Dec 2024 10:11:28 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 05/21] pgp: factor out rsa_pad
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-6-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-6-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 2ua8HNRF7DQpptUk_mF3GbOJFbrhyMvC
X-Proofpoint-GUID: 2ua8HNRF7DQpptUk_mF3GbOJFbrhyMvC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 spamscore=0 bulkscore=0 adultscore=0 phishscore=0
 mlxscore=0 malwarescore=0 impostorscore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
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
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gcnNhX3BhZCBkb2VzIHRoZSBQS0NT
IzEgdjEuNSBwYWRkaW5nIGZvciB0aGUgUlNBIHNpZ25hdHVyZSBzY2hlbWUuCj4gV2Ugd2FudCB0
byB1c2UgaXQgaW4gb3RoZXIgUlNBIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gYXBwbGljYXRpb25z
Lgo+IAo+IEkgY29uc2lkZXJlZCBhbmQgcmVqZWN0ZWQgcHV0dGluZyBpdCBpbiBsaWIvY3J5cHRv
LmMuIFRoYXQgZmlsZSBkb2Vzbid0Cj4gY3VycmVudGx5IHJlcXVpcmUgYW55IE1QSSBmdW5jdGlv
bnMsIGJ1dCByc2FfcGFkIGRvZXMuIFRoYXQncyBub3Qgc28KPiBtdWNoIG9mIGEgcHJvYmxlbSBm
b3IgdGhlIGdydWIga2VybmVsIGFuZCBtb2R1bGVzLCBidXQgY3J5cHRvLmMgYWxzbwo+IGdldHMg
YnVpbHQgaW50byBhbGwgdGhlIGdydWIgdXRpbGl0aWVzLiBTbyAtIGRlc3BpdGUgdGhlIHV0aWxz
IG5vdAo+IHVzaW5nIGFueSBhc3ltbWV0cmljIGNpcGhlcnMgLSAgd2Ugd291bGQgbmVlZCB0byBi
dWlsdCB0aGUgZW50aXJlIE1QSQo+IGluZnJhc3RydWN0dXJlIGluIHRvIHRoZW0uCj4gCj4gQSBi
ZXR0ZXIgYW5kIHNpbXBsZXIgc29sdXRpb24gaXMganVzdCB0byBzcGluIHJzYV9wYWQgb3V0IGlu
dG8gaXRzIG93bgo+IFBLQ1MjMSB2MS41IG1vZHVsZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBEYW5p
ZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdl
ciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKPiAtLS0KPiAgIGdydWItY29yZS9NYWtlZmlsZS5j
b3JlLmRlZiB8ICA4ICsrKysrCj4gICBncnViLWNvcmUvY29tbWFuZHMvcGdwLmMgICAgfCAyOCAr
Ky0tLS0tLS0tLS0tLS0tLS0KPiAgIGdydWItY29yZS9saWIvcGtjczFfdjE1LmMgICB8IDU5ICsr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgIGluY2x1ZGUvZ3J1Yi9wa2Nz
MV92MTUuaCAgICB8IDI3ICsrKysrKysrKysrKysrKysrCj4gICA0IGZpbGVzIGNoYW5nZWQsIDk2
IGluc2VydGlvbnMoKyksIDI2IGRlbGV0aW9ucygtKQo+ICAgY3JlYXRlIG1vZGUgMTAwNjQ0IGdy
dWItY29yZS9saWIvcGtjczFfdjE1LmMKPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dy
dWIvcGtjczFfdjE1LmgKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUu
ZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gaW5kZXggZjcwZTAyZTY5Li42MGRi
MmFkYzUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gKysrIGIv
Z3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCj4gQEAgLTI1NDAsNiArMjU0MCwxNCBAQCBtb2R1
bGUgPSB7Cj4gICAgIGNwcGZsYWdzID0gJyQoQ1BQRkxBR1NfR0NSWSknOwo+ICAgfTsKPiAgIAo+
ICttb2R1bGUgPSB7Cj4gKyAgbmFtZSA9IHBrY3MxX3YxNTsKPiArICBjb21tb24gPSBsaWIvcGtj
czFfdjE1LmM7Cj4gKwo+ICsgIGNmbGFncyA9ICckKENGTEFHU19HQ1JZKSAtV25vLXJlZHVuZGFu
dC1kZWNscyAtV25vLXNpZ24tY29tcGFyZSc7Cj4gKyAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19H
Q1JZKSc7Cj4gK307Cj4gKwo+ICAgbW9kdWxlID0gewo+ICAgICBuYW1lID0gYWxsX3ZpZGVvOwo+
ICAgICBjb21tb24gPSBsaWIvZmFrZV9tb2R1bGUuYzsKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3BncC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCj4gaW5kZXggYzY3NjZm
MDQ0Li5iMDg0ZGM5YTIgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCj4g
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCj4gQEAgLTI0LDYgKzI0LDcgQEAKPiAgICNp
bmNsdWRlIDxncnViL2ZpbGUuaD4KPiAgICNpbmNsdWRlIDxncnViL2NvbW1hbmQuaD4KPiAgICNp
bmNsdWRlIDxncnViL2NyeXB0by5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9wa2NzMV92MTUuaD4KPiAg
ICNpbmNsdWRlIDxncnViL2kxOG4uaD4KPiAgICNpbmNsdWRlIDxncnViL2djcnlwdC9nY3J5cHQu
aD4KPiAgICNpbmNsdWRlIDxncnViL3B1YmtleS5oPgo+IEBAIC00MTEsMzIgKzQxMiw3IEBAIHN0
YXRpYyBpbnQKPiAgIHJzYV9wYWQgKGdjcnlfbXBpX3QgKmhtcGksIGdydWJfdWludDhfdCAqaHZh
bCwKPiAgIAkgY29uc3QgZ2NyeV9tZF9zcGVjX3QgKmhhc2gsIHN0cnVjdCBncnViX3B1YmxpY19z
dWJrZXkgKnNrKQo+ICAgewo+IC0gIGdydWJfc2l6ZV90IHRsZW4sIGVtbGVuLCBmZmxlbjsKPiAt
ICBncnViX3VpbnQ4X3QgKmVtLCAqZW1wdHI7Cj4gLSAgdW5zaWduZWQgbmJpdHMgPSBnY3J5X21w
aV9nZXRfbmJpdHMgKHNrLT5tcGlzWzBdKTsKPiAtICBpbnQgcmV0Owo+IC0gIHRsZW4gPSBoYXNo
LT5tZGxlbiArIGhhc2gtPmFzbmxlbjsKPiAtICBlbWxlbiA9IChuYml0cyArIDcpIC8gODsKPiAt
ICBpZiAoZW1sZW4gPCB0bGVuICsgMTEpCj4gLSAgICByZXR1cm4gMTsKPiAtCj4gLSAgZW0gPSBn
cnViX21hbGxvYyAoZW1sZW4pOwo+IC0gIGlmICghZW0pCj4gLSAgICByZXR1cm4gMTsKPiAtCj4g
LSAgZW1bMF0gPSAweDAwOwo+IC0gIGVtWzFdID0gMHgwMTsKPiAtICBmZmxlbiA9IGVtbGVuIC0g
dGxlbiAtIDM7Cj4gLSAgZm9yIChlbXB0ciA9IGVtICsgMjsgZW1wdHIgPCBlbSArIDIgKyBmZmxl
bjsgZW1wdHIrKykKPiAtICAgICplbXB0ciA9IDB4ZmY7Cj4gLSAgKmVtcHRyKysgPSAweDAwOwo+
IC0gIGdydWJfbWVtY3B5IChlbXB0ciwgaGFzaC0+YXNub2lkLCBoYXNoLT5hc25sZW4pOwo+IC0g
IGVtcHRyICs9IGhhc2gtPmFzbmxlbjsKPiAtICBncnViX21lbWNweSAoZW1wdHIsIGh2YWwsIGhh
c2gtPm1kbGVuKTsKPiAtCj4gLSAgcmV0ID0gZ2NyeV9tcGlfc2NhbiAoaG1waSwgR0NSWU1QSV9G
TVRfVVNHLCBlbSwgZW1sZW4sIDApOwo+IC0gIGdydWJfZnJlZSAoZW0pOwo+IC0gIHJldHVybiBy
ZXQ7Cj4gKyAgcmV0dXJuIGdydWJfY3J5cHRvX3JzYV9wYWQoaG1waSwgaHZhbCwgaGFzaCwgc2st
Pm1waXNbMF0pOwo+ICAgfQo+ICAgCj4gICBzdHJ1Y3QgZ3J1Yl9wdWJrZXlfY29udGV4dAo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3BrY3MxX3YxNS5jIGIvZ3J1Yi1jb3JlL2xpYi9wa2Nz
MV92MTUuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi5kYmFjZDU2
M2QKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9wa2NzMV92MTUuYwo+IEBA
IC0wLDAgKzEsNTkgQEAKPiArLyoKPiArICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rs
b2FkZXIKPiArICogIENvcHlyaWdodCAoQykgMjAxMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9u
LCBJbmMuCj4gKyAqCj4gKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0
cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gKyAqICB0aGUgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBv
cgo+ICsgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiArICoKPiArICog
IEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwK
PiArICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVk
IHdhcnJhbnR5IG9mCj4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJU
SUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCj4gKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBmb3IgbW9yZSBkZXRhaWxzLgo+ICsgKgo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVk
IGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiArICogIGFsb25nIHdp
dGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KPiAr
ICovCj4gKwo+ICsjaW5jbHVkZSA8Z3J1Yi9kbC5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9nY3J5cHQv
Z2NyeXB0Lmg+Cj4gKwo+ICtHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMrIik7Cj4gKwo+ICsvKgo+
ICsgKiBHaXZlbiBhIGhhc2ggdmFsdWUgJ2h2YWwnLCBvZiBoYXNoIHNwZWNpZmljYXRpb24gJ2hh
c2gnLCBwZXJmb3JtCj4gKyAqIHRoZSBFTVNBLVBLQ1MxLXYxXzUgcGFkZGluZyBzdWl0YWJsZSBm
b3IgYSBrZXkgd2l0aCBtb2R1bHVzICdtb2QnCj4gKyAqIChzZWUgUkZDIDgwMTcgcyA5LjIpIGFu
ZCBwbGFjZSB0aGUgcmVzdWx0IGluICdobXBpJy4KPiArICovCj4gK2djcnlfZXJyX2NvZGVfdAo+
ICtncnViX2NyeXB0b19yc2FfcGFkIChnY3J5X21waV90ICogaG1waSwgZ3J1Yl91aW50OF90ICog
aHZhbCwKPiArCQkgICAgIGNvbnN0IGdjcnlfbWRfc3BlY190ICogaGFzaCwgZ2NyeV9tcGlfdCBt
b2QpCj4gK3sKPiArICBncnViX3NpemVfdCB0bGVuLCBlbWxlbiwgZmZsZW47Cj4gKyAgZ3J1Yl91
aW50OF90ICplbSwgKmVtcHRyOwo+ICsgIHVuc2lnbmVkIG5iaXRzID0gZ2NyeV9tcGlfZ2V0X25i
aXRzIChtb2QpOwo+ICsgIGludCByZXQ7Cj4gKyAgdGxlbiA9IGhhc2gtPm1kbGVuICsgaGFzaC0+
YXNubGVuOwo+ICsgIGVtbGVuID0gKG5iaXRzICsgNykgLyA4Owo+ICsgIGlmIChlbWxlbiA8IHRs
ZW4gKyAxMSkKPiArICAgIHJldHVybiBHUEdfRVJSX1RPT19TSE9SVDsKPiArCj4gKyAgZW0gPSBn
cnViX21hbGxvYyAoZW1sZW4pOwo+ICsgIGlmICghZW0pCj4gKyAgICByZXR1cm4gMTsKPiArCj4g
KyAgZW1bMF0gPSAweDAwOwo+ICsgIGVtWzFdID0gMHgwMTsKPiArICBmZmxlbiA9IGVtbGVuIC0g
dGxlbiAtIDM7Cj4gKyAgZm9yIChlbXB0ciA9IGVtICsgMjsgZW1wdHIgPCBlbSArIDIgKyBmZmxl
bjsgZW1wdHIrKykKPiArICAgICplbXB0ciA9IDB4ZmY7Cj4gKyAgKmVtcHRyKysgPSAweDAwOwo+
ICsgIGdydWJfbWVtY3B5IChlbXB0ciwgaGFzaC0+YXNub2lkLCBoYXNoLT5hc25sZW4pOwo+ICsg
IGVtcHRyICs9IGhhc2gtPmFzbmxlbjsKPiArICBncnViX21lbWNweSAoZW1wdHIsIGh2YWwsIGhh
c2gtPm1kbGVuKTsKPiArCj4gKyAgcmV0ID0gZ2NyeV9tcGlfc2NhbiAoaG1waSwgR0NSWU1QSV9G
TVRfVVNHLCBlbSwgZW1sZW4sIDApOwo+ICsgIGdydWJfZnJlZSAoZW0pOwo+ICsgIHJldHVybiBy
ZXQ7Cj4gK30KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3BrY3MxX3YxNS5oIGIvaW5jbHVk
ZS9ncnViL3BrY3MxX3YxNS5oCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAw
MDAuLjVjMzM4Yzg0YQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9pbmNsdWRlL2dydWIvcGtjczFf
djE1LmgKPiBAQCAtMCwwICsxLDI3IEBACj4gKy8qCj4gKyAqICBHUlVCICAtLSAgR1JhbmQgVW5p
ZmllZCBCb290bG9hZGVyCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMTMgIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgSW5jLgo+ICsgKgo+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3Ug
Y2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gKyAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+ICsg
KiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUg
TGljZW5zZSwgb3IKPiArICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4g
KyAqCj4gKyAqICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBi
ZSB1c2VmdWwsCj4gKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0
aGUgaW1wbGllZCB3YXJyYW50eSBvZgo+ICsgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1Mg
Rk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQo+ICsgKiAgR05VIEdlbmVyYWwgUHVi
bGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4KPiArICoKPiArICogIFlvdSBzaG91bGQgaGF2
ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCj4gKyAq
ICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vu
c2VzLz4uCj4gKyAqLwo+ICsKPiArLyoKPiArICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFsJywg
b2YgaGFzaCBzcGVjaWZpY2F0aW9uICdoYXNoJywgcGVyZm9ybQo+ICsgKiB0aGUgRU1TQS1QS0NT
MS12MV81IHBhZGRpbmcgc3VpdGFibGUgZm9yIGEga2V5IHdpdGggbW9kdWx1cyAnbW9kJwo+ICsg
KiAoU2VlIFJGQyA4MDE3IHMgOS4yKQo+ICsgKi8KPiArZ2NyeV9lcnJfY29kZV90Cj4gK2dydWJf
Y3J5cHRvX3JzYV9wYWQgKGdjcnlfbXBpX3QgKiBobXBpLCBncnViX3VpbnQ4X3QgKiBodmFsLAo+
ICsJCSAgICAgY29uc3QgZ2NyeV9tZF9zcGVjX3QgKiBoYXNoLCBnY3J5X21waV90IG1vZCk7Cj4g
KwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
