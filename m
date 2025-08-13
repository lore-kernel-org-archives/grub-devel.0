Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69551C87FCF
	for <grub-devel@archiver.kernel.org>; Wed, 13 Aug 2025 14:50:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umCo5-0007Ts-W9; Wed, 13 Aug 2025 10:50:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1umCo2-0007T5-NQ
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:50:22 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1umCnw-00016j-Oq
 for grub-devel@gnu.org; Wed, 13 Aug 2025 10:50:21 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57DBnD6l029429;
 Wed, 13 Aug 2025 14:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ifFZYT
 +GIliGizcFZXESuCHkz145+OwXlAsthpIyVxY=; b=maSeAIU0DLm9CkTo/rxf8q
 otPzWWEUR3J56n0VY8V3Z5gYIRLFpZ0m4n3GmZHjvdKxMFRHp/EszjrkoJx3VWx/
 xOT1aZJXtDZ4m7BCgmab1cFNei7ZJwc+iuABvnkB3KYU3qszzn+mIzngwVsTfzql
 joKDVxnN2Evpu19Uudnkhuc/F+pGITi4o4aqqnwn8GAhKSl/pkcVQiBGRxxNzXOy
 OPrVo6A6aVZjiQZayhSHra3HVIS/tpD2giQOt1DIMMdJltu42QHBGMQEWOAlGsQI
 vMKr7eA8cgCLJdJJLcXX5j6wDHQwWqhcL1NGED8n+AoOi9BMNdkeatwvYpBkoICg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48dwudd392-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 13 Aug 2025 14:50:10 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57DCvOit025713;
 Wed, 13 Aug 2025 14:50:09 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 48ejvmfg9p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 13 Aug 2025 14:50:08 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57DEo5nZ42008926
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 13 Aug 2025 14:50:05 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3122520043;
 Wed, 13 Aug 2025 14:50:05 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1970620040;
 Wed, 13 Aug 2025 14:50:03 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.16.44])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 13 Aug 2025 14:50:02 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v6 15/20] appended signatures: Read default db keys from
 the ELF Note
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250813144332.ib7ljpksyfcrprmh@tomti.i.net-space.pl>
Date: Wed, 13 Aug 2025 20:19:52 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Message-Id: <54EE0A61-66D6-4507-8793-324B57EAA246@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
 <20250729145156.3522-16-sudhakar@linux.ibm.com>
 <20250813144332.ib7ljpksyfcrprmh@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDIyNCBTYWx0ZWRfX78aBHI8U0wnl
 GsBjrcEglBB6jUUdVnP/1SCdWOq5mNvpOfdCt1NR1ImSv6ymBXuqbfd3XUOrxjIO2/t5uFTLzWV
 evbrByKlmTlhrNazGMaWBCdgUaHT7kaK4gTYgYyApSkTphJZ1nfPvqqRdHrZ8pWkSy7aOUZyD+8
 qYIVggMrXlTMp38GacW6CHWRG5TmpMZvfWfHMU4+0BVh92vNMYcUYNvQQ9gh8VBHroUjHeIyT3z
 firW30Dfh4PPj2VR620xZFewjph3E6zVJZR76Wjg5Wo/BBz9Qj9Ogmsga/DDgKUXUTghRQx0dYK
 1TEO7FPqjz7X4d2ct0DasvLgNm/Z75OSYFvFNTY63rJaN1Xgl1pMegm9HVg8F+8Z/iJyZt4ZzeD
 2VZ+rlu1
X-Authority-Analysis: v=2.4 cv=d/31yQjE c=1 sm=1 tr=0 ts=689ca622 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=rkJ3ZaabW1ldYPoT5QwA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: LyTf5_-L0iM080w0z8k4vH_Nnpw14eD3
X-Proofpoint-ORIG-GUID: LyTf5_-L0iM080w0z8k4vH_Nnpw14eD3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-13_01,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 priorityscore=1501 phishscore=0
 spamscore=0 adultscore=0 bulkscore=0 malwarescore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2508120224
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDEzIEF1ZyAyMDI1LCBhdCA4OjEz4oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gVHVlLCBKdWwgMjksIDIwMjUgYXQgMDg6MjE6NTFQ
TSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBJZiBTZWN1cmUgQm9vdCBpcyBl
bmFibGVkIHdpdGggZHluYW1pYyBrZXkgbWFuYWdlbWVudCBtb2RlIGFuZCB0aGUKPj4gdXNlX3N0
YXRpY19rZXlzIGZsYWcgaXMgc2V0LCB0aGVuIHJlYWQgdGhlIHN0YXRpYyBrZXlzIGFzIGEgZGIg
ZGVmYXVsdAo+PiBrZXlzIGZyb20gdGhlIEVMRiBOb3RlIGFuZCBhZGQgc3RvcmVkIGluIHRoZSBk
YiBsaXN0Lgo+IAo+IHMvc3RvcmVkIGluIHRoZSBkYiBsaXN0L3RoZW0gaW50byB0aGUgZGIvClN1
cmUsIHdpbGwgZG8uCj4gCj4+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3Vk
aGFrYXJAbGludXguaWJtLmNvbT4KPj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KPj4gUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4KPj4gLS0tCj4+IGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9h
cHBlbmRlZHNpZy5jIHwgNTcgKysrKysrKysrKysrKystLS0tLS0KPj4gMSBmaWxlIGNoYW5nZWQs
IDQyIGluc2VydGlvbnMoKyksIDE1IGRlbGV0aW9ucygtKQo+PiAKPj4gZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKPj4gaW5kZXggZjY5NmVmNDc2Li5mYTkw
OGI5NjMgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBl
bmRlZHNpZy5jCj4+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jCj4+IEBAIC0xMDUxLDcgKzEwNTEsNyBAQCBjcmVhdGVfZGJ4X2xpc3QgKHZvaWQpCj4+
ICAqIHBhcnNlIGl0LCBhbmQgYWRkIGl0IHRvIHRoZSBkYiBsaXN0Lgo+PiAgKi8KPj4gc3RhdGlj
IGdydWJfZXJyX3QKPj4gLWJ1aWxkX3N0YXRpY19kYl9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1Yl9t
b2R1bGVfaGVhZGVyICpoZWFkZXIpCj4+ICtidWlsZF9zdGF0aWNfZGJfbGlzdCAoY29uc3Qgc3Ry
dWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVyLCBjb25zdCBib29sIGlzX3BrcykKPj4gewo+
PiAgIGdydWJfZXJyX3QgZXJyOwo+PiAgIHN0cnVjdCBncnViX2ZpbGUgcHNldWRvX2ZpbGU7Cj4+
IEBAIC0xMDcwLDYgKzEwNzAsMTIgQEAgYnVpbGRfc3RhdGljX2RiX2xpc3QgKGNvbnN0IHN0cnVj
dCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcikKPj4gICBpZiAoZXJyICE9IEdSVUJfRVJSX05P
TkUpCj4+ICAgICByZXR1cm4gZXJyOwo+PiAKPj4gKyAgaWYgKGlzX3BrcyA9PSB0cnVlKQo+PiAr
ICAgIHsKPj4gKyAgICAgIGlmIChpc19kYnhfY2VydF9oYXNoIChjZXJ0X2RhdGEsIGNlcnRfZGF0
YV9zaXplKSA9PSB0cnVlKQo+PiArICAgICAgICByZXR1cm4gR1JVQl9FUlJfQUNDRVNTX0RFTklF
RDsKPj4gKyAgICB9Cj4+ICsKPj4gICBlcnIgPSBhZGRfY2VydGlmaWNhdGUgKGNlcnRfZGF0YSwg
Y2VydF9kYXRhX3NpemUsICZkYiwgdHJ1ZSk7Cj4+ICAgZ3J1Yl9mcmVlIChjZXJ0X2RhdGEpOwo+
PiAKPj4gQEAgLTExMjIsNiArMTEyOCwyNSBAQCBmcmVlX2RieF9saXN0ICh2b2lkKQo+PiAgIGdy
dWJfbWVtc2V0ICgmZGJ4LCAwLCBzaXplb2YgKGRieCkpOwo+PiB9Cj4+IAo+PiArc3RhdGljIGdy
dWJfZXJyX3QKPj4gK2xvYWRfc3RhdGljX2tleXMgKGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9o
ZWFkZXIgKmhlYWRlciwgY29uc3QgYm9vbCBpc19wa3MpCj4+ICt7Cj4+ICsgIGludCByYyA9IEdS
VUJfRVJSX05PTkU7Cj4+ICsKPj4gKyAgRk9SX01PRFVMRVMgKGhlYWRlcikKPj4gKyAgICB7Cj4+
ICsgICAgICAvKiBOb3QgYW4gRUxGIG1vZHVsZSwgc2tpcC4gICovCj4gCj4gQ29tbWVudCBzYXlz
IGRpZmZlcmVudCB0aGluZyB0aGFuIHRoZSAiaWYiIGJlbG93IGRvZXMuLi4KClN1cmUuIFdpbGwg
Y29ycmVjdCBpdC4KPiAKPj4gKyAgICAgIGlmIChoZWFkZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUw
OV9QVUJLRVkpCj4+ICsgICAgICAgIGNvbnRpbnVlOwo+PiArCj4+ICsgICAgICByYyA9IGJ1aWxk
X3N0YXRpY19kYl9saXN0IChoZWFkZXIsIGlzX3Brcyk7Cj4+ICsgICAgICBpZiAocmMgIT0gR1JV
Ql9FUlJfTk9ORSkKPj4gKyAgICAgICAgcmV0dXJuIHJjOwo+PiArICAgIH0KPj4gKwo+PiArICBy
ZXR1cm4gcmM7Cj4+ICt9Cj4+ICsKPj4gR1JVQl9NT0RfSU5JVCAoYXBwZW5kZWRzaWcpCj4+IHsK
Pj4gICBpbnQgcmM7Cj4+IEBAIC0xMTQ3LDIxICsxMTcyLDE1IEBAIEdSVUJfTU9EX0lOSVQgKGFw
cGVuZGVkc2lnKQo+PiAgICAqLwo+PiAgIGlmIChncnViX3Brc191c2Vfa2V5c3RvcmUgPT0gZmFs
c2UgJiYgY2hlY2tfc2lncyA9PSB0cnVlKQo+PiAgICAgewo+PiAtICAgICAgRk9SX01PRFVMRVMg
KGhlYWRlcikKPj4gKyAgICAgIHJjID0gbG9hZF9zdGF0aWNfa2V5cyAoaGVhZGVyLCBmYWxzZSk7
Cj4+ICsgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKPj4gICAgICAgICB7Cj4+IC0gICAg
ICAgICAgLyogTm90IGFuIEVMRiBtb2R1bGUsIHNraXAuICAqLwo+PiAtICAgICAgICAgIGlmICho
ZWFkZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUwOV9QVUJLRVkpCj4+IC0gICAgICAgICAgICBjb250
aW51ZTsKPj4gLSAgICAgICAgICByYyA9IGJ1aWxkX3N0YXRpY19kYl9saXN0IChoZWFkZXIpOwo+
PiAtICAgICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQo+PiAtICAgICAgICAgICAgewo+
PiAtICAgICAgICAgICAgICBmcmVlX2RiX2xpc3QgKCk7Cj4+IC0gICAgICAgICAgICAgIGdydWJf
ZXJyb3IgKHJjLCAic3RhdGljIGRiIGxpc3QgY3JlYXRpb24gZmFpbGVkIik7Cj4+IC0gICAgICAg
ICAgICB9Cj4+IC0gICAgICAgICAgZWxzZQo+PiAtICAgICAgICAgICAgZ3J1Yl9kcHJpbnRmICgi
YXBwZW5kZWRzaWciLCAidGhlIGRiIGxpc3Qgbm93IGhhcyAlIiBQUkl1R1JVQl9TSVpFICIgc3Rh
dGljIGtleXNcbiIsCj4+IC0gICAgICAgICAgICAgICAgICAgICAgICAgIGRiLmNlcnRfZW50cmll
cyk7Cj4+ICsgICAgICAgICAgZnJlZV9kYl9saXN0ICgpOwo+IAo+IEFnYWluLCB5b3Ugc2hvdWxk
IG5vdCBmcmVlIHBhcnRpYWwgZGIgbGlzdHMuIEkgd291bGQganVzdCBwcmludAo+IGEgd2Fybmlu
ZyBpbiBjYXNlIG9mIGVycm9y4oCmClN1cmUsIHdpbGwgZG8gaXQuCgpUaGFua3MsClN1ZGhha2Fy
Cj4gCj4gRGFuaWVsCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
