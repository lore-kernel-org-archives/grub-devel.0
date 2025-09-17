Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97EAACAC5A0
	for <grub-devel@archiver.kernel.org>; Wed, 17 Sep 2025 17:23:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyvsW-0008Ur-9W; Wed, 17 Sep 2025 13:23:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyvsT-0008UT-Nx
 for grub-devel@gnu.org; Wed, 17 Sep 2025 13:23:33 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyvsR-00045N-7V
 for grub-devel@gnu.org; Wed, 17 Sep 2025 13:23:33 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58HAXisX013993;
 Wed, 17 Sep 2025 17:23:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=qApl0B
 UJRc+dBUq9AItO8MEXcNyAsmF5qrBUZh9cG+I=; b=OEI+8UNJ9AB+h3odCNlvsi
 VS+/ym5OR8sQQ4UJClGHEScl8YkxleHcybVkO5PXjpJBjhtTVuiiGu0x0fX73INm
 3zDdoXXrpx898aNDmhCcRd/nFe703qklb+6beTC2x+jZPXaTp/pEMkHvhIu20M6q
 NPtYG9l1Ff9pEHkIap4Sqs1DyN5jVsYhPfrXNC8p/fXQS4mj/KSSG9yjprgOcbVF
 qg9N5B7zstmoMpJU/o0WF4eWBVxfO6Cb1DWQnysMZAs9EGZfOcPSw6Kddnc2ex8U
 ZwuVVAjz4yRTxeyrGnHL8OFTIMH0V3lZ5xSX+HX2oznE6Ugm8k1eD9rk7T43qJqQ
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4nd0bd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:23:29 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58HHNSK3002432;
 Wed, 17 Sep 2025 17:23:28 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4nd0ba-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:23:28 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58HEhctT027341;
 Wed, 17 Sep 2025 17:23:28 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495menabws-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:23:28 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58HHNRLf31064746
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 17 Sep 2025 17:23:27 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 87F3A5805D;
 Wed, 17 Sep 2025 17:23:27 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0780458052;
 Wed, 17 Sep 2025 17:23:27 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 17 Sep 2025 17:23:26 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 17 Sep 2025 22:53:26 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 ngompa13@gmail.com, mlewando@redhat.com
Subject: Re: [PATCH v2 5/9] util/grub-editenv: wire unset_variables to
 optional fs_envblk
In-Reply-To: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
References: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
Message-ID: <bd74255310f5222c330668e31f1e1bc0@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=MN5gmNZl c=1 sm=1 tr=0 ts=68caee91 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=6rOMYPBiyiNFTbOloKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: 7Eq4m-KxGgMYP5GhmYi2ROLyZamIz9wH
X-Proofpoint-ORIG-GUID: vjs1Z20xzS3PmvYcxRT9Suv83m1h_Foi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfX2AyHR2pTi2Vb
 ubFYabyqOU34+TuJu1yCzMyiedPoz3HzeJ3zWqwBIaRF/frz7g61lgcKEb1oQD/AffUYnHorfYS
 4VcMSuHZseG+dMP+5ZlxrZtM4EKY7YpeGT0ZJ3DDDc3tA1duliocfASD7BObRL30FnAAiZAUyo+
 yqczkhxtfhxy/MyIh6iMmK0ake+HQiPpgw5S4FBfTu7sEEFq+MdMBE4pl/Wn3oinyZSEuUEoiiA
 JkjdjGzC2M7whOp1kAFjIDqhvdvTrQuMPq+bxsGdtMxdltzsqHwEN1l0Ee8k4vb6YNU5/cWSjEX
 ZGKu/0YVOF4lwt1tNbssWkRcBfa8hm1ku/24NUxY+Cq7IykZtFFiYvRsOXzrfkIRBbB+Jvs9jru
 vIYx7Kuw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-17_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0
 malwarescore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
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

T24gMjAyNS0wOS0xNSAxNDozOSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMwo+IERhdGU6IE1vbiwgMTUgU2VwIDIwMjUgMTc6MDg6NDQgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IENjOiBOZWFsIEdvbXBhIDxuZ29tcGEx
M0BnbWFpbC5jb20+LAlNYXJ0YSBMZXdhbmRvd3NrYQo+IAk8bWxld2FuZG9AcmVkaGF0LmNvbT4K
PiBTdWJqZWN0OiBbUEFUQ0ggdjIgNS85XSB1dGlsL2dydWItZWRpdGVudjogd2lyZSB1bnNldF92
YXJpYWJsZXMgdG8KPiAJb3B0aW9uYWwgZnNfZW52YmxrCj4gTWVzc2FnZS1JRDogPDIwMjUwOTE1
MDkwODQ4LjEzMTkzNy02LW1jaGFuZ0BzdXNlLmNvbT4KPiAKPiBUaGlzIHBhdGNoIHVwZGF0ZXMg
dW5zZXRfdmFyaWFibGVzIHNvIHRoYXQgcmVtb3ZhbHMgYXJlIGFsc28gYXBwbGllZCB0bwo+IHRo
ZSBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIGl0IGlzIHByZXNlbnQuIFRoZSBjb2Rl
IG9wZW5zIHRoZQo+IGV4dGVybmFsIGJsb2NrLCBkZWxldGVzIHRoZSBzYW1lIG5hbWVkIGtleXMg
dGhlcmUsIGFuZCB0aGVuIHdyaXRlcyB0aGUKPiBleHRlcm5hbCBibG9jayBiYWNrIHVzaW5nIGZz
X2VudmJsa193cml0ZS4gVGhlIGZpbGUgYmFzZWQgZW52YmxrIGlzCj4gc3RpbGwgdXBkYXRlZCBh
bmQgd3JpdHRlbiBhcyBiZWZvcmUuCj4gCj4gU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8
bWNoYW5nQHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3VoYW7CoDxhdm5pc2hA
bGludXguaWJtLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
