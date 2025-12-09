Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25C35D3B7EA
	for <grub-devel@archiver.kernel.org>; Tue,  9 Dec 2025 09:00:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vStZf-0001w4-SY; Tue, 09 Dec 2025 03:59:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vStZe-0001vo-HC
 for grub-devel@gnu.org; Tue, 09 Dec 2025 03:59:58 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vStZc-0004Wk-UE
 for grub-devel@gnu.org; Tue, 09 Dec 2025 03:59:58 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B94DNJf032406;
 Tue, 9 Dec 2025 08:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=GLN9BA
 1GyLwT+vTUzd9ds0bg6I5NgzdMtiyc4LWikxQ=; b=ral2nBfN5B0sAbGjukzP5R
 QGm7RXZK7jTHZk68r/2Gnf0+fpnliYu+cuCptWwG2+fxnJ8QfNNRp28cm2L6Q1tI
 Sr3IcOr/L/F76MCgBX4kVblTizPhmW8cPXbpVZdTN8YG8Cm5rk4oAeiNs+kGdnBY
 ofb5BLlZv6WtZXX8cFf15zmE3w7RrOm8e4I+LeC/bOxb7mVM8VCVdtiMgm4MJSdZ
 a651q1q0W+SA55TbvdKpjWZOMc7zwYzI2dgb8GqB5BgYv6PKQxe6OYfRwYh8Hmdw
 kZ/5l3tY9wXYooHgOZns0tOj30innHq6Fd+gJJBlyGXWPmQiHkFMka6JOSiupJUA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4avawv3hf6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Dec 2025 08:59:53 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B96Wrat028141;
 Tue, 9 Dec 2025 08:59:53 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4avy6xt4tk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Dec 2025 08:59:53 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B98xpEK33423978
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Dec 2025 08:59:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A8AE358062;
 Tue,  9 Dec 2025 08:59:51 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 521DF5805D;
 Tue,  9 Dec 2025 08:59:51 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Dec 2025 08:59:51 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 09 Dec 2025 14:29:50 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: ssrish@linux.ibm.com
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: Re: [PATCH] aros/hostdisk: Fix use-after-free bug during MsgPort
 deletion
In-Reply-To: <mailman.51.1765213225.32209.grub-devel@gnu.org>
References: <mailman.51.1765213225.32209.grub-devel@gnu.org>
Message-ID: <dec6d380eb0fd46a27d84eeb8b949fe8@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: r4aVyChJbfHy3FA3tMIpbJCesUeQrG2q
X-Proofpoint-ORIG-GUID: r4aVyChJbfHy3FA3tMIpbJCesUeQrG2q
X-Authority-Analysis: v=2.4 cv=aY9sXBot c=1 sm=1 tr=0 ts=6937e509 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=Zsx3uBe8uYhyG2p69woA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjA2MDAwNyBTYWx0ZWRfX2Ejp7A5qAE6l
 5d74O6By7JxrmtLw6BTNVVsMdVleLbR97CPenP3hCB6vS3Ar4pDOk27biLCMpL6o11XDlAoAVM0
 5IHuKQ6XHEqQlN3jZv8LECjgcADjNIT5nKg8cLlgH84S7HWKdBLqDwxLEbCTTTQSiDGfRFjpChN
 BUguLSlYW75KOpAqIXcYZAzuBO4PCcW4vR+R8EWEyXVQdfOAhCSYuHlI0TdnjNO/928HUtX0WnI
 iHB/rwptEii5f5jDIT4Nw5cMXFi1/vSCiarYAH+iBlO6e628Mnrr44GHkhsziDYo96YibQni5lT
 QZWptFTNX6LQhwCZ/zkD27z25rjaPPGAM6VZiauEH00e647EAybcC7fRkggXFfkXRAkx+I/8mEa
 VmIssDyaI3m0r4cg+kVA+XTu2CpoIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-09_01,2025-12-04_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 adultscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2512060007
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0xMi0wOCAyMjozMCwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IE1vbiwgIDggRGVjIDIwMjUgMTU6NTE6MjkgKzA1MzAKPiBGcm9t
OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJtLmNvbT4KPiBUbzogZ3J1Yi1kZXZl
bEBnbnUub3JnCj4gQ2M6IGRhbmllbC5raXBlckBvcmFjbGUuY29tLCBzdWRoYWthckBsaW51eC5p
Ym0uY29tLAo+IAlzcmlkaGFybUBsaW51eC5pYm0uY29tLCBzc3Jpc2hAbGludXguaWJtLmNvbQo+
IFN1YmplY3Q6IFtQQVRDSF0gYXJvcy9ob3N0ZGlzazogRml4IHVzZS1hZnRlci1mcmVlIGJ1ZyBk
dXJpbmcgTXNnUG9ydAo+IAlkZWxldGlvbgo+IE1lc3NhZ2UtSUQ6IDwyMDI1MTIwODEwMjEyOS43
MDU5NTUtMS1zc3Jpc2hAbGludXguaWJtLmNvbT4KPiAKPiBJbnNpZGUgZ3J1Yl91dGlsX2ZkX29w
ZW4sIGEgZmFpbHVyZSB3aGlsZSBjcmVhdGluZyBhbiBJTwo+IHJlcXVlc3Qgb3Igb3BlbmluZyBh
IGRldmljZSBmcmVlcyByZXQgKHRoZSBmZCkgYmVmb3JlIGl0cwo+IE1zZ1BvcnQgaXMgZGVsZXRl
ZC4gVGhpcyBsZWFkcyB0byBhIHVzZS1hZnRlci1mcmVlIHNjZW5hcmlvLgo+IAo+IEZpeCB0aGlz
IGJ5IGZyZWVpbmcgcmV0IGFmdGVyIGl0cyBNc2dQb3J0IGhhcyBiZWVuIGRlbGV0ZWQuCgpIaSBT
cmlzaCwKClN1Z2dlc3Rpb24gb24gY29tbWl0IG1lc3NhZ2U6CgoiSW4gZnVuY3Rpb24gZ3J1Yl91
dGlsX2ZkX29wZW4oKSwgaWYgY3JlYXRpbmcgYW4gSS9PIHJlcXVlc3Qgb3Igb3BlbmluZyAKYSBk
ZXZpY2UgZmFpbHMuICdyZXQnICh0aGUgZmlsZSBkZXNjcmlwdG9yKSB3aWxsIGJlIGZyZWVkIGJl
Zm9yZSBpdHMgCmFzc29jaWF0ZWQgTXNnUG9ydCBpcyBkZWxldGVkLCByZXN1bHRpbmcgaW4gYSB1
c2UtYWZ0ZXItZnJlZSBjb25kaXRpb24uCgpGaXhpbmcgdGhpcyBpc3N1ZSBieSBmcmVlaW5nICdy
ZXQnIGFmdGVyIGl0cyBhc3NvY2lhdGVkIE1zZ1BvcnQgaGFzIGJlZW4gCmRlbGV0ZWQuIgoKPiBT
aWduZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJtLmNvbT4KClJl
dmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpSZWdh
cmRzLApBdm5pc2ggQ2hvdWhhbgoKPiAtLS0KPiAgZ3J1Yi1jb3JlL29zZGVwL2Fyb3MvaG9zdGRp
c2suYyB8IDYgKysrLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVs
ZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9hcm9zL2hvc3RkaXNr
LmMgCj4gYi9ncnViLWNvcmUvb3NkZXAvYXJvcy9ob3N0ZGlzay5jCj4gaW5kZXggMDg3MjNiZDQ1
Li5jNzU0NzQ5MzMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2Fyb3MvaG9zdGRpc2su
Ywo+ICsrKyBiL2dydWItY29yZS9vc2RlcC9hcm9zL2hvc3RkaXNrLmMKPiBAQCAtMjA3LDggKzIw
Nyw4IEBAIGdydWJfdXRpbF9mZF9vcGVuIChjb25zdCBjaGFyICpkZXYsIGludCBmbGcpCj4gIAkJ
CQkJCSBzaXplb2Yoc3RydWN0IElPRXh0VEQpKTsKPiAgICBpZiAoIXJldC0+aW9yZXEpCj4gICAg
ICB7Cj4gLSAgICAgIGZyZWUgKHJldCk7Cj4gICAgICAgIERlbGV0ZU1zZ1BvcnQgKHJldC0+bXAp
Owo+ICsgICAgICBmcmVlIChyZXQpOwo+ICAgICAgICByZXR1cm4gTlVMTDsKPiAgICAgIH0KPiAK
PiBAQCAtMjI1LDkgKzIyNSw5IEBAIGdydWJfdXRpbF9mZF9vcGVuIChjb25zdCBjaGFyICpkZXYs
IGludCBmbGcpCj4gICAgaWYgKE9wZW5EZXZpY2UgKCh1bnNpZ25lZCBjaGFyICopIHRtcCwgdW5p
dCwKPiAgCQkgIChzdHJ1Y3QgSU9SZXF1ZXN0ICopIHJldC0+aW9yZXEsIGZsYWdzKSkKPiAgICAg
IHsKPiAtICAgICAgZnJlZSAodG1wKTsKPiAtICAgICAgZnJlZSAocmV0KTsKPiAgICAgICAgRGVs
ZXRlTXNnUG9ydCAocmV0LT5tcCk7Cj4gKyAgICAgIGZyZWUgKHJldCk7Cj4gKyAgICAgIGZyZWUg
KHRtcCk7Cj4gICAgICAgIHJldHVybiBOVUxMOwo+ICAgICAgfQo+ICAgIGZyZWUgKHRtcCk7Cj4g
LS0KPiAyLjQzLjAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
