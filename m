Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 47C54CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 13:13:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4J7J-0004yO-6r; Thu, 02 Oct 2025 09:13:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4J7F-0004xq-K9
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:13:01 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1v4J75-00042W-K9
 for grub-devel@gnu.org; Thu, 02 Oct 2025 09:13:01 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 592DC5QK011317;
 Thu, 2 Oct 2025 13:12:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=3stU28
 8n3426NAHesoIwbkgL5Vo9Ji0uUHQugz20dQM=; b=tgR0V0LOcJ0k8EHAzPsHvS
 ytH2yRFQzKy0ifIeU3cSv075vI/2bAJ29uITAGnS0vfIB36ljgR2oD+5B7vWruya
 P6zyuq8HROiOsPN+8duUHAnkNMa6bTw0mBz0t20g89qbDlrycpJeleD7Dq99uo0V
 mh0WtCnJUyAPn4RX6eP1rQ9m71CFNE3ZF9CTIiLIhfjCDr9ixviYpGI4bGkWt98+
 ufNs5M2oIT4wI7rZj1757lm9ZKKyR5Qdy9xiaewiREMcFAPdUYv1f7khJtpzLNyg
 s8W2bFYUTEobP2MZxiuBvRBDhy2EHnwWxkh+0eyUWlTJEvNClTvPeNg/ThEI5JDA
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 49e6bhvnb4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:12:42 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5928gFEW007293;
 Thu, 2 Oct 2025 13:12:42 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 49eurk6099-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 02 Oct 2025 13:12:42 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 592DCet727525878
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 2 Oct 2025 13:12:40 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4972258068;
 Thu,  2 Oct 2025 13:12:40 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 756E558061;
 Thu,  2 Oct 2025 13:12:39 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  2 Oct 2025 13:12:39 +0000 (GMT)
Message-ID: <2b4e531f-e06d-4cb7-8ff5-55ec3317f66a@linux.ibm.com>
Date: Thu, 2 Oct 2025 09:12:39 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 06/20] appended signatures: Parse ASN1 node
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, avnish@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20251002123118.29276-1-sudhakar@linux.ibm.com>
 <20251002123118.29276-7-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20251002123118.29276-7-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Se/6t/Ru c=1 sm=1 tr=0 ts=68de7a4a cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=x6icFKpwvdMA:10 a=mDV3o1hIAAAA:8 a=JuTF4qcAAAAA:8
 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=5c6eYVSvmHhPZukVOHsA:9 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTI3MDAxMCBTYWx0ZWRfXyknQHor/HScW
 se6lhePOrGzk3/R1DMfLoBLkk4XtxT2/KUwmWmlDvGU8jMVzHbto65ahwYkP+EKilCWLI41xS0b
 Iix6shgbLBqvAZ2Qop9Z9w2DWzVTyw30ms0Yu/jJT1Xi5Wdw42zOMchbf+mdg7NjrybH/+t+YE9
 tTiJtN1OJH4HQmSnaX0tBAKTjFAEBBwE5fRsFgNh+SF9s2e7M+wTpj3OR8X50du/ydyVAkNogwh
 xyleqlB9YGE/HQHlp+gcPek7UTuWvGnHKZA/z3m/T8lAjGeOduPIXozNqgm6Y+pSZJLk+sFzgIY
 4QwJQ8NNuSRuGo37f7uiQIRu4pMneUEI+5OKJXchXdUGWBF8aWy+BBgeyUBxDOqQYZ6+BG00aDx
 JrfQafaSWKWmzfwQtxuPNm3XVV+A5Q==
X-Proofpoint-GUID: VlHeyfmkXcamOixfx060OOdcKcdQ8Fkr
X-Proofpoint-ORIG-GUID: VlHeyfmkXcamOixfx060OOdcKcdQ8Fkr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-10-02_05,2025-10-02_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2509150000 definitions=main-2509270010
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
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

CgpPbiAxMC8yLzI1IDg6MzAgQU0sIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiBUaGlzIGNv
ZGUgYWxsb3dzIHVzIHRvIHBhcnNlIEFTTjEgbm9kZSBhbmQgYWxsb2NhdGluZyBtZW1vcnkgdG8g
c3RvcmUgaXQuCj4gSXQgd2lsbCB3b3JrIGZvciBhbnl0aGluZyB3aGVyZSB0aGUgc2l6ZSBsaWJ0
YXNuMSByZXR1cm5zIGlzIHJpZ2h0Ogo+ICAgLSBJbnRlZ2Vycwo+ICAgLSBPY3RldCBzdHJpbmdz
Cj4gICAtIERFUiBlbmNvZGluZyBvZiBvdGhlciBzdHJ1Y3R1cmVzCj4gCj4gSXQgd2lsbCBfbm90
XyB3b3JrIGZvciB0aGluZ3Mgd2hlcmUgbGlidGFzbjEgc2l6ZSByZXF1aXJlcyBhZGp1c3RtZW50
Ogo+ICAgLSBTdHJpbmdzIHRoYXQgcmVxdWlyZSBhbiBleHRyYSBOVUxMIGJ5dGUgYXQgdGhlIGVu
ZAo+ICAgLSBCaXQgc3RyaW5ncyBiZWNhdXNlIGxpYnRhc24xIHJldHVybnMgdGhlIGxlbmd0aCBp
biBiaXRzLCBub3QgYnl0ZXMuCj4gCj4gSWYgdGhlIGZ1bmN0aW9uIHJldHVybnMgYSBub24tTlVM
TCB2YWx1ZSwgdGhlIGNhbGxlciBtdXN0IGZyZWUgaXQuCj4gCj4gU2lnbmVkLW9mZi1ieTogRGFu
aWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3Vw
cHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBBdm5pc2ggQ2hv
dWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gLS0tCj4gICBncnViLWNvcmUvY29tbWFuZHMvYXBw
ZW5kZWRzaWcvYXBwZW5kZWRzaWcuaCB8IDQ0ICsrKysrKysrKwo+ICAgZ3J1Yi1jb3JlL2NvbW1h
bmRzL2FwcGVuZGVkc2lnL2FzbjF1dGlsLmMgICAgfCA5OSArKysrKysrKysrKysrKysrKysrKwo+
ICAgMiBmaWxlcyBjaGFuZ2VkLCAxNDMgaW5zZXJ0aW9ucygrKQo+ICAgY3JlYXRlIG1vZGUgMTAw
NjQ0IGdydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5oCj4gICBjcmVh
dGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FzbjF1dGlsLmMK
PiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVk
c2lnLmggYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuaAo+IG5l
dyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwLi42MDFkNjE2NGYKPiAtLS0gL2Rl
di9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmgKPiBAQCAtMCwwICsxLDQ0IEBACj4gKy8qCj4gKyAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmll
ZCBCb290bG9hZGVyCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMjAsIDIwMjIgRnJlZSBTb2Z0d2Fy
ZSBGb3VuZGF0aW9uLCBJbmMuCj4gKyAqICBDb3B5cmlnaHQgKEMpIDIwMjAsIDIwMjIsIDIwMjUg
SUJNIENvcnBvcmF0aW9uCj4gKyAqCj4gKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBj
YW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKPiArICogIGl0IHVuZGVyIHRoZSB0ZXJt
cyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gKyAq
ICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBM
aWNlbnNlLCBvcgo+ICsgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiAr
ICoKPiArICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJl
IHVzZWZ1bCwKPiArICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRo
ZSBpbXBsaWVkIHdhcnJhbnR5IG9mCj4gKyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBG
T1IgQSBQQVJUSUNVTEFSIFBVUlBPU0UuICBTZWUgdGhlCj4gKyAqICBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgo+ICsgKgo+ICsgKiAgWW91IHNob3VsZCBoYXZl
IHJlY2VpdmVkIGEgY29weSBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiArICog
IGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5z
ZXMvPi4KPiArICovCj4gKwo+ICsjaW5jbHVkZSA8bGlidGFzbjEuaD4KPiArCj4gK2V4dGVybiBh
c24xX25vZGUgZ3J1Yl9nbnV0bHNfZ251dGxzX2FzbjsKPiArZXh0ZXJuIGFzbjFfbm9kZSBncnVi
X2dudXRsc19wa2l4X2FzbjsKPiArCj4gKy8qIERvIGxpYnRhc24xIGluaXQuICovCj4gK2V4dGVy
biBpbnQKPiArZ3J1Yl9hc24xX2luaXQgKHZvaWQpOwo+ICsKPiArLyoKPiArICogUmVhZCBhIHZh
bHVlIGZyb20gYW4gQVNOMSBub2RlLCBhbGxvY2F0aW5nIG1lbW9yeSB0byBzdG9yZSBpdC4gSXQg
d2lsbCB3b3JrCj4gKyAqIGZvciBhbnl0aGluZyB3aGVyZSB0aGUgc2l6ZSBsaWJ0YXNuMSByZXR1
cm5zIGlzIHJpZ2h0Ogo+ICsgKiAgLSBJbnRlZ2Vycwo+ICsgKiAgLSBPY3RldCBzdHJpbmdzCj4g
KyAqICAtIERFUiBlbmNvZGluZyBvZiBvdGhlciBzdHJ1Y3R1cmVzCj4gKyAqCj4gKyAqIEl0IHdp
bGwgX25vdF8gd29yayBmb3IgdGhpbmdzIHdoZXJlIGxpYnRhc24xIHNpemUgcmVxdWlyZXMgYWRq
dXN0bWVudDoKPiArICogIC0gU3RyaW5ncyB0aGF0IHJlcXVpcmUgYW4gZXh0cmEgbnVsbCBieXRl
IGF0IHRoZSBlbmQKPiArICogIC0gQml0IHN0cmluZ3MgYmVjYXVzZSBsaWJ0YXNuMSByZXR1cm5z
IHRoZSBsZW5ndGggaW4gYml0cywgbm90IGJ5dGVzLgo+ICsgKgo+ICsgKiBJZiB0aGUgZnVuY3Rp
b24gcmV0dXJucyBhIG5vbi1OVUxMIHZhbHVlLCB0aGUgY2FsbGVyIG11c3QgZnJlZSBpdC4KPiAr
ICovCj4gK2V4dGVybiB2b2lkICoKPiArZ3J1Yl9hc24xX2FsbG9jYXRlX2FuZF9yZWFkIChhc24x
X25vZGUgbm9kZSwgY29uc3QgY2hhciAqbmFtZSwgY29uc3QgY2hhciAqZnJpZW5kbHlfbmFtZSwK
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncnViX2ludDMyX3QgKmNvbnRlbnRfc2l6
ZSk7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hc24xdXRp
bC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FzbjF1dGlsLmMKPiBuZXcgZmls
ZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMC4uOWRkNzg5OGVhCj4gLS0tIC9kZXYvbnVs
bAo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hc24xdXRpbC5jCj4gQEAg
LTAsMCArMSw5OSBAQAo+ICsvKgo+ICsgKiAgR1JVQiAgLS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxv
YWRlcgo+ICsgKiAgQ29weXJpZ2h0IChDKSAyMDIwLCAyMDIyIEZyZWUgU29mdHdhcmUgRm91bmRh
dGlvbiwgSW5jLgo+ICsgKiAgQ29weXJpZ2h0IChDKSAyMDIwLCAyMDIyLCAyMDI1IElCTSBDb3Jw
b3JhdGlvbgo+ICsgKgo+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5Cj4gKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhl
IEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+ICsgKiAgdGhlIEZy
ZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwg
b3IKPiArICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4gKyAqCj4gKyAq
ICBHUlVCIGlzIGRpc3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWws
Cj4gKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGll
ZCB3YXJyYW50eSBvZgo+ICsgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFS
VElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQo+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vu
c2UgZm9yIG1vcmUgZGV0YWlscy4KPiArICoKPiArICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZl
ZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCj4gKyAqICBhbG9uZyB3
aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4g
KyAqLwo+ICsKPiArI2luY2x1ZGUgPGxpYnRhc24xLmg+Cj4gKyNpbmNsdWRlIDxncnViL3R5cGVz
Lmg+Cj4gKyNpbmNsdWRlIDxncnViL2Vyci5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9tbS5oPgo+ICsj
aW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD4KPiArI2luY2x1ZGUgPGdydWIvbWlzYy5oPgo+ICsjaW5j
bHVkZSA8Z3J1Yi9nY3J5cHQvZ2NyeXB0Lmg+Cj4gKwo+ICsjaW5jbHVkZSAiYXBwZW5kZWRzaWcu
aCIKPiArCj4gK2FzbjFfbm9kZSBncnViX2dudXRsc19nbnV0bHNfYXNuID0gTlVMTDsKPiArYXNu
MV9ub2RlIGdydWJfZ251dGxzX3BraXhfYXNuID0gTlVMTDsKPiArCj4gK2V4dGVybiBjb25zdCBh
c24xX3N0YXRpY19ub2RlIGdydWJfZ251dGxzX2FzbjFfdGFiW107Cj4gK2V4dGVybiBjb25zdCBh
c24xX3N0YXRpY19ub2RlIGdydWJfcGtpeF9hc24xX3RhYltdOwo+ICsKPiArLyoKPiArICogUmVh
ZCBhIHZhbHVlIGZyb20gYW4gQVNOMSBub2RlLCBhbGxvY2F0aW5nIG1lbW9yeSB0byBzdG9yZSBp
dC4gSXQgd2lsbCB3b3JrCj4gKyAqIGZvciBhbnl0aGluZyB3aGVyZSB0aGUgc2l6ZSBsaWJ0YXNu
MSByZXR1cm5zIGlzIHJpZ2h0Ogo+ICsgKiAgLSBJbnRlZ2Vycwo+ICsgKiAgLSBPY3RldCBzdHJp
bmdzCj4gKyAqICAtIERFUiBlbmNvZGluZyBvZiBvdGhlciBzdHJ1Y3R1cmVzCj4gKyAqCj4gKyAq
IEl0IHdpbGwgX25vdF8gd29yayBmb3IgdGhpbmdzIHdoZXJlIGxpYnRhc24xIHNpemUgcmVxdWly
ZXMgYWRqdXN0bWVudDoKPiArICogIC0gU3RyaW5ncyB0aGF0IHJlcXVpcmUgYW4gZXh0cmEgTlVM
TCBieXRlIGF0IHRoZSBlbmQKPiArICogIC0gQml0IHN0cmluZ3MgYmVjYXVzZSBsaWJ0YXNuMSBy
ZXR1cm5zIHRoZSBsZW5ndGggaW4gYml0cywgbm90IGJ5dGVzLgo+ICsgKgo+ICsgKiBJZiB0aGUg
ZnVuY3Rpb24gcmV0dXJucyBhIG5vbi1OVUxMIHZhbHVlLCB0aGUgY2FsbGVyIG11c3QgZnJlZSBp
dC4KPiArICovCj4gK3ZvaWQgKgo+ICtncnViX2FzbjFfYWxsb2NhdGVfYW5kX3JlYWQgKGFzbjFf
bm9kZSBub2RlLCBjb25zdCBjaGFyICpuYW1lLCBjb25zdCBjaGFyICpmcmllbmRseV9uYW1lLAo+
ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfaW50MzJfdCAqY29udGVudF9zaXpl
KQo+ICt7Cj4gKyAgZ3J1Yl9pbnQzMl90IHJlc3VsdDsKPiArICBncnViX3VpbnQ4X3QgKnRtcHN0
ciA9IE5VTEw7Cj4gKyAgZ3J1Yl9pbnQzMl90IHRtcHN0cl9zaXplID0gMDsKPiArCj4gKyAgcmVz
dWx0ID0gYXNuMV9yZWFkX3ZhbHVlIChub2RlLCBuYW1lLCBOVUxMLCAmdG1wc3RyX3NpemUpOwo+
ICsgIGlmIChyZXN1bHQgIT0gQVNOMV9NRU1fRVJST1IpCj4gKyAgICB7Cj4gKyAgICAgIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJyZWFkaW5nIHNpemUgb2YgJXMgZGlkIG5v
dCByZXR1cm4gZXhwZWN0ZWQgc3RhdHVzOiAlcyIsCj4gKyAgICAgICAgICAgICAgICAgIGZyaWVu
ZGx5X25hbWUsIGFzbjFfc3RyZXJyb3IgKHJlc3VsdCkpIDsKPiArICAgICAgcmV0dXJuIE5VTEw7
Cj4gKyAgICB9Cj4gKwo+ICsgIHRtcHN0ciA9IGdydWJfbWFsbG9jICh0bXBzdHJfc2l6ZSk7Cj4g
KyAgaWYgKHRtcHN0ciA9PSBOVUxMKQo+ICsgICAgewo+ICsgICAgICBncnViX2Vycm9yIChHUlVC
X0VSUl9PVVRfT0ZfTUVNT1JZLCAiY291bGQgbm90IGFsbG9jYXRlIG1lbW9yeSB0byBzdG9yZSAl
cyIsCj4gKyAgICAgICAgICAgICAgICAgIGZyaWVuZGx5X25hbWUpIDsKPiArICAgICAgcmV0dXJu
IE5VTEw7Cj4gKyAgICB9Cj4gKwo+ICsgIHJlc3VsdCA9IGFzbjFfcmVhZF92YWx1ZSAobm9kZSwg
bmFtZSwgdG1wc3RyLCAmdG1wc3RyX3NpemUpOwo+ICsgIGlmIChyZXN1bHQgIT0gQVNOMV9TVUND
RVNTKQo+ICsgICAgewo+ICsgICAgICBncnViX2ZyZWUgKHRtcHN0cik7Cj4gKyAgICAgIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9GSUxFX1RZUEUsICJlcnJvciByZWFkaW5nICVzOiAlcyIsIGZy
aWVuZGx5X25hbWUsCj4gKyAgICAgICAgICAgICAgICAgIGFzbjFfc3RyZXJyb3IgKHJlc3VsdCkp
IDsKPiArICAgICAgcmV0dXJuIE5VTEw7Cj4gKyAgICB9Cj4gKwo+ICsgICpjb250ZW50X3NpemUg
PSB0bXBzdHJfc2l6ZTsKPiArCj4gKyAgcmV0dXJuIHRtcHN0cjsKPiArfQo+ICsKPiAraW50Cj4g
K2dydWJfYXNuMV9pbml0ICh2b2lkKQo+ICt7Cj4gKyAgaW50IHJlczsKPiArCj4gKyAgcmVzID0g
YXNuMV9hcnJheTJ0cmVlIChncnViX2dudXRsc19hc24xX3RhYiwgJmdydWJfZ251dGxzX2dudXRs
c19hc24sIE5VTEwpOwo+ICsgIGlmIChyZXMgIT0gQVNOMV9TVUNDRVNTKQo+ICsgICAgcmV0dXJu
IHJlczsKPiArCj4gKyAgcmVzID0gYXNuMV9hcnJheTJ0cmVlIChncnViX3BraXhfYXNuMV90YWIs
ICZncnViX2dudXRsc19wa2l4X2FzbiwgTlVMTCk7Cj4gKwo+ICsgIHJldHVybiByZXM7Cj4gK30K
ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
