Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB314C4332F
	for <grub-devel@archiver.kernel.org>; Wed,  8 Nov 2023 17:54:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r0mkU-00084V-Un; Wed, 08 Nov 2023 12:53:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r0mkT-000843-Ch
 for grub-devel@gnu.org; Wed, 08 Nov 2023 12:53:53 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r0mkR-0003pW-P3
 for grub-devel@gnu.org; Wed, 08 Nov 2023 12:53:53 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8Hp8Jc004540; Wed, 8 Nov 2023 17:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=ieJNp27DYG54CydPUI6gtWcyRIWWE+JxrfzLxWnF7Bk=;
 b=pgj6tDLoADd8RISJNLyumcIoJT63KXCrZUau74jdkOpxJWClxtAjJRHAt8vw6ZYdpZxj
 ZTQ1sYvV/1DJ7QRgn8gaPixc6joEvXYaeGBHAbysKuaEu52YISZCO9uFrNWHeKBni+OT
 duYOEewMdq5kAYZ7mEnBbHSCM/IDPp/B2qv6O4jyslJRIKaq9B9QTDHsgl3Q1oUvrzFx
 jQ+iUdBIawFCNvrpd/9SEs15kd6Rwf+BNVHVHxe9qReksvqPFgtU7t36fhSRZJtfJNLE
 tOT2cs+HToOqZp7DnTjaz3h/auYJ0T2Rv/NiWx5UwGYTgZlg9uCfKQT6PHgCmkjbhc7+ PQ== 
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3u8ex10hkn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 08 Nov 2023 17:53:50 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3A8GjaKG004144; Wed, 8 Nov 2023 17:53:49 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3u7w20xhds-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 08 Nov 2023 17:53:49 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3A8HrnFW18940450
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 8 Nov 2023 17:53:49 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 540CB58056;
 Wed,  8 Nov 2023 17:53:49 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 06E0158052;
 Wed,  8 Nov 2023 17:53:49 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Wed,  8 Nov 2023 17:53:48 +0000 (GMT)
Message-ID: <8a90ce7f-dd33-425b-a350-d60053f350fe@linux.ibm.com>
Date: Wed, 8 Nov 2023 12:53:48 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/9] ppc64: Restrict memory allocations for kernel and
 initrd
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
References: <20231031175031.370824-1-stefanb@linux.ibm.com>
 <20231108162012.ltbfe63kkd57ibv6@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231108162012.ltbfe63kkd57ibv6@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: bUgD6WToGEgEh41Ot9kusb6I7sPedgr8
X-Proofpoint-ORIG-GUID: bUgD6WToGEgEh41Ot9kusb6I7sPedgr8
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-08_06,2023-11-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 spamscore=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 mlxlogscore=999
 bulkscore=0 impostorscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2311060000 definitions=main-2311080147
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxMS84LzIzIDExOjIwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gVHVlLCBPY3QgMzEs
IDIwMjMgYXQgMDE6NTA6MjJQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4gVGhpcyBz
ZXJpZXMgb2YgcGF0Y2hlcyBjb252ZXJ0cyB0aGUgUG93ZXJQQyBpZWVlMTI3NSBtZW1vcnkgYWxs
b2NhdG9yCj4+IGZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1c2UgdGhlIChQb3dlclBDKSByZWdp
b25zX2NsYWltIG1lbW9yeSBhbGxvY2F0b3IKPj4gdGhhdCB0YWtlcyBpbnRvIGFjY291bnQgbWVt
b3J5IHJlZ2lvbnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwKPj4gc3VjaCBhcyB0
aGUgZ2FwIGJldHdlZW4gNjQwTUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgbWVtb3J5IHJlZ2lvbnMg
YmV5b25kCj4+IGFuIGFkZHJlc3MgaW4gY2FzZSBhbiBmYWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3
aXNlIHRob3NlIHR3byBjb3VsZCBiZQo+PiBsb2FkZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSBy
ZWdpb25zIGFuZCBlaXRoZXIgY2F1c2UgYSBjcmFzaCBvcgo+PiBjb3JydXB0aW9uIG9mIHRoZSBm
YWR1bXAuCj4+Cj4+IEkgYWRqdXN0ZWQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQgaW4gbG9h
ZGVyL3Bvd2VycGMvaWVlZTEyNzUgdG8gdXNlIHRoZQo+PiBuZXcgbWVtb3J5IGFsbG9jYXRvciBv
bmx5IG9uIFBvd2VyVk0gYW5kIFBvd2VyS1ZNIHNpbmNlIHRoaXMgY29kZSBpcyBzaGFyZWQKPj4g
d2l0aCBvdGhlciBwbGF0Zm9ybXMsIHN1Y2ggYXMgb2xkIFBvd2VyTUFDcy4KPiAKPiBJIGhhdmUg
c2VudCB5b3Ugc29tZSBtb3JlIGNvbW1lbnRzLiBNb3N0bHkgbml0cy4gSWYgeW91IHRha2UgdGhl
bSBpbnRvCj4gYWNjb3VudCBmZWVsIGZyZWUgdG8gYWRkIG15IFJCIHRvIGFsbCBwYXRjaGVzLgo+
CgpUaGFua3MgZm9yIGxvb2tpbmcgYXQgdGhpcyBzZXJpZXMuIEkgd2lsbCByZXBvc3Qgc29vbi4K
CiAgICBTdGVmYW4KCj4gVGhhbmtzLAo+IAo+IERhbmllbAo+IAo+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
PiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
