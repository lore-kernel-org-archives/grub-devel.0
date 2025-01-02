Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E252EE77188
	for <grub-devel@archiver.kernel.org>; Thu,  2 Jan 2025 18:17:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTPfc-0005WI-FP; Thu, 02 Jan 2025 13:11:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTPfC-0001xA-OF
 for grub-devel@gnu.org; Thu, 02 Jan 2025 13:11:18 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tTPfB-0006Kf-4z
 for grub-devel@gnu.org; Thu, 02 Jan 2025 13:11:18 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50285Y0r014700;
 Thu, 2 Jan 2025 18:11:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=fLvYXX
 1XyIWHq1u1LYBNJ6ZfkFy4MkmqVvCLQIKHBew=; b=Q8S3Kr/FbMY37OX+Ge38e0
 M04sDj8goIzDsh7NtGhR8mhuMycLeWNcRfZKu9Bd5AzAg5Rbxz5v76LmnrtGIJ2+
 lVEmIjN7cIfvjoC6e+FpZzCwA1BKSu8SWM39J+yGnHxP9Zq2M2GgrYdixOTqXZHy
 Y+lFoup9p9eTbaFXVOMSCWPaG+SRqseJQqs1VTA0xAWi5Hg1n/FyCgn7BgNvpEvI
 9xEawrEzhR3Q7ZCXcpSfE6AzMLkdgd4pldEpgolZCrzRVCtZJl14kFHeROc/sman
 npk7ZW74aVoXLjvuIOnmoTXWFd7N7TM1J7jnoRsQl+26tqeyB7lRjxfIXTe7+Lvg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43wq02a48m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 18:11:15 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 502H1p1Y003996;
 Thu, 2 Jan 2025 18:11:15 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 43twvk2w6y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Jan 2025 18:11:15 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 502IBEU926084052
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Jan 2025 18:11:14 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 914D05805A;
 Thu,  2 Jan 2025 18:11:14 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0B5AD5805C;
 Thu,  2 Jan 2025 18:11:14 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Jan 2025 18:11:13 +0000 (GMT)
Message-ID: <48e4cff3-24a4-434b-b9bb-e501d24e6650@linux.ibm.com>
Date: Thu, 2 Jan 2025 13:11:13 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/10] docs: Document tpm2_dump_pcr
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com
References: <20241219081220.22076-1-glin@suse.com>
 <20241219081220.22076-4-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241219081220.22076-4-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: -Id8YVkALvKFPyzxrhL2PCavJzCRAWiY
X-Proofpoint-GUID: -Id8YVkALvKFPyzxrhL2PCavJzCRAWiY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0
 priorityscore=1501 mlxscore=0 phishscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 mlxlogscore=999
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501020158
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMi8xOS8yNCAzOjEyIEFNLCBHYXJ5IExpbiB3cm90ZToKPiBVcGRhdGUgdGhlIGRvY3Vt
ZW50YXRpb24gdG8gYWRkcmVzcyB0cG0yX2R1bXBfcGNyLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEdh
cnkgTGluIDxnbGluQHN1c2UuY29tPgo+IC0tLQo+ICAgZG9jcy9ncnViLnRleGkgfCAxMyArKysr
KysrKysrKysrCj4gICAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKQo+IAo+IGRpZmYg
LS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggMjAwZTc0N2Fm
Li5hYmE0M2UzNWUgMTAwNjQ0Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2NzL2dy
dWIudGV4aQo+IEBAIC02NDMzLDYgKzY0MzMsNyBAQCB5b3UgZm9yZ2V0IGEgY29tbWFuZCwgeW91
IGNhbiBydW4gdGhlIGNvbW1hbmQgQGNvbW1hbmR7aGVscH0KPiAgICogdGVzdDo6ICAgICAgICAg
ICAgICAgICAgICAgICAgQ2hlY2sgZmlsZSB0eXBlcyBhbmQgY29tcGFyZSB2YWx1ZXMKPiAgICog
dHBtMl9rZXlfcHJvdGVjdG9yX2luaXQ6OiAgICAgSW5pdGlhbGl6ZSB0aGUgVFBNMiBrZXkgcHJv
dGVjdG9yCj4gICAqIHRwbTJfa2V5X3Byb3RlY3Rvcl9jbGVhcjo6ICAgIENsZWFyIHRoZSBUUE0y
IGtleSBwcm90ZWN0b3IKPiArKiB0cG0yX2R1bXBfcGNyOjogICAgICAgICAgICAgICBEdW1wIFRQ
TTIgUENScwo+ICAgKiB0cnVlOjogICAgICAgICAgICAgICAgICAgICAgICBEbyBub3RoaW5nLCBz
dWNjZXNzZnVsbHkKPiAgICogdHJ1c3Q6OiAgICAgICAgICAgICAgICAgICAgICAgQWRkIHB1Ymxp
YyBrZXkgdG8gbGlzdCBvZiB0cnVzdGVkIGtleXMKPiAgICogdW5zZXQ6OiAgICAgICAgICAgICAg
ICAgICAgICAgVW5zZXQgYW4gZW52aXJvbm1lbnQgdmFyaWFibGUKPiBAQCAtODA0NCw2ICs4MDQ1
LDE4IEBAIGtleSBhbmQgdW5zZWFsIGl0IHdpdGggdGhlIGdpdmVuIFBDUiBsaXN0IGFuZCBiYW5r
Lgo+ICAgQ2xlYXIgdGhlIFRQTTIga2V5IHByb3RlY3RvciBpZiBwcmV2aW91c2x5IGluaXRpYWxp
emVkLgo+ICAgQGVuZCBkZWZmbgo+ICAgCj4gK0Bub2RlIHRwbTJfZHVtcF9wY3IKPiArQHN1YnNl
Y3Rpb24gdHBtMl9kdW1wX3Bjcgo+ICsKPiArQGRlZmZuIENvbW1hbmQgdHBtMl9kdW1wX3BjciBb
QHZhcntiYW5rfV0KPiArUHJpbnQgYWxsIFBDUnMgb2YgdGhlIHNwZWNpZmllZCBUUE0gMi4wIEB2
YXJ7YmFua30uIFRoZSBzdXBwb3J0ZWQgYmFua3MgYXJlCj4gK0BzYW1we3NoYTF9LCBAc2FtcHtz
aGEyNTZ9LCBAc2FtcHtzaGEzODR9LCBhbmQgQHNhbXB7c2hhNTEyfS4gSWYgQHZhcntiYW5rfQo+
ICtpcyBub3Qgc3BlY2lmaWVkLCBAc2FtcHtzaGEyNTZ9IGlzIGNob3NlbiBieSBkZWZhdWx0Lgo+
ICsKPiArU2luY2UgR1JVQiBtZWFzdXJlcyBldmVyeSBjb21tYW5kIGludG8gUENSIDgsIGludm9r
aW5nIEBjb21tYW5ke3RwbTJfZHVtcF9wY3J9Cj4gK2Fsc28gZXh0ZW5kcyBQQ1IgOCwgc28gUENS
IDggd2lsbCBub3QgYmUgYSBzdGFibGUgdmFsdWUgaW4gR1JVQiBzaGVsbC4KCkdvb2QgdG8ga25v
dy4KClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cgo+
ICtAZW5kIGRlZmZuCj4gKwo+ICAgQG5vZGUgdHJ1ZQo+ICAgQHN1YnNlY3Rpb24gdHJ1ZQo+ICAg
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
