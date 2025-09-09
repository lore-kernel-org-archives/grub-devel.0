Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7DD1CAC583
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 16:23:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uw17I-0004wb-Tt; Tue, 09 Sep 2025 12:22:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uvzz6-0001kg-Qx
 for grub-devel@gnu.org; Tue, 09 Sep 2025 11:10:19 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uvzyy-0001lk-Kl
 for grub-devel@gnu.org; Tue, 09 Sep 2025 11:10:16 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5898YEiU017175;
 Tue, 9 Sep 2025 15:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ompBl3
 dofPBIypphZY6cAB85N6de9Wrx1C6LpEN59n4=; b=Rd9QAPWlvO9Ut61h98E08E
 WY5zsXi88aqqH04QnxEDORboVh4hVA9Nw1pzvSyfHbZ0x+P1nyVcArfxjcI/X0I3
 chUnsd6D1jmNiJfrdp/mOVi2D2g3YqxwggBG5dTk+cfb0Puhrmd5Km2OBmzsD47M
 1EZBqM4liD43ar94BEWd20RoFZ8Ja6wzlU5SMP3aKLgOXE6B/frCk4nBvuGzag/U
 /GZ0yQekkH7c6S/RVgonWhEO79ncohgQn51KqwEblLZNEIceSX685sxELnGPB4Fe
 tGMSlZSDCCz4oP9XYWPT8tqjQKO8TqOrJE/YGTnm1qOrT5ODEYtQByvP6uMhpGkA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490bcsrbcm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 15:09:59 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 589ERSgR007753;
 Tue, 9 Sep 2025 15:09:59 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 490bcsrbcj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 15:09:59 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 589F8iQp001156;
 Tue, 9 Sep 2025 15:09:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 491203bevw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 09 Sep 2025 15:09:58 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 589F9lIQ22414062
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 9 Sep 2025 15:09:47 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BB4345805A;
 Tue,  9 Sep 2025 15:09:56 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 518A25805E;
 Tue,  9 Sep 2025 15:09:56 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  9 Sep 2025 15:09:56 +0000 (GMT)
Message-ID: <57eced6f-6b12-4d95-953c-98329bce3b82@linux.ibm.com>
Date: Tue, 9 Sep 2025 11:09:55 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] kern: perform NULL check in unregister paths
 (command/extcmd)
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Srish Srinivasan <ssrish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 nayna@linux.ibm.com, sridharm@linux.ibm.com
References: <20250909065555.227847-1-ssrish@linux.ibm.com>
 <8894604F-F852-4EBE-A3A8-E13030661E97@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <8894604F-F852-4EBE-A3A8-E13030661E97@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTA2MDAxMCBTYWx0ZWRfXx43uRMHE+qoS
 owih8zoEQNcmnoKDwKqb8BPekfjuT1Jzq4jIZqxXmlIR1YtLJdStqdruTKL/u/3vhPtrSIqdRaZ
 9Uo5nfXxJ3lSPYX2vXvNAmFZi6in5Om9z+3r4UyOU8KsGS8iMzxPVyaItdYZniezPcPAN+V460O
 +hFp+PHpqdHXavvdkeDu24FQp/H39yroWZ2EOg7Br0Zr8EPUFNEb3W3N5p5uvjT7eERMbFNLZlO
 66SU5DfGPqBiaThvCskAk0KZDfGIiuZIyv3VUcUAKDQ9zcUXiJBAqhRi0657VH3yhxpyCULwPoc
 eizYRkF7BI5RRcucTWsPvsrpkTKm8pyy9qDtXdY4sdRC0PuBUq6sONEF6hqXrKcnyYvTn5w1tlC
 wW/cXZc+
X-Authority-Analysis: v=2.4 cv=SKNCVPvH c=1 sm=1 tr=0 ts=68c04348 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=VnNF1IyMAAAA:8 a=Z2IpQl0PHDn7OPi7vQoA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KxbnchqAfPJDHfGnkuDVbGbZzwvs8xE8
X-Proofpoint-ORIG-GUID: xELs4I9Hm23dgvevfNF-khSrYN4fsMjb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-09_02,2025-09-08_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0 malwarescore=0
 adultscore=0 suspectscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509060010
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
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
X-Mailman-Approved-At: Tue, 09 Sep 2025 12:22:45 -0400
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

CgpPbiA5LzkvMjUgNDoyMiBBTSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+IAo+IAo+PiBP
biA5IFNlcCAyMDI1LCBhdCAxMjoyNeKAr1BNLCBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGlu
dXguaWJtLmNvbT4gd3JvdGU6Cj4+Cj4+IE1hbnkgbW9kdWxlcyBjYWxsIGdydWJfdW5yZWdpc3Rl
cl97Y29tbWFuZCgpLCBleHRjbWQoKX0gZnJvbQo+PiBHUlVCX01PRF9GSU5JKCkgd2l0aG91dCBj
aGVja2luZyBmb3IgYSBmYWlsdXJlIGluIHJlZ2lzdHJhdGlvbi4KPj4gVGhpcyBjb3VsZCBsZWFk
IHRvIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIGluIHVucmVnaXN0cmF0aW9uLgo+Pgo+PiBQ
ZXJmb3JtIGV4cGxpY2l0IE5VTEwgY2hlY2sgaW4gYm90aCB0aGUgdW5yZWdpc3RlciBoZWxwZXJz
Lgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxzc3Jpc2hAbGludXguaWJt
LmNvbT4KPiAKPiBSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51
eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0u
Y29tPgoKPiAKPj4gLS0tCj4+IGdydWItY29yZS9jb21tYW5kcy9leHRjbWQuYyB8IDMgKysrCj4+
IGdydWItY29yZS9rZXJuL2NvbW1hbmQuYyAgICB8IDMgKysrCj4+IDIgZmlsZXMgY2hhbmdlZCwg
NiBpbnNlcnRpb25zKCspCj4+Cj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZXh0
Y21kLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPj4gaW5kZXggYzIzNmJlMTNhLi43
ZjhjYjNmNjcgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9leHRjbWQuYwo+PiAr
KysgYi9ncnViLWNvcmUvY29tbWFuZHMvZXh0Y21kLmMKPj4gQEAgLTEzOSw2ICsxMzksOSBAQCBn
cnViX3JlZ2lzdGVyX2V4dGNtZF9sb2NrZG93biAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9leHRj
bWRfZnVuY190IGZ1bmMsCj4+IHZvaWQKPj4gZ3J1Yl91bnJlZ2lzdGVyX2V4dGNtZCAoZ3J1Yl9l
eHRjbWRfdCBleHQpCj4+IHsKPj4gKyAgaWYgKGV4dCA9PSBOVUxMKQo+PiArICAgIHJldHVybjsK
Pj4gKwo+PiAgICBncnViX3VucmVnaXN0ZXJfY29tbWFuZCAoZXh0LT5jbWQpOwo+PiAgICBncnVi
X2ZyZWUgKGV4dCk7Cj4+IH0KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2NvbW1hbmQu
YyBiL2dydWItY29yZS9rZXJuL2NvbW1hbmQuYwo+PiBpbmRleCA1ODEyZTEzMWMuLmExYjRjODFh
OSAxMDA2NDQKPj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vY29tbWFuZC5jCj4+ICsrKyBiL2dydWIt
Y29yZS9rZXJuL2NvbW1hbmQuYwo+PiBAQCAtMTA0LDYgKzEwNCw5IEBAIGdydWJfcmVnaXN0ZXJf
Y29tbWFuZF9sb2NrZG93biAoY29uc3QgY2hhciAqbmFtZSwKPj4gdm9pZAo+PiBncnViX3VucmVn
aXN0ZXJfY29tbWFuZCAoZ3J1Yl9jb21tYW5kX3QgY21kKQo+PiB7Cj4+ICsgIGlmIChjbWQgPT0g
TlVMTCkKPj4gKyAgICByZXR1cm47Cj4+ICsKPj4gICAgaWYgKChjbWQtPnByaW8gJiBHUlVCX0NP
TU1BTkRfRkxBR19BQ1RJVkUpICYmIChjbWQtPm5leHQpKQo+PiAgICAgIGNtZC0+bmV4dC0+cHJp
byB8PSBHUlVCX0NPTU1BTkRfRkxBR19BQ1RJVkU7Cj4+ICAgIGdydWJfbGlzdF9yZW1vdmUgKEdS
VUJfQVNfTElTVCAoY21kKSk7Cj4+IC0tIAo+PiAyLjUxLjAKPj4KPiAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
