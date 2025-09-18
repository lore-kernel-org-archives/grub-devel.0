Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF5DFCAC59A
	for <grub-devel@archiver.kernel.org>; Thu, 18 Sep 2025 06:22:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uz810-00072P-4D; Thu, 18 Sep 2025 02:21:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz80s-0006mw-Kf
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:21:06 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz80o-0007LJ-Dx
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:21:00 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58HJq7nG011526;
 Thu, 18 Sep 2025 06:20:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=t4Qc6v
 6gYuKXHpbrMfrcPLxDV1zNBnTGkQNXWBQpPA8=; b=US5nYUnM+/d5DdNpsFu4rw
 pwU9ePnMln8UZmyhbf5vrfd5Ja8URB18CGnb5KFQXC702IJ/Xad1Nt92ol9UBt/N
 RecAnIITKAZ3VKZI0TTR5iaavn5IlBFLsp8OCkoRUF+DY5no7+3YViLIA+PZ4eW9
 T7TJdU99kQPXDWbnwHcEjg0+D92ZSv7/p7pZMq0T9GFsEWlKc0T4jf/33TSgVyz0
 sZ9JBc4bTfYn2uV31FXB6af8QyjyWqj7iZQuxQaZjXhra8j8Hzxwm3B4E8V45nEl
 cu8vwkYturqd+oUzGBPGnGE8ixGQd8H1XfTejcIQS8kKqPQSxmoGiz8S5oLermSw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4j8d0p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:20:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58I32IwI018625;
 Thu, 18 Sep 2025 06:20:53 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 495n5mn16h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:20:53 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58I6KpbK24183486
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 18 Sep 2025 06:20:52 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CA62D58061;
 Thu, 18 Sep 2025 06:20:51 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B85F85805D;
 Thu, 18 Sep 2025 06:20:50 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 18 Sep 2025 06:20:50 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 18 Sep 2025 11:50:50 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v11 10/22] appended signatures: Support verifying appended
 signatures
In-Reply-To: <20250915110129.20898-11-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
 <20250915110129.20898-11-sudhakar@linux.ibm.com>
Message-ID: <4cc4512211363b90a6306cfa68325e61@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Qf5mvtbv c=1 sm=1 tr=0 ts=68cba4c6 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=Z9imRYKuucme30DnF2AA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: LLSkxu_DI6jDmTvgEM9LZBjSrQnx_zoC
X-Proofpoint-GUID: LLSkxu_DI6jDmTvgEM9LZBjSrQnx_zoC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfX/Ss0ONClLAro
 +GL+R1UNTRizTbw68H8HAzKZxIDGh9O2hX1GeIG/NlWRU95jV2wHe5l5v2Q5ggL2rTX/PQ2PDV9
 tgcG3zEuLHzq4gIxm349vv760r0wukFwigNBlA/SBNpy4igBST3colxPSIytBKfRahr9UerwmLD
 JE0TL5MxvEzRLoWSK30+0/AYNpQUHf5BMc7QhiOlrB+6VgKhzf0Oz3SkV5zpIpvjxl8JNXcEenv
 9X4xlGmn8GEa1IBcnsSptfiyqBcc4n6i+r+V1BdE2s66NwPM9R128tm3VtuVtyqG84nmwO4Xy7M
 b0KHpTft6RvDtphGlAm48eEZvFLfcM4SBHQ9GnlnNON4FS2pkL3MUebEa+fuYNnri8D/G1v/Rz6
 +Nid7a9j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-18_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

T24gMjAyNS0wOS0xNSAxNjozMSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+IEJ1aWxkaW5n
IG9uIHRoZSBwYXJzZXJzIGFuZCB0aGUgYWJpbGl0eSB0byBlbWJlZCBYLjUwOSBjZXJ0aWZpY2F0
ZXMsIGFzCj4gd2VsbCBhcyB0aGUgZXhpc3RpbmcgZ2NyeXB0IGZ1bmN0aW9uYWxpdHksIGFkZCBh
IG1vZHVsZSBmb3IgdmVyaWZ5aW5nCj4gYXBwZW5kZWQgc2lnbmF0dXJlcy4KPiAKPiBUaGlzIGlu
Y2x1ZGVzIGEgc2lnbmF0dXJlIHZlcmlmaWVyIHRoYXQgcmVxdWlyZXMgdGhhdCB0aGUgTGludXgg
a2VybmVsIAo+IGFuZAo+IEdSVUIgbW9kdWxlcyBoYXZlIGFwcGVuZGVkIHNpZ25hdHVyZXMgZm9y
IHZlcmlmaWNhdGlvbi4KPiAKPiBTaWduYXR1cmUgdmVyaWZpY2F0aW9uIG11c3QgYmUgZW5hYmxl
ZCBieSBzZXR0aW5nIAo+IGNoZWNrX2FwcGVuZGVkX3NpZ25hdHVyZXMuCj4gSWYgc2VjdXJlIGJv
b3QgaXMgZW5hYmxlZCB3aXRoIGVuZm9yY2UgbW9kZSB3aGVuIHRoZSBhcHBlbmRlZHNpZwo+IG1v
ZHVsZSBpcyBsb2FkZWQsIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gd2lsbCBiZSBlbmFibGVkLCBh
bmQgdHJ1c3RlZAo+IGtleXMgd2lsbCBiZSBleHRyYWN0ZWQgZnJvbSB0aGUgR1JVQiBFTEYgTm90
ZSBhbmQgc3RvcmVkIGluIHRoZSBkYiBhbmQKPiBsb2NrZWQgYXV0b21hdGljYWxseS4KPiAKPiBT
aWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2Zm
LWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3
ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1i
eTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
