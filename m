Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6A146CAC59A
	for <grub-devel@archiver.kernel.org>; Thu, 18 Sep 2025 06:18:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uz7xv-0004tF-FY; Thu, 18 Sep 2025 02:17:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz7xi-0004pH-Ex
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:17:48 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz7xf-0006tZ-Qv
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:17:46 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58I5QCHP020977;
 Thu, 18 Sep 2025 06:17:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=9OVTr7
 uTLEVyKINKo/uWqbbu+pfNQCW1BmKGgDhUggc=; b=HIKmaddCoeJv2kesVN9hXF
 clBj+uRX77s4vKsZXvmTU9Z5ZrmZ7aGTMZNt58H9aBvs7a9HtnEirnRtHVu2gidj
 yaZwRNniM3q7LdkhF/RahAWE3asYAmJQXKU1lJlMdGTtuXq/TBXR00M7wDmIlcse
 ree6mIubevUCMx8LIZVLZ8NAApx1O8pM2u+7K70cFzaD0Nqj+DkuCEapyGY5tvaS
 vyG7NSaoKOY8dadf5p9aRfgvGnbFOdYUVsOZZAb3ejuxX1mJfecQ5x5Nx6olOosC
 v9s2eLQ25OfcZcQ4azWOkl+Zsf+iujrEo4z3zsolsxhbrgiFFxCn1Civ5t1y03lQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4m7wuy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:17:33 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58I557Q4029817;
 Thu, 18 Sep 2025 06:17:33 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495kb15d5b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:17:33 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58I6HV4C18416216
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 18 Sep 2025 06:17:32 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DDDD058059;
 Thu, 18 Sep 2025 06:17:31 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3FAB358043;
 Thu, 18 Sep 2025 06:17:31 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 18 Sep 2025 06:17:31 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 18 Sep 2025 11:47:31 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, "Alastair D'Silva" <alastair@d-silva.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v11 03/22] pgp: Rename OBJ_TYPE_PUBKEY to
 OBJ_TYPE_GPG_PUBKEY
In-Reply-To: <20250915110129.20898-4-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
 <20250915110129.20898-4-sudhakar@linux.ibm.com>
Message-ID: <9af713aef0bc6cfdc0ed6ca8d3f52351@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ilggxTVjCtPH1diPLUXbJgF-BS0jlJgr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfX7AWPfwFOq/7q
 vm/nuH+IdoUapkYbogTycwvbKJ60S+vWwF3QGo09/47o8kLfiABEaIDc3iF9NI2bRrzoQceO4Gn
 ySUS7iHacVIoiB/bmqXzSW0/elCMVqEzQiq8o/inKHtg5BprVomncauBFlAiRZfiwjGfCy1qxwn
 fsuUyjXscb6OsLh40RAnO7S8DUXUfH/7rS4bV6A5K6e2DsueA9W44mp4NjPYTDgdLD/35WcaJn2
 qDBVBzPVVB/dfxCpJiPDV7guBSTOgWAV6354a7hFV+wSXQOW/sWsWLWTRrGISLOCTJq6ogbMok6
 vqKtB3zK98P1EjvxI9/SrO4HdPUeVODBfCw36dsUe5KQaljSTYbb6W1x19fPYJZ8piz4zkhCmU5
 nlNT3s83
X-Proofpoint-ORIG-GUID: ilggxTVjCtPH1diPLUXbJgF-BS0jlJgr
X-Authority-Analysis: v=2.4 cv=QrNe3Uyd c=1 sm=1 tr=0 ts=68cba3fd cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=kA6JbDqgAAAA:8 a=JuTF4qcAAAAA:8
 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=Z9imRYKuucme30DnF2AA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBOWYmWi5BjVhS_kLNXU:22 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-17_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1011 bulkscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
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

T24gMjAyNS0wOS0xNSAxNjozMSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+IFByaW9yIHRv
IHRoZSBhZGRpdGlvbiBvZiB0aGUgWC41MDkgcHVibGljIGtleSBzdXBwb3J0IGZvciBhcHBlbmRl
ZAo+IHNpZ25hdHVyZSwgY3VycmVudCBQR1Agc2lnbmF0dXJlIHJlbGllZCBvbiB0aGUgR1BHIHB1
YmxpYyBrZXkuIENoYW5naW5nCj4gdGhlIGVudW0gbmFtZSBmcm9tICJPQkpfVFlQRV9QVUJLRVki
IHRvICJPQkpfVFlQRV9HUEdfUFVCS0VZIiB0bwo+IGRpZmZlcmVudGlhdGUgYmV0d2VlbiB4NTA5
IGNlcnRpZmljYXRlIGJhc2VkIGFwcGVuZGVkIHNpZ25hdHVyZSBhbmQKPiBHUEcgY2VydGlmaWNh
dGUgYmFzZWQgUEdQIHNpZ25hdHVyZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBBbGFzdGFpciBEJ1Np
bHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz4KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5z
IDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVs
LmtpcGVyQG9yYWNsZS5jb20+CgpSZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlz
aEBsaW51eC5pYm0uY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
