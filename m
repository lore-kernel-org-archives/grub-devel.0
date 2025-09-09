Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F299CAC58C
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 06:52:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvsCV-00074h-Hw; Tue, 09 Sep 2025 02:51:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uvsCR-00074L-W6
 for grub-devel@gnu.org; Tue, 09 Sep 2025 02:51:32 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1uvsCI-0006si-VU
 for grub-devel@gnu.org; Tue, 09 Sep 2025 02:51:31 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5896kdKi031789;
 Tue, 9 Sep 2025 06:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=kKZdUi
 9JjSCKafhigIl3kmI/PQMSvmtt8s0t8aMHFrk=; b=bg+fER9uJykoRJWsXVNJ6p
 E3y+DzlByh3Rhcc3smuZ7wG7r3Hc+IA0Y2UW9syf+++IyWntj4P7jQMrGAjIQNZ5
 7fvQ/0aEeju0I9Zm584rCR4oN/AmLQbVnZPHT8yUHs9vb1rC2cb9sIF9A3BQ4vCt
 ZhgeVv7EVM58VYqoOPl7plMJYSJKfDi1VMnCrMmssClHEqNQFvnYoUljefcPvZnE
 kvDG51UWRMOPEkp1q/ZLqE2HGkjdyIhk9kt0uwXK/Yg2LMZrMseVYZz2nH2HMVCF
 A0MD44PAugHpqEAeYH8VPb5yk2gGsnZCKake9SD8sF3UOyXGkMzyc6h0Co5b1ArA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acqwwws-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 06:51:18 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5896gDJ5017888;
 Tue, 9 Sep 2025 06:51:17 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490acqwwwp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 06:51:17 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5896fDgL010671;
 Tue, 9 Sep 2025 06:51:17 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4910smspyq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 06:51:17 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5896pFVs28443328
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 06:51:15 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3F06D598FB;
 Tue,  9 Sep 2025 06:51:15 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C76E9598E3;
 Tue,  9 Sep 2025 06:51:05 +0000 (GMT)
Received: from [9.98.107.249] (unknown [9.98.107.249])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Sep 2025 06:51:05 +0000 (GMT)
Message-ID: <ca22f18e-333a-41fd-8cc7-d0e812b95a61@linux.ibm.com>
Date: Tue, 9 Sep 2025 12:21:04 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] kern: perform NULL check in unregister paths
 (command/extcmd)
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, stefanb@linux.ibm.com,
 nayna@linux.ibm.com, sridharm@linux.ibm.com
References: <20250908181049.141996-1-ssrish@linux.ibm.com>
 <8071235C-21B3-45E6-B486-BFB85A7D853A@linux.ibm.com>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <8071235C-21B3-45E6-B486-BFB85A7D853A@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 5pbiVC4z6qmtJs1vSFX_tIaZk-z-pmO6
X-Authority-Analysis: v=2.4 cv=Mp1S63ae c=1 sm=1 tr=0 ts=68bfce66 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8
 a=x8IAehFEwnyEHSXwlWcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 0iS3RUTp2NtTkfLk5qcKtQM55w8lBSfH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAwMCBTYWx0ZWRfX8vbsJUTm91gr
 InuUgWK3PDM8MjkqMx4vi3Z8WgcWPJVO8BOCTtagk7IpVsZ/lrIel/CryWc99/Lg/af4DrKmv0q
 ZDgDRWFCiJpwBzKeabxKjZ7vLJmzQRfeP3lzoccBrTpptb3k4fdH72dRoAjSRj62ndj3jHn8reU
 FsQy8iKmhvXcCfH5q7U/4Hm3eSLf5WEGJk/3KTuV7gjlPIMzhopMt7zMJIpULeFA79PAZyoTP5/
 XgBxpY3Q1jFH39ijFWoerWsr/1FUGLg4TD/YnTOKaLfcjyYinihpX9/q7OE7MY9OzkWcUcXKhXP
 U3pS5CS2ObIlj7+PaQY/pBPZ74IQnu6vmRjgyDr+G3WE7x28p70Iaj5qqUXTK6F772LrDaUGh1N
 ZXsZY4sH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-08_06,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0
 adultscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060000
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

Ck9uIDkvOS8yNSAxMDozMSBBTSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+Cj4+IE9uIDgg
U2VwIDIwMjUsIGF0IDExOjQw4oCvUE0sIFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5p
Ym0uY29tPiB3cm90ZToKPj4KPj4gTWFueSBtb2R1bGVzIGNhbGwgZ3J1Yl91bnJlZ2lzdGVyX3tj
b21tYW5kKCksIGV4dGNtZCgpfSBmcm9tCj4+IEdSVUJfTU9EX0ZJTkkoKSB3aXRob3V0IGNoZWNr
aW5nIGZvciBhIGZhaWx1cmUgaW4gcmVnaXN0cmF0aW9uLgo+PiBUaGlzIGNvdWxkIGxlYWQgdG8g
YSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgaW4gdW5yZWdpc3RyYXRpb24uCj4+Cj4+IFBlcmZv
cm0gZXhwbGljaXQgTlVMTCBjaGVjayBpbiBib3RoIHRoZSB1bnJlZ2lzdGVyIGhlbHBlcnMuCj4+
Cj4+IFNpZ25lZC1vZmYtYnk6IFNyaXNoIFNyaW5pdmFzYW4gPHNzcmlzaEBsaW51eC5pYm0uY29t
Pgo+PiAtLS0KPj4gZ3J1Yi1jb3JlL2NvbW1hbmRzL2V4dGNtZC5jIHwgMiArKwo+PiBncnViLWNv
cmUva2Vybi9jb21tYW5kLmMgICAgfCAyICsrCj4+IDIgZmlsZXMgY2hhbmdlZCwgNCBpbnNlcnRp
b25zKCspCj4+Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMgYi9n
cnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPj4gaW5kZXggYzIzNmJlMTNhLi5mMTQyMzA1ZWQg
MTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYwo+PiArKysgYi9ncnVi
LWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPj4gQEAgLTEzOSw2ICsxMzksOCBAQCBncnViX3JlZ2lz
dGVyX2V4dGNtZF9sb2NrZG93biAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9leHRjbWRfZnVuY190
IGZ1bmMsCj4+IHZvaWQKPj4gZ3J1Yl91bnJlZ2lzdGVyX2V4dGNtZCAoZ3J1Yl9leHRjbWRfdCBl
eHQpCj4+IHsKPj4gKyAgaWYgKCFleHQpCj4gRm9yIHBvaW50ZXIsIHVzZSBleHQgPT0gTlVMTAo+
PiArICAgIHJldHVybjsKPiBJdCB3b3VsZCBiZSBuaWNlIGlmIGFkZCBlbXB0eSBsaW5lIGhlcmUK
Pj4gICAgZ3J1Yl91bnJlZ2lzdGVyX2NvbW1hbmQgKGV4dC0+Y21kKTsKPj4gICAgZ3J1Yl9mcmVl
IChleHQpOwo+PiB9Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9jb21tYW5kLmMgYi9n
cnViLWNvcmUva2Vybi9jb21tYW5kLmMKPj4gaW5kZXggNTgxMmUxMzFjLi4zYWI5M2NlMjAgMTAw
NjQ0Cj4+IC0tLSBhL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwo+PiArKysgYi9ncnViLWNvcmUv
a2Vybi9jb21tYW5kLmMKPj4gQEAgLTEwNCw2ICsxMDQsOCBAQCBncnViX3JlZ2lzdGVyX2NvbW1h
bmRfbG9ja2Rvd24gKGNvbnN0IGNoYXIgKm5hbWUsCj4+IHZvaWQKPj4gZ3J1Yl91bnJlZ2lzdGVy
X2NvbW1hbmQgKGdydWJfY29tbWFuZF90IGNtZCkKPj4gewo+PiArICBpZiAoIWNtZCkKPiBGb3Ig
cG9pbnRlciwgdXNlIGNtZCA9PSBOVUxMCj4+ICsgICAgcmV0dXJuOwo+IEl0IHdvdWxkIGJlIG5p
Y2UgaWYgYWRkIGVtcHR5IGxpbmUgaGVyZQo+Cj4gVGhhbmtzLAo+IFN1ZGhha2FyCkhpIFN1ZGhh
a2FyLApUaGFua3MgZm9yIHRoZSByZXZpZXcuCgpXaWxsIHNlbmQgb3V0IHYyIHdpdGggdGhlIGZp
eGVzLgo+PiAgICBpZiAoKGNtZC0+cHJpbyAmIEdSVUJfQ09NTUFORF9GTEFHX0FDVElWRSkgJiYg
KGNtZC0+bmV4dCkpCj4+ICAgICAgY21kLT5uZXh0LT5wcmlvIHw9IEdSVUJfQ09NTUFORF9GTEFH
X0FDVElWRTsKPj4gICAgZ3J1Yl9saXN0X3JlbW92ZSAoR1JVQl9BU19MSVNUIChjbWQpKTsKPj4g
LS0gCj4+IDIuNDguMQo+Pgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9y
Zwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
