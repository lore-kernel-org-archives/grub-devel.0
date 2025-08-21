Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DE1D6CA0EFA
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 06:47:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoz4Y-0005XT-Lg; Thu, 21 Aug 2025 02:46:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoz4U-0005Tz-KE
 for grub-devel@gnu.org; Thu, 21 Aug 2025 02:46:51 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uoz4N-0008By-9W
 for grub-devel@gnu.org; Thu, 21 Aug 2025 02:46:50 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57L6Whtp007291;
 Thu, 21 Aug 2025 06:46:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=JKIIGA
 +Utm6QSSBeLa2852wVjIUrGoP5vEaB5vMuE8o=; b=j/ecSQqWFAhts6ZynfoBeo
 i4Szg+bRZAu/tvroOnmLL3x228pLItjkEQ1+QNFLGTBl48uPIk/Ks1euT/0+GNQ8
 CDJjDQmzAsjNZ6hjhcQx2G6QOwxuIz9pfXHbl2BQ+FP4PK9GNkuktdzMQ4vvs2w5
 d47gYdPtPfxf5xChxCrajEYkBZQ7IfHBSFvgdcY7vbac6V8hZcbDhP9taTeJVb1Q
 O+QxLuRBJvK3KQi9ubMIS8wy8BN0ZQSJswFMNms7eLghzTeDYNTafAlUIwDxUnYw
 bn2uLVohlIoyPUKc1gh35y9133Qaga/5aaOOWEByLVo+XWqoX3W/tQELpf/efNxg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48n38vy1rh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 06:46:36 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57L2TFNE027145;
 Thu, 21 Aug 2025 06:46:35 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48my4w728d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 06:46:35 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57L6kVig47382854
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Aug 2025 06:46:31 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AD6AB20043;
 Thu, 21 Aug 2025 06:46:31 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 53D4820040;
 Thu, 21 Aug 2025 06:46:29 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.19.6])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Thu, 21 Aug 2025 06:46:29 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: Re: [PATCH v7 20/20] docs/grub: Document appended signature
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <ureghrk7crfzr3jzwpgmuu2znasjpf73xeygkjc3nsxlrioxpw@jcz4v5sbyb3c>
Date: Thu, 21 Aug 2025 12:16:17 +0530
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com
Message-Id: <D68C2AEA-860F-4B2D-A368-EA481CAB05BF@linux.ibm.com>
References: <20250819131323.57631-1-sudhakar@linux.ibm.com>
 <20250819131323.57631-21-sudhakar@linux.ibm.com>
 <ureghrk7crfzr3jzwpgmuu2znasjpf73xeygkjc3nsxlrioxpw@jcz4v5sbyb3c>
To: Gary Lin <glin@suse.com>
X-Mailer: Apple Mail (2.3826.700.81)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: WFqsgWtHHMYL3u5AVTn2RY_5fEEOk4-o
X-Proofpoint-GUID: WFqsgWtHHMYL3u5AVTn2RY_5fEEOk4-o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDIyMiBTYWx0ZWRfXzXhfbAKRRH6n
 HLKPT3yr+6CAE7T5xYY0ak0zdW7YTrCQOk217lPYH258jqWeDThhbKQMVEpPATgQbGG5B2YXZgJ
 94/NBGXTHPhccMCZ49l3GGB4kwM7Zv+8u/TSDwXE2Q4GhfD5nQu7yJGVyDkHrAmyKoez3j/QFbe
 o47xjPIFrDErXi4+gbAhg1+PabwLAtdldSZqjHlx/XsQsBdH6qSmqPJiJwN5D7MKq0Jwrz2Feav
 7/5rDbDoQ4/F/zNhuRQgJ2FQUMVVSHhWcfNc+kdEy8uGdtVUWLY/jnpT7VAWx+jlqkXliI9DT+e
 NPSjFddbENVmkT9WJPA1DVQjWB1PXcDldYSCRCZZ+6SLf+3xqEH+w2ImvfYEj/DWoQHJLn9U1Qk
 R5g+s8ZMfYCY27kOi4ZX6B2JWTBwyQ==
X-Authority-Analysis: v=2.4 cv=a9dpNUSF c=1 sm=1 tr=0 ts=68a6c0cc cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=2OwXVqhp2XgA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8 a=eKROzk8QGBN4A4xPf_oA:9 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-21_01,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 adultscore=0 impostorscore=0
 malwarescore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2508110000 definitions=main-2508190222
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Cgo+IE9uIDIxIEF1ZyAyMDI1LCBhdCAxMjoxNOKAr1BNLCBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNv
bT4gd3JvdGU6Cj4gCj4gT24gVHVlLCBBdWcgMTksIDIwMjUgYXQgMDY6NDM6MjNQTSArMDUzMCwg
U3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBUaGlzIGV4cGxhaW5zIGhvdyBhcHBlbmRlZCBz
aWduYXR1cmVzIGNhbiBiZSB1c2VkIHRvIGZvcm0gcGFydCBvZgo+PiBhIHNlY3VyZSBib290IGNo
YWluLCBhbmQgZG9jdW1lbnRzIHRoZSBjb21tYW5kcyBhbmQgdmFyaWFibGVzCj4+IGludHJvZHVj
ZWQuCj4+IAo+PiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4K
Pj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgo+PiBSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29t
Pgo+PiAtLS0KPj4gZG9jcy9ncnViLnRleGkgfCA0MDEgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKwo+PiAxIGZpbGUgY2hhbmdlZCwgNDAxIGluc2VydGlv
bnMoKykKPj4gCj4+IGRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhp
Cj4+IGluZGV4IDUwNzJiYmIxMy4uN2YwOTI0OWIwIDEwMDY0NAo+PiAtLS0gYS9kb2NzL2dydWIu
dGV4aQo+PiArKysgYi9kb2NzL2dydWIudGV4aQo+IAo+IC0tPjgtLQo+IAo+PiArQG5vZGUgU2ln
bmluZyBhIGZpbGUgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUKPiBBIG5ldyBub2RlIGlzIGRl
Y2xhcmVkIGhlcmUsIHNvIHRoaXMgbm9kZSBoYXMgdG8gYmUgbGlzdGVkIGluIHRoZSBtZW51Cj4g
b2YgJ0BjaGFwdGVyIFNlY3VyaXR5Jy4gT3RoZXJ3aXNlLCAnbWFrZWluZm8nIGZhaWxlZCB3aXRo
IHRoZSBmb2xsb3dpbmcKPiBtZXNzYWdlczoKPiAKPiAuLi8uLi9kb2NzL2dydWIudGV4aTo5ODU2
OiB3YXJuaW5nOiBub2RlIGBTZWN1cml0eScgaXMgdXAgZm9yIGBTaWduaW5nIGEgZmlsZSB3aXRo
IGFuIGFwcGVuZGVkIHNpZ25hdHVyZScgaW4gc2VjdGlvbmluZyBidXQgbm90IGluIG1lbnUKPiAu
Li8uLi9kb2NzL2dydWIudGV4aTo4OTMzOiBub2RlIGBTZWN1cml0eScgbGFja3MgbWVudSBpdGVt
IGZvciBgU2lnbmluZyBhIGZpbGUgd2l0aCBhbiBhcHBlbmRlZCBzaWduYXR1cmUnIGRlc3BpdGUg
YmVpbmcgaXRzIFVwIHRhcmdldAoKVGhhbmtzIHlvdSBHYXJ5LiBGaXhlZCBpdCBvbiB2OC4KClRo
YW5rcywKU3VkaGFrYXIKPiAKPiBDaGVlcnMsCj4gCj4gR2FyeSBMaW4KPiAKPj4gK0BzZWN0aW9u
IFNpZ25pbmcgYSBmaWxlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJlCj4+ICtUaGUgWC41MDkg
Y2VydGlmaWNhdGUgKHB1YmxpYyBrZXkpIGZpbGUgYW5kIGhhc2ggZmlsZSAoYmluYXJ5L2NlcnRp
ZmljYXRlIGhhc2ggZmlsZSkKPj4gK2NhbiBiZSBzaWduZWQgd2l0aCBhIExpbnV4IGtlcm5lbCBt
b2R1bGUtc3R5bGUgYXBwZW5kZWQgc2lnbmF0dXJlLgo+PiArCj4+ICtUaGUgc2lnbmVyLmtleSBp
cyBwcml2YXRlIGtleSB1c2VkIGZvciBzaWduaW5nLCBzaWduZXIuZGVyIGlzIGNvcnJlc3BvbmRp
bmcKPj4gK3B1YmxpYyBrZXkgKGNlcnRpZmljYXRlKSB1c2VkIGZvciBzaWduYXR1cmUgdmVyaWZp
Y2F0aW9uLgo+PiArCj4+ICtAaXRlbWl6ZQo+PiArQGl0ZW0gU2lnbmluZyB0aGUgWC41MDkgY2Vy
dGlmaWNhdGUgZmlsZSB1c2luZyBAZmlsZXtzaWduLWZpbGV9Lgo+PiArVGhlIGtlcm5lbC5kZXIg
aXMgeW91ciBYLjUwOSBjZXJ0aWZpY2F0ZSBmaWxlLgo+PiArQGV4YW1wbGUKPj4gKwo+PiArc2ln
bi1maWxlIFNIQTI1NiBzaWduZXIua2V5IHNpZ25lci5kZXIga2VybmVsLmRlciBcCj4+ICsgIGtl
cm5lbC5kZXIuc2lnbmVkCj4+ICsKPj4gK0BlbmQgZXhhbXBsZQo+PiArQGl0ZW0gU2lnbmluZyB0
aGUgaGFzaCBmaWxlIHVzaW5nIEBmaWxle3NpZ24tZmlsZX0uCj4+ICtUaGUgYmluYXJ5X2hhc2gg
aXMgeW91ciBoYXNoIGZpbGUuCj4+ICtAZXhhbXBsZQo+PiArCj4+ICtzaWduLWZpbGUgU0hBMjU2
IHNpZ25lci5rZXkgc2lnbmVyLmRlciBiaW5hcnlfaGFzaCBcCj4+ICsgIGJpbmFyeV9oYXNoLnNp
Z25lZAo+PiArCj4+ICtAZW5kIGV4YW1wbGUKPj4gK0BlbmQgaXRlbWl6ZQo+PiArCj4+IEBub2Rl
IFBsYXRmb3JtIGxpbWl0YXRpb25zCj4+IEBjaGFwdGVyIFBsYXRmb3JtIGxpbWl0YXRpb25zCj4+
IAo+PiAtLSAKPj4gMi4zOS41IChBcHBsZSBHaXQtMTU0KQo+PiAKPj4gCj4+IF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4+IEdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0Cj4+IEdydWItZGV2ZWxAZ251Lm9yZwo+PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
