Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD2CAC5B552
	for <grub-devel@archiver.kernel.org>; Tue, 10 Jun 2025 16:29:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uP1px-0006qv-9u; Tue, 10 Jun 2025 12:28:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1jt-0004WT-0i
 for grub-devel@gnu.org; Tue, 10 Jun 2025 12:22:17 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uP1jr-0003a4-1O
 for grub-devel@gnu.org; Tue, 10 Jun 2025 12:22:16 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55AC6obR027173;
 Tue, 10 Jun 2025 16:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=l8zpuE
 qg9l5iUIzpEqw917tuLKEZFZpbRdq3IbZ593Y=; b=ChQgMB6xu56xpFVpZwMCk7
 0qP3Jami5sknxo8uX9XRqvq846W+slIKOCbLN9UvN2cYsglfulaa9j663quxwH+7
 JvHADEfvqp/eqpMTansWjzqUgBWakvuNgrFi7xiIFu0W+y4RRQbMs/n2gR6x5Cpw
 OoUMIzXWQw78iVQ/H7dJqTyw0hyVusoW3qApCHDft/yfPEzwBR3yqt20aBXvPjX1
 4m3IAIrypl43BFWYtwmoj8fXLlRdlv/0cJipmCzlsmjxmmA9ZqIdZf2gbd/qdjdZ
 wY4Kh22YO3+yoUJlxnGDH1JASMfyb2u3jJLF+d75NPpBNz3ZwloT45FSTcJWL8Lw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 474x4m4mfb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 16:22:09 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55AFxJG7015192;
 Tue, 10 Jun 2025 16:22:09 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 474yrtbj07-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 10 Jun 2025 16:22:08 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55AGM8ij24904174
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 10 Jun 2025 16:22:08 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EBE7E58059;
 Tue, 10 Jun 2025 16:22:07 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5E2D458058;
 Tue, 10 Jun 2025 16:22:07 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 10 Jun 2025 16:22:07 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 10 Jun 2025 21:52:07 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, "Alastair D'Silva" <alastair@d-silva.org>
Subject: Re: [PATCH v2 07/21] grub-install: support embedding x509 certificates
In-Reply-To: <20250528154755.kmxicsjhw3vlqrlq@tomti.i.net-space.pl>
References: <20250326193242.703506-1-sudhakar@linux.ibm.com>
 <20250326193242.703506-8-sudhakar@linux.ibm.com>
 <20250528154755.kmxicsjhw3vlqrlq@tomti.i.net-space.pl>
Message-ID: <d9b6d4e2e2cc206d92fc8d6a72ff1a58@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Y4X4sgeN c=1 sm=1 tr=0 ts=68485bb1 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=kA6JbDqgAAAA:8 a=JuTF4qcAAAAA:8
 a=VnNF1IyMAAAA:8 a=_fRNgznGuN5bhj58fkoA:9
 a=CjuIK1q_8ugA:10 a=bBOWYmWi5BjVhS_kLNXU:22 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: BXJxUe_g_yMt1moBdDw35zLKsZrFCfIr
X-Proofpoint-ORIG-GUID: BXJxUe_g_yMt1moBdDw35zLKsZrFCfIr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjEwMDEzMSBTYWx0ZWRfXwahq+rYFvwUm
 5KtR3//Ii+0XaPb2k2sZCAUiiPrPDuSbS7L0+tG7LxLE7oNrJuLZvYJHMUg/bljugfcUJJEdzTK
 tebdh/c6udHvI8nbvn7x6Go9sC4t+xa0/B6oS0dqyWg3+Fa4dQBUAWsDOgiGrrA2TxE+0N3fH/s
 /Eqto3uy9AuwVEDgmGZUDidLaAe5chAQHVNOZiNgUBiK8iYzjJORG25wXgZ7n/Trh/pP0TBaAnf
 ME7RDomTjZqaiDQX2vyxzFzDW/meTIzwLYD6x21bDPVM3jNKdswnECtV91dbpgOEIDwA3ZiIHtN
 sDuguv8JAYXG5486COkaekmD/s1ANwmb1j5EPHzgNgWX4bO0ilADICzj0jpwg6RcX9Ennk7WsUc
 31wVtUgRitpuVfa+crplxdGbJozQ/bQ8TaELk8UCnHRDN/Bib9zIkYK3gvn393UFKBtgfIdD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-10_07,2025-06-10_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 spamscore=0
 clxscore=1015 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 suspectscore=0 phishscore=0 mlxscore=0 priorityscore=1501
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506100131
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SGkgRGFuaWVsLAoKVGhhbmsgeW91IGZvciB5b3VyIHZhbHVhYmxlIHJldmlldy4gc3BsaXRlZCB0
aGlzIHBhdGNoIGludG8gdHdvIGluIHYzLgoKVGhhbmtzLApTdWRoYWthciBLdXBwdXNtYXkKCk9u
IDIwMjUtMDUtMjggMjE6MTcsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBUaHUsIE1hciAyNywg
MjAyNSBhdCAwMTowMjoyOEFNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4+IEZy
b206IEFsYXN0YWlyIEQnU2lsdmEgPGFsYXN0YWlyQGQtc2lsdmEub3JnPgo+PiAKPj4gVG8gc3Vw
cG9ydCB2ZXJpZmljYXRpb24gb2YgYXBwZW5kZWQgc2lnbmF0dXJlcywgd2UgbmVlZCBhIHdheSB0
bwo+PiBlbWJlZCB0aGUgbmVjZXNzYXJ5IHB1YmxpYyBrZXlzLiBFeGlzdGluZyBhcHBlbmRlZCBz
aWduYXR1cmUgc2NoZW1lcwo+PiBpbiB0aGUgTGludXgga2VybmVsIHVzZSBYLjUwOSBjZXJ0aWZp
Y2F0ZXMsIHNvIGFsbG93IGNlcnRpZmljYXRlcyB0bwo+PiBiZSBlbWJlZGRlZCBpbiB0aGUgZ3J1
YiBjb3JlIGltYWdlIGluIHRoZSBzYW1lIHdheSBhcyBQR1Aga2V5cy4KPiAKPiBzL2dydWIvR1JV
Qi8KPiAKPj4gU2lnbmVkLW9mZi1ieTogQWxhc3RhaXIgRCdTaWx2YSA8YWxhc3RhaXJAZC1zaWx2
YS5vcmc+Cj4+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+
PiBTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5j
b20+Cj4+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+
Cj4+IFJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4+
IC0tLQo+PiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jICAgIHwgIDIgKy0KPj4gIGluY2x1ZGUv
Z3J1Yi9rZXJuZWwuaCAgICAgICB8ICAyICsrCj4+ICBpbmNsdWRlL2dydWIvdXRpbC9pbnN0YWxs
LmggfCAgMyArKysKPj4gIHV0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5jICB8IDE5ICsrKysrKysr
KysrKysrKysrKy0KPj4gIHV0aWwvZ3J1Yi1ta2ltYWdlLmMgICAgICAgICB8IDE0ICsrKysrKysr
KysrKy0tCj4+ICB1dGlsL21raW1hZ2UuYyAgICAgICAgICAgICAgfCAzMyArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrLS0KPj4gIDYgZmlsZXMgY2hhbmdlZCwgNjcgaW5zZXJ0aW9ucygr
KSwgNiBkZWxldGlvbnMoLSkKPj4gCj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMv
cGdwLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvcGdwLmMKPj4gaW5kZXggOTYxYWJmNzc1Li5mYTNl
ZjVjNzUgMTAwNjQ0Cj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9wZ3AuYwo+PiArKysgYi9n
cnViLWNvcmUvY29tbWFuZHMvcGdwLmMKPj4gQEAgLTk0NCw3ICs5NDQsNyBAQCBHUlVCX01PRF9J
TklUKHBncCkKPj4gICAgICBncnViX21lbXNldCAoJnBzZXVkb19maWxlLCAwLCBzaXplb2YgKHBz
ZXVkb19maWxlKSk7Cj4+IAo+PiAgICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAgKi8K
Pj4gLSAgICBpZiAoaGVhZGVyLT50eXBlICE9IE9CSl9UWVBFX1BVQktFWSkKPj4gKyAgICBpZiAo
aGVhZGVyLT50eXBlICE9IE9CSl9UWVBFX0dQR19QVUJLRVkpCj4gCj4gVGhpcyBwYXRjaCBzaG91
bGQgYmUgc3BsaXQgaW50byB0d28uIE9uZSBzaG91bGQgZG8gcmVxdWlyZWQgcmVuYW1lcyBpbgo+
IGV4aXN0aW5nIGNvZGUgYW5kIGFub3RoZXIgb25lIHNob3VsZCBhZGQgWC41MDkgY29kZS4KPiAK
PiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
