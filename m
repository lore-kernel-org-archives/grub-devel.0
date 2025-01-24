Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A854C0218C
	for <grub-devel@archiver.kernel.org>; Fri, 24 Jan 2025 09:48:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tbGIS-0006xB-5B; Fri, 24 Jan 2025 04:48:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tbGHM-0000Wl-Lc
 for grub-devel@gnu.org; Fri, 24 Jan 2025 04:47:11 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1tbGHL-0004De-5s
 for grub-devel@gnu.org; Fri, 24 Jan 2025 04:47:08 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50O28mK3002081;
 Fri, 24 Jan 2025 09:47:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=+8JKka
 47YHo7XsvUNajKnRGHA65cNC9nOdD3xnZlZbg=; b=amESVVAonIcsFtfisUcp3v
 eZhQdP+767rM+n3U9MiwV9LcsPJJPLu4feBBrRZaIZ7UVP5pXEQ+Rrpu0zX/hpOk
 kHEOhpky05igtbYJ+L53yP5Hz4JONo3lbIITJB0HtiB5R/X0iTffyo4n86djG9OR
 WL6c3o83WVcDTXxNAAFgqgWkmzd2ySXtTThjaNwEYdJBRmCLmokYG2B1nIH3qElr
 vqthS9VbMdCkiwbPPrUi2C/EaxUMnCueeZyIvy9T9qIgYlzBdKkqoAxlyrCS5A6x
 qtMb5TzqIwhq6IyiupwG9bsuRjr1fefsmI+5yvjmnK9IZgEcggSqSZiZ2Oryu6lg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44brku58sy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Jan 2025 09:47:04 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 50O7YR6C029622;
 Fri, 24 Jan 2025 09:47:03 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 448qmnttq7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 24 Jan 2025 09:47:03 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 50O9l2K031523336
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 24 Jan 2025 09:47:02 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D3F858059;
 Fri, 24 Jan 2025 09:47:02 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DE4D658058;
 Fri, 24 Jan 2025 09:47:01 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 24 Jan 2025 09:47:01 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 24 Jan 2025 15:17:01 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, daniel.kiper@oracle.com
Subject: Re: [PATCH v1 04/21] dl: provide a fake grub_dl_set_persistent for
 the emu target
In-Reply-To: <20241218145647.1390837-5-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
 <20241218145647.1390837-5-sudhakar@linux.ibm.com>
Message-ID: <bcd9512fd63ec9c1f24ea445b03ad01f@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Byf1m3nrvUluLrkaFBXoUfNSqRVxK4t3
X-Proofpoint-GUID: Byf1m3nrvUluLrkaFBXoUfNSqRVxK4t3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-01-24_03,2025-01-23_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 impostorscore=0
 suspectscore=0 mlxlogscore=788 clxscore=1015 lowpriorityscore=0
 spamscore=0 malwarescore=0 phishscore=0 adultscore=0 priorityscore=1501
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2501240068
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.043, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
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

ClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8YXZuaXNoQGxpbnV4LmlibS5jb20+CgpP
biAyMDI0LTEyLTE4IDIwOjI2LCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gRnJvbTogRGFu
aWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gCj4gVHJ5aW5nIHRvIHN0YXJ0IGdydWItZW11
IHdpdGggYSBtb2R1bGUgdGhhdCBjYWxscyAKPiBncnViX2RsX3NldF9wZXJzaXN0ZW50Cj4gd2ls
bCBjcmFzaCBiZWNhdXNlIGdydWItZW11IGZha2VzIG1vZHVsZXMgYW5kIHBhc3NlcyBOVUxMIHRv
IHRoZSBtb2R1bGUKPiBpbml0IGZ1bmN0aW9uLgo+IAo+IFByb3ZpZGUgYW4gZW1wdHkgZnVuY3Rp
b24gZm9yIHRoZSBlbXUgY2FzZS4KPiAKPiBGaXhlczogZWU3ODA4ZTIxOTdjIChkbDogQWRkIHN1
cHBvcnQgZm9yIHBlcnNpc3RlbnQgbW9kdWxlcykKPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0
ZW5zIDxkamFAYXh0ZW5zLm5ldD4KPiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkg
PHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGluY2x1ZGUvZ3J1Yi9kbC5oIHwgMTEg
KysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykKPiAKPiBkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL2RsLmggYi9pbmNsdWRlL2dydWIvZGwuaAo+IGluZGV4IDc1
MGZjOGQzZC4uZmI0NDc2Nzk3IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9kbC5oCj4gKysr
IGIvaW5jbHVkZS9ncnViL2RsLmgKPiBAQCAtMjQyLDExICsyNDIsMjIgQEAgZ3J1Yl9kbF9nZXQg
KGNvbnN0IGNoYXIgKm5hbWUpCj4gICAgcmV0dXJuIDA7Cj4gIH0KPiAKPiArI2lmZGVmIEdSVUJf
TUFDSElORV9FTVUKPiArLyoKPiArICogVW5kZXIgZ3J1Yi1lbXUsIG1vZHVsZXMgYXJlIGZha2Vk
IGFuZCBOVUxMIGlzIHBhc3NlZCB0byAKPiBHUlVCX01PRF9JTklULgo+ICsgKiBTbyB3ZSBmYWtl
IHRoaXMgb3V0IHRvIGF2b2lkIGEgTlVMTCBkZXJlZi4KPiArICovCj4gK3N0YXRpYyBpbmxpbmUg
dm9pZAo+ICtncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2RsX3QgbW9kIF9fYXR0cmlidXRl
X18oKHVudXNlZCkpKQo+ICt7Cj4gK30KPiArI2Vsc2UKPiAgc3RhdGljIGlubGluZSB2b2lkCj4g
IGdydWJfZGxfc2V0X3BlcnNpc3RlbnQgKGdydWJfZGxfdCBtb2QpCj4gIHsKPiAgICBtb2QtPnBl
cnNpc3RlbnQgPSAxOwo+ICB9Cj4gKyNlbmRpZgo+IAo+ICBzdGF0aWMgaW5saW5lIGludAo+ICBn
cnViX2RsX2lzX3BlcnNpc3RlbnQgKGdydWJfZGxfdCBtb2QpCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
