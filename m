Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 527E2C19F32
	for <grub-devel@archiver.kernel.org>; Thu, 27 Feb 2025 15:25:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnfl5-0003Mu-8D; Thu, 27 Feb 2025 10:25:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tnfks-00030o-Oa
 for grub-devel@gnu.org; Thu, 27 Feb 2025 10:24:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tnfkq-0008Pg-LY
 for grub-devel@gnu.org; Thu, 27 Feb 2025 10:24:54 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51RATEVW015109;
 Thu, 27 Feb 2025 15:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=kpC80Y
 QKggjJ0C3c4Kp51ZIX0fwWxzujVrG41tCSb5g=; b=U1z46Wr2sHZPm21HYAzUyC
 +lHaQqjCVlx4TuPseq+UPbc7ykk9XXnQtRwM5BOJGVaZzFGBHm3pKVEtXEy55MXm
 56rd9/fZR5zO+xZP2QH9l/Ioak3ey3/B4qcP04J2yoKQBwaIHrNOWIGPbfaj7v53
 AJWf1zyGFUcbejRRLuZrlYVRJ59g/7tDpKOTPWYJwFhpNSil1IrfhRr0Mko/KMXT
 1L+Fm9JSCihpFg6zLqx/1X+FhUdiWkgpjD1VDlTpebZzvgkQSf/ArpUpazB6OJtq
 Fz4WD44BFOS6PZvF00GU5VJ3ftH1Ggsn1JkCCqqGNWLoj3ep36V0VZMC0ZTqnKpQ
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 452c3a45yv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Feb 2025 15:24:48 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 51RCxiTo027479;
 Thu, 27 Feb 2025 15:24:47 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 44ytdks73s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 27 Feb 2025 15:24:47 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 51RFOib429623028
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 27 Feb 2025 15:24:45 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EA80358055;
 Thu, 27 Feb 2025 15:24:45 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6556858043;
 Thu, 27 Feb 2025 15:24:45 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 27 Feb 2025 15:24:45 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 27 Feb 2025 20:54:45 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH v1 18/21] ieee1275: set use_static_keys flag
In-Reply-To: <b435a158-adce-494e-a7b5-d6c0f9b9284d@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-19-sudhakar@linux.ibm.com>
 <b435a158-adce-494e-a7b5-d6c0f9b9284d@linux.ibm.com>
Message-ID: <df40175e911de19d81d3908a066e2b31@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: TBA_JaQRp2-16swuo0lVjXhHRM9V6O3u
X-Proofpoint-ORIG-GUID: TBA_JaQRp2-16swuo0lVjXhHRM9V6O3u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-27_06,2025-02-27_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0
 priorityscore=1501 malwarescore=0 suspectscore=0 phishscore=0
 mlxlogscore=999 clxscore=1015 adultscore=0 spamscore=0 lowpriorityscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2502100000 definitions=main-2502270114
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

T24gMjAyNS0wMS0wMiAxODo1MiwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBPbiAxMi8xOC8yNCA5
OjU2IEFNLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+IGlmIHNlY3VyZSBib290IGVuYWJs
ZWQgd2l0aCBQS1MsIGl0IHNldCB0aGUgdXNlX3N0YXRpY19rZXlzIGZsYWcKPiAKPiBJIHdhcyBu
b3Qgc3VyZSBhdCB0aGlzIHBvaW50IHdoYXQgdGhlIHBhdGNoIGFjdHVhbGx5IGRvZXMgc28gSQo+
IHJlZm9ybXVsYXRlZCBpdCBhIGJpdC4gSSB3b3VsZCBzdGFydCB0aGUgcGF0Y2ggZGVzY3JpcHRp
b24gd2l0aCB0aGUKPiByZWFzb24gd2h5IHlvdSBhcmUgaW50cm9kdWNpbmcgdGhlIHVzZV9zdGF0
aWNfa2V5Ogo+IAo+IEludHJvZHVjZSB0aGUgdXNlX3N0YXRpY19rZXlzIGZsYWcgdG8gaW5kaWNh
dGUgdGhhdCBzdGF0aWMga2V5cyBhcmUgdG8KPiBiZSB1c2VkIHJhdGhlciB0aGFuIGtleXMgZnJv
bSB0aGUgUEtTIHN0b3JhZ2UncyBEQiB2YXJpYWJsZS4gVGhpcwo+IHZhcmlhYmxlIGlzIHNldCB3
aGVuIFNlY3VyZSBCb290IGlzIGVuYWJsZWQgd2l0aCBQS1MgYnV0IHRoZSBEQgo+IHZhcmlhYmxl
IGlzIG5vdCBwcmVzZW50IGluIHRoZSBQS1Mgc3RvcmFnZS4gVGhlIGFwcGVuZGVkc2lnIG1vZHVs
ZQo+IHdvdWxkIHVzZSB0aGlzIHZhcmlhYmxlIHRvIGV4dHJhY3QgdGhlIGRlZmF1bHQgREIga2V5
cyBmcm9tIHRoZSBFTEYKPiBub3RlIGFuZCBzdG9yZSB0aGUga2V5cyBmb3VuZCB0aGVyZSBpbiB0
aGUgdHJ1c3RlZGxpc3QuLi4gb3Igc29tZXRoaW5nCj4gbGlrZSB0aGlzLgo+IAo+IAo+PiB3aGVu
IERCIHZhcmlhYmxlIGlzIG5vdCBwcmVzZW50IGluIFBLUyBzdG9yYWdlIGFuZCB0aGUgYXBwZW5k
ZWRzaWcgCj4+IChtb2R1bGUpCj4+IHdvdWxkIHVzZSBpdCBsYXRlciB0byBleHRyYWN0IHRoZSBk
ZWZhdWx0IERCIGtleSdzIGZyb20gRUxGIE5vdGUgYW5kCj4+IHN0b3JlIGl0IGluIHRydXN0ZWRs
aXN0Lgo+PiAKPj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgo+PiAtLS0KPj4gICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9y
bV9rZXlzdG9yZS5jIHwgMTUgKysrKysrKysrKysrKystCj4+ICAgaW5jbHVkZS9ncnViL3BsYXRm
b3JtX2tleXN0b3JlLmggICAgICAgICAgICB8IDEyICsrKysrKystLS0tLQo+PiAgIDIgZmlsZXMg
Y2hhbmdlZCwgMjEgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKPj4gCj4+IGRpZmYgLS1n
aXQgYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jIAo+PiBiL2dy
dWItY29yZS9rZXJuL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMKPj4gaW5kZXggMWM1NjRk
NWRhLi5kZGMxMWFmZDkgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L3Bs
YXRmb3JtX2tleXN0b3JlLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvcGxhdGZv
cm1fa2V5c3RvcmUuYwo+PiBAQCAtMzQsNyArMzQsMTEgQEAKPj4gICAvKiBQbGF0Zm9ybSBLZXlz
dG9yZSAqLwo+PiAgIHN0YXRpYyBncnViX3NpemVfdCBwa3NfbWF4X29iamVjdF9zaXplOwo+PiAg
IGdydWJfdWludDhfdCBncnViX3VzZV9wbGF0Zm9ybV9rZXlzdG9yZSA9IDA7Cj4+IC1ncnViX3Br
c190IGdydWJfcGxhdGZvcm1fa2V5c3RvcmUgPSB7IC5kYiA9IE5VTEwsIC5kYnggPSBOVUxMLCAK
Pj4gLmRiX2VudHJpZXMgPSAwLCAuZGJ4X2VudHJpZXMgPSAwIH07Cj4+ICtncnViX3Brc190IGdy
dWJfcGxhdGZvcm1fa2V5c3RvcmUgPSB7IC5kYiA9IE5VTEwsCj4+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIC5kYnggPSBOVUxMLAo+PiArICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAuZGJfZW50cmllcyA9IDAsCj4+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIC5kYnhfZW50cmllcyA9IDAsCj4+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIC51c2Vfc3RhdGljX2tleXMgPSAwIH07Cj4gCj4gVXNl
IGZhbHNlCj4gCj4+ICAgICAvKiBjb252ZXJ0cyB0aGUgZXNsIGRhdGEgaW50byB0aGUgRVNMICov
Cj4+ICAgc3RhdGljIGdydWJfZXNsX3QgKgo+PiBAQCAtMzE2LDYgKzMyMCwxNSBAQCBncnViX3Bs
YXRmb3JtX2tleXN0b3JlX2luaXQgKHZvaWQpCj4+ICAgICAgICAgLyogREIgKi8KPj4gICAgICAg
ICByYyA9IGdydWJfcmVhZF9zZWN1cmVfYm9vdF92YXJpYWJsZXMgKDAsIERCLCAKPj4gJmdydWJf
cGxhdGZvcm1fa2V5c3RvcmUuZGIsCj4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAKPj4gJmdydWJfcGxhdGZvcm1fa2V5c3RvcmUuZGJfZW50cmllcyk7Cj4+
ICsgICAgICBpZiAocmMgPT0gUEtTX09CSkVDVF9OT1RfRk9VTkQpCj4+ICsgICAgICAgIHsKPj4g
KyAgICAgICAgICByYyA9IEdSVUJfRVJSX05PTkU7Cj4+ICsgICAgICAgICAgLyoKPj4gKyAgICAg
ICAgICAgKiBEQiB2YXJpYWJsZSB3b24ndCBiZSBhdmFpbGFibGUgYnkgZGVmYXVsdCBpbiBQS1Mu
Cj4gCj4gVGhlIERCIHZhcmlhYmxlLgo+IAo+PiArICAgICAgICAgICAqIFNvLCBpdCB3aWxsIGxv
YWRzIHRoZSBEZWZhdWx0IEtleXMgZnJvbSBFTEYgTm90ZSAqLwo+IAo+IHMvbG9hZHMvbG9hZAo+
IC0+IElmIGl0IGlzIG5vdCBhdmFpbGFibGUgbG9hZCB0aGUgZGVmYXVsdCBrZXlzIGZyb20gdGhl
IEVMRiBub2RlICg/KQo+IAo+IAo+PiArICAgICAgICAgIGdydWJfcGxhdGZvcm1fa2V5c3RvcmUu
dXNlX3N0YXRpY19rZXlzID0gMTsKPj4gKyAgICAgICAgfQo+PiArCj4+ICAgICAgICAgaWYgKHJj
ID09IEdSVUJfRVJSX05PTkUpCj4+ICAgICAgICAgICB7Cj4+ICAgICAgICAgICAgIC8qIERCWCAq
Lwo+PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3BsYXRmb3JtX2tleXN0b3JlLmggCj4+IGIv
aW5jbHVkZS9ncnViL3BsYXRmb3JtX2tleXN0b3JlLmgKPj4gaW5kZXggN2E3Mzc4OTI2Li5iMzMz
ZGI3ZmQgMTAwNjQ0Cj4+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9wbGF0Zm9ybV9rZXlzdG9yZS5oCj4+
ICsrKyBiL2luY2x1ZGUvZ3J1Yi9wbGF0Zm9ybV9rZXlzdG9yZS5oCj4+IEBAIC00OSw2ICs0OSw3
IEBACj4+ICAgI2RlZmluZSBHUlVCX1VVSURfU0laRSAxNgo+PiAgICNkZWZpbmUgR1JVQl9NQVhf
SEFTSF9TSVpFIDY0Cj4+ICAgK3R5cGVkZWYgZ3J1Yl91aW50OF90IGdydWJfYm9vbF90Owo+IAo+
IFRoaXMgd291bGQgYmUgYSBjYW5kaWRhdGUgZm9yIHR5cGVzLmguIHRlcm0vdHBhcmFtLmMgYWxy
ZWFkeSBkZWZpbmVzCj4gaXQgYXMgY2hhci4gYm9vbCBhbHNvIGFscmVhZHkgZXhpc3RzIGFuZCBp
cyBhbHNvIHVzZWQgaW4gc29tZSBwbGFjZXMuCj4gCj4+ICAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl91
dWlkIGdydWJfdXVpZF90Owo+PiAgIHR5cGVkZWYgc3RydWN0IGdydWJfZXNkIGdydWJfZXNkX3Q7
Cj4+ICAgdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9lc2wgZ3J1Yl9lc2xfdDsKPj4gQEAgLTIwNywxMCAr
MjA4LDExIEBAIHN0cnVjdCBncnViX3Brc19zZAo+PiAgIC8qIFRoZSBzdHJ1Y3R1cmUgb2YgYSBQ
S1MuKi8KPj4gICBzdHJ1Y3QgZ3J1Yl9wa3MKPj4gICB7Cj4+IC0gIGdydWJfcGtzX3NkX3QgKmRi
OyAgICAgICAgLyogc2lnbmF0dXJlIGRhdGFiYXNlICovCj4+IC0gIGdydWJfcGtzX3NkX3QgKmRi
eDsgICAgICAgLyogZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwo+PiAtICBncnViX3Np
emVfdCBkYl9lbnRyaWVzOyAgIC8qIHNpemUgb2Ygc2lnbmF0dXJlIGRhdGFiYXNlICovCj4+IC0g
IGdydWJfc2l6ZV90IGRieF9lbnRyaWVzOyAgLyogc2l6ZSBvZiBmb3JiaWRkZW4gc2lnbmF0dXJl
IGRhdGFiYXNlIAo+PiAqLwo+PiArICBncnViX3Brc19zZF90ICpkYjsgICAgICAgICAgLyogc2ln
bmF0dXJlIGRhdGFiYXNlICovCj4+ICsgIGdydWJfcGtzX3NkX3QgKmRieDsgICAgICAgICAvKiBm
b3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNlICovCj4+ICsgIGdydWJfc2l6ZV90IGRiX2VudHJp
ZXM7ICAgICAvKiBzaXplIG9mIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwo+PiArICBncnViX3NpemVf
dCBkYnhfZW50cmllczsgICAgLyogc2l6ZSBvZiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNl
IAo+PiAqLwo+PiArICBncnViX2Jvb2xfdCB1c2Vfc3RhdGljX2tleXM7LyogZmxhZyB0byBpbmRp
Y2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMgCj4+ICovCj4+ICAgfSBHUlVCX1BBQ0tFRDsKPj4gICAg
ICNpZmRlZiBfX3Bvd2VycGNfXwo+PiBAQCAtMjI1LDcgKzIyNyw3IEBAIGV4dGVybiBncnViX3Br
c190IAo+PiBFWFBPUlRfVkFSKGdydWJfcGxhdGZvcm1fa2V5c3RvcmUpOwo+PiAgICNlbHNlCj4+
ICAgICAjZGVmaW5lIGdydWJfdXNlX3BsYXRmb3JtX2tleXN0b3JlCTAKPj4gLWdydWJfcGtzX3Qg
Z3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZSA9IHtOVUxMLCBOVUxMLCAwLCAwfTsKPj4gK2dydWJfcGtz
X3QgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZSA9IHtOVUxMLCBOVUxMLCAwLCAwLCAwfTsKPiAKPiBV
c2UgZmFsc2UKPiAKPj4gICB2b2lkIGdydWJfcmVsZWFzZV9wbGF0Zm9ybV9rZXlzdG9yZSAodm9p
ZCk7Cj4+ICAgICAjZW5kaWYKCgpBZGRyZXNzZWQgYWxsIHRoZSBjb21tZW50cy4gVGhhbmsgeW91
IFN0ZWZhbi4KClRoYW5rcywKU3VkaGFrYXIgS3VwcHVzYW15CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
