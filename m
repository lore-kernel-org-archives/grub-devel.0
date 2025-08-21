Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4EC6CA0EDC
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 06:24:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoyiC-00047D-1z; Thu, 21 Aug 2025 02:23:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoyhi-0003vd-5R
 for grub-devel@gnu.org; Thu, 21 Aug 2025 02:23:25 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoyha-0004NJ-5l
 for grub-devel@gnu.org; Thu, 21 Aug 2025 02:23:15 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57KLsuoE013090;
 Thu, 21 Aug 2025 06:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=HmZhVU
 r7JVCoRRJPtnF3Bue/rkWKvY8mdQsPypYvBHc=; b=r9k7z9Zjp4JxUypSS8DlEE
 eGzfOaqKSuIx8EYHT9JTrRF8w7GMQ9Ff8gnr7HSna07Ho4od1aEcnqlI0brBPt+8
 hxZ6LD8uT8UBAA4kqtP7K0q9irYFIQZiK4X8Wb2TfaBlQzH7G5ZNFnPLjtjtccW8
 zVraafEt6Prwam1BlFK6nJ8tJQ1w5C9SCURMUAwnYgP9FlTUW0VIBufZSYZQiPuI
 zGcUb2HjW2lPvYmlqwTFnPv7slDJ3Vk6mfrj8Id/sV3C+HzxZRQv/oQxXpOw+92r
 5wrkozVROSSabSKdD8z5WXEtul80X2UX6D0h0CZFXXL6Ed7KpJ5XZK+5PgqXEF6g
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48n38vpx1p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 06:22:51 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57L2MGc2008716;
 Thu, 21 Aug 2025 06:22:50 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48my426xas-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 06:22:50 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57L6MkxJ52887912
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Aug 2025 06:22:46 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 711F32004B;
 Thu, 21 Aug 2025 06:22:46 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0228D20043;
 Thu, 21 Aug 2025 06:22:44 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.19.6])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 21 Aug 2025 06:22:43 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v7 12/20] appended signatures: Create db and dbx lists
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <ay6aeyrjplma2sa3ra2iixqpyxblk67zrjh5q5gohepkc5tldu@yjaq5rebfzss>
Date: Thu, 21 Aug 2025 11:52:32 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <893ACDF2-05B7-44A5-A6A2-E50C2697FEFC@linux.ibm.com>
References: <20250819131323.57631-1-sudhakar@linux.ibm.com>
 <20250819131323.57631-13-sudhakar@linux.ibm.com>
 <oux5mb4ewqqcj5sayshmtvcjsqb26i7frxucx2ekf3yqlnzfz4@7hvqxpiw74n3>
 <ay6aeyrjplma2sa3ra2iixqpyxblk67zrjh5q5gohepkc5tldu@yjaq5rebfzss>
To: Gary Lin <glin@suse.com>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDIyMiBTYWx0ZWRfX2UmXC5jk4nYA
 PU702AWA0S25N6l3KoFzBIae6YwuSt+BhabIpqJXkd/w4n6uNPmPmbwz04vU60mW0YPhBOoRlWh
 lTNpNadTfcaCbZqmfvnF4qXuG5OfvU+aiPkrCFsvLSwzTznzN7eo542V5AHyN0DF3oibBF71VhF
 7GLSnfNIzLUbo57UsIPd/yFDk3IQpXc2olqxfe6Bo14UW2g2kj4zfqkRzqQjmNItI1cZW8OKI+i
 V/qZY6PIRByA2At5dNuWZ04OJdkshmaWjOmCRFFSjrG4n9Q3csH5qw1euuqpfDPREWGCIs+8YDa
 pgv6dSuXqeklVBR+MJcty9WXY/gM4DiVDhas6JQzHeLS+F/5M/Smen6YkIJ5c1yguYDO6+t2P0X
 jdztu+264GldtvU8dTKqMfXkRKjmbA==
X-Proofpoint-ORIG-GUID: 9NEDkIi3iStzBfXlJbcXkusoIgZjiJmt
X-Authority-Analysis: v=2.4 cv=T9nVj/KQ c=1 sm=1 tr=0 ts=68a6bb3b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=iox4zFpeAAAA:8 a=VnNF1IyMAAAA:8
 a=qdNW5kLBkV0DxFsKh-kA:9 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: 9NEDkIi3iStzBfXlJbcXkusoIgZjiJmt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-21_01,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 phishscore=0 spamscore=0 clxscore=1015
 bulkscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2508110000 definitions=main-2508190222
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

Cgo+IE9uIDIxIEF1ZyAyMDI1LCBhdCA4OjM44oCvQU0sIEdhcnkgTGluIDxnbGluQHN1c2UuY29t
PiB3cm90ZToKPiAKPiBPbiBUaHUsIEF1ZyAyMSwgMjAyNSBhdCAxMDozNDoxOEFNICswODAwLCBH
YXJ5IExpbiB3cm90ZToKPj4gT24gVHVlLCBBdWcgMTksIDIwMjUgYXQgMDY6NDM6MTVQTSArMDUz
MCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+Pj4gSWYgc2VjdXJlIGJvb3QgaXMgZW5hYmxl
ZCB3aXRoIHN0YXRpYyBrZXkgbWFuYWdlbWVudCBtb2RlLCB0aGUgdHJ1c3RlZAo+Pj4gY2VydGlm
aWNhdGVzIHdpbGwgYmUgZXh0cmFjdGVkIGZyb20gdGhlIEdSVUIgRUxGIE5vdGUgYW5kIGFkZGVk
IHRvIGRiIGxpc3QuCj4+PiBUaGlzIGlzIGludHJvZHVjZWQgYnkgYSBzdWJzZXF1ZW50IHBhdGNo
Lgo+Pj4gCj4+PiBJZiBzZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdpdGggZHluYW1pYyBrZXkgbWFu
YWdlbWVudCBtb2RlLCB0aGUgdHJ1c3RlZAo+Pj4gY2VydGlmaWNhdGVzIGFuZCBjZXJ0aWZpY2F0
ZS9iaW5hcnkgaGFzaCB3aWxsIGJlIGV4dHJhY3RlZCBmcm9tIHRoZSBQS1MKPj4+IGFuZCBhZGRl
ZCB0byBkYiBsaXN0LiBUaGUgZGlzdHJ1c3RlZCBjZXJ0aWZpY2F0ZXMsIGNlcnRpZmljYXRlL2Jp
bmFyeSBoYXNoCj4+PiBhcmUgcmVhZCBmcm9tIHRoZSBQS1MgYW5kIGFkZGVkIHRvIGRieCBsaXN0
LiBCb3RoIGRieCBhbmQgZGIgbGlzdHMgYXJlIGludHJvZHVjZWQgYnkKPj4+IGEgc3Vic2VxdWVu
dCBwYXRjaC4KPj4+IAo+Pj4gTm90ZTotCj4+PiAKPj4+IElmIHRoZSBjZXJ0aWZpY2F0ZSBvciB0
aGUgY2VydGlmaWNhdGUgaGFzaCBleGlzdHMgaW4gdGhlIGRieCBsaXN0LCB0aGVuCj4+PiBkbyBu
b3QgYWRkIHRoYXQgY2VydGlmaWNhdGUvY2VydGlmaWNhdGUgaGFzaCB0byB0aGUgZGIgbGlzdC4K
Pj4+IAo+Pj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgo+Pj4gUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXgu
aWJtLmNvbT4KPj4+IFJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4Lmli
bS5jb20+Cj4+PiAtLS0KPj4+IGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jIHwgNDUyICsrKysrKysrKysrKysrKysrKy0KPj4+IGluY2x1ZGUvZ3J1Yi9jcnlwdG8u
aCAgICAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKPj4+IGluY2x1ZGUvZ3J1Yi9lZmkvcGtz
LmggICAgICAgICAgICAgICAgICAgICAgIHwgMTEyICsrKysrCj4+PiBpbmNsdWRlL2dydWIvdHlw
ZXMuaCAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNCArCj4+PiA0IGZpbGVzIGNoYW5nZWQs
IDU2MyBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQo+Pj4gY3JlYXRlIG1vZGUgMTAwNjQ0
IGluY2x1ZGUvZ3J1Yi9lZmkvcGtzLmgKPj4+IAo+IAo+IC0tPjgtLQo+Pj4gKy8qIEFkZCB0aGUg
Y2VydGlmaWNhdGUvYmluYXJ5IGhhc2ggaW50byB0aGUgZGIvZGJ4IGxpc3QuICovCj4+PiArc3Rh
dGljIGdydWJfZXJyX3QKPj4+ICthZGRfaGFzaCAoY29uc3QgZ3J1Yl91aW50OF90ICoqZGF0YSwg
Y29uc3QgZ3J1Yl9zaXplX3QgZGF0YV9zaXplLAo+PiBEbyB5b3UgaW50ZW5kIHRvIG1ha2UgJ2Rh
dGEnIGEgY29uc3QgdmFyaWFibGUgaW4gJ2FkZF9oYXNoKCknPyBJZiBzbywgaXQKPj4gc2hvdWxk
IGJlICdncnViX3VpbnQ4X3QgKiogY29uc3QgZGF0YScuIFdpdGggJ2NvbnN0IGdydWJfdWludDhf
dCAqKicsCj4+ICdkYXRhJyBiZWNvbWVzIGEgcG9pbnRlciB0byBhIGNvbnN0YW50LCBhbmQgaXQg
ZG9lc24ndCBtYXRjaCB0aGUKPj4gcGFyYW1ldGVyIHBhc3NlZCBpbiBjcmVhdGVfZGJ4X2xpc3Qo
KS4KPj4gCj4+PiArICAgICAgICAgIGdydWJfdWludDhfdCAqKipzaWduYXR1cmVfbGlzdCwgZ3J1
Yl9zaXplX3QgKipzaWduYXR1cmVfc2l6ZV9saXN0LAo+Pj4gKyAgICAgICAgICBncnViX3VpbnQz
Ml90ICpzaWduYXR1cmVfbGlzdF9lbnRyaWVzKQo+Pj4gK3sKPj4+ICsgIGdydWJfdWludDhfdCAq
KnNpZ25hdHVyZXM7Cj4+PiArICBncnViX3NpemVfdCAqc2lnbmF0dXJlX3NpemU7Cj4+PiArICBn
cnViX3VpbnQzMl90IHNpZ25hdHVyZV9lbnRyaWVzID0gKnNpZ25hdHVyZV9saXN0X2VudHJpZXM7
Cj4+PiArCj4+PiArICBpZiAoKmRhdGEgPT0gTlVMTCB8fCBkYXRhX3NpemUgPT0gMCkKPj4+ICsg
ICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgImNlcnRpZmljYXRl
L2JpbmFyeS1oYXNoIGRhdGEgb3Igc2l6ZSBpcyBub3QgYXZhaWxhYmxlIik7Cj4+PiArCj4+PiAr
ICBzaWduYXR1cmVzID0gZ3J1Yl9yZWFsbG9jICgqc2lnbmF0dXJlX2xpc3QsIHNpemVvZiAoZ3J1
Yl91aW50OF90ICopICogKHNpZ25hdHVyZV9lbnRyaWVzICsgMSkpOwo+Pj4gKyAgaWYgKHNpZ25h
dHVyZXMgPT0gTlVMTCkKPj4+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9P
Rl9NRU1PUlksICJvdXQgb2YgbWVtb3J5Iik7Cj4+PiArCj4+PiArICBzaWduYXR1cmVfc2l6ZSA9
IGdydWJfcmVhbGxvYyAoKnNpZ25hdHVyZV9zaXplX2xpc3QsCj4+PiArICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgc2l6ZW9mIChncnViX3NpemVfdCkgKiAoc2lnbmF0dXJlX2VudHJp
ZXMgKyAxKSk7Cj4+PiArICBpZiAoc2lnbmF0dXJlX3NpemUgPT0gTlVMTCkKPj4+ICsgICAgewo+
Pj4gKyAgICAgIC8qCj4+PiArICAgICAgICogQWxsb2NhdGVkIG1lbW9yeSB3aWxsIGJlIGZyZWVk
IGJ5Cj4+PiArICAgICAgICogZnJlZV9kYl9saXN0L2ZyZWVfZGJ4X2xpc3QuCj4+PiArICAgICAg
ICovCj4+PiArICAgICAgc2lnbmF0dXJlc1tzaWduYXR1cmVfZW50cmllcyArIDFdID0gTlVMTDsK
Pj4+ICsgICAgICAqc2lnbmF0dXJlX2xpc3QgPSBzaWduYXR1cmVzOwo+Pj4gKyAgICAgICpzaWdu
YXR1cmVfbGlzdF9lbnRyaWVzID0gc2lnbmF0dXJlX2VudHJpZXMgKyAxOwo+Pj4gKwo+Pj4gKyAg
ICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAib3V0IG9mIG1l
bW9yeSIpOwo+Pj4gKyAgICB9Cj4+PiArCj4gCj4+PiArICBzaWduYXR1cmVzW3NpZ25hdHVyZV9l
bnRyaWVzXSA9IChncnViX3VpbnQ4X3QgKikgKmRhdGE7Cj4+PiArICBzaWduYXR1cmVfc2l6ZVtz
aWduYXR1cmVfZW50cmllc10gPSBkYXRhX3NpemU7Cj4+PiArICBzaWduYXR1cmVfZW50cmllcysr
Owo+Pj4gKyAgKmRhdGEgPSBOVUxMOwo+IEl0IHNlZW1zIHRoYXQgeW91IHdhbnQgdG8gdXNlIHRo
ZSBtZW1vcnkgZnJvbSAnKmRhdGEnIGRpcmVjdGx5IGluc3RlYWQgb2YKPiBhbGxvY2F0aW5nIGEg
bmV3IGJ1ZmZlciBmb3IgdGhlIHNpZ25hdHVyZSBlbnRyeS4gSXQgbWF5IGJlIGZpbmUgZm9yIHNv
bWUKPiBsb2NhbCB2YXJpYWJsZXMgaW4gb3RoZXIgZnVuY3Rpb25zLCBidXQgJ2dydWJfcGtzX2tl
eXN0b3JlLmRiW10uZGF0YScgYW5kCj4gJ2dydWJfcGtzX2tleXN0b3JlLmRieFtdLmRhdGEnIGFy
ZSBhbHNvIHRoZSBjYW5kaWRhdGVzIG9mICdkYXRhJy4gQnkKPiBzZXR0aW5nICcqZGF0YScgdG8g
J05VTEwnLCB0aGUgZGF0YSBwb2ludGVycyBvZiBQS1MgdmFyaWFibGVzIHdlcmUgY2xlYW4KPiB1
cCBhZnRlciBpbnZva2luZyAnYWRkX2hhc2goKScuIEl0IGRvZXNuJ3QgbG9vayBhbiBleHBlY3Rl
ZCBiZWhhdmlvciB0bwo+IG1lLgo+IAo+IEknZCBzdWdnZXN0IHRvIGRlY2xhcmUgJ2RhdGEnIGFz
ICdncnViX3VpbnQ4X3QgKicgb3IgJ2dydWJfdWludDhfdCAqCj4gY29uc3QnIGFuZCBhbGxvY2F0
ZSBhIG5ldyBidWZmZXIgZm9yIHNpZ25hdHVyZXNbc2lnbmF0dXJlX2VudHJpZXNdLgo+IFRoaXMg
a2VlcHMgdGhlICdkYXRhJyBwb2ludGVyIHZhbGlkIGFmdGVyIGludm9raW5nICdhZGRfaGFzaCgp
JyBhbmQKPiBhbHNvIHByZXZlbnRzIHRoZSAnYWRkcmVzcy1vZi1wYWNrZWQtbWVtYmVyJyBlcnJv
ciBtZW50aW9uZWQgaW4gdGhlCj4gcHJldmlvdXMgbWFpbC4KPiAKClRoYW5rcyBhIGxvdCBHYXJ5
IGZvciB0aGUgcmV2aWV3IGFuZCBwb2ludGluZyB0aGlzIG91dC4KCldpbGwgZG8gaXQuCgpUaGFu
a3MsClN1ZGhha2FyCgo+IENoZWVycywKPiAKPiBHYXJ5IExpbgo+IAo+Pj4gKwo+Pj4gKyAgKnNp
Z25hdHVyZV9saXN0ID0gc2lnbmF0dXJlczsKPj4+ICsgICpzaWduYXR1cmVfc2l6ZV9saXN0ID0g
c2lnbmF0dXJlX3NpemU7Cj4+PiArICAqc2lnbmF0dXJlX2xpc3RfZW50cmllcyA9IHNpZ25hdHVy
ZV9lbnRyaWVzOwo+Pj4gKwo+Pj4gKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4+PiArfQo+Pj4g
KwoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
