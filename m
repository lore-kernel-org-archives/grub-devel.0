Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8FA6CCD193
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 10:53:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8z7o-0005lS-TY; Wed, 15 Oct 2025 06:52:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8z7l-0005l8-LO
 for grub-devel@gnu.org; Wed, 15 Oct 2025 06:52:53 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1v8z7e-0005di-Ix
 for grub-devel@gnu.org; Wed, 15 Oct 2025 06:52:53 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 59F5X3SD023044;
 Wed, 15 Oct 2025 10:52:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=iIauGx
 IDfCe05JBD7iF4BgQRfkngNwZ4S5Ma3FzMHOM=; b=fyUxWkensnb3uhJvYeOIPL
 4bb6lYQMV4ufSdUTudVh+3LrOams9QAknBjY3ytthBKl6EnzP76DRPUh27tJkqda
 h5/2Rfrk+mTNzcMG4ifid8VtP42zbv8mTwppqfo3hU71DIjcv0gyqqX9NcE50NPQ
 4VQzxVq/+4P6CgWdRmh/A6ZfjRuWWRghCm/0wIVVFYNyFF70PDqqzcf8xVdH54Z/
 mEpmoaNPLI54kM3DUgg9BMyD2w1Z07tSU7k/aH+vgovFiy+Ju+vhuC6ccKQJ4g5M
 PYkZEBT1208vADqoxQ522MqtiGuoSZ5RZrHLu+Zgl/e0RemdfCGj9OJgdFUFWQIg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49qewu3ywd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 10:52:35 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 59FAicMZ013239;
 Wed, 15 Oct 2025 10:52:35 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49qewu3ywc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 10:52:35 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 59F7d2q2015010;
 Wed, 15 Oct 2025 10:52:34 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 49r3sjfmmq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Oct 2025 10:52:34 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 59FAqXKM30868160
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Oct 2025 10:52:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8344B58062;
 Wed, 15 Oct 2025 10:52:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3275B5805E;
 Wed, 15 Oct 2025 10:52:33 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Oct 2025 10:52:33 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 15 Oct 2025 16:22:32 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: logang@deltatee.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com
Subject: Re: [PATCH 1/4] io: Implement zstdio decompression
In-Reply-To: <mailman.11310.1760472901.1111.grub-devel@gnu.org>
References: <mailman.11310.1760472901.1111.grub-devel@gnu.org>
Message-ID: <8df3efa89b797f94afb1d101e498f42b@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 6XAPZIYexzIVNnraLWZJfKxY9K8opjSs
X-Authority-Analysis: v=2.4 cv=Kr1AGGWN c=1 sm=1 tr=0 ts=68ef7cf3 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=gXLdhW2jAAAA:8 a=yPCof4ZbAAAA:8 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=8e2pGI6Ubvzu6aHg8fgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=0lgtpPvCYYIA:10 a=Dn9eIPSr_RzuO0KTJioD:22
X-Proofpoint-ORIG-GUID: ufTsrAQcG-fz0gkXGVYvHvRCObM5sAAZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMDExMDAxNCBTYWx0ZWRfX21Dr0dnb6nBI
 JTA1Mn/AhhcEdRQPUaOWcb0Tp/OOg1TrU8w0w2Vm93BCmCjuqkStZ1cIqPxLYfhG5JdxgJSe19Q
 6RRIfZzE+JNfrzDLJwbimj7MseSFx82hA08SfsBySK/jmOv+lP59X+vJzot1lUcZk8pjTVavX6/
 Hsb8Di1MuTU+Ryf2XX+bXNoRSXoU7LL6eylIXk7z1MmPzZMs2+QOtX650ECdxYyW4w2hq+gaBGC
 fnrCG4O9InxoZ9UhFChAOlBRD/u8gyoRaNL8dA9ACFs3+z9LHwyTCoWihQcWUF0PeV5Yq3qOIqT
 2xMzqqVghZ3ldb9EZFWEo0g9WNf0l4oelzFOMhmclmfEXpfCasJnsz+IRnLfg56cgowKraVmUfl
 DqXp/6+og7yOeI+n/U9IECoY0SJHcQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-15_04,2025-10-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510020000 definitions=main-2510110014
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

T24gMjAyNS0xMC0xNSAwMTo0NSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IFR1ZSwgMTQgT2N0IDIwMjUgMTQ6MTQ6MTggLTA2MDAKPiBGcm9t
OiBMb2dhbiBHdW50aG9ycGUgPGxvZ2FuZ0BkZWx0YXRlZS5jb20+Cj4gVG86IGdydWItZGV2ZWxA
Z251Lm9yZywgRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4sIEFsZXgKPiAJ
QnVybWFzaGV2IDxhbGV4YW5kZXIuYnVybWFzaGV2QG9yYWNsZS5jb20+LCBWbGFkaW1pciAncGhj
b2RlcicKPiAJU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Cj4gQ2M6IE5hZ3kgRWxlbcOp
ciBLw6Fyb2x5ICA8bmFneS5lbGVtZXIua2Fyb2x5QGdtYWlsLmNvbT4sIExvZ2FuCj4gCUd1bnRo
b3JwZSA8bG9nYW5nQGRlbHRhdGVlLmNvbT4KPiBTdWJqZWN0OiBbUEFUQ0ggMS80XSBpbzogSW1w
bGVtZW50IHpzdGRpbyBkZWNvbXByZXNzaW9uCj4gTWVzc2FnZS1JRDogPDIwMjUxMDE0MjAxNDIx
LjUyNzktMi1sb2dhbmdAZGVsdGF0ZWUuY29tPgo+IAo+IEFkZCB6c3RkIGJhc2VkIGlvIGRlY29t
cHJlc3Npb24uCj4gCj4gQmFzZWQgbGFyZ2VseSBvbiB0aGUgZXhpc3RpbmcgeHppbywgaW1wbGVt
ZW50IHRoZSBzYW1lIGZlYXR1cmVzIHVzaW5nCj4gdGhlIHpzdGQgbGlicmFyeSBhbHJlYWR5IGlu
Y2x1ZGVkIGluIHRoZSBwcm9qZWN0Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IExvZ2FuIEd1bnRob3Jw
ZSA8bG9nYW5nQGRlbHRhdGVlLmNvbT4KCkhpIExvZ2FuLAoKUGxlYXNlIHJlY2hlY2sgdGhlIGlu
ZGVudGF0aW9uIGluICJ3aGlsZSIgbG9vcC4gRm9yIHNvbWUgcmVhc29uLCBzb21lIApwbGFjZXMg
aXRzIHN0aWxsIGxvb2tzIG9mZiEKVGhhbmsgeW91IQoKUmVnYXJkcywKQXZuaXNoIENob3VoYW4K
ClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
