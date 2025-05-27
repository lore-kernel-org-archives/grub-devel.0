Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B268C54F30
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 10:44:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJrmE-0005C6-AL; Tue, 27 May 2025 06:43:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uJrmA-0005BP-Tm
 for grub-devel@gnu.org; Tue, 27 May 2025 06:43:18 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uJrm8-000359-W1
 for grub-devel@gnu.org; Tue, 27 May 2025 06:43:18 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54R3lPCQ005410;
 Tue, 27 May 2025 10:43:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=zbBLng
 OcSbNHoF+7euZYmYjg88LF9jA4jn6v5Ml1L88=; b=eqkOmVPOTtwkH6LW3kgtTp
 gOhhrebmn9PyFbNYUVTPO4vnJnR5bzZG8ADCHf7irw+A6rJvn5xX0RW2P3EQuIFi
 LrLy20AIWRYX57dnTfK5DZqLszxFPb01hTu5V6g1GVYJzQrE9OQ21IoaA62Q7hp3
 LyXpC7X+BqJqQzwxifC+JQygUzrmkBMcXzGoygPIzhCwwGUyy31rkjS6MvLO6j2r
 K9gCocXiWH0YxHr+5HbXubcx35sVChYD2Ut5CPGJmugrA/wpewDaKzNBXQVslde7
 DJU1TI3Low6Zqaj9pAgR/j1nfymiThRmHtEbaCUwkiYe4GPSmRUmpmxy33RCtrLg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 46u5t0nr3t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 May 2025 10:43:12 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 54R8OIc3006806;
 Tue, 27 May 2025 10:43:12 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 46utnmj1pp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 27 May 2025 10:43:11 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 54RAh7a122610442
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 27 May 2025 10:43:07 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4325A58050;
 Tue, 27 May 2025 10:43:11 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E33AF58045;
 Tue, 27 May 2025 10:43:10 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 27 May 2025 10:43:10 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 27 May 2025 16:13:10 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Ji=C5=99=C3=AD_Wolker?= <projects@jwo.cz>
Subject: Re: [PATCH 2/3] Option to set title of submenus
In-Reply-To: <87cybvdyml.fsf@gnat.mail-host-address-is-not-set>
References: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz>
 <87cybvdyml.fsf@gnat.mail-host-address-is-not-set>
Message-ID: <0259e0252612fd758fe18cb966158775@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTI3MDA4NiBTYWx0ZWRfX9Ci+fROVxhNE
 LnOY+Quzsv1G28Hmac3BUkI+UnAhwS3cECzIRsONuqWxkfOMUP1c8+Hsg30rn9FKq02efmWXagE
 ZJswZ6R9wCDiLUzdIRqO17r0XAM2Ti3GJTTgwko0Q1hNG//661KkExp9D2pWJosmus6RQafEChH
 8ua3TVq95cTDuQEP9HEUg5rhOdTvhv8fCgDHHl/ted34ebWDMl5C8xMvKfWs9/WI5c/kW/iSwFu
 /KKOTmkkjnwaeOdR5qGS/42Y9G5clLUnNSp2HbV01fuoS64uAfUTRPrqXjmnPSUfO37R7N5Jx7g
 /FKyVnmHgh1dhXS6Kut9mzwIYnkKLMTBQngNO2STrydDyqil7MCxbXyYxZM1Rj2zwMljfxX9cTq
 NLllHviJHmfQ3pkOfPEOt9bZrSnCVoIojMGHyg9C7VobXbkGEVLIKyaQ7CijMV00pngu5nbr
X-Authority-Analysis: v=2.4 cv=INACChvG c=1 sm=1 tr=0 ts=68359740 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=dt9VzEwgFbYA:10 a=_qqs1BuskC0ShdPxJCMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: hLVhS2Fi-t1I96lsb57XcUxhzTrc-SG2
X-Proofpoint-GUID: hLVhS2Fi-t1I96lsb57XcUxhzTrc-SG2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-27_05,2025-05-26_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0
 clxscore=1011 phishscore=0 mlxscore=0 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 mlxlogscore=999 priorityscore=1501
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505160000
 definitions=main-2505270086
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

T24gMjAyNS0wNS0yNiAyMzo0OCwgSmnFmcOtIFdvbGtlciB2aWEgR3J1Yi1kZXZlbCB3cm90ZToK
PiAtLS0KPiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jIHwgNTAgKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKwo+ICAxIGZpbGUgY2hhbmdlZCwgNTAgaW5zZXJ0aW9ucygr
KQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMgCj4gYi9n
cnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMKPiBpbmRleCA3MjBlNmQ4ZWEuLmM0MGIyN2Q4
YiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMKPiArKysgYi9n
cnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMKPiBAQCAtNDMsNiArNDMsOSBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiBvcHRpb25zW10gPQo+ICAgICAgICAgYW55b25l
IGNhbiBib290IGl0LiAgKi8KPiAgICAgIHsidW5yZXN0cmljdGVkIiwgMCwgMCwgTl8oIlRoaXMg
ZW50cnkgY2FuIGJlIGJvb3RlZCBieSBhbnkgCj4gdXNlci4iKSwKPiAgICAgICAwLCBBUkdfVFlQ
RV9OT05FfSwKPiArICAgIHsibWVudXRpdGxlIiwgMCwgMCwKPiArICAgICBOXygiVXNlIFNUUklO
RyBhcyBtZW51IHRpdGxlLiBXaGVuIG9taXR0ZWQsIHVzZSB0aGUgZW50cnkgCj4gbGFiZWwuIiks
Cj4gKyAgICAgTl8oIlRJVExFIiksIEFSR19UWVBFX1NUUklOR30sCj4gICAgICB7MCwgMCwgMCwg
MCwgMCwgMH0KPiAgICB9Owo+IAo+IEBAIC0yNTIsMTIgKzI1NSw0NiBAQCBzZXRwYXJhbXNfcHJl
Zml4IChpbnQgYXJnYywgY2hhciAqKmFyZ3MpCj4gICAgcmV0dXJuIHJlc3VsdDsKPiAgfQo+IAo+
ICtzdGF0aWMgY2hhciAqCj4gK21lbnV0aXRsZV9wcmVmaXggKGNoYXIgKm9sZF9wcmVmaXgsIGNv
bnN0IGNoYXIgKnRpdGxlKQo+ICt7Cj4gKyAgY29uc3QgY2hhciAqdDsKPiArICBjaGFyICpwOwo+
ICsgIGNoYXIgKnJlc3VsdDsKPiArICBncnViX3NpemVfdCBsZW4gPSAyMjsKPiArICBncnViX3Np
emVfdCBvbGRfbGVuID0gZ3J1Yl9zdHJsZW4gKG9sZF9wcmVmaXgpOwo+ICsKPiArICAvKiBDb3Vu
dCByZXN1bHRpbmcgc3RyaW5nIGxlbmd0aC4gKi8KPiArICBmb3IgKHQgPSB0aXRsZTsgKnQ7IHQr
KykKPiArICAgIHsKPiArICAgICAgbGVuICs9ICgqdCsrID09ICdcJycgPyA0IDogMSk7Cj4gKyAg
ICB9Cj4gKwoKcmVtb3ZlIHRoZSBicmFja2V0cyBpbiBvbmUgbGluZXIgRm9yIGxvb3AKCj4gKyAg
cmVzdWx0ID0gZ3J1Yl9tYWxsb2MgKG9sZF9sZW4gKyBsZW4gKyAyKTsKPiArICBpZiAoISByZXN1
bHQpCgpzLyEgcmVzdWx0LyFyZXN1bHQKCj4gKyAgICByZXR1cm4gMDsKPiArCj4gKyAgcCA9IHJl
c3VsdDsKPiArICBncnViX3N0cmNweSAocCwgb2xkX3ByZWZpeCk7Cj4gKyAgcCA9IHJlc3VsdCAr
IG9sZF9sZW47Cj4gKyAgZ3J1Yl9zdHJjcHkgKHAsICJzZXQgZ3J1Yl9tZW51X3RpdGxlPSciKTsK
PiArICBwICs9IDIxOwo+ICsKPiArICBwID0gZ3J1Yl9zdHJjaHJzdWIgKHAsIHRpdGxlLCAnXCcn
LCAiJ1xcJyciKTsKPiArICAqcCsrID0gJ1wnJzsKPiArICAqcCsrID0gJ1xuJzsKPiArICAqcCA9
ICdcMCc7Cj4gKwo+ICsgIHJldHVybiByZXN1bHQ7Cj4gK30KPiArCj4gIHN0YXRpYyBncnViX2Vy
cl90Cj4gIGdydWJfY21kX21lbnVlbnRyeSAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGlu
dCBhcmdjLCBjaGFyICoqYXJncykKPiAgewo+ICAgIGNoYXIgY2g7Cj4gICAgY2hhciAqc3JjOwo+
ICAgIGNoYXIgKnByZWZpeDsKPiArICBjaGFyICpvbGRfcHJlZml4Owo+ICAgIHVuc2lnbmVkIGxl
bjsKPiAgICBncnViX2Vycl90IHI7Cj4gICAgY29uc3QgY2hhciAqdXNlcnM7Cj4gQEAgLTI5OSw2
ICszMzYsMTkgQEAgZ3J1Yl9jbWRfbWVudWVudHJ5IChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4
dCwKPiBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCj4gICAgaWYgKCEgcHJlZml4KQo+ICAgICAgcmV0
dXJuIGdydWJfZXJybm87Cj4gCnMvISBwcmVmaXgvIXByZWZpeAoKPiArICAvKiBQcmVwZW5kIHRo
ZSBtZW51IHRpdGxlIGxpbmUuICovCj4gKyAgaWYgKGN0eHQtPnN0YXRlWzZdLmFyZykKPiArICAg
IHsKPiArICAgICAgb2xkX3ByZWZpeCA9IHByZWZpeDsKPiArICAgICAgcHJlZml4ID0gbWVudXRp
dGxlX3ByZWZpeCAob2xkX3ByZWZpeCwKPiArCQkJCSAoY3R4dC0+c3RhdGVbNl0uYXJnCj4gKwkJ
CQkgICYmIGdydWJfc3RybGVuKGN0eHQtPnN0YXRlWzZdLmFyZykgPiAwKQo+ICsJCQkJID8gY3R4
dC0+c3RhdGVbNl0uYXJnIDogYXJnc1swXSk7Cj4gKyAgICAgIGlmICghIHByZWZpeCkKCmRpdHRv
Cgo+ICsJcmV0dXJuIGdydWJfZXJybm87Cj4gKyAgICAgIGdydWJfZnJlZShvbGRfcHJlZml4KTsK
PiArICAgIH0KPiArCj4gICAgciA9IGdydWJfbm9ybWFsX2FkZF9tZW51X2VudHJ5IChhcmdjIC0g
MSwgKGNvbnN0IGNoYXIgKiopIGFyZ3MsCj4gIAkJCQkgIGN0eHQtPnN0YXRlWzBdLmFyZ3MsIGN0
eHQtPnN0YXRlWzRdLmFyZywKPiAgCQkJCSAgdXNlcnMsCgpJbmRlbnRhdGlvbiBsb29rcyBvZmYg
aW4gY291cGxlIG9mIHBsYWNlcy4gUGxlYXNlIGZpeCBpdC4KClRoYW5rcywKU3VkaGFrYXIKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
