Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C1C8ACA0EFF
	for <grub-devel@archiver.kernel.org>; Wed, 27 Aug 2025 16:38:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1urJ9y-0007KH-IP; Wed, 27 Aug 2025 12:38:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1urJ9u-0007Ik-M6
 for grub-devel@gnu.org; Wed, 27 Aug 2025 12:38:03 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1urJ9q-0004FU-My
 for grub-devel@gnu.org; Wed, 27 Aug 2025 12:38:01 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57RCRQIt009131;
 Wed, 27 Aug 2025 16:37:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=uwoqtM
 hv1hmdUMXybjI9u/LohNyWhuEyekrQpkucfUU=; b=LKWPRB9pFuqJu1yiDr3Jse
 wkTI+DliA4JpWHiCGhBNmqXp2vwTQbaPNGhCUpGKPqbQB5uR4b66zBmtZHZ8zVKa
 f7KeCdzsJ69GuJSqJDndMEJCLMrIeMNLXE/TAXdQlqGq7AeTImtaqwuNv3snU7LT
 s5sdDtairgDizD3tLTiC1vzF73sm8K/GfmeRMTKxIntPWL98cqvVwhiSuuR2GaLF
 0cIkAtc41IEVydHOJOc6Zh3BiN30kERtTcuRlreGkW12p5NI0wk0DSCFLzol1p73
 2t1rKjdvBpxwH2quircXEo3s8F5MPipN51omJNb1AR6JfBFx25qfJMhN7Z4lRSIw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48q42j53ty-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 27 Aug 2025 16:37:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57RCluJN002612;
 Wed, 27 Aug 2025 16:37:53 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 48qt6mgn16-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 27 Aug 2025 16:37:53 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57RGbnuv15728944
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Aug 2025 16:37:49 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 243CE20049;
 Wed, 27 Aug 2025 16:37:49 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D321120040;
 Wed, 27 Aug 2025 16:37:46 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.215.75])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 27 Aug 2025 16:37:46 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v9 11/21] appended signatures: Introducting GRUB commands
 to manage the db list
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20250827154130.rig3tlgeaj23xxe2@tomti.i.net-space.pl>
Date: Wed, 27 Aug 2025 22:07:35 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <722D4867-01CB-48BF-B2AA-6B7F0A78C81C@linux.ibm.com>
References: <20250825110843.82675-1-sudhakar@linux.ibm.com>
 <20250825110843.82675-12-sudhakar@linux.ibm.com>
 <20250827154130.rig3tlgeaj23xxe2@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxMCBTYWx0ZWRfX44rFDvFwC2LN
 2WO2dxpkAPRauC7h7ser7VrZG9o0q3gZJB5Kw/ybvAUjl194hbzN6OB5cwOX/U7bDXFxU2ylXe1
 /t7Z1eTfCHAr4czEJf7iJfDduYGA6Cz+C98bLx6sr/cEkW/SJdF+5FAxo+YnoGSQ7eIksbPJ5nW
 xoiM5jLvDVsZHv5pCEbbRfjtcMVYkzCcz6SNE6Dws6nTh/FpOvddPpJQPZNSTnxtQ3YIqozdypT
 12Pnw9Gf/543KGGlLAixc4wN7EWWGHWwVR/i5Oe7jAhAdFhZjNCR5uixev6sPmry0P2LfHbfnPR
 JKsZgzikDSRW8xjt7kYDEzVsNCm34T6xw2FeuVrC0ktjeIi0znWHjiVS2V/THClG1Ap4+YP60Ki
 xbrgoc5J
X-Proofpoint-ORIG-GUID: 4VZulFMYY2LlgOce1enJ0hkvM3SjlC52
X-Proofpoint-GUID: 4VZulFMYY2LlgOce1enJ0hkvM3SjlC52
X-Authority-Analysis: v=2.4 cv=evffzppX c=1 sm=1 tr=0 ts=68af3462 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=ASirUJbujtWiCJUVYcgA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-27_04,2025-08-26_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 malwarescore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2508230010
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

VGhhbmsgeW91IERhbmllbCBmb3IgdGhlIHJldmlldy4KCj4gT24gMjcgQXVnIDIwMjUsIGF0IDk6
MTHigK9QTSwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3cm90ZToKPiAKPiBP
biBNb24sIEF1ZyAyNSwgMjAyNSBhdCAwNDozODozM1BNICswNTMwLCBTdWRoYWthciBLdXBwdXNh
bXkgd3JvdGU6Cj4+IEludHJvZHVjaW5nIHRoZSBmb2xsb3dpbmcgR1JVQiBjb21tYW5kcyB0byBt
YW5hZ2UgdGhlIGRiIGxpc3QuCj4+IAo+PiAxLiBhcHBlbmRfbGlzdF9kYjoKPj4gICAgICBTaG93
IHRoZSBsaXN0IG9mIHRydXN0ZWQgY2VydGlmaWNhdGVzIGZyb20gdGhlIGRiIGxpc3QKPj4gMi4g
YXBwZW5kX2FkZF9kYl9jZXJ0Ogo+PiAgICAgIEFkZCB0aGUgdHJ1c3RlZCBjZXJ0aWZpY2F0ZSB0
byB0aGUgZGIgbGlzdAo+PiAzLiBhcHBlbmRfcm1fZGJ4X2NlcnQ6Cj4+ICAgICAgUmVtb3ZlIHRo
ZSBkaXN0cnVzdGVkIGNlcnRpZmljYXRlIGZyb20gdGhlIGRiIGxpc3QKPj4gNC4gYXBwZW5kX3Zl
cmlmeToKPj4gICAgICBWZXJpZnkgdGhlIHNpZ25lZCBmaWxlIHVzaW5nIGRiIGxpc3QKPj4gCj4+
IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+PiBTaWduZWQt
b2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gCj4g
UmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gCj4g
SnVzdCB0aHJlZSBuaXRzIGJlbG93Li4uCj4gCj4+IC0tLQo+PiBncnViLWNvcmUvY29tbWFuZHMv
YXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyB8IDMxMCArKysrKysrKysrKysrKysrKysrCj4+IDEg
ZmlsZSBjaGFuZ2VkLCAzMTAgaW5zZXJ0aW9ucygrKQo+PiAKPj4gZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKPj4gaW5kZXggNWViN2I3NjhhLi45MzJiZjJh
N2EgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jCj4+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNp
Zy5jCj4+IEBAIC05NSw2ICs5NSwxNCBAQCBzdHJ1Y3QgZ3J1Yl9kYXRhYmFzZSBkYiA9IHsuY2Vy
dHMgPSBOVUxMLCAuY2VydF9lbnRyaWVzID0gMH07Cj4+ICAqLwo+PiBzdGF0aWMgYm9vbCBjaGVj
a19zaWdzID0gZmFsc2U7Cj4+IAo+PiArLyogQXBwZW5kZWQgc2lnbmF0dXJlIHNpemUuICovCj4+
ICtzdGF0aWMgZ3J1Yl9zaXplX3QgYXBwZW5kX3NpZ19sZW4gPSAwOwo+PiArCj4+ICtzdGF0aWMg
dm9pZAo+PiArcmVnaXN0ZXJfYXBwZW5kZWRfc2lnbmF0dXJlc19jbWQgKHZvaWQpOwo+PiArc3Rh
dGljIHZvaWQKPj4gK3VucmVnaXN0ZXJfYXBwZW5kZWRfc2lnbmF0dXJlc19jbWQgKHZvaWQpOwo+
PiArCj4+IHN0YXRpYyBncnViX3NzaXplX3QKPj4gcHNldWRvX3JlYWQgKHN0cnVjdCBncnViX2Zp
bGUgKmZpbGUsIGNoYXIgKmJ1ZiwgZ3J1Yl9zaXplX3QgbGVuKQo+PiB7Cj4+IEBAIC0xMDgsNiAr
MTE2LDYzIEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl9mcyBwc2V1ZG9fZnMgPSB7Cj4+ICAgLmZzX3Jl
YWQgPSBwc2V1ZG9fcmVhZAo+PiB9Owo+PiAKPj4gKy8qCj4+ICsgKiBXZSBjYW5ub3QgdXNlIGhl
eGR1bXAoKSB0byBkaXNwbGF5IGhhc2ggZGF0YSBiZWNhdXNlIGl0IGlzIHR5cGljYWxseQo+PiAr
ICogZGlzcGxheWVkIGluIGhleGFkZWNpbWFsIGZvcm1hdCwgYWxvbmcgd2l0aCBhbiBBU0NJSSBy
ZXByZXNlbnRhdGlvbiBvZgo+PiArICogdGhlIHNhbWUgZGF0YS4KPj4gKyAqIEV4YW1wbGU6IHNo
YTI1NiBoYXNoIGRhdGEKPj4gKyAqIDAwMDAwMDAwICA1MiBiNSA5MCA0OSA2NCBkZSAyMiBkNyAg
NGUgNWYgNGYgYjQgMWIgNTEgOWMgMzQgIHxSLi5JZC4iLk5fTy4uUS40fAo+PiArICogMDAwMDAw
MTAgIGIxIDk2IDIxIDdjIDkxIDc4IGE1IDBkICAyMCA4YyBlOSA1YyAyMiA1NCA1MyBmNyAgfC4u
IXwueC4uIC4uXCJUUy58Cj4+ICsgKgo+PiArICogQW4gYXBwZW5kZWQgc2lnbmF0dXJlIG9ubHkg
cmVxdWlyZWQgdG8gZGlzcGxheSB0aGUgaGV4YWRlY2ltYWwgb2YgdGhlIGhhc2ggZGF0YQo+PiAr
ICogYnkgc2VwYXJhdGluZyBlYWNoIGJ5dGUgd2l0aCAiOiIuIFNvLCB3ZSBpbnRyb2R1Y2VkIGEg
bmV3IG1ldGhvZCBkdW1wX2RhdGFfdG9faGV4Cj4+ICsgKiB0byBkaXNwbGF5IGl0Lgo+PiArICog
RXhhbXBsZTogU2hhMjU2IGhhc2ggZGF0YQo+PiArICogIDUyOmI1OjkwOjQ5OjY0OmRlOjIyOmQ3
OjRlOjVmOjRmOmI0OjFiOjUxOjljOjM0Ogo+PiArICogIGIxOjk2OjIxOjdjOjkxOjc4OmE1OjBk
OjIwOjhjOmU5OjVjOjIyOjU0OjUzOmY3Cj4+ICsgKi8KPj4gK3N0YXRpYyB2b2lkCj4+ICtkdW1w
X2RhdGFfdG9faGV4IChjb25zdCBncnViX3VpbnQ4X3QgKmRhdGEsIGNvbnN0IGdydWJfc2l6ZV90
IGxlbmd0aCkKPiAKPiBzL2R1bXBfZGF0YV90b19oZXgvaGV4ZHVtcF9jb2xvbi8KU3VyZSwgd2ls
bCBjaGFuZ2UgaXQuCj4gCj4+ICt7Cj4+ICsgIGdydWJfc2l6ZV90IGksIGNvdW50ID0gMDsKPj4g
Kwo+PiArICBmb3IgKGkgPSAwOyBpIDwgbGVuZ3RoIC0gMTsgaSsrKQo+PiArICAgIHsKPj4gKyAg
ICAgIGdydWJfcHJpbnRmICgiJTAyeDoiLCBkYXRhW2ldKTsKPj4gKyAgICAgIGNvdW50Kys7Cj4+
ICsgICAgICBpZiAoY291bnQgPT0gMTYpCj4+ICsgICAgICAgIHsKPj4gKyAgICAgICAgICBncnVi
X3ByaW50ZiAoIlxuICAgICAgICAgIik7Cj4+ICsgICAgICAgICAgY291bnQgPSAwOwo+PiArICAg
ICAgICB9Cj4+ICsgICAgfQo+PiArCj4+ICsgIGdydWJfcHJpbnRmICgiJTAyeFxuIiwgZGF0YVtp
XSk7Cj4+ICt9Cj4gCj4gWy4uLl0KPiAKPj4gK3N0YXRpYyBncnViX2Vycl90Cj4+ICtyZW1vdmVf
Y2VydF9mcm9tX2RiIChjb25zdCBncnViX3VpbnQ4X3QgKmRhdGEsIGNvbnN0IGdydWJfc2l6ZV90
IGRhdGFfc2l6ZSkKPj4gK3sKPj4gKyAgZ3J1Yl9lcnJfdCByYzsKPj4gKyAgc3RydWN0IHg1MDlf
Y2VydGlmaWNhdGUgKmNlcnQ7Cj4+ICsKPj4gKyAgaWYgKGRhdGEgPT0gTlVMTCB8fCBkYXRhX3Np
emUgPT0gMCkKPj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdF
LCAiY2VydGlmaWNhdGUgZGF0YSBvciBzaXplIGlzIG5vdCBhdmFpbGFibGUiKTsKPj4gKwo+PiAr
ICBjZXJ0ID0gZ3J1Yl96YWxsb2MgKHNpemVvZiAoc3RydWN0IHg1MDlfY2VydGlmaWNhdGUpKTsK
Pj4gKyAgaWYgKGNlcnQgPT0gTlVMTCkKPj4gKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiBtZW1vcnkiKTsKPj4gKwo+PiArICByYyA9IHBhcnNl
X3g1MDlfY2VydGlmaWNhdGUgKGRhdGEsIGRhdGFfc2l6ZSwgY2VydCk7Cj4+ICsgIGlmIChyYyAh
PSBHUlVCX0VSUl9OT05FKQo+PiArICAgIHsKPj4gKyAgICAgIGdydWJfZHByaW50ZiAoImFwcGVu
ZGVkc2lnIiwgImNhbm5vdCByZW1vdmUgYSBjZXJ0aWZpY2F0ZSBmcm9tIHRoZSBkYiBsaXN0XG4i
KTsKPiAKPiBzL2EgY2VydGlmaWNhdGUvYW4gaW52YWxpZCBjZXJ0aWZpY2F0ZS8KU3VyZSwgd2ls
bCBkbyBpdC4KPiAKPj4gKyAgICAgIGdydWJfZnJlZSAoY2VydCk7Cj4+ICsgICAgICByZXR1cm4g
cmM7Cj4+ICsgICAgfQo+PiArCj4+ICsgIGFkZF9jZXJ0X2ZpbmdlcnByaW50IChkYXRhLCBkYXRh
X3NpemUsIGNlcnQpOwo+PiArCj4+ICsgIC8qIFJlbW92ZSBjZXJ0aWZpY2F0ZSBmcm9tIHRoZSBk
YiBsaXN0LiAqLwo+PiArICBfcmVtb3ZlX2NlcnRfZnJvbV9kYiAoY2VydCk7Cj4+ICsKPj4gKyAg
cmV0dXJuIHJjOwo+PiArfQo+IAo+IFsuLi5dCj4gCj4+ICtzdGF0aWMgZ3J1Yl9jb21tYW5kX3Qg
Y21kX3ZlcmlmeSwgY21kX2xpc3RfZGIsIGNtZF9kYnhfY2VydCwgY21kX2RiX2NlcnQ7Cj4+ICsK
Pj4gKy8qIEl0IHJlZ2lzdGVycyB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlcyBHUlVCIGNvbW1hbmRz
LiAqLwo+PiArc3RhdGljIHZvaWQKPj4gK3JlZ2lzdGVyX2FwcGVuZGVkX3NpZ25hdHVyZXNfY21k
ICh2b2lkKQo+PiArewo+PiArICBjbWRfdmVyaWZ5ID0gZ3J1Yl9yZWdpc3Rlcl9jb21tYW5kICgi
YXBwZW5kX3ZlcmlmeSIsIGdydWJfY21kX3ZlcmlmeV9zaWduYXR1cmUsIE5fKCJTSUdORURfRklM
RSIpLAo+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygiVmVyaWZ5
IFNJR05FRF9GSUxFIGFnYWluc3QgdGhlIHRydXN0ZWQgWC41MDkgY2VydGlmaWNhdGVzIGluIHRo
ZSBkYiBsaXN0IikpOwo+PiArICBjbWRfbGlzdF9kYiA9IGdydWJfcmVnaXN0ZXJfY29tbWFuZCAo
ImFwcGVuZF9saXN0X2RiIiwgZ3J1Yl9jbWRfbGlzdF9kYiwgMCwKPj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIE5fKCJTaG93IHRoZSBsaXN0IG9mIHRydXN0ZWQgWC41
MDkgY2VydGlmaWNhdGVzIGZyb20gdGhlIGRiIGxpc3QiKSk7Cj4+ICsgIGNtZF9kYl9jZXJ0ID0g
Z3J1Yl9yZWdpc3Rlcl9jb21tYW5kICgiYXBwZW5kX2FkZF9kYl9jZXJ0IiwgZ3J1Yl9jbWRfZGJf
Y2VydCwgTl8oIlg1MDlfQ0VSVElGSUNBVEUiKSwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIE5fKCJBZGQgdHJ1c3RlZCBYNTA5X0NFUlRJRklDQVRFIHRvIHRoZSBk
YiBsaXN0IikpOwo+PiArICBjbWRfZGJ4X2NlcnQgPSBncnViX3JlZ2lzdGVyX2NvbW1hbmQgKCJh
cHBlbmRfcm1fZGJ4X2NlcnQiLCBncnViX2NtZF9kYnhfY2VydCwgTl8oIlg1MDlfQ0VSVElGSUNB
VEUiKSwKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBOXygiUmVt
b3ZlIGRpc3RydXN0ZWQgWDUwOV9DRVJUSUZJQ0FURSBmcm9tIHRoZSBkYiBsaXN0IikpOwo+PiAr
fQo+PiArCj4+ICsvKiBJdCB1bnJlZ2lzdGVycyB0aGUgYXBwZW5kZWQgc2lnbmF0dXJlcyBHUlVC
IGNvbW1hbmRzLiAqLwo+PiArc3RhdGljIHZvaWQKPj4gK3VucmVnaXN0ZXJfYXBwZW5kZWRfc2ln
bmF0dXJlc19jbWQgKHZvaWQpCj4+ICt7Cj4+ICsgIGdydWJfdW5yZWdpc3Rlcl9jb21tYW5kIChj
bWRfdmVyaWZ5KTsKPj4gKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF9saXN0X2RiKTsK
Pj4gKyAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF9kYl9jZXJ0KTsKPj4gKyAgZ3J1Yl91
bnJlZ2lzdGVyX2NvbW1hbmQgKGNtZF9kYnhfY2VydCk7Cj4+ICt9Cj4gCj4gSSBjYW5ub3Qgc2Vl
biBhbnkgcmVhc29uIHRvIGhhdmUgcmVnaXN0ZXJfYXBwZW5kZWRfc2lnbmF0dXJlc19jbWQoKSBh
bmQKPiB1bnJlZ2lzdGVyX2FwcGVuZGVkX3NpZ25hdHVyZXNfY21kKCkgZnVuY3Rpb25zLiBQbGVh
c2UgcHV0IHRoZWlyIGNvZGUKPiBkaXJlY3RseSBpbnRvIEdSVUJfTU9EX0lOSVQoKSBhbmQgR1JV
Ql9NT0RfRklOSSgpLgoKU3Vic2VxdWVudCBwYXRjaGVzIChwYXRjaCAxNykgdXNlIHRoZXNlIGZ1
bmN0aW9ucyB0byByZWdpc3Rlci91bnJlZ2lzdGVyIHRoZSBzdGF0aWMgYW5kCmR5bmFtaWMga2V5
IHN1cHBvcnQgR1JVQiBjb21tYW5kcyBiYXNlZCBvbiBrZXkgbWFuYWdlbWVudC4gVGhhdCdzIHdo
eSBJIGtlcHQgaXQgYXMgYSBzZXBhcmF0ZSBmdW5jdGlvbnMuIAoKVGhhbmtzLApTdWRoYWthcgo+
IAo+IERhbmllbAoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
