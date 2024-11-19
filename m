Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C731BD4416E
	for <grub-devel@archiver.kernel.org>; Tue, 19 Nov 2024 15:16:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tDPx3-0000Y8-Ev; Tue, 19 Nov 2024 10:15:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tDPwz-0000X7-8t
 for grub-devel@gnu.org; Tue, 19 Nov 2024 10:15:33 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tDPwx-0005UR-Hl
 for grub-devel@gnu.org; Tue, 19 Nov 2024 10:15:33 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AJAgWlX030948;
 Tue, 19 Nov 2024 15:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=H/Q1lA
 1cP0PmsrSOj3HniZ9/TuJNDLKAMe7oj7PuudQ=; b=L3LvUbNLV6Gqv6mGS0xiJx
 /MPPR+YkBdZLsPfh0mc49q52chh+FT5AyvGEIva4epsn+63UcDUa3YUc8Dm12A/A
 m4+ps9WI3N2zsb6OkWGcyYh8slFI8cG0jTyKQ20lRSf6htf0Hv6HfQYSz6TVjzup
 5tssEkC0qQTyD5QH5qGJoDqdBsVMpAWu7w5Q2kstq+c0Rkm9uiVtXl4LpiNlbaYa
 g9kKclrKD+4H17kD9aDKdEbYGjdQw+O4Ffk03//xDhh+a7dshrWPhaZbtrAc8/8L
 8GD3v+21nGgyqoCn68PJL30KjPUI/Ygf55JtBAJo51eG8QD1j706RB6/GdmAlgag
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42xhtjqunb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Nov 2024 15:15:27 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4AJEdvtu012407;
 Tue, 19 Nov 2024 15:15:27 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42xhtjqun6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Nov 2024 15:15:27 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AJBpMXO030962;
 Tue, 19 Nov 2024 15:15:26 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 42y5qsctff-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 19 Nov 2024 15:15:26 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AJFFQMl49414434
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 19 Nov 2024 15:15:26 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 17E0C58052;
 Tue, 19 Nov 2024 15:15:26 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 440AF58056;
 Tue, 19 Nov 2024 15:15:25 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 19 Nov 2024 15:15:25 +0000 (GMT)
Message-ID: <96a5caa0-387b-44d3-8061-7fd1681f9603@linux.ibm.com>
Date: Tue, 19 Nov 2024 10:15:24 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v23 00/33] Automatic Disk Unlock with TPM2
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20241115073506.2784-1-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241115073506.2784-1-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: A_IU6EwrxDd6eJqR0go2S_hK-dFMBtNF
X-Proofpoint-GUID: tr3YF-XO5cYfhtebJQQWj26-t_R_frtQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 mlxlogscore=999
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 impostorscore=0 mlxscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411190110
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMS8xNS8yNCAyOjM0IEFNLCBHYXJ5IExpbiB3cm90ZToKPiBHSVQgcmVwbyBmb3IgdjIz
OiBodHRwczovL2dpdGh1Yi5jb20vbGNwL2dydWIyL3RyZWUvdHBtMi11bmxvY2stdjIzCj4gCj4g
VGhpcyBwYXRjaCBzZXJpZXMgaXMgYmFzZWQgb24gIkF1dG9tYXRpYyBUUE0gRGlzayBVbmxvY2si
KCoxKSBwb3N0ZWQgYnkKPiBIZXJuYW4gR2F0dGEgdG8gaW50cm9kdWNlIHRoZSBrZXkgcHJvdGVj
dG9yIGZyYW1ld29yayBhbmQgVFBNMiBzdGFjawo+IHRvIEdSVUIsIGFuZCB0aGlzIGNvdWxkIGJl
IGEgdXNlZnVsIGZlYXR1cmUgZm9yIHRoZSBzeXN0ZW1zIHRvCj4gaW1wbGVtZW50IGZ1bGwgZGlz
ayBlbmNyeXB0aW9uLgoKSSB0ZXN0ZWQgdGhpcyBub3cgYWdhaW4gb24gcHBjNjQgKGt2bSkgd2l0
aCB0aGUgLS10cG0ya2V5IG9wdGlvbiAoSSAKd291bGQgcmVjb21tZW5kKSBhbmQgd2l0aG91dCBp
dCAoLWsgJiAtcCBwYXNzZWQgdG8gdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQpOgoKVGVzdGVkLWJ5
OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
