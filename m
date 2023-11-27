Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 51834C07CB1
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 14:50:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7cwO-0006ho-Cm; Mon, 27 Nov 2023 09:50:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7cwI-0006hP-1K
 for grub-devel@gnu.org; Mon, 27 Nov 2023 09:50:22 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7cw0-0003T5-W0
 for grub-devel@gnu.org; Mon, 27 Nov 2023 09:50:21 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARDk9Ra017454; Mon, 27 Nov 2023 14:49:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=EFsbh1RN6rrbi2V9jwfwUE9ldW0ygir0RMU0JTkQtgo=;
 b=jl/kVXC7s+Sai5Pz6sqCq2wolngnJuOPNWiBpq2lu04C6ALoeFfS3/Iy0CLxt57h/0ZF
 TkT0jOhxZsGpTNMJ1x8NvTLAOVkQdtdU5/00uheAY53xH1aa13qWYPor+v9KmjOmtrcx
 twjBh/aXBUSV790gvWUY8uMXY9PrbKS2puJMtQKVuKHDL4/euFzSkVgT3xIzC52Fofjt
 D/Fnh76HjOYIyCnqy0lKw63CdeaQwzZ4bKnJZ2Sx+83V7yZb2nzIFRJmXEX2YprHcbHw
 U+kql4jnssxN+7jgNIXgtSdyp6EB1IWyrP0VT6mRb5NrVvJlZiC3eO5zbcQHh0Znh+7S zg== 
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ums7qpx5d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 14:49:52 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AREJlsl018602; Mon, 27 Nov 2023 14:46:41 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3ukwfjrwp8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 14:46:41 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AREkcOF45089152
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 14:46:38 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7602658056;
 Mon, 27 Nov 2023 14:46:38 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 85F135804E;
 Mon, 27 Nov 2023 14:46:37 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 14:46:37 +0000 (GMT)
Message-ID: <30e32e70-79b0-4b0f-9927-219281fde641@linux.ibm.com>
Date: Mon, 27 Nov 2023 09:46:36 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
 <323eec5d4552d174ef242c62dee78808720bcf32.camel@physik.fu-berlin.de>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <323eec5d4552d174ef242c62dee78808720bcf32.camel@physik.fu-berlin.de>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: iky_lTEuTyhvy6qq7Q1RED7LyuqthGhP
X-Proofpoint-ORIG-GUID: iky_lTEuTyhvy6qq7Q1RED7LyuqthGhP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_13,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 mlxscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 priorityscore=1501 clxscore=1011 phishscore=0
 mlxlogscore=809 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311270101
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

CgpPbiAxMS8yNy8yMyAwNzoxMCwgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0eiB3cm90ZToKPiBI
ZWxsbyBTdGVmYW4hCj4gCj4gT24gTW9uLCAyMDIzLTExLTI3IGF0IDA2OjU4IC0wNTAwLCBTdGVm
YW4gQmVyZ2VyIHdyb3RlOgo+PiBUaGlzIHNlcmllcyBvZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQ
b3dlclBDIGllZWUxMjc1IG1lbW9yeSBhbGxvY2F0b3IKPj4gZm9yIGtlcm5lbCBhbmQgaW5pdHJk
IHRvIHVzZSB0aGUgKFBvd2VyUEMpIHJlZ2lvbnNfY2xhaW0gbWVtb3J5IGFsbG9jYXRvcgo+PiB0
aGF0IHRha2VzIGludG8gYWNjb3VudCBtZW1vcnkgcmVnaW9ucyB0aGF0IGFyZSBub3QgYWxsb3dl
ZCB0byBiZSB1c2VkLAo+PiBzdWNoIGFzIHRoZSBnYXAgYmV0d2VlbiA2NDBNQiBhbmQgNzY4TUIg
YXMgd2VsbCBhcyBtZW1vcnkgcmVnaW9ucyBiZXlvbmQKPj4gYW4gYWRkcmVzcyBpbiBjYXNlIGFu
IGZhZHVtcCBpcyBwcmVzZW50LiBPdGhlcndpc2UgdGhvc2UgdHdvIGNvdWxkIGJlCj4+IGxvYWRl
ZCBpbnRvIHJlc3RyaWN0ZWQgbWVtb3J5IHJlZ2lvbnMgYW5kIGVpdGhlciBjYXVzZSBhIGNyYXNo
IG9yCj4+IGNvcnJ1cHRpb24gb2YgdGhlIGZhZHVtcC4KPiAKPiBJcyB0aGlzIHJlZ2lvbnNfY2xh
aW1zIG1lbW9yeSBhbGxvY2F0b3IgYXZhaWxhYmxlIG9uIGFsbCBQb3dlclBDIHRhcmdldHMKPiBv
ciBvbmx5IG9uIG5ld2VyIFBPV0VSIG1hY2hpbmVzPwoKSXQncyBub3QgYXZhaWxhYmxlIGZvciBQ
b3dlck1BQ3MgYnV0IGZvciBQb3dlclZNIGFuZCBLVk0gb24gUG93ZXIgCnN5c3RlbXMgYXMgd2Vs
bCBhcyBpMzg2L2llZWUxMjc1LgoKICAgIFN0ZWZhbgoKPiAKPiBUaGFua3MsCj4gQWRyaWFuCj4g
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
