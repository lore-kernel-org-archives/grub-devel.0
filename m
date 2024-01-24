Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6B0E2C46CD2
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jan 2024 17:12:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSgmh-0007wR-05; Wed, 24 Jan 2024 12:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rSgmd-0007wI-6o
 for grub-devel@gnu.org; Wed, 24 Jan 2024 12:11:27 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1rSgmZ-0003SE-Nn
 for grub-devel@gnu.org; Wed, 24 Jan 2024 12:11:26 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40OGFeHi030606; Wed, 24 Jan 2024 17:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=Qp8nn8YNdno+0V20n7a/grfpVjlHxjgjN5HnjW0WJ4U=;
 b=N+XmGznA+dbWcUmrjKCLpf37en0dCxbEKmzUb4nQu9rH0Ts08IFblgH33PLV6doKqUcE
 fgXWnlWoCrN7CGwIS40PflLATYXFrclJHU/ps0u1K1CnvrSLTW0Ya/02jajMQNhC3mCR
 A46KpGiJQJJ7/ZOTdCRMalo5uzeIIYgvwBUaFeFxXoIOscecVkkRDj5o6GT3uGE5Z9Li
 33d2U2euayOkEZCTs8u/HNF0RcrEe4XwR/VqrgWnAjQDW44l4aAOMShRbLJs8PJb7aXo
 Vhm9M8op/veVcqdgooY5bkpzMlhFtdncBBPnK6WW04Wo3yt91B/JFRHxIpm8ptfdewYi 3g== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vu5wm1d3e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 24 Jan 2024 17:11:20 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 40OGf9ET010855; Wed, 24 Jan 2024 17:11:20 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3vrrvyy856-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 24 Jan 2024 17:11:20 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 40OHBIBC44958114
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 24 Jan 2024 17:11:18 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0C5B12004D;
 Wed, 24 Jan 2024 17:11:18 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8932820040;
 Wed, 24 Jan 2024 17:11:16 +0000 (GMT)
Received: from [9.195.44.10] (unknown [9.195.44.10])
 by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 24 Jan 2024 17:11:16 +0000 (GMT)
Message-ID: <e8a07cc9-3f3c-4abc-aa90-e48d6f722681@linux.ibm.com>
Date: Wed, 24 Jan 2024 22:41:15 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2] ieee1275/ofdisk: vscsi lun handling on lun len
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 meghanaprakash@in.ibm.com, avnish@linux.vnet.ibm.com,
 brking@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com
References: <20231127123740.109635-3-mchauras@linux.ibm.com>
 <20231129191529.tomo3qz2gtvboser@tomti.i.net-space.pl>
 <698e73b3-e792-4e4d-86f7-e038a094df46@linux.ibm.com>
 <20240123180203.6v3t67acnop5bo5i@tomti.i.net-space.pl>
Content-Language: en-US
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
In-Reply-To: <20240123180203.6v3t67acnop5bo5i@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: RBKqLy7-CZTZM-L0W3Nv9JIxlHYzPS9V
X-Proofpoint-GUID: RBKqLy7-CZTZM-L0W3Nv9JIxlHYzPS9V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-24_06,2024-01-24_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 mlxscore=0
 spamscore=0 malwarescore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 phishscore=0 mlxlogscore=953 lowpriorityscore=0 adultscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311290000 definitions=main-2401240125
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=mchauras@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

Ck9uIDEvMjMvMjQgMjM6MzIsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBXZWQsIEphbiAxNywg
MjAyNCBhdCAxMjozOTowNlBNICswNTMwLCBNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YSB3cm90ZToK
Pj4gT24gMTEvMzAvMjMgMDA6NDUsIERhbmllbCBLaXBlciB3cm90ZToKPj4+IE9uIE1vbiwgTm92
IDI3LCAyMDIzIGF0IDA2OjA3OjQyUE0gKzA1MzAsIE11a2VzaCBLdW1hciBDaGF1cmFzaXlhIHdy
b3RlOgo+Pj4+IFNpZ25lZC1vZmYtYnk6IE11a2VzaCBLdW1hciBDaGF1cmFzaXlhIDxtY2hhdXJh
c0BsaW51eC5pYm0uY29tPgo+Pj4+IC0tLQo+Pj4+ICAgIGdydWItY29yZS9kaXNrL2llZWUxMjc1
L29mZGlzay5jIHwgMTEgKysrKysrKystLS0KPj4+PiAgICAxIGZpbGUgY2hhbmdlZCwgOCBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+Pj4+Cj4+Pj4gZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9kaXNrL2llZWUxMjc1L29mZGlzay5jIGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNr
LmMKPj4+PiBpbmRleCBjNmNiYTBjOGEuLjljZDg4OThmMSAxMDA2NDQKPj4+PiAtLS0gYS9ncnVi
LWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+Pj4+ICsrKyBiL2dydWItY29yZS9kaXNrL2ll
ZWUxMjc1L29mZGlzay5jCj4+Pj4gQEAgLTIyMiw4ICsyMjIsMTIgQEAgZGV2X2l0ZXJhdGUgKGNv
bnN0IHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICphbGlhcykKPj4+PiAgICAJZ3J1Yl9p
ZWVlMTI3NV9jZWxsX3QgdGFibGU7Cj4+Pj4gICAgICAgICAgfQo+Pj4+ICAgICAgICAgIGFyZ3M7
Cj4+Pj4gKyAgICAgIHN0cnVjdCBsdW5fYnVmIHsKPj4+PiArCWdydWJfdWludDY0X3QgKmJ1Zl9h
ZGRyOwo+Pj4gVGhpcyB3aWxsIG5vdCB3b3JrIG9uIDMyLWJpdCBhcmNoaXRlY3R1cmVzLgo+PiBV
bW0uLi4KPj4KPj4gIMKgd2VsbCBpIGNoZWNrZWQgdGhpcyBhbmQgdGhlIGRlZmluaXRpb24gZm9y
IDMyYml0IGFuZCA2NGJpdCBhcmUgc2FtZS4gU28gdGhlCj4gSSBhbSBub3QgZW50aXJlbHkgc3Vy
ZSB3aGF0IHlvdSBtZWFuIGJ5ICJ0aGUgc2FtZSIgaGVyZS4KPgo+PiBzdHJ1Y3R1cmUgcGFydCBz
aG91bGQgYmUgZmluZS4KPj4KPj4gKyBwdHIgPShncnViX3VpbnQ2NF90KikoZ3J1Yl9hZGRyX3Qp
IHRibFtpXS5idWZfYWRkcjsKPj4gYW5kIHRoaXMgc2hvdWxkIGhhbmRsZSB0aGUgMzJiaXQgYXJj
aCBpbiB0ZXJtcyBvZiBhZGRyZXNzLgo+PiBmb3IgcmVzdCBpJ2xsIHNlbmQgb3V0IGEgbmV3IHZl
cnNpb24gb2YgcGF0Y2gKPiBUaGUgcHJvYmxlbSBpcyB3aXRoIHRoZSAqYnVmX2FkZHIgcG9pbnRl
ci4gSXRzIHNpemUgb24gMzItYml0IHBsYXRmb3JtCj4gaXMgMzItYml0LiBTbywgb24gMzItYml0
IHBsYXRmb3JtIHlvdSB3aWxsIGhhdmUgc3RydWN0IHdpdGggMzItYml0IG1lbWJlciBhbmQKPiA2
NC1iaXQgbWVtYmVyIGZvbGxvd2luZyBpdC4gVGhpcyBpcyBub3Qgd2hhdCB5b3UgZXhwZWN0LiBU
aGUgYnVmX2FkZHIvYnVmX3NpemUKPiB0YWJsZSBoYXMgZWFjaCBlbnRyeSB3aXRoIHR3byA2NC1i
aXQgbWVtYmVycy4gQW0gSSBtaXNzaW5nIHNvbWV0aGluZz8KPgo+IERhbmllbAoKSW4gY2FzZSBv
ZiAzMiBiaXQgdGhlIHVwcGVyIDQgYnl0ZXMgYXJlIHBhZGRlZCB3aXRoIDAwLiBJIGFtIG5vdCBz
dXJlIAp3aHksIHRoaXMgd2FzIHdlaXJkIGZvciBtZSB0b28uCgpSZWdhcmRzCgpNdWtlc2gKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
