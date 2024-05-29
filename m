Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C37CC27C44
	for <grub-devel@archiver.kernel.org>; Wed, 29 May 2024 13:25:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sCJIP-0005xW-C9; Wed, 29 May 2024 09:24:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1sCJIN-0005xA-Ea
 for grub-devel@gnu.org; Wed, 29 May 2024 09:24:47 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1sCJIL-0005sm-E8
 for grub-devel@gnu.org; Wed, 29 May 2024 09:24:47 -0400
Received: from pps.filterd (m0353726.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44TCZjlr012415; Wed, 29 May 2024 12:45:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : content-type : date : from : in-reply-to :
 message-id : mime-version : references : subject : to; s=pp1;
 bh=uxITz0scgabVLZdHKWa8iV9xnOypXgf6tq2ni9WJofw=;
 b=sFhkiy3Um324OLzTpUoW6Za6Zn1ur5SThVld+w8w5gPtBJ5S3NayTg467lhCWhL4L+zt
 SgTqry5WuPyasbqd+que2LYiwJVYzxGFlQWqAuqRysDyIetDtS7ZobaiXSfd4aPEqIgH
 kXKTXf2d9habnRm8OpzAiGG8QsfrtpNXiFZ4MjxRTMi5GO3X1UKrWCbpwuSwEJalChCU
 YcFbcBoBr1Ib70giLU6NrlpOee/TLXESjsa9lBQabYyq5dse284ILnDGcKoCoRdOa61h
 9QUqrwrK04ElSV9DyA61vKh45QKowbJwFZjIeEbpZ5Lc5SWboMQfQz1dtju/A3qixJ3E gg== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ye36yr82y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 29 May 2024 12:45:11 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44TBRgio029537; Wed, 29 May 2024 12:45:10 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ydpayks7p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 29 May 2024 12:45:10 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44TCj5L824314592
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 29 May 2024 12:45:07 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 351A75805B;
 Wed, 29 May 2024 12:45:05 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A9C8C5806A;
 Wed, 29 May 2024 12:45:04 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 29 May 2024 12:45:04 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 29 May 2024 18:15:03 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: =?UTF-8?Q?Michal_Such=C3=A1nek?= <msuchanek@suse.de>
Cc: Avnish Chouhan <avnish@linux.ibm.com>, grub-devel@gnu.org,
 brking@linux.ibm.com, meghanaprakash@in.ibm.com, mchang@suse.com
Subject: Re: [PATCH] Mandatory install device check for PowerPC
In-Reply-To: <20240527141455.GA3727@kitsune.suse.cz>
References: <20240527133719.39240-1-avnish@linux.ibm.com>
 <20240527141455.GA3727@kitsune.suse.cz>
Message-ID: <debd50f3e355ff3acf0f49cbdae9d5c5@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 1ceh2lYTGi5WV_luE0oq-S1q0d0jcnSo
X-Proofpoint-ORIG-GUID: 1ceh2lYTGi5WV_luE0oq-S1q0d0jcnSo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.12.28.16
 definitions=2024-05-29_07,2024-05-28_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 phishscore=0
 mlxlogscore=999 priorityscore=1501 clxscore=1034 malwarescore=0
 adultscore=0 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405290087
Received-SPF: none client-ip=148.163.156.1;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

SGkgTWljaGFsLApUaGFuayB5b3Ugc28gbXVjaCBmb3IgYSByZXNwb25zZSEKCldlJ2xsIHdvcmsg
b24gdG8gZmlndXJlIG91dCB0aGUgdHlwZSBvZiBtYWNoaW5lLgoKT24gbm9fcHJlcCwgYXMgcGVy
IG15IGFuYWx5c2lzLiBFdmVuIHdpdGggbm8gaW5zdGFsbCBkZXZpY2UgZ2l2ZW4gd2hpbGUgCmlu
c3RhbGxpbmcuIFdlIG9ic2VydmUgYm9vdCBjb3JydXB0aW9uIG9uIHNvbWUgc3BlY2lmaWMgc2V0
dXBzIChtb3N0bHkgCndoZXJlIHdlIGhhdmUgbXVsdGlwbGUgdmFsaWQgUFJlUCBwYXJ0aXRpb24g
YXZhaWxhYmxlIG9uIHRoZSBtYWNoaW5lLiAKQW5kIGNvcnJ1cHRpb24gcHJvYmFibHkgZHVlIHRv
IHdyb25nIFBSZVAgcGlja2VkIHVwIGJ5IGluc3RhbGxlci4gQW5kIGFzIAp0aGUgaW5zdGFsbGVy
IHBpY2tlZCB0aGUgdmFsaWQgUFJlUCBhdmFpbGFibGUsIHdlIGRvbid0IGdldCBhbnkgZXJyb3Jz
LgpUaGFuayB5b3UhCgoKUmVnYXJkcywKQXZuaXNoIENob3VoYW4KCk9uIDIwMjQtMDUtMjcgMTk6
NDQsIE1pY2hhbCBTdWNow6FuZWsgd3JvdGU6Cj4gSGVsbG8sCj4gCj4gT24gTW9uLCBNYXkgMjcs
IDIwMjQgYXQgMDc6MDc6MTlQTSArMDUzMCwgQXZuaXNoIENob3VoYW4gd3JvdGU6Cj4+IFRoaXMg
cGF0Y2ggYWRkcyBhIGNoZWNrIG9uIGluc3RhbGxfZGV2aWNlIHdoaWxlIGluc3RhbGxpbmcgZ3J1
YiBmb3IgCj4+IFBvd2VyUEMuCj4+IElmIGluc3RhbGxfZGV2aWNlIGlzIG5vdCBtZW50aW9uZWQg
aW4gZ3J1YjItaW5zdGFsbCwgdGhlIGVycm9yIHdpbGwgYmUgCj4+IHRocm93bi4KPj4gUnVubmlu
ZyBncnViMi1pbnN0YWxsIG9uIFBvd2VyUEMgd2l0aG91dCB0aGUgaW5zdGFsbF9kZXZpY2UgbWF5
Cj4+IHJlc3VsdCBpbiBib290IGNvcnJ1cHRpb24uCj4+IAo+PiBTaWduZWQtb2ZmLWJ5OiBBdm5p
c2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4+IC0tLQo+PiAgdXRpbC9ncnViLWlu
c3RhbGwuYyB8IDIgKysKPj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKPj4gCj4+
IGRpZmYgLS1naXQgYS91dGlsL2dydWItaW5zdGFsbC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+
PiBpbmRleCA1YmFiYzdhLi4xOTJkMmE4IDEwMDY0NAo+PiAtLS0gYS91dGlsL2dydWItaW5zdGFs
bC5jCj4+ICsrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPj4gQEAgLTk3MCw2ICs5NzAsOCBAQCBt
YWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQo+PiAgICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BM
QVRGT1JNX1BPV0VSUENfSUVFRTEyNzU6Cj4+ICAgICAgICBpZiAoaW5zdGFsbF9kZXZpY2UpCj4+
ICAJaXNfcHJlcCA9IDE7Cj4+ICsgICAgICBlbHNlCj4+ICsgICAgICAgIGdydWJfdXRpbF9lcnJv
ciAoIiVzIiwgXygiaW5zdGFsbCBkZXZpY2UgaXNuJ3Qgc3BlY2lmaWVkIikpOwo+PiAgICAgICAg
YnJlYWs7Cj4gCj4gQXMgZmFyIGFzIEkgdW5kZXJzdGFuZCB0aGlzIGlzIGZpbmUgZm9yIHVzIChz
dXBwb3J0IGZvciBwU2VyaWVzIGFuZAo+IHBvd2VybnYgcGxhdGZvcm0pLgo+IAo+IEhvd2V2ZXIs
IHRoaXMgaXMgbm90IGFjY2VwdGFibGUgZm9yIHVwc3RyZWFtLiBVcHN0cmVhbSBhbHNvIHN1cHBv
cnRzCj4gQXBwbGUgaGFyZGF3cmUsIGFuZCB0aGVyZSB0aGUgZ3J1YiBiaW5hcnkgaXMgaW5zdGFs
bGVkIGFzIGEgZmlsZSBvbiB0aGUKPiBmaWxlc3lzdGVtIHJhdGhlciB0aGFuIGNvcGllZCB0byBh
IGRldmljZS4KPiAKPiBPciB0byBwdXQgaXQgZGlmZmVyZW50bHksIHRoZXJlIGlzIHRoZSBQUmVQ
IHN1Yi1wbGF0Zm9ybSBvZgo+IEdSVUJfSU5TVEFMTF9QTEFURk9STV9QT1dFUlBDX0lFRUUxMjc1
IGFuZCBjdXJyZW50bHkgdGhlIGNvZGUgZG9lcyBub3QKPiBkZXRlY3QgdGhhdCBpcyBydW5uaW5n
IG9uIHN1Y2ggcGxhdGZvcm0gKGVnLiBieSBleGFtaW5pbmcgdGhlIGRldmljZQo+IHRyZWUpIGJ1
dCByYXRoZXIgaXQgaW5mZXJzIGlzX3ByZXAgc29sZWx5IGJhc2VkIG9uIHVzZXIgaW5wdXQgKHRo
ZQo+IGRldmljZSB0byBpbnN0YWxsIHRvKSBhbmQgaW4gYWJzZW5jZSBvZiB0aGUgdXNlciBpbnB1
dCBub24tUFJlUCAKPiBwbGF0Zm9ybQo+IGlzIGFzc3VtZWQsIGxlYWRpbmcgdG8gYm9vdGxpc3Qg
Y29ycnVwdGlvbiB3aGVuIG5vIGJvb3QgZGV2aWNlIGlzIGdpdmVuCj4gb24gYSBQUmVQIHBsYXRm
b3JtLgo+IAo+IFRvIGZpeCB0aGlzIHRoZSBsb2dpYyBzaG91bGQgYmUgaW52ZXJ0ZWQ6IFNldCBp
c19wcmVwIHNob3VsZCBiZSBzZXQKPiBiYXNlZCBvbiB3aGF0IHN5c3RlbSBpcyBkZXRlY3RlZCwg
YW5kIHJlcXVpcmUgYW4gaW5zdGFsbCBkZXZpY2UgZm9yCj4gUFJlUCBwbGF0Zm9ybS4KPiAKPiBU
aGFua3MKPiAKPiBNaWNoYWwKPiAKPj4gICAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9N
SVBTX0FSQzoKPj4gICAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9NSVBTRUxfQVJDOgo+
PiAtLQo+PiAyLjM5LjMKPj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
