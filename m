Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2247CAC587
	for <grub-devel@archiver.kernel.org>; Thu, 11 Sep 2025 08:10:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwcNH-0000is-I2; Thu, 11 Sep 2025 04:09:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uwcND-0000i6-WB
 for grub-devel@gnu.org; Thu, 11 Sep 2025 04:09:44 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uwcN7-00081K-G7
 for grub-devel@gnu.org; Thu, 11 Sep 2025 04:09:43 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58B2Vjon029522;
 Thu, 11 Sep 2025 08:09:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=kh1Fh0
 fwNRk+Jvo8qu7g3fUAinhjwYQZGILNZzcOcm8=; b=cxSIl4z7ppu0Yfvg2DZOFB
 MPlU7Ok2p5NOTpG3ixPbJAmg9QUxoOhoewy5LsK8oA+4SRWoQA/OoH41w+TJXjSh
 1nM5QpbaXIA03qSiYB9L8X6I9fVWPH0MaJSE/ypPK4bH1GFeVzVm5cc4WwfD6sPQ
 DPFDdT4vlvoB/75ruODl9GOtquyO+YsgQeZnSxjvOQHGrKlT2bkV7Ep9e2f8aaqB
 NGaD51GmYoZSpfEMJM/o+nVawW1mnP7xdZ9cw/yfs+dZwOlMBjG1nXibGiT69Ix6
 FP5EZfVISLtSCjk3fP6suuqJmdIAqiy0YDtHd3z6UZl1/3PcUDh2pavlLUJ0mGHQ
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490uker2wb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 08:09:34 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58B87ixD009482;
 Thu, 11 Sep 2025 08:09:34 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490uker2w9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 08:09:34 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58B6kZXn010594;
 Thu, 11 Sep 2025 08:09:33 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4910sn4r24-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 11 Sep 2025 08:09:33 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58B89WhZ32637466
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 11 Sep 2025 08:09:32 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6A9395805E;
 Thu, 11 Sep 2025 08:09:32 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4135D5805F;
 Thu, 11 Sep 2025 08:09:29 +0000 (GMT)
Received: from [9.98.107.249] (unknown [9.98.107.249])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 11 Sep 2025 08:09:28 +0000 (GMT)
Message-ID: <dc615873-1a1d-46fe-937e-c4c2c3b1c3c5@linux.ibm.com>
Date: Thu, 11 Sep 2025 13:39:27 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] kern: perform NULL check in unregister paths
 (command/extcmd)
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Avnish Chouhan <avnish@linux.ibm.com>
Cc: stefanb@linux.ibm.com, sudhakar@linux.ibm.com, daniel.kiper@oracle.com,
 phcoder@gmail.com, nayna@linux.ibm.com, sridharm@linux.ibm.com
References: <mailman.870.1757509050.1197.grub-devel@gnu.org>
 <453ab099b440e6597b6e7642fe488fc3@linux.ibm.com>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <453ab099b440e6597b6e7642fe488fc3@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDE5NSBTYWx0ZWRfX/d2kk+eiMwL6
 eeTQBAdI65PGLry66QV10DPiViUMu8CxLWS5n771Ups5bY12g3emoAqqUCAceab9aenQTDHE7Ah
 nXIGMi+1qIyNOryi9HSFHPWvIdei0xmKF9JBAKzZZ2rmIRYf96Yo3L6fIOldXlwLVVVafGJBAU8
 tWq8Q//YDS9OYEdo5qg7VI99eiTZPADVCHD1vou5sshmaAYNZNa/IdFz32ZGfSorkoCAeuEcbJn
 Rh/+jWj9vCzKsK0lSsLqvzZcgqOYvpYFrbzMpwv1tjbC8wwaMESpIRahTovAA7gbbwSWDcShHln
 BQHuEoQggvjKNGgBDBEMokgNWGEb1+2EfAyMT5nznobeb3mqGIU1TVrYtbLzWacB/VTvD17hPVq
 qSTQ3zAw
X-Proofpoint-ORIG-GUID: RUArWpmDjeUKifHtTKoKqXgGiOOKDOQS
X-Proofpoint-GUID: hmtn1UJCHUimm36XD64ykC9cdAWhXYDf
X-Authority-Analysis: v=2.4 cv=StCQ6OO0 c=1 sm=1 tr=0 ts=68c283be cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=NEAV23lmAAAA:8 a=mDV3o1hIAAAA:8
 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8 a=0B1KBM1SGpy27WA3H6QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-10_04,2025-09-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060195
Received-SPF: pass client-ip=148.163.158.5; envelope-from=ssrish@linux.ibm.com;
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

Ck9uIDkvMTEvMjUgMTI6MjkgUE0sIEF2bmlzaCBDaG91aGFuIHdyb3RlOgo+IE9uIDIwMjUtMDkt
MTAgMTg6MjcsIGdydWItZGV2ZWwtcmVxdWVzdEBnbnUub3JnIHdyb3RlOgo+PiAtLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tCj4+Cj4+IE1lc3NhZ2U6IDEKPj4gRGF0ZTogVHVlLCA5IFNlcCAyMDI1IDExOjA5OjU1IC0w
NDAwCj4+IEZyb206IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPj4gVG86
IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4sIFNyaXNoIFNyaW5p
dmFzYW4KPj4gwqDCoMKgwqA8c3NyaXNoQGxpbnV4LmlibS5jb20+Cj4+IENjOiBncnViLWRldmVs
QGdudS5vcmcsIGRhbmllbC5raXBlckBvcmFjbGUuY29tLCBwaGNvZGVyQGdtYWlsLmNvbSwKPj4g
wqDCoMKgwqBuYXluYUBsaW51eC5pYm0uY29tLCBzcmlkaGFybUBsaW51eC5pYm0uY29tCj4+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjJdIGtlcm46IHBlcmZvcm0gTlVMTCBjaGVjayBpbiB1bnJlZ2lz
dGVyIHBhdGhzCj4+IMKgwqDCoMKgKGNvbW1hbmQvZXh0Y21kKQo+PiBNZXNzYWdlLUlEOiA8NTdl
Y2VkNmYtNmIxMi00ZDk1LTk1M2MtOTgzMjliY2UzYjgyQGxpbnV4LmlibS5jb20+Cj4+IENvbnRl
bnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtODsgZm9ybWF0PWZsb3dlZAo+Pgo+Pgo+
Pgo+PiBPbiA5LzkvMjUgNDoyMiBBTSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+Pj4KPj4+
Cj4+Pj4gT24gOSBTZXAgMjAyNSwgYXQgMTI6MjXigK9QTSwgU3Jpc2ggU3Jpbml2YXNhbiA8c3Ny
aXNoQGxpbnV4LmlibS5jb20+IAo+Pj4+IHdyb3RlOgo+Pj4+Cj4+Pj4gTWFueSBtb2R1bGVzIGNh
bGwgZ3J1Yl91bnJlZ2lzdGVyX3tjb21tYW5kKCksIGV4dGNtZCgpfSBmcm9tCj4+Pj4gR1JVQl9N
T0RfRklOSSgpIHdpdGhvdXQgY2hlY2tpbmcgZm9yIGEgZmFpbHVyZSBpbiByZWdpc3RyYXRpb24u
Cj4+Pj4gVGhpcyBjb3VsZCBsZWFkIHRvIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIGluIHVu
cmVnaXN0cmF0aW9uLgo+Pj4+Cj4+Pj4gUGVyZm9ybSBleHBsaWNpdCBOVUxMIGNoZWNrIGluIGJv
dGggdGhlIHVucmVnaXN0ZXIgaGVscGVycy4KPj4+Pgo+Pj4+IFNpZ25lZC1vZmYtYnk6IFNyaXNo
IFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5pYm0uY29tPgo+Pj4KPj4+IFJldmlld2VkLWJ5OiBT
dWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4+IFJldmlld2VkLWJ5
OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cj4+Cj4KPiBIaSBTcmlzaCwK
PiBUaGFuayB5b3Ugc28gbXVjaCBmb3IgdGhlIHBhdGNoIQo+Cj4gQSBmYWlsdXJlIGluIHJlZ2lz
dHJhdGlvbiB3aWxsIGFueXdheXMgcmV0dXJucyBOVUxMLiBSZSBjaGVja2luZyBpdCAKPiBtaWdo
dCBub3QgbWFrZSBhIHNlbnNlLiBEbyB5b3UgaGF2ZSBhbnkgc3BlY2lmaWMgc2NlbmFyaW8gZm9y
IHRoaXM/Cj4gVGhhbmsgeW91IQo+Cj4KPiBSZWdhcmRzLAo+IEF2bmlzaCBDaG91aGFuCkhpIEF2
bmlzaCwKRHVyaW5nIG1vZHVsZSByZWdpc3RyYXRpb24sIGlmIHRoZXJlIGlzIGEgZmFpbHVyZSBp
biBtZW1vcnkgYWxsb2NhdGlvbiAKdGhlbiBhIE5VTEwgaXMgcmV0dXJuZWQuCmh0dHBzOi8vZ2l0
aHViLmNvbS9vbGFmaGVyaW5nL2dydWIvYmxvYi9tYXN0ZXIvZ3J1Yi1jb3JlL2tlcm4vY29tbWFu
ZC5jI0w0MAoKQnV0IGR1cmluZyB1bnJlZ2lzdHJhdGlvbiwgbm90IGFsbCBtb2R1bGVzIGNoZWNr
IGZvciB0aGlzIE5VTEwuCgpoZXJlIGlzIGFuIGV4YW1wbGUgd2hlcmUgTlVMTCBpcyBjaGVja2Vk
LgpodHRwczovL2dpdGh1Yi5jb20vb2xhZmhlcmluZy9ncnViL2Jsb2IvbWFzdGVyL2dydWItY29y
ZS9kaXNrL2Rpc2tmaWx0ZXIuYyNMMTQ5MQoKQnV0IGZvciBleGFtcGxlIGluCmh0dHBzOi8vZ2l0
aHViLmNvbS9vbGFmaGVyaW5nL2dydWIvYmxvYi9tYXN0ZXIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Vm
aS9lZml0ZXh0bW9kZS5jI0wxNTEKCnRoZXJlIGlzIG5vIGV4cGxpY2l0IGNoZWNrIGRvbmUgYmVm
b3JlIHVucmVnaXN0cmF0aW9uLiBBbmQgdGhlcmUgYXJlIAptYW55IHN1Y2ggaW5zdGFuY2VzLgoK
VGhhbmtzLApTcmlzaAo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
