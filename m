Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D32F3CAC5B8
	for <grub-devel@archiver.kernel.org>; Tue, 30 Sep 2025 09:03:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v3WFR-0007M2-Id; Tue, 30 Sep 2025 05:02:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v3WFK-0007Kf-HL
 for grub-devel@gnu.org; Tue, 30 Sep 2025 05:02:07 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v3WFA-00046s-Ee
 for grub-devel@gnu.org; Tue, 30 Sep 2025 05:02:05 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58U8GDPk013451;
 Tue, 30 Sep 2025 09:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ajuvmW
 AsaVbLHh0CpkVcfzD9CbeAMvxhyYxV3wkxw+8=; b=W8n8c2qQNgA/6dIcIw8ex6
 sTazBJmqTFuUiffI5UlTzrmQVIkiQBqEh73tYpBGJQxL9ZfGyN9lapB6ubUNRcS1
 qx3Rt9O1vJgCrSEL5xSagA3hmU9caSQ0WKeSekoiyg+LJv6YLxYSJsi7tI7KB9YP
 t6Vs46rTK2t10s+IOzNOMCKan09tbJzgrsER/py5i+iPrXWXK7GAmOe6QUW2aWAu
 kEBvT4c5mgxosIIoEeXoWV7VR61fRwiljwXy7iz5vJJ62FZ66bMNKogn4kdOSQ3m
 w1Un5N5tVL79yKKNaXIC5QdX+3yZ/s/3BJJnkmBOKX7Y2oddRyPCIwJiSlojkL4w
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e6bhfdnq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 30 Sep 2025 09:00:48 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58U6SOD1001543;
 Tue, 30 Sep 2025 09:00:48 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49evfj2a4n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 30 Sep 2025 09:00:48 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58U90liX10945494
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 30 Sep 2025 09:00:47 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5A7A758066;
 Tue, 30 Sep 2025 09:00:47 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EBCAA5805D;
 Tue, 30 Sep 2025 09:00:46 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 30 Sep 2025 09:00:46 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 30 Sep 2025 14:30:46 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: lsandova@redhat.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] memtools: add lsmemregions command
In-Reply-To: <mailman.55.1758988812.1664.grub-devel@gnu.org>
References: <mailman.55.1758988812.1664.grub-devel@gnu.org>
Message-ID: <bf542c558113888b809d7985d038de62@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Se/6t/Ru c=1 sm=1 tr=0 ts=68db9c40 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=20KFwNOVAAAA:8
 a=nGCWnVNiXMC7bNVx2u4A:9 a=CjuIK1q_8ugA:10 a=kaDOruKmONRLLh8uCUk0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAxMCBTYWx0ZWRfXwyG1qDxyComW
 c4EgsuvA1VwzQGUwR1feZQcNbM1LFbycbkaXnmMVgz4zHkOJBQfPGjULXd2dZueGZz7S6L4kqsv
 NBKjMn2aBSzxc+mYzSNrJvVLMpwaT+2Nez3CzjV60e6IkCu3BfWboLVfrvlFcq3dt3zy7R1kJSl
 SkLO+oHovw8bYRd9Yym8pybX4AE/QNbnDIFtLZ96JlDEEMTTIrJ6Vmj+WDfTcXzf8ng3xOu52ot
 X5ljkyY9SbzcBWuil4flxS7ecD5tsGGCFxaTz7xebT1S4VoD0HSrYjV9CXg/GMQHjeIexO09X8H
 arB4bkW9S34lisN4lfmABG6KuFIaqD5H1wfKDIUE1gz/f0/BZDn3jnd+a3msiqwgUCys7KKmIpH
 lwXnOmwP5mD3Z9ahNsugWTPvcyh8LA==
X-Proofpoint-GUID: K2J4WmpY1XE5vTL9ra5r_Z11cxOzVran
X-Proofpoint-ORIG-GUID: K2J4WmpY1XE5vTL9ra5r_Z11cxOzVran
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-30_01,2025-09-29_04,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1011 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270010
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gMjAyNS0wOS0yNyAyMTozMCwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IEZyaSwgMjYgU2VwIDIwMjUgMTc6MDQ6NDggLTA2MDAKPiBGcm9t
OiBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhhdC5jb20+Cj4gVG86IGdydWItZGV2ZWxAZ251
Lm9yZwo+IFN1YmplY3Q6IFtQQVRDSF0gbWVtdG9vbHM6IGFkZCBsc21lbXJlZ2lvbnMgY29tbWFu
ZAo+IE1lc3NhZ2UtSUQ6IDwyMDI1MDkyNjIzMDQ0OC41NzI2MjktMS1sc2FuZG92YUByZWRoYXQu
Y29tPgo+IENvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD0iVVMtQVNDSUkiOyB4LWRl
ZmF1bHQ9dHJ1ZQo+IAo+IFByaW50cyBtZW1vcnkgcmVnaW9ucyBnZW5lcmFsIGluZm9ybWF0aW9u
IGluY2x1ZGluZyBzaXplLCBudW1iZXIgb2YKPiBibG9ja3MsIHRvdGFsIGZyZWUgYW5kIHRvdGFs
IGFsbG9jYXRlZCBtZW1vcnkgcGVyIHJlZ2lvbi4gVGhlIHJlYXNvbgo+IGJlaGluZCBpcyB0byBo
YXZlIGEgdG9vbCB0aGF0IHNob3dzIGdlbmVyYWwgaW5mb3JtYXRpb24gYWJvdXQgcmVnaW9ucwo+
IGFuZCBob3cgZnJhZ21lbnRlZCB0aGUgbWVtb3J5IGlzIGF0IHNvbWUgcGFydGljdWxhciB0aW1l
Lgo+IAo+IEJlbG93IGlzIGFuIGV4YW1wbGUgc2hvd2luZyBob3cgdGhpcyB0b29sIGJlZm9yZSBh
bmQgYWZ0ZXIgbWVtb3J5Cj4gc3RyZXNzLgo+IAo+ICAgICBncnViPiBsc21lbXJlZ2lvbnMKPiAK
PiAgICAgUmVnaW9uIDB4NzhmNmUwMDAgKHNpemUgMzM1NTQzNjggYmxvY2tzIDEwNDg1NzQgZnJl
ZSAyNzMyNTQ3MiBhbGxvYyAKPiA2MjMyNzY4KQo+IAo+ICAgICA+IHN0cmVzc19iaWdfYWxsb2Nh
dGlvbnMKPiAgICAgLi4uCj4gCj4gICAgIGdydWI+IGxzbWVtcmVnaW9ucwo+IAo+ICAgICBSZWdp
b24gMHg3YWY4ZTAwMCAoc2l6ZSA0MDMyIGJsb2NrcyAxMjYgZnJlZSAyNzIwIGFsbG9jIDEzMTIp
Cj4gICAgIFJlZ2lvbiAweDgwYzAwMCAoc2l6ZSA4MTg1NiBibG9ja3MgMjU1OCBmcmVlIDgxODU2
IGFsbG9jIDApCj4gICAgIFJlZ2lvbiAweDdkMTY1MDAwIChzaXplIDE2Nzg3MiBibG9ja3MgNTI0
NiBmcmVlIDE2Nzg3MiBhbGxvYyAwKQo+ICAgICBSZWdpb24gMHg3ZDBiZjAwMCAoc2l6ZSA2NTUy
OTYgYmxvY2tzIDIwNDc4IGZyZWUgNjU1Mjk2IGFsbG9jIDApCj4gICAgIFJlZ2lvbiAweDdlZTAw
MDAwIChzaXplIDEzMzExMzYgYmxvY2tzIDQxNTk4IGZyZWUgMTMzMTEzNiBhbGxvYyAwKQo+ICAg
ICBSZWdpb24gMHgxMDAwMDAgKHNpemUgNzM4NTAyNCBibG9ja3MgMjMwNzgyIGZyZWUgNzM4NTAy
NCBhbGxvYyAwKQo+ICAgICBSZWdpb24gMHg3YWY5NTAwMCAoc2l6ZSAyNTM4Mjg0OCBibG9ja3Mg
NzkzMjE0IGZyZWUgMjUzODI4NDggYWxsb2MgCj4gMCkKPiAgICAgUmVnaW9uIDB4MTc4MDAwMCAo
c2l6ZSAyMDM4MzU3OTUyIGJsb2NrcyA2MzY5ODY4NiBmcmVlIDIwNzc1MTc1MzYKPiBhbGxvYyA1
NDQ1NTY4KQo+IAo+IFNpZ25lZC1vZmYtYnk6IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0
LmNvbT4KPiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbXRvb2xzLmMgfCAxNyArKysrKysr
KysrKysrKystCj4gIGdydWItY29yZS9rZXJuL21tLmMgICAgICAgICAgIHwgMzcgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgaW5jbHVkZS9ncnViL21tLmggICAgICAgICAg
ICAgfCAgMSArCj4gIDMgZmlsZXMgY2hhbmdlZCwgNTQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlv
bigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbWVtdG9vbHMuYyAKPiBi
L2dydWItY29yZS9jb21tYW5kcy9tZW10b29scy5jCj4gaW5kZXggYWUwYTliZWMzNS4uMDgyOTk0
OWRiYyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbWVtdG9vbHMuYwo+ICsrKyBi
L2dydWItY29yZS9jb21tYW5kcy9tZW10b29scy5jCj4gQEAgLTUzLDYgKzUzLDE4IEBAIGdydWJf
Y21kX2xzZnJlZW1lbSAoZ3J1Yl9jb21tYW5kX3QgY21kCj4gX19hdHRyaWJ1dGVfXyAoKHVudXNl
ZCkpLAo+ICAgIHJldHVybiAwOwo+ICB9Cj4gCj4gK3N0YXRpYyBncnViX2Vycl90Cj4gK2dydWJf
Y21kX2xzbWVtcmVnaW9ucyAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVz
ZWQpKSwKPiArCQkgaW50IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ICsJCSBjaGFy
ICoqYXJncyBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSkpCj4gKwoKSGkgTGVvLAoKSW5kZW50YXRp
b24gc2VlbXMgbGl0dGxlIG9mZiBpbiBhYm92ZSB0d28gbGluZXMuIENvdWxkIHlvdSBwbGVhc2Ug
CnJlY2hlY2shCgo+ICt7Cj4gKyNpZm5kZWYgR1JVQl9NQUNISU5FX0VNVQo+ICsgIGdydWJfbW1f
ZHVtcF9yZWdpb25zICgpOwo+ICsjZW5kaWYKPiArCj4gKyAgcmV0dXJuIDA7Cj4gK30KPiAKPiAg
c3RhdGljIGdydWJfZXJyX3QKPiAgZ3J1Yl9jbWRfc3RyZXNzX2JpZ19hbGxvY3MgKGdydWJfY29t
bWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fIAo+ICgodW51c2VkKSksCj4gQEAgLTEzMiw3ICsxNDQs
NyBAQCBncnViX2NtZF9zdHJlc3NfYmlnX2FsbG9jcyAoZ3J1Yl9jb21tYW5kX3QgY21kCj4gX19h
dHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+ICB9Cj4g
Cj4gLXN0YXRpYyBncnViX2NvbW1hbmRfdCBjbWRfbHNtZW0sIGNtZF9sc2ZyZWVtZW0sIGNtZF9z
YmE7Cj4gK3N0YXRpYyBncnViX2NvbW1hbmRfdCBjbWRfbHNtZW0sIGNtZF9sc2ZyZWVtZW0sIGNt
ZF9sc21lbXJlZ2lvbnMsIAo+IGNtZF9zYmE7Cj4gCj4gIEdSVUJfTU9EX0lOSVQgKG1lbXRvb2xz
KQo+ICB7Cj4gQEAgLTE0MCw2ICsxNTIsOCBAQCBHUlVCX01PRF9JTklUIChtZW10b29scykKPiAg
CQkJCSAgICAgMCwgTl8oIkxpc3QgZnJlZSBhbmQgYWxsb2NhdGVkIG1lbW9yeSBibG9ja3MuIikp
Owo+ICAgIGNtZF9sc2ZyZWVtZW0gPSBncnViX3JlZ2lzdGVyX2NvbW1hbmQgKCJsc2ZyZWVtZW0i
LCAKPiBncnViX2NtZF9sc2ZyZWVtZW0sCj4gIAkJCQkJIDAsIE5fKCJMaXN0IGZyZWUgbWVtb3J5
IGJsb2Nrcy4iKSk7Cj4gKyAgY21kX2xzbWVtcmVnaW9ucyA9IGdydWJfcmVnaXN0ZXJfY29tbWFu
ZCAoImxzbWVtcmVnaW9ucyIsCj4gZ3J1Yl9jbWRfbHNtZW1yZWdpb25zLAo+ICsJCQkJCSAwLCBO
XygiTGlzdCBtZW1vcnkgcmVnaW9ucy4iKSk7CgpDb3VsZCB5b3UgcGxlYXNlIHJlY2hlY2sgdGhl
IGluZGVudGF0aW9uIGhlcmUhCgo+ICAgIGNtZF9zYmEgPSBncnViX3JlZ2lzdGVyX2NvbW1hbmQg
KCJzdHJlc3NfYmlnX2FsbG9jcyIsCj4gZ3J1Yl9jbWRfc3RyZXNzX2JpZ19hbGxvY3MsCj4gIAkJ
CQkgICAwLCBOXygiU3RyZXNzIHRlc3QgbGFyZ2UgYWxsb2NhdGlvbnMuIikpOwo+ICB9Cj4gQEAg
LTE0OCw1ICsxNjIsNiBAQCBHUlVCX01PRF9GSU5JIChtZW10b29scykKPiAgewo+ICAgIGdydWJf
dW5yZWdpc3Rlcl9jb21tYW5kIChjbWRfbHNtZW0pOwo+ICAgIGdydWJfdW5yZWdpc3Rlcl9jb21t
YW5kIChjbWRfbHNmcmVlbWVtKTsKPiArICBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAoY21kX2xz
bWVtcmVnaW9ucyk7Cj4gICAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF9zYmEpOwo+ICB9
Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21tLmMgYi9ncnViLWNvcmUva2Vybi9tbS5j
Cj4gaW5kZXggMDI3YTI1Y2QxZi4uODExMmFmNWE2OSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUv
a2Vybi9tbS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vbW0uYwo+IEBAIC03ODYsNiArNzg2LDQz
IEBAIGdydWJfbW1fZHVtcCAodW5zaWduZWQgbGluZW5vKQo+ICAgIGdydWJfcHJpbnRmICgiXG4i
KTsKPiAgfQo+IAo+ICt2b2lkCj4gK2dydWJfbW1fZHVtcF9yZWdpb25zICh2b2lkKQo+ICt7Cj4g
KyAgZ3J1Yl9tbV9yZWdpb25fdCByOwo+ICsgIGdydWJfbW1faGVhZGVyX3QgcDsKPiArICBncnVi
X3NpemVfdCBudW1fYmxvY2tzLCBzdW1fZnJlZSwgc3VtX2FsbG9jOwo+ICsKPiArICBmb3IgKHIg
PSBncnViX21tX2Jhc2U7IHI7IHIgPSByLT5uZXh0KQo+ICsgICAgewo+ICsgICAgICBudW1fYmxv
Y2tzID0gMDsKPiArICAgICAgc3VtX2ZyZWUgPSAwOwo+ICsgICAgICBzdW1fYWxsb2MgPSAwOwo+
ICsKPiArICAgICAgZm9yIChwID0gKGdydWJfbW1faGVhZGVyX3QpIEFMSUdOX1VQICgoZ3J1Yl9h
ZGRyX3QpIChyICsgMSksCj4gKwkJCQkJICAgIEdSVUJfTU1fQUxJR04pOwo+ICsJICAgKGdydWJf
YWRkcl90KSBwIDwgKGdydWJfYWRkcl90KSAocisxKSArIHItPnNpemU7Cj4gKwkgICBwKyssIG51
bV9ibG9ja3MrKykKClRoaXMgImZvciIgbG9va3MgYSBsaXR0bGUgbWVzc3ksIGlmIHdlIGNhbiBt
YWRlIGl0IGEgbGl0dGxlIGJldHRlciAKdmlzdWFsbHkgd291bGQgYmUgZ3JlYXQgZm9yIGNvZGUg
dW5kZXJzdGFuZGluZy4gU29tZXRoaW5nIGxpa2UgdGhpcyAKYmVsb3cgb3IgYW55IG90aGVyIHdh
eSB0b28gd291bGQgYmUgZ3JlYXQuCgppbml0X3AgPSAoZ3J1Yl9tbV9oZWFkZXJfdCkgQUxJR05f
VVAgKChncnViX2FkZHJfdCkgKHIgKyAKMSksR1JVQl9NTV9BTElHTik7Cgpmb3IgKHAgPSBpbml0
X3AgOyAoZ3J1Yl9hZGRyX3QpIHAgPCAoZ3J1Yl9hZGRyX3QpIChyKzEpICsgci0+c2l6ZTsgcCsr
LCAKbnVtX2Jsb2NrcysrKQoKCj4gKwl7Cj4gKwkgIHN3aXRjaCAocC0+bWFnaWMpCj4gKwkgICAg
ewo+ICsJICAgIGNhc2UgR1JVQl9NTV9GUkVFX01BR0lDOgo+ICsJICAgICAgc3VtX2ZyZWUgKz0g
cC0+c2l6ZTsKPiArCSAgICAgIGJyZWFrOwo+ICsJICAgIGNhc2UgR1JVQl9NTV9BTExPQ19NQUdJ
QzoKPiArCSAgICAgIHN1bV9hbGxvYyArPSBwLT5zaXplOwo+ICsJICAgICAgYnJlYWs7Cj4gKwkg
ICAgfQo+ICsJfQo+ICsKPiArICAgICAgZ3J1Yl9wcmludGYgKCJSZWdpb24gJXAgKHNpemUgJSIg
UFJJdUdSVUJfU0laRSAiIGJsb2NrcyAlIgo+IFBSSXVHUlVCX1NJWkUgIiBmcmVlICUiIFBSSXVH
UlVCX1NJWkUgIiBhbGxvYyAlIiBQUkl1R1JVQl9TSVpFCj4gIilcblxuIiwKPiArCQkgICByLCBy
LT5zaXplLCBudW1fYmxvY2tzLCBzdW1fZnJlZSA8PCBHUlVCX01NX0FMSUdOX0xPRzIsCj4gc3Vt
X2FsbG9jIDw8IEdSVUJfTU1fQUxJR05fTE9HMik7CgpQbGVhc2UgcmVjaGVjayB0aGUgSW5kZW50
YXRpb24gaGVyZS4KClRoYW5rIHlvdSEKClJlZ2FyZHMsCkF2bmlzaCBDaG91aGFuCgo+ICsKPiAr
ICAgIH0KPiArCj4gKyAgZ3J1Yl9wcmludGYgKCJcbiIpOwo+ICt9Cj4gKwo+ICB2b2lkICoKPiAg
Z3J1Yl9kZWJ1Z19jYWxsb2MgKGNvbnN0IGNoYXIgKmZpbGUsIGludCBsaW5lLCBncnViX3NpemVf
dCBubWVtYiwKPiBncnViX3NpemVfdCBzaXplKQo+ICB7Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9tbS5oIGIvaW5jbHVkZS9ncnViL21tLmgKPiBpbmRleCA1MWVjMGI4ZjliLi4wNjk1NjQ4
NGM2IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9tbS5oCj4gKysrIGIvaW5jbHVkZS9ncnVi
L21tLmgKPiBAQCAtMTAwLDYgKzEwMCw3IEBAIGV4dGVybiBpbnQgRVhQT1JUX1ZBUihncnViX21t
X2RlYnVnKTsKPiAKPiAgdm9pZCBFWFBPUlRfRlVOQyhncnViX21tX2R1bXBfZnJlZSkgKHZvaWQp
Owo+ICB2b2lkIEVYUE9SVF9GVU5DKGdydWJfbW1fZHVtcCkgKHVuc2lnbmVkIGxpbmVubyk7Cj4g
K3ZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl9tbV9kdW1wX3JlZ2lvbnMpICh2b2lkKTsKPiAKPiAgI2Rl
ZmluZSBncnViX2NhbGxvYyhubWVtYiwgc2l6ZSkJXAo+ICAgIGdydWJfZGVidWdfY2FsbG9jIChH
UlVCX0ZJTEUsIF9fTElORV9fLCBubWVtYiwgc2l6ZSkKPiAtLQo+IDIuNTAuMQoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
