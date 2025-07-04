Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C46EEC8303D
	for <grub-devel@archiver.kernel.org>; Fri,  4 Jul 2025 15:14:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXi74-0001h0-QM; Fri, 04 Jul 2025 11:14:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXi6u-0001g5-30
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:13:56 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uXi6r-0004Ia-Pn
 for grub-devel@gnu.org; Fri, 04 Jul 2025 11:13:55 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 564D0Sr3006100;
 Fri, 4 Jul 2025 15:13:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=KX4bw2
 Qf+n1488m7ld45ghVrqVeWyj8OaDNnayKEXuw=; b=plcIRJPXZfcYfR8HJsVwkC
 N42YnCoBP9GQArh5XiSA77Dyr6pkM5UM2/+BUvO/h96VzdcdXgz+wSvQ0M1zeFXl
 sTCUOxLk7qXXmq7R8f1rbvg5HbWilnXHo6jyRWZBGqNL/eK9L9SDAJrtl2s9rIyC
 5Zt+YIBPrmebzX9rSLis8xJsUwfBJFGMjfb1AumFrAmtM1DsJ/zgC6nV0RwbTd/f
 WNkYJzoYA5RN75X/bVh9Z55YGYvu8ssNAu6lMAhqQA6RB1NmjWq37EYSezNr9z0M
 CcUvxRFQdwJEYvw1j0R/9HpOBsOEx0wTv5b8LBARn3+9HhRgLCepn+jiyxwNT4lA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47j82g9rs3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 04 Jul 2025 15:13:50 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 564EFMq6021117;
 Fri, 4 Jul 2025 15:13:49 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 47jtqutm3k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 04 Jul 2025 15:13:49 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 564FDlcK35193594
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 4 Jul 2025 15:13:47 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BD0932004B;
 Fri,  4 Jul 2025 15:13:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 46BC120043;
 Fri,  4 Jul 2025 15:13:47 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.214.106])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri,  4 Jul 2025 15:13:47 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.600.51.1.1\))
Subject: Re: [PATCH] arm64/xen: Use bool instead of int
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250704140516.352156-1-frediano.ziglio@cloud.com>
Date: Fri, 4 Jul 2025 20:43:35 +0530
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Message-Id: <0D405704-A52D-41D7-B33A-1CC12FC078F7@linux.ibm.com>
References: <20250704140516.352156-1-frediano.ziglio@cloud.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3826.600.51.1.1)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: eaa5kPdvduGIIDUdjl-SQ4TfNAuCgiN5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA0MDExMiBTYWx0ZWRfX4aQ/LyMkMym0
 AwVcQXQvUX6yKK2JtfqoxoOx3HIE4mSwkPp4RnOfMVvKQ7c27REr0kOjTGf6xV06IFImQyReiB7
 RX1HAv54woQgqdHpczXnLueD3KGbspdWWnP+J/PRiLkjTs5t+uQ9hJxa5shoQJ8j1xLrHLmshFV
 Hz6z2gJiJdJLDZKnD8RWsY8rkw2if7rT47Iq5KgiiNyFFC65Kbhta2S1H7nglbT4E69oe4ew/GV
 JxknFuxcQaxwDDVEVEKB65ApFtcj170IAQ6leJRJqkl9o06cJjMRCgNbMQXU8oxGjVGpI6b8plz
 8ue4cAIqi6JFWCFiVqJMHznW0WMXbIOTqOXEuYw1a+ZFmQ7UwrhBg3GzrKnm/MVA7uApob+S89E
 ZG/HWtgKxVfqixxdv9DaACgXTkdJqHPzoZ3gUNvkyzC4mmaD2kGgRvcamLxAqhITLBvO2IMu
X-Authority-Analysis: v=2.4 cv=LpeSymdc c=1 sm=1 tr=0 ts=6867efae cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=I779YDaTAAAA:8
 a=Kh1xyX6e9Gm44aDkLxoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: eaa5kPdvduGIIDUdjl-SQ4TfNAuCgiN5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-04_05,2025-07-04_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 spamscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011
 impostorscore=0 mlxscore=0 mlxlogscore=999 phishscore=0 suspectscore=0
 malwarescore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507040112
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.218, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

Cgo+IE9uIDQgSnVsIDIwMjUsIGF0IDc6MzXigK9QTSwgRnJlZGlhbm8gWmlnbGlvIHZpYSBHcnVi
LWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+IAo+IE1vcmUgcmVhZGFibGUsIGNv
dWxkIGNvbnN1bWUgbGVzcyBzcGFjZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBGcmVkaWFubyBaaWds
aW8gPGZyZWRpYW5vLnppZ2xpb0BjbG91ZC5jb20+Cj4gLS0tCj4gZ3J1Yi1jb3JlL2xvYWRlci9h
cm02NC94ZW5fYm9vdC5jIHwgMTQgKysrKysrKy0tLS0tLS0KPiAxIGZpbGUgY2hhbmdlZCwgNyBp
bnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bG9hZGVyL2FybTY0L3hlbl9ib290LmMgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hlbl9ib290
LmMKPiBpbmRleCA3MzFmMTkxM2EuLjhkYjFkOWRiMCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUv
bG9hZGVyL2FybTY0L3hlbl9ib290LmMKPiArKysgYi9ncnViLWNvcmUvbG9hZGVyL2FybTY0L3hl
bl9ib290LmMKPiBAQCAtNjcsNyArNjcsNyBAQCBzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5Cj4gewo+
ICAgc3RydWN0IHhlbl9ib290X2JpbmFyeSAqbmV4dDsKPiAgIHN0cnVjdCB4ZW5fYm9vdF9iaW5h
cnkgKipwcmV2Owo+IC0gIGludCBpc19oeXBlcnZpc29yOwo+ICsgIGJvb2wgaXNfaHlwZXJ2aXNv
cjsKCgpTb21ldGhpbmcgaXMgb2ZmIHdpdGggaW5kZW50aW9uIGhlcmUKPiAKPiAgIGdydWJfYWRk
cl90IHN0YXJ0Owo+ICAgZ3J1Yl9zaXplX3Qgc2l6ZTsKPiBAQCAtNzksNyArNzksNyBAQCBzdHJ1
Y3QgeGVuX2Jvb3RfYmluYXJ5Cj4gCj4gc3RhdGljIGdydWJfZGxfdCBteV9tb2Q7Cj4gCj4gLXN0
YXRpYyBpbnQgbG9hZGVkOwo+ICtzdGF0aWMgYm9vbCBsb2FkZWQ7ClNvbWV0aGluZyBpcyBvZmYg
d2l0aCBpbmRlbnRpb24gaGVyZQo+IAo+IHN0YXRpYyBzdHJ1Y3QgeGVuX2Jvb3RfYmluYXJ5ICp4
ZW5faHlwZXJ2aXNvcjsKPiBzdGF0aWMgc3RydWN0IHhlbl9ib290X2JpbmFyeSAqbW9kdWxlX2hl
YWQ7Cj4gQEAgLTMwNiw3ICszMDYsNyBAQCBhbGxfYmluYXJpZXNfdW5sb2FkICh2b2lkKQo+IHN0
YXRpYyBncnViX2Vycl90Cj4geGVuX3VubG9hZCAodm9pZCkKPiB7Cj4gLSAgbG9hZGVkID0gMDsK
PiArICBsb2FkZWQgPSBmYWxzZTsKClNvbWV0aGluZyBpcyBvZmYgd2l0aCBpbmRlbnRpb24gaGVy
ZQoKPiAgIGFsbF9iaW5hcmllc191bmxvYWQgKCk7Cj4gICBncnViX2ZkdF91bmxvYWQgKCk7Cj4g
ICBncnViX2RsX3VucmVmIChteV9tb2QpOwo+IEBAIC00MTAsNyArNDEwLDcgQEAgZ3J1Yl9jbWRf
eGVuX21vZHVsZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18oKHVudXNlZCkpLAo+
ICAgaWYgKCFtb2R1bGUpCj4gICAgIHJldHVybiBncnViX2Vycm5vOwo+IAo+IC0gIG1vZHVsZS0+
aXNfaHlwZXJ2aXNvciA9IDA7Cj4gKyAgbW9kdWxlLT5pc19oeXBlcnZpc29yID0gZmFsc2U7Cj4g
ICBtb2R1bGUtPmFsaWduID0gNDA5NjsKPiAKPiAgIGdydWJfZHByaW50ZiAoInhlbl9sb2FkZXIi
LCAiSW5pdCBtb2R1bGUgYW5kIG5vZGUgaW5mb1xuIik7Cj4gQEAgLTQ2Niw3ICs0NjYsNyBAQCBn
cnViX2NtZF94ZW5faHlwZXJ2aXNvciAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18g
KCh1bnVzZWQpKSwKPiAgIGlmICgheGVuX2h5cGVydmlzb3IpCj4gICAgIHJldHVybiBncnViX2Vy
cm5vOwo+IAo+IC0gIHhlbl9oeXBlcnZpc29yLT5pc19oeXBlcnZpc29yID0gMTsKPiArICB4ZW5f
aHlwZXJ2aXNvci0+aXNfaHlwZXJ2aXNvciA9IHRydWU7ClNhbWUgaGVyZS4KPiAgIHhlbl9oeXBl
cnZpc29yLT5hbGlnbgo+ICAgICA9IChncnViX3NpemVfdCkgbGgucGVfaW1hZ2VfaGVhZGVyLm9w
dGlvbmFsX2hlYWRlci5zZWN0aW9uX2FsaWdubWVudDsKPiAKPiBAQCAtNDc0LDcgKzQ3NCw3IEBA
IGdydWJfY21kX3hlbl9oeXBlcnZpc29yIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpLAo+ICAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfTk9ORSkKPiAgICAg
ewo+ICAgICAgIGdydWJfbG9hZGVyX3NldCAoeGVuX2Jvb3QsIHhlbl91bmxvYWQsIDApOwo+IC0g
ICAgICBsb2FkZWQgPSAxOwo+ICsgICAgICBsb2FkZWQgPSB0cnVlOwpTYW1lIGhlcmUuCj4gICAg
IH0KPiAKPiBmYWlsOgo+IEBAIC00ODIsNyArNDgyLDcgQEAgZmFpbDoKPiAgICAgZ3J1Yl9maWxl
X2Nsb3NlIChmaWxlKTsKPiAgIGlmIChncnViX2Vycm5vICE9IEdSVUJfRVJSX05PTkUpCj4gICAg
IHsKPiAtICAgICAgbG9hZGVkID0gMDsKPiArICAgICAgbG9hZGVkID0gZmFsc2U7CgpzYW1lIGhl
cmUKClRoYW5rcywKU3VkaGFrYXIKPiAgICAgICBhbGxfYmluYXJpZXNfdW5sb2FkICgpOwo+ICAg
ICAgIGdydWJfZGxfdW5yZWYgKG15X21vZCk7Cj4gICAgIH0KPiAtLSAKPiAyLjQzLjAKPiAKPiAK
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
