Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B83DE77188
	for <grub-devel@archiver.kernel.org>; Thu,  2 Jan 2025 13:20:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTL75-0004hv-3w; Thu, 02 Jan 2025 08:19:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTL73-0004hU-R1
 for grub-devel@gnu.org; Thu, 02 Jan 2025 08:19:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTL71-0004Wj-Pj
 for grub-devel@gnu.org; Thu, 02 Jan 2025 08:19:45 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 502D6NCf005486;
 Thu, 2 Jan 2025 13:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=UnZQKZ
 gZYQqYd7RyjCHkLcCP5ca24JSws1GeA/3xHYg=; b=IZUsWXGwR6JYfOhfHY58Bv
 hhEpR4K4oNJXLltn2o2Wncin7L6n6kON6kA/2lpPmYDlH0yzaCCv3SF/+FGxmH6S
 occ741DBlGP3C4ytKZrzaeluRAoca0Puuek+IIB+FkAxtPcLKzQtsEXc/Gfj04Pj
 KwOfcowZ2UhVRKBzzd0QpgU4ECL2c2MI5Afr+0h9NXFJTxUFxahuKsOkiBKuVRBp
 HzOgO8mDfAuG/Sek9OH2tnWvicN4hijCey6yxq/jt2JYIyW0KNRfuKjl/GrsfzGY
 mk+1IDQ1/8O4NGiIa74E/QWANORMXqQCqHZBICeyC/kb4iuw/4OBJQliROFSIdOg
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43w764bdak-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 13:19:39 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 502BPaS2026999;
 Thu, 2 Jan 2025 13:19:38 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 43txc21un6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 13:19:38 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 502DJauD32440980
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Jan 2025 13:19:36 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C696E58054;
 Thu,  2 Jan 2025 13:19:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E24765805C;
 Thu,  2 Jan 2025 13:19:35 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Jan 2025 13:19:35 +0000 (GMT)
Message-ID: <657c822e-aab5-43c1-8e27-79f2bb236c02@linux.ibm.com>
Date: Thu, 2 Jan 2025 08:19:35 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 19/21] appendedsig: Reads the default DB keys from ELF
 Note
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-20-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241218145647.1390837-20-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: pYyb2WKdPqYZGEGKgpGsttoH9bZikb0t
X-Proofpoint-ORIG-GUID: pYyb2WKdPqYZGEGKgpGsttoH9bZikb0t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0
 spamscore=0 mlxscore=0 suspectscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501020114
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMi8xOC8yNCA5OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gaWYgc2Vj
dXJlIGJvb3QgZW5hYmxlZCB3aXRoIFBLUyBhbmQgc2V0IHVzZV9zdGF0aWNfa2V5cyBmbGFnLCBp
dAoKSWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUyBhbmQgdGhlIHVzZV9zdGF0aWNf
a2V5cyBmbGFnIGlzIHNldCwgCnRoZW4gcmVhZCB0aGUgREIgZGVmYXVsdCBrZXlzIGZyb20gdGhl
IEVMRiBub3RlIGFuZCBzdG9yZSB0aGVtIGluIHRoZSAKdHJ1c3RlZCBsaXN0IGJ1ZmZlci4KCj4g
cmVhZHMgdGhlIERCIGRlZmF1bHQga2V5cyBmcm9tIEVMRiBOb3RlIGFuZCBzdG9yZSBpdCBpbiB0
cnVzdGVkIGxpc3QgYnVmZmVyLgo+IAo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2Ft
eSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgIGdydWItY29yZS9jb21tYW5kcy9h
cHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIHwgNTggKysrKysrKysrKysrKystLS0tLS0KPiAgIDEg
ZmlsZSBjaGFuZ2VkLCA0MSBpbnNlcnRpb25zKCspLCAxNyBkZWxldGlvbnMoLSkKPiAKPiBkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9n
cnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwo+IGluZGV4IDhiMDg0
MDg3ZS4uOWE5ZjRlZjFjIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRl
ZHNpZy9hcHBlbmRlZHNpZy5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmMKPiBAQCAtMTA4Miw3ICsxMDgyLDcgQEAgZ3J1Yl9jcmVhdGVfZGlzdHJ1
c3RlZF9saXN0ICh2b2lkKQo+ICAgICogcGFyc2VzIGl0LCBhbmQgYWRkcyBpdCB0byB0aGUgdHJ1
c3RlZCBsaXN0Lgo+ICAgICovCj4gICBzdGF0aWMgZ3J1Yl9lcnJfdAo+IC1ncnViX2J1aWxkX3N0
YXRpY190cnVzdGVkX2xpc3QgKGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRl
cikKPiArZ3J1Yl9idWlsZF9zdGF0aWNfdHJ1c3RlZF9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1Yl9t
b2R1bGVfaGVhZGVyICpoZWFkZXIsIGNvbnN0IGdydWJfYm9vbF90IG1vZGUpCgpBIG1vcmUgbWVh
bmluZ2Z1bCB2YXJpYWJsZSBuYW1lIHRoYW4gJ21vZGUnIHdvdWxkIGJlIGdvb2QuIG1vZGUgPSB0
cnVlIApvciBmYWxzZSBkb2Vzbid0IG1lYW4gbXVjaC4KCj4gICB7Cj4gICAgIGdydWJfZXJyX3Qg
ZXJyID0gR1JVQl9FUlJfTk9ORTsKPiAgICAgc3RydWN0IGdydWJfZmlsZSBwc2V1ZG9fZmlsZTsK
PiBAQCAtMTEwMSw3ICsxMTAxLDE0IEBAIGdydWJfYnVpbGRfc3RhdGljX3RydXN0ZWRfbGlzdCAo
Y29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVyKQo+ICAgICBpZiAoZXJyICE9
IEdSVUJfRVJSX05PTkUpCj4gICAgICAgcmV0dXJuIGVycjsKPiAgIAo+IC0gIGVyciA9IGdydWJf
YWRkX2NlcnRpZmljYXRlIChjZXJ0X2RhdGEsIGNlcnRfZGF0YV9zaXplLCAmZ3J1Yl9kYiwgMSk7
Cj4gKyAgaWYgKG1vZGUpCj4gKyAgICB7Cj4gKyAgICAgIGVyciA9IGdydWJfaXNfZGlzdHJ1c3Rl
ZF9jZXJ0X2hhc2ggKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUpOwo+ICsgICAgICBpZiAoZXJy
ICE9IEdSVUJfRVJSX05PTkUpCj4gKyAgICAgICAgcmV0dXJuIGVycjsKPiArICAgIH0KPiArCj4g
KyAgZXJyID0gZ3J1Yl9hZGRfY2VydGlmaWNhdGUgKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUs
ICZncnViX2RiLCBtb2RlKTsKPiAgICAgaWYgKGNlcnRfZGF0YSAhPSBOVUxMKQo+ICAgICAgIGdy
dWJfZnJlZSAoY2VydF9kYXRhKTsKPiAgIAo+IEBAIC0xMTU0LDYgKzExNjEsMjAgQEAgZ3J1Yl9y
ZWxlYXNlX2Rpc3RydXN0ZWRfbGlzdCAodm9pZCkKPiAgICAgZ3J1Yl9tZW1zZXQgKCZncnViX2Ri
eCwgMHgwMCwgc2l6ZW9mIChncnViX2RieCkpOwo+ICAgfQo+ICAgCj4gK3N0YXRpYyBncnViX2Vy
cl90Cj4gK2dydWJfbG9hZF9zdGF0aWNfa2V5cyAoY29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hl
YWRlciAqaGVhZGVyLCBjb25zdCBncnViX2Jvb2xfdCBtb2RlKQo+ICt7Cj4gKyAgaW50IHJjID0g
R1JVQl9FUlJfTk9ORTsKPiArICBGT1JfTU9EVUxFUyAoaGVhZGVyKQo+ICsgICAgewo+ICsgICAg
ICAvKiBOb3QgYW4gRUxGIG1vZHVsZSwgc2tpcC4gICovCj4gKyAgICAgIGlmIChoZWFkZXItPnR5
cGUgIT0gT0JKX1RZUEVfWDUwOV9QVUJLRVkpCj4gKyAgICAgICAgY29udGludWU7Cj4gKyAgICAg
IHJjID0gZ3J1Yl9idWlsZF9zdGF0aWNfdHJ1c3RlZF9saXN0IChoZWFkZXIsIG1vZGUpOwoKRG8g
eW91IGhhdmUgdG8gY2hlY2sgcmMgYXQgdGhpcyBwb2ludD8KCj4gKyAgICB9Cj4gKyAgcmV0dXJu
IHJjOwo+ICt9Cj4gKwo+ICAgR1JVQl9NT0RfSU5JVCAoYXBwZW5kZWRzaWcpCj4gICB7Cj4gICAg
IGludCByYzsKPiBAQCAtMTE3MiwyNiArMTE5MywyOSBAQCBHUlVCX01PRF9JTklUIChhcHBlbmRl
ZHNpZykKPiAgIAo+ICAgICBpZiAoIWdydWJfdXNlX3BsYXRmb3JtX2tleXN0b3JlICYmIGNoZWNr
X3NpZ3MgPT0gY2hlY2tfc2lnc19mb3JjZWQpCj4gICAgICAgewo+IC0gICAgICBGT1JfTU9EVUxF
UyAoaGVhZGVyKQo+ICsgICAgICByYyA9IGdydWJfbG9hZF9zdGF0aWNfa2V5cyAoaGVhZGVyLCAw
KTsKPiArICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCj4gICAgICAgICAgIHsKPiAtICAg
ICAgICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAgKi8KPiAtICAgICAgICAgIGlmICho
ZWFkZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUwOV9QVUJLRVkpCj4gLSAgICAgICAgICAgIGNvbnRp
bnVlOwo+IC0KPiAtICAgICAgICAgIHJjID0gZ3J1Yl9idWlsZF9zdGF0aWNfdHJ1c3RlZF9saXN0
IChoZWFkZXIpOwo+IC0gICAgICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCj4gLSAgICAg
ICAgICAgIHsKPiAtICAgICAgICAgICAgICBncnViX3JlbGVhc2VfdHJ1c3RlZF9saXN0ICgpOwo+
IC0gICAgICAgICAgICAgIGdydWJfZXJyb3IgKHJjLCAic3RhdGljIHRydXN0ZWQgbGlzdCBjcmVh
dGlvbiBmYWlsZWQiKTsKPiAtICAgICAgICAgICAgfQo+IC0gICAgICAgICAgZWxzZQo+IC0gICAg
ICAgICAgICBncnViX3ByaW50ZiAoImFwcGVuZGVkc2lnOiB0aGUgdHJ1c3RlZCBsaXN0IG5vdyBo
YXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBrZXlzXG4iLAo+IC0gICAgICAgICAgICAgICAg
ICAgICAgICAgZ3J1Yl9kYi5rZXlfZW50cmllcyk7Cj4gKyAgICAgICAgICBncnViX3JlbGVhc2Vf
dHJ1c3RlZF9saXN0ICgpOwo+ICsgICAgICAgICAgZ3J1Yl9lcnJvciAocmMsICJzdGF0aWMgdHJ1
c3RlZCBsaXN0IGNyZWF0aW9uIGZhaWxlZCIpOwo+ICAgICAgICAgICB9Cj4gKyAgICAgIGVsc2UK
PiArICAgICAgICBncnViX3ByaW50ZiAoImFwcGVuZGVkc2lnOiB0aGUgdHJ1c3RlZCBsaXN0IG5v
dyBoYXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBrZXlzXG4iLAo+ICsgICAgICAgICAgICAg
ICAgICAgICBncnViX2RiLmtleV9lbnRyaWVzKTsKPiArCj4gICAgICAgfQo+ICAgICBlbHNlIGlm
IChncnViX3VzZV9wbGF0Zm9ybV9rZXlzdG9yZSAmJiBjaGVja19zaWdzID09IGNoZWNrX3NpZ3Nf
Zm9yY2VkKQo+ICAgICAgIHsKPiAtICAgICAgcmMgPSBncnViX2NyZWF0ZV90cnVzdGVkX2xpc3Qg
KCk7Cj4gKwo+ICsgICAgICBpZiAoZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZS51c2Vfc3RhdGljX2tl
eXMgPT0gMSkKCmlmIChncnViX3BsYXRmb3JtX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cykKCj4g
KyAgICAgICAgewo+ICsgICAgICAgICAgZ3J1Yl9wcmludGYgKCJXYXJuaW5nOiBkYiB2YXJpYWJs
ZSBpcyBub3QgYXZhaWxhYmxlIGF0IFBLUyBhbmQgdXNpbmcgYSBzdGF0aWMga2V5cyAiCj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgImFzIGEgZGVmYXVsdCBrZXkgaW4gdHJ1c3RlZCBsaXN0XG4i
KTsKPiArICAgICAgICAgIHJjID0gZ3J1Yl9sb2FkX3N0YXRpY19rZXlzIChoZWFkZXIsIDEpOwo+
ICsgICAgICAgIH0KPiArICAgICAgZWxzZQo+ICsgICAgICAgIHJjID0gZ3J1Yl9jcmVhdGVfdHJ1
c3RlZF9saXN0ICgpOwo+ICsKPiAgICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQo+ICAg
ICAgICAgICB7Cj4gICAgICAgICAgICAgZ3J1Yl9yZWxlYXNlX3RydXN0ZWRfbGlzdCAoKTsKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
