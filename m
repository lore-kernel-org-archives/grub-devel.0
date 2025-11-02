Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3361CCFA02
	for <grub-devel@archiver.kernel.org>; Sun,  2 Nov 2025 14:59:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vFZXu-00041M-Jn; Sun, 02 Nov 2025 09:59:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZXr-000417-QM
 for grub-devel@gnu.org; Sun, 02 Nov 2025 09:59:03 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZXo-0007Wr-2v
 for grub-devel@gnu.org; Sun, 02 Nov 2025 09:59:03 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2BstUe011939;
 Sun, 2 Nov 2025 14:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=4ogex9
 +exo2cLPTnNefCkbdKKoVmk5K49FCq3WGvL8s=; b=Rv0sX2fnMMZhSfbtTOGRfB
 pj1A6LMhYph9c4i/+M+oRUYq5609nwRtlnvaXuSIGxPY3V3Me1ENGIvHp1YAcfbE
 eofF3VwDl6bYF0sFzRn1/v5T1buRbsrbtqZuPm7ta5G7nLyy4f3grh9vcuXg7erj
 8Bt8Kghy4EsI9aAGFvNw2xKVQu1wWI24ge7peJ6U8dEi9k6XH1+4LrHUgwonmu+6
 7JFSzRq1RKfn+GlfOLbk9byMcuh7PjzINChPzPUHySuT4MohOslgzBGUPszrhQpu
 3eW7YYhqYJbLWBYh3/BNpM4/c4WA9y0fd6yHO5EYgLxp4EKsy9tegq64wroVVYTA
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a59v1khxw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 14:58:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2EWpDC018671;
 Sun, 2 Nov 2025 14:58:58 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a5whn1s9c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 14:58:58 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5A2EwsBb41943540
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 2 Nov 2025 14:58:54 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 141CB2004B;
 Sun,  2 Nov 2025 14:58:54 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6605520049;
 Sun,  2 Nov 2025 14:58:53 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.31.69])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sun,  2 Nov 2025 14:58:53 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH 3/4] Adding a grub_malloc failure check in mmap.c
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251028163202.63905-4-avnish@linux.ibm.com>
Date: Sun, 2 Nov 2025 20:28:41 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <F86B0B7B-B067-4C02-8493-E66B0947F168@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
 <20251028163202.63905-4-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: UTzif3YF__zMcmmxmSNVsdCdwpkATAOP
X-Proofpoint-ORIG-GUID: UTzif3YF__zMcmmxmSNVsdCdwpkATAOP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTAxMDAyMSBTYWx0ZWRfX7ROfawjRrEB9
 6qes8d43GACn3N7VjJjd7YDOYLHhvJwq3HLYKGCbJrXxnOptziNdLp3UF3oNBuBLHzFm4u8VJH2
 EFfy6QxbwFFJghtdJ/U4Dso8Z3dZqPEbAf90ZEYa7M1e2tDTkD89/xKZzd0AUdwgLccRp9TxtL6
 Y5OJV7fRsJkDgewH35QtdsdpqBnGhK7vf5UwyhsVo0R4gEBBD+OHSLQjrtmPO2rReYrFfKYbdIn
 5wm3xoRpfvqWFZPIYDtgjlxwQ4oZlsOT62bvgksNSsnrip4Mvn2AxOpDelkK6KWh2FEefuZSUvG
 XUMb8r9WWkTbK9R8ap4Ph6RIHxRnfvi/enO5k9L7zbICJYOp28qcYvXo00Ehd4J0auvaDY8unKn
 9TZrGTsTA6RI1a/bKKEJjQxoxbo2TQ==
X-Authority-Analysis: v=2.4 cv=H8HWAuYi c=1 sm=1 tr=0 ts=690771b2 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-02_02,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 impostorscore=0 clxscore=1015 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511010021
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDI4IE9jdCAyMDI1LCBhdCAxMDowMuKAr1BNLCBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNo
QGxpbnV4LmlibS5jb20+IHdyb3RlOgo+IAo+IEFkZGluZyBhIGZhaWx1cmUgY2hlY2sgYWZ0ZXIg
Y2FsbGluZyBncnViX21hbGxvYygpIGFzIGl0IGNhbiBsZWFkIHRvCj4gdW5kZWZpbmVkIGJlaGF2
aW9yLiBJZiB0aGUgYWxsb2NhdGlvbiBmYWlscyBhbmQgcmV0dXJucyBOVUxMLCBzdWJzZXF1ZW50
Cj4gZGVyZWZlcmVuY2luZyBvciB3cml0aW5nIHRvIHRoZSBwb2ludGVyIHdpbGwgbGlrZWx5IHJl
c3VsdCBpbiBhIHJ1bnRpbWUKPiBlcnJvciBzdWNoIGFzIGEgc2VnbWVudGF0aW9uIGZhdWx0Lgo+
IAo+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4K
ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+
CgpUaGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCAzICsr
Kwo+IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL21tYXAvbW1hcC5jIGIvZ3J1Yi1jb3JlL21tYXAvbW1hcC5jCj4gaW5kZXggYzhjODMx
Mi4uOGYwM2I3NyAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiArKysgYi9n
cnViLWNvcmUvbW1hcC9tbWFwLmMKPiBAQCAtMjQyLDYgKzI0Miw5IEBAIGdydWJfbW1hcF9pdGVy
YXRlIChncnViX21lbW9yeV9ob29rX3QgaG9vaywgdm9pZCAqaG9va19kYXRhKQo+ICBlbHNlCj4g
ICAgewo+ICAgICAgc3RydWN0IG1tX2xpc3QgKm4gPSBncnViX21hbGxvYyAoc2l6ZW9mICgqbikp
Owo+ICsgICAgICAgICAgICAgIGlmIChuID09IE5VTEwpCj4gKyAgICAgICAgICAgICAgICByZXR1
cm4gZ3J1Yl9lcnJubzsKPiArCj4gICAgICBuLT52YWwgPSBjdHguc2NhbmxpbmVfZXZlbnRzW2ld
Lm1lbXR5cGU7Cj4gICAgICBuLT5wcmVzZW50ID0gMTsKPiAgICAgIG4tPm5leHQgPSBwcmVzZW50
W2N0eC5zY2FubGluZV9ldmVudHNbaV0ucHJpb3JpdHldLm5leHQ7Cj4gLS0gCj4gMi40Ny4xCj4g
Cj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBH
cnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
