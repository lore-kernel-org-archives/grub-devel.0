Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4EA27C00A94
	for <grub-devel@archiver.kernel.org>; Mon, 15 Apr 2024 14:27:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rwNIS-0003ea-M7; Mon, 15 Apr 2024 10:27:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rwNII-0003Vl-7R
 for grub-devel@gnu.org; Mon, 15 Apr 2024 10:26:51 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rwNIE-0005Sl-7y
 for grub-devel@gnu.org; Mon, 15 Apr 2024 10:26:49 -0400
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43FEOrRT001700; Mon, 15 Apr 2024 14:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=Qv4/7lGkEokVSNaOhTWo21M10jQLN17JrbCg82h0cnk=;
 b=OXmMwT/ii+dNZDWJrPPl6h+4OFbqH/dCZNagKWaIF9dDhGa4NsLvilUY93JbvfsVlw4v
 kwexYGb+2U4FpRJhXdxjqP+RpHavaO2/hV+aZuXZNF6T7Qfl2iyFU6AtN1vShMYEl84j
 +/F6+Y3qQAG817EREki8hQoRxa+OJM0sDC5K4QWnL2jv+NmAjyMvAlizs/iorg4MlMkg
 0SRCeCf9zHfYhooxpj2EL42+lk9zISBk5EMMbrOjXtQefOOGTft6XvaJeFcjHjF7joqG
 NH9GeRRc2sO/XNBkYiZ34U+R6ip+gRmArkVW44Tb/zxFgQaS8r8yYU2IBa4bm1CfB3ct Xw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xgmufhqwv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Apr 2024 14:26:40 +0000
Received: from m0353723.ppops.net (m0353723.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43FEQeLb003957;
 Mon, 15 Apr 2024 14:26:40 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xgmufhqwt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Apr 2024 14:26:40 +0000
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43FEF9Xp021350; Mon, 15 Apr 2024 14:26:39 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xg6kk7yjw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 15 Apr 2024 14:26:39 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43FEQawP51118422
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 15 Apr 2024 14:26:38 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8EC2358055;
 Mon, 15 Apr 2024 14:26:36 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1CB0F5804B;
 Mon, 15 Apr 2024 14:26:33 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 15 Apr 2024 14:26:32 +0000 (GMT)
Message-ID: <48b96885-e080-4c49-91d0-ea5b426a04dc@linux.ibm.com>
Date: Mon, 15 Apr 2024 10:26:32 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 00/20] Automatic Disk Unlock with TPM2
Content-Language: en-US
To: Gary Lin <glin@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240412084000.4864-1-glin@suse.com>
 <42b4e232-a08b-46fd-8ee1-13448b1c7660@linux.ibm.com>
 <20240415094524.csybbn4ojci44k4f@GaryLaptop>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240415094524.csybbn4ojci44k4f@GaryLaptop>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: e2nj8wCq2OSztNWSiSlG-oGDiZ8reSSm
X-Proofpoint-ORIG-GUID: MLAXEGLjDMvCy_lsiYM_dq7A_v3PDBoG
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-15_11,2024-04-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0
 priorityscore=1501 mlxscore=0 spamscore=0 adultscore=0 mlxlogscore=999
 impostorscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1015
 suspectscore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404150093
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA0LzE1LzI0IDA1OjQ1LCBHYXJ5IExpbiB3cm90ZToKPiBPbiBGcmksIEFwciAxMiwgMjAy
NCBhdCAxMjoyNDozNlBNIC0wNDAwLCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+Pgo+Pgo+PiBPbiA0
LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPj4+IEdJVCByZXBv
IGZvciB2MTE6IGh0dHBzOi8vZ2l0aHViLmNvbS9sY3AvZ3J1YjIvdHJlZS90cG0yLXVubG9jay12
MTEKPj4+Cj4+PiBUaGlzIHBhdGNoIHNlcmllcyBpcyBiYXNlZCBvbiAiQXV0b21hdGljIFRQTSBE
aXNrIFVubG9jayIoKjEpIHBvc3RlZCBieQo+Pj4gSGVybmFuIEdhdHRhIHRvIGludHJvZHVjZSB0
aGUga2V5IHByb3RlY3RvciBmcmFtZXdvcmsgYW5kIFRQTTIgc3RhY2sKPj4+IHRvIEdSVUIyLCBh
bmQgdGhpcyBjb3VsZCBiZSBhIHVzZWZ1bCBmZWF0dXJlIGZvciB0aGUgc3lzdGVtcyB0bwo+Pj4g
aW1wbGVtZW50IGZ1bGwgZGlzayBlbmNyeXB0aW9uLgo+Pgo+PiBZb3UgYWxzbyBuZWVkIHRvIGV4
dGVuZCB0aGUgZG9jdW1lbnRhdGlvbiB3aXRoIHRoZSBjb21tYW5kIGxpbmUgc3RlcHMgYW5kIGEK
Pj4gSU1PIHRoZXJlIGhhcyB0byBiZSBhIHdhcm5pbmcgZm9yIFZNIHVzZXJzIHRoYXQgc2VhbGlu
ZyB0byBQQ1JzIGluc2lkZSBhIFZNCj4+IGlzIGRhbmdlcm91cyBzaW5jZSB0aGUgbmV4dCBwYWNr
YWdlcyB1cGRhdGUgbWF5IGJyaW5nIGFuIHVwZGF0ZSB0byBUaWFub0NvcmUKPj4gVUVGSS9TZWFC
SU9TL1NMT0YvLi4uIHNob3dpbmcgZGlmZmVyZW50IFBDUiB2YWx1ZXMgYW5kIHVuc2VhbGluZyB3
aWxsIG5vdAo+PiB3b3JrIHRoZW4uCj4+Cj4gRm9yIGJhcmVtZXRhbCB1c2VycywgaXQgc3RpbGwg
Y291bGQgaGFwcGVuIGFmdGVyIHVwZ3JhZGluZyB0aGUgZmlybXdhcmUuCgpSaWdodCBidXQgdGhp
cyBpcyBtdWNoIHJhcmVyLgoKPiBXZSBzdXJlbHkgbmVlZCBhIHBsYWNlIHRvIG5vdGljZSB1c2Vy
cyB0aGlzIHNpdHVhdGlvbiB3aGVuIHVzaW5nIFBDUgo+IDB+Ny4KClBDUnMgOC05IHByb2JhYmx5
IGhhdmUgdG8gYmUgYWxsIHplcm9zIGF0IHRoZSB0aW1lIG9mIHNlYWxpbmcgKHJ1bm5pbmcgCnRo
ZSB1c2VyIHNwYWNlIGFwcGxpY2F0aW9uIGZvciBzZXRpbmcgdGhpcyB1cCkgc28gdGhleSBoYXZl
IHRoZSB2YWx1ZXMgCmF0IHRoZSB0aW1lIGJlZm9yZSBncnViIG1lYXN1cmVzIGtlcm5lbCBhbmQg
aW5pdHJhbWZzLCByaWdodD8KCj4gCj4gVGhhbmtzLAo+IAo+IEdhcnkgTGluCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
