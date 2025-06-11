Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00F0AC677C4
	for <grub-devel@archiver.kernel.org>; Wed, 11 Jun 2025 03:30:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uPCAQ-0001Ie-AE; Tue, 10 Jun 2025 23:30:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uPCAO-0001I2-2e
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:30:20 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uPCAM-0003qw-4F
 for grub-devel@gnu.org; Tue, 10 Jun 2025 23:30:19 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AG4ARL021223;
 Wed, 11 Jun 2025 03:30:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=9cGleA
 ILDcZ/TbJP0idD+AwJoZAz6Y1a3PcrF3AAlCk=; b=g/GdPLdpW5qNl9QgfKmuMI
 WXYixs6TpAP3n1MV5udkMkTR3d8NhEV4qcl7zeCF32mQiRGCgE7botqqqmn8QpOR
 e5j4hnyQ2PKI5fddhz+IBaOXsCV+8jDqp8/Zx4KL7skMOqjKw5zzJ4rvqHHFTc1X
 v8SCAZIrh1U6vI/aQTfj/5KUIyUgkcqDWjAwG1PeLqJhmg2LOjM2//e1pQnSPMly
 WrFrMYd9oK2PnzBtu0LgRxJ5eBoDCVfUX9GTFpj3i9BQ2OuEOZBEga68rj9h6awE
 tOwJkJMgBIBUrRTUOXRYFoUXf1cnIIOWWBJbRLb3RtwpIun1B9olsUlo3UjXv02A
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474cxja5u1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 11 Jun 2025 03:30:15 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55B1xDaZ003367;
 Wed, 11 Jun 2025 03:30:14 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4751yknhxb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 11 Jun 2025 03:30:14 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55B3UEC827001526
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 11 Jun 2025 03:30:14 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5000E58060;
 Wed, 11 Jun 2025 03:30:14 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ED78E5805C;
 Wed, 11 Jun 2025 03:30:13 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 11 Jun 2025 03:30:13 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 11 Jun 2025 09:00:13 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com, Stefan Berger
 <stefanb@linux.ibm.com>
Subject: Re: [PATCH 2/3] tpm2_key_protector: Dump the PCR bank for key
 unsealing
In-Reply-To: <20250609074620.10129-3-glin@suse.com>
References: <20250609074620.10129-1-glin@suse.com>
 <20250609074620.10129-3-glin@suse.com>
Message-ID: <ea2c040f3048215e33b581cd15c38a47@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: WeDbK4FXBL7DHkxBSkE61Ijb-ekRn7Ot
X-Proofpoint-GUID: WeDbK4FXBL7DHkxBSkE61Ijb-ekRn7Ot
X-Authority-Analysis: v=2.4 cv=fZWty1QF c=1 sm=1 tr=0 ts=6848f847 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=0k50MjWUo-TdcJeynGcA:9 a=CjuIK1q_8ugA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjExMDAyOCBTYWx0ZWRfX73uyIArfHLRG
 WGC420AP5dsh5wRgSs+VsISVHdwVjjuR9D5mj+9WwWnb8G2uwsCeFCpvr2egZHU1xrODZFhjmsX
 yZxpM2InfNvdm8JNL5m0RRv5FNdUMsehQ8eT9HMgNFcuW6Ca9Nvf57UblSIFTYCI4TlUsfnIKDM
 vnLr+nlUC+2J+2dmS6EjgX2c+A3JWGqq1w0r5rYvEUY9IC5FLEUBHZrFRNB7/5NG0xIYWEOO/oQ
 PAGR4j4KgLssqV/eCPowLe8nIZkzMG3v/nzC4RSAj1bspUxvckwVHJC/2Gyq8Bx3yfy7/SVmQB5
 mkpC3wD9onL/V52Osu1kAqoV7iu8Em2VaLiW0Prwd86wHa6+8ooZgKNSPmwpaI9N+HoBRipcdKu
 ciWGgZulNLvPm/7yuIOnyfxp865ZVD47RpMq3v4o4X4+eEH02VEnIBjpY1StUfxQ5P6MYYm6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-11_01,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 suspectscore=0
 adultscore=0 mlxscore=0 malwarescore=0 lowpriorityscore=0 mlxlogscore=999
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506110028
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0wNi0wOSAxMzoxNiwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gVFBN
IDIuMCBLZXkgRmlsZSBmb3JtYXQgc3RvcmVzIHRoZSBQQ1Igc2VsZWN0aW9uIGluIHRoZSBwYXJh
bWV0ZXJzCj4gZm9yICdUUE0yX1BvbGljeVBDUicgYW5kIGl0IGFscmVhZHkgY29udGFpbnMgdGhl
IHNlbGVjdGVkIFBDUiBiYW5rLgo+IEN1cnJlbnRseSwgInRwbTJfa2V5X3Byb3RlY3RvciIgZHVt
cGVkIHRoZSBQQ1IgYmFuayBzcGVjaWZpZWQgYnkgdGhlCj4gJy0tYmFuaycgb3B0aW9uLCBhbmQg
aXQgbWF5IG5vdCBiZSB0aGUgUENSIGJhbmsgZm9yIGtleSB1bnNlYWxpbmcuCj4gCj4gVG8gZHVt
cCB0aGUgcmVhbCBQQ1IgYmFuayBmb3Iga2V5IHVuc2VhbGluZywgdGhpcyBjb21taXQgcmVjb3Jk
cyB0aGUgCj4gUENSCj4gYmFuayB1c2VkIGJ5ICdUUE0yX1BvbGljeVBDUicgYW5kIGR1bXBzIFBD
UiB2YWx1ZXMgZnJvbSB0aGF0IGJhbmsgd2hlbgo+IG5lY2Vzc2FyeS4KPiAKPiBTaWduZWQtb2Zm
LWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cgo+IC0tLQo+ICBncnViLWNvcmUvY29tbWFu
ZHMvdHBtMl9rZXlfcHJvdGVjdG9yL21vZHVsZS5jIHwgMTEgKysrKysrKysrLS0KPiAgMSBmaWxl
IGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwo+IGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL3RwbTJfa2V5X3Byb3RlY3Rvci9tb2R1bGUuYwo+IGluZGV4IDg1N2Yz
NzUzZi4uMDA0M2Q4YmQ3IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy90cG0yX2tl
eV9wcm90ZWN0b3IvbW9kdWxlLmMKPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvdHBtMl9rZXlf
cHJvdGVjdG9yL21vZHVsZS5jCj4gQEAgLTE2Miw2ICsxNjIsOCBAQCBzdGF0aWMgdHBtMl9wcm90
ZWN0b3JfY29udGV4dF90IHRwbTJfcHJvdGVjdG9yX2N0eCAKPiA9IHswfTsKPiAKPiAgc3RhdGlj
IGdydWJfY29tbWFuZF90IHRwbTJfZHVtcF9wY3JfY21kOwo+IAo+ICtzdGF0aWMgVFBNX0FMR19J
RF90IHRwbTJfZHVtcF9iYW5rOwo+ICsKPiAgc3RhdGljIGdydWJfZXJyX3QKPiAgdHBtMl9wcm90
ZWN0b3Jfc3JrX3JlYWRfZmlsZSAoY29uc3QgY2hhciAqZmlsZXBhdGgsIHZvaWQgKipidWZmZXIs
Cj4gZ3J1Yl9zaXplX3QgKmJ1ZmZlcl9zaXplKQo+ICB7Cj4gQEAgLTY1NCw2ICs2NTYsOSBAQCB0
cG0yX3Byb3RlY3Rvcl9wb2xpY3lwY3IgKFRQTUlfU0hfQVVUSF9TRVNTSU9OX3QKPiBzZXNzaW9u
LCBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlCj4gICAgaWYgKGNtZF9idWYtPmVycm9yICE9IDApCj4g
ICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCAiZmFpbGVkIHRv
IHVubWFyc2hhbAo+IGNvbW1hbmRQb2xpY3kgZm9yIFRQTTJfUG9saWN5UENSIik7Cj4gCj4gKyAg
LyogUmVjb3JkIHRoZSBjaG9zZW4gUENSIGJhbmsgKi8KPiArICB0cG0yX2R1bXBfYmFuayA9IHBj
cl9zZWwucGNyU2VsZWN0aW9uc1swXS5oYXNoOwo+ICsKPiAgICByYyA9IGdydWJfdHBtMl9wb2xp
Y3lwY3IgKHNlc3Npb24sIE5VTEwsICZwY3JfZGlnZXN0LCAmcGNyX3NlbCwgCj4gTlVMTCk7Cj4g
ICAgaWYgKHJjICE9IFRQTV9SQ19TVUNDRVNTKQo+ICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX0JBRF9ERVZJQ0UsICJmYWlsZWQgdG8gc3VibWl0IFBDUgo+IHBvbGljeSAoVFBNMl9Q
b2xpY3lQQ1I6IDB4JXgpIiwgcmMpOwo+IEBAIC0xMDkxLDcgKzEwOTYsNyBAQCB0cG0yX3Byb3Rl
Y3Rvcl9rZXlfZnJvbV9idWZmZXIgKGNvbnN0Cj4gdHBtMl9wcm90ZWN0b3JfY29udGV4dF90ICpj
dHgsCj4gICAgaWYgKGR1bXBfcGNyID09IHRydWUpCj4gICAgICB7Cj4gICAgICAgIGdydWJfcHJp
bnRmICgiUENSIE1pc21hdGNoISBDaGVjayBmaXJtd2FyZSBhbmQgYm9vdGxvYWRlcgo+IGJlZm9y
ZSB0eXBpbmcgcGFzc3BocmFzZSFcbiIpOwo+IC0gICAgICB0cG0yX3Byb3RlY3Rvcl9kdW1wX3Bj
ciAoY3R4LT5iYW5rKTsKPiArICAgICAgdHBtMl9wcm90ZWN0b3JfZHVtcF9wY3IgKHRwbTJfZHVt
cF9iYW5rKTsKPiAgICAgIH0KPiAKPiAgIGV4aXQyOgo+IEBAIC0xMTUxLDcgKzExNTYsNyBAQCB0
cG0yX3Byb3RlY3Rvcl9sb2FkX3BlcnNpc3RlbnQgKGNvbnN0Cj4gdHBtMl9wcm90ZWN0b3JfY29u
dGV4dF90ICpjdHgsIFRQTV9IQU5ETEVfCj4gICAgaWYgKGR1bXBfcGNyID09IHRydWUpCj4gICAg
ICB7Cj4gICAgICAgIGdydWJfcHJpbnRmICgiUENSIE1pc21hdGNoISBDaGVjayBmaXJtd2FyZSBh
bmQgYm9vdGxvYWRlcgo+IGJlZm9yZSB0eXBpbmcgcGFzc3BocmFzZSFcbiIpOwo+IC0gICAgICB0
cG0yX3Byb3RlY3Rvcl9kdW1wX3BjciAoY3R4LT5iYW5rKTsKPiArICAgICAgdHBtMl9wcm90ZWN0
b3JfZHVtcF9wY3IgKHRwbTJfZHVtcF9iYW5rKTsKPiAgICAgIH0KPiAKPiAgIGV4aXQ6Cj4gQEAg
LTEyNzMsNiArMTI3OCw4IEBAIHRwbTJfcHJvdGVjdG9yX2NoZWNrX2FyZ3MgCj4gKHRwbTJfcHJv
dGVjdG9yX2NvbnRleHRfdCAqY3R4KQo+ICAgIGlmIChjdHgtPmJhbmsgPT0gVFBNX0FMR19FUlJP
UikKPiAgICAgIGN0eC0+YmFuayA9IFRQTV9BTEdfU0hBMjU2Owo+IAo+ICsgIHRwbTJfZHVtcF9i
YW5rID0gY3R4LT5iYW5rOwo+ICsKPiAgICBpZiAoY3R4LT5wY3JfY291bnQgPT0gMCkKPiAgICAg
IHsKPiAgICAgICAgY3R4LT5wY3JzWzBdID0gNzsKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
