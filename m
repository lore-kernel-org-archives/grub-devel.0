Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F2D4C47DA2
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 15:40:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPlXp-00052d-G8; Tue, 16 Jan 2024 10:40:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rPlXi-00051Q-1s
 for grub-devel@gnu.org; Tue, 16 Jan 2024 10:39:59 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1rPlXf-0002QI-AQ
 for grub-devel@gnu.org; Tue, 16 Jan 2024 10:39:57 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40GFbdjh025814; Tue, 16 Jan 2024 15:39:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : subject :
 from : reply-to : to : cc : date : in-reply-to : references : content-type
 : content-transfer-encoding : mime-version; s=pp1;
 bh=hogdQvwewsGQchlldMgKRDAtzww8n8py1xP165YovuY=;
 b=hdBlxEkgYtZlrEZii7LBlAyL3ud+TZztZNZcqh1JWe1rUkgIOhALPpiW2vwAFaCNCO/+
 3dBlDbJRYjyjy86B8CIQsaRifwVKJsOgmx11mJm1HhosS8BKRUDaxKp6gthM3xxij78W
 EsxePL9v3v4oXzkWDW3iHR7OV7ev/FRfQnQX/9Xm+5apYlEzq31eVidiJUHeP5AECjBj
 s4kY9PBjFdHMEdlevXA/AYwrJemRxa55IaFamHd/F7m+R9t7MSmVoyHsOFaZzfYeflFR
 Jv22kMRsy/L405uQrlGYIcczFwHKluNPYsBZxaIPlkGx7Yxu4If9TmhS5jRCPONj+PW4 Sw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vnvkrr32y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Jan 2024 15:39:51 +0000
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 40GFcilb030628;
 Tue, 16 Jan 2024 15:39:51 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3vnvkrr323-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Jan 2024 15:39:51 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 40GDUa9d010833; Tue, 16 Jan 2024 15:39:50 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3vm57yfk0t-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Jan 2024 15:39:50 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 40GFdnow17171166
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Jan 2024 15:39:50 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B388F58059;
 Tue, 16 Jan 2024 15:39:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5A5C058058;
 Tue, 16 Jan 2024 15:39:47 +0000 (GMT)
Received: from lingrow.int.hansenpartnership.com (unknown [9.67.6.170])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Jan 2024 15:39:47 +0000 (GMT)
Message-ID: <65d37bd6431cd8b7071cc92b2ff83d551b221745.camel@linux.ibm.com>
Subject: Re: [PATCH v8 16/22] tpm2: Support authorized policy
From: James Bottomley <jejb@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, mchang@suse.com
Date: Tue, 16 Jan 2024 10:39:45 -0500
In-Reply-To: <20240116092100.1221-17-glin@suse.com>
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-17-glin@suse.com>
User-Agent: Evolution 3.42.4 
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: W0YB4D82-D54Ln_TLNS6lGc3W-5pEYBk
X-Proofpoint-ORIG-GUID: ZqQiqum4VZGkAHhbxTdNDN4VdATKnpQI
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-16_08,2024-01-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 mlxscore=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 suspectscore=0 mlxlogscore=999
 spamscore=0 priorityscore=1501 phishscore=0 impostorscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401160123
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jejb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCAyMDI0LTAxLTE2IGF0IDE3OjIwICswODAwLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZl
bCB3cm90ZToKWy4uLl0KPiAoKjEpIGh0dHBzOi8vd3d3LmhhbnNlbnBhcnRuZXJzaGlwLmNvbS9k
cmFmdC1ib3R0b21sZXktdHBtMi1rZXlzLmh0bWwKPiAoKjIpIGh0dHBzOi8vZ2l0aHViLmNvbS9v
a2lyY2gvcGNyLW9yYWNsZQoKSnVzdCBhIGN1cmlvc2l0eSBxdWVzdGlvbiwgYnV0IGhhdmUgeW91
IHRlc3RlZCB0aGUgaW50ZXJvcGVyYWJpbGl0eSBvZgpwY3Itb3JhY2xlIGtleXM/ICBJdCBsb29r
cyBsaWtlIHlvdSBnb3QgdGhlIEFTTiBoZWFkZXIgc3RyYWlnaHQgZnJvbQpvcGVuc3NsX3RwbTJf
ZW5naW5lLCBzbyBpdCBzaG91bGQgYWxsIGp1c3Qgd29yaywgYnV0IHZlcmlmeWluZyB0aGF0IHRo
ZQpzZWFsL3Vuc2VhbCBhbmQgc2lnbl90cG0yX3BvbGljeSBjb21tYW5kcyBmcm9tIG9wZW5zc2xf
dHBtMl9lbmdpbmU6CgpodHRwczovL2J1aWxkLm9wZW5zdXNlLm9yZy9wYWNrYWdlL3Nob3cvc2Vj
dXJpdHk6dGxzL29wZW5zc2xfdHBtMl9lbmdpbmUKCmNhbiBiZSB1c2VkIHRvIGNyZWF0ZSBzZWFs
ZWQga2V5cyBmb3IgdGhpcyBjb2RlIHdvdWxkIG5pY2VseSB2ZXJpZnkKdGhhdC4KCkphbWVzCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
