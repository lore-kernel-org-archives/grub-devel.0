Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 33B7BFD3760
	for <grub-devel@archiver.kernel.org>; Wed, 25 Feb 2026 13:47:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vvFEb-0007x9-Ek; Wed, 25 Feb 2026 08:47:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <venkat88@linux.ibm.com>)
 id 1vvDXZ-00067G-KA
 for grub-devel@gnu.org; Wed, 25 Feb 2026 06:58:53 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <venkat88@linux.ibm.com>)
 id 1vvDXX-0002Tz-KQ
 for grub-devel@gnu.org; Wed, 25 Feb 2026 06:58:53 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61OJ5Fxu2722347; Wed, 25 Feb 2026 11:58:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=/bvWQ/
 zL7EVAdiV+B6WawNVcEBmpa4OCxYEehPm04RI=; b=nG80rFvFgRQCWg2YukLN8N
 EVUGHKBxSBBYTgiy3lfa3NTuwulasW066TsdbUrh1SUAk/rcrhaOPYNImhMEHt4d
 iASyDtxFWFCFDxeaQ6jlWMA140kEroNrcDcvuuWKvPukKvheAu8xYApWORYkAIyS
 auynZ4xcGVLNGChDTwkDXgmvSL9ZzeD9J842rlzWt1lUinxBNZPk+eDjI9cxLQrF
 EBibRDyGhnBUTVdFW95AvR0BidkwuWdfwGzUUy9neh/stqorA69TuHh3abVAwZm7
 2F0xZ7/z8pi3w8PSJfX/hdrhVn9/6U1Jbb64FgQeR/Q01KWjxQnmB4aila38+gbg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf47203k3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 25 Feb 2026 11:58:48 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61P873ce001674;
 Wed, 25 Feb 2026 11:58:47 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4cfr1n559p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 25 Feb 2026 11:58:47 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61PBwjKo26214966
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 25 Feb 2026 11:58:46 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C6E0C58056;
 Wed, 25 Feb 2026 11:58:45 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6620358052;
 Wed, 25 Feb 2026 11:58:44 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.109.248.127])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 25 Feb 2026 11:58:44 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH v8 0/6] NVMeoFC support on Grub 
From: Venkat <venkat88@linux.ibm.com>
In-Reply-To: <20260223134411.90884-1-avnish@linux.ibm.com>
Date: Wed, 25 Feb 2026 17:28:31 +0530
Cc: brking@linux.ibm.com, mlewando@redhat.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <2713B519-5CF1-4BD0-A3CD-C61D403E6022@linux.ibm.com>
References: <20260223134411.90884-1-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: WNC0rh9FHMdGz7TTc9ek9lkDew827hfV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjI1MDExNCBTYWx0ZWRfXysiZ3PD+f4xP
 N1hRmlkaFrwRgDUjYoy+Ubwz5Ww9i5IAeAPwcDOE+V0S2NMctZERscQ+aG3TAd5JglW84Jb5qm9
 28uLWAGyFECtHNGuChzAgzhQdQJmMK61EA2SpMboXGCFvU7QPLeNAhhhVY6F9W+7k4UrKvPb9J2
 i3O243FZXSqcz2RxJg++f1CbRgbgjyDnGKU2jY7yEJvs7FQ1TSU/k7fbWh7H/5qs9RirSmFzGol
 guUI1jgrA/6VYdiybQjrtzyxhPkntKuqp1VUiumDD92TTdihx3gywsuEHsUJJJVmLOozGKvJ3Ry
 KK43b/kpKX0WwOUMT7JV/+4Ek3qQeEPLY+5AHYwcir55bR1UH32IkWw3KPAA/h34hzSBICDZD2w
 S6vqggP/7sGTbtYyTy7k4AHuyTeTizkXhw3CwfZEKfzrN38nWZK5OOFbiWg1oV2gEAxsQKK1SAi
 13J5z1fNrPyYCRvQJeg==
X-Authority-Analysis: v=2.4 cv=R7wO2NRX c=1 sm=1 tr=0 ts=699ee3f8 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=mDV3o1hIAAAA:8
 a=VnNF1IyMAAAA:8 a=Ve8YsjlD5z-WgBQrc4EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: WNC0rh9FHMdGz7TTc9ek9lkDew827hfV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-24_03,2026-02-23_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1011 impostorscore=0 phishscore=0 spamscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602250114
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=venkat88@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -11
X-Spam_score: -1.2
X-Spam_bar: -
X-Spam_report: (-1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.734, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.78,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 25 Feb 2026 08:47:19 -0500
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

VGVzdGVkIHRoaXMgcGF0Y2gsIGFuZCBpbnN0YWxsIGFuZCBib290IG9uIE5WTUYsIHdvcmsgZmlu
ZS4KCldpdGhvdXQgdGhpcyBwYXRjaDoKCmVycm9yOiAuLi8uLi9ncnViLWNvcmUva2Vybi9wb3dl
cnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmM6MjQ3OlBLUyBzdXBwb3J0CiBpcyB0aGVy
ZSBidXQgaXQgaGFzIHplcm8gb2JqZWN0cwouCmVycm9yOiAuLi8uLi9ncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9vcGVuZncuYzo0NDU6dW5zdXBwb3J0ZWQgdHlwZSBudm0tZSBmb3IgZGV2CmljZSAv
cGNpQDgwMDAwMDAyMDAwMDE1Mi9maWJyZS1jaGFubmVsQDAsMS9udm1lLW9mL2NvbnRyb2xsZXJA
NTAwNTA3NjgxMDE5MzY3NSxmCmZmZi4KZXJyb3I6IC4uLy4uL2dydWItY29yZS9rZXJuL2Rpc2su
YzoyNDA6ZGlzayBgaWVlZTEyNzUvL3BjaUA4MDAwMDAwMjAwMDAxNTIvZmlicmUKLWNoYW5uZWxA
MFwsMS9udm1lLW9mL2NvbnRyb2xsZXJANTAwNTA3NjgxMDE5MzY3NVwsZmZmZixtc2RvczInIG5v
dCBmb3VuZC4KRW50ZXJpbmcgcmVzY3VlIG1vZGUuLi4KZ3J1YiByZXNjdWU+CgpXaXRoIHRoaXMg
UGF0Y2g6Cgpudm1lMW4xICAgICAgICAgICAgICAgICAgICAgICAgMjU5OjEgICAgMCAgIDMwRyAg
MCBkaXNrIArilJzilIBudm1lMW4xcDEgICAgICAgICAgICAgICAgICAgIDI1OToyICAgIDAgICAg
NE0gIDAgcGFydCAK4pSc4pSAbnZtZTFuMXAyICAgICAgICAgICAgICAgICAgICAyNTk6NCAgICAw
ICAgIDFHICAwIHBhcnQgL2Jvb3QK4pSU4pSAbnZtZTFuMXAzICAgICAgICAgICAgICAgICAgICAy
NTk6NSAgICAwICAgMjlHICAwIHBhcnQgCiAg4pSc4pSAcmhlbF9sdGMtLWRlbjExLS1scDEzLXJv
b3QgMjUzOjAgICAgMCAgIDI2RyAgMCBsdm0gIC8KICDilJTilIByaGVsX2x0Yy0tZGVuMTEtLWxw
MTMtc3dhcCAyNTM6MSAgICAwICAgIDNHICAwIGx2bSAgW1NXQVBdCgogZGYgLWgKRmlsZXN5c3Rl
bSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFNpemUgIFVzZWQgQXZhaWwgVXNlJSBNb3Vu
dGVkIG9uCmRldnRtcGZzICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgMjVHICAgICAw
ICAgMjVHICAgMCUgL2Rldgp0bXBmcyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IDI1RyAgICAgMCAgIDI1RyAgIDAlIC9kZXYvc2htCnRtcGZzICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICA5LjhHICAgMTdNICA5LjhHICAgMSUgL3J1bgovZGV2L21hcHBlci9yaGVs
X2x0Yy0tZGVuMTEtLWxwMTMtcm9vdCAgIDI2RyAgMS45RyAgIDI1RyAgIDglIC8KL2Rldi9udm1l
MW4xcDIgICAgICAgICAgICAgICAgICAgICAgICAgIDk2ME0gIDQ1ME0gIDUxMU0gIDQ3JSAvYm9v
dAp0bXBmcyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgNC45RyAgICAgMCAgNC45
RyAgIDAlIC9ydW4vdXNlci8wCgoKVGVzdGVkLWJ5OiBWZW5rYXQgUmFvIEJhZ2Fsa290ZSA8dmVu
a2F0ODhAbGludXguaWJtLmNvbT4KClJlZ2FyZHMsClZlbmthdC4KCj4gT24gMjMgRmViIDIwMjYs
IGF0IDc6MTTigK9QTSwgQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPiB3cm90
ZToKPiAKPiBUaGlzIHBhdGNoIHNlcmllcyBhZGRzIHN1cHBvcnQgb2YgTlZNZW9GQyBhbmQgTlZN
ZSBNdWx0aXBhdGggc3BsaXR0ZXIgb24gZ3J1Yi4gSXQgY29uc2lzdHMgb2Ygc2l4Cj4gcGF0Y2hl
cy4KPiAKPiBQYXRjaCAxLzYgKDAwMDEtaWVlZTEyNzUtcG93ZXJwYy1pbXBsZW1lbnRzLWZpYnJl
LWNoYW5uZWwtZGlzY292ZXJ5LS5wYXRjaCk6Cj4gZ3J1Yi1vZnBhdGhuYW1lIGRvZXNuJ3Qgd29y
ayB3aXRoIGZpYnJlIGNoYW5uZWwgYmVjYXVzZSB0aGVyZSBpcyBubwo+IGZ1bmN0aW9uIGN1cnJl
bnRseSBpbXBsZW1lbnRlZCBmb3IgaXQuCj4gVGhpcyBwYXRjaCBlbmFibGVzIGl0IGJ5IHByaXZp
ZGluZyBhIGZ1bmN0aW9uIHRoYXQgbG9va3MgZm9yIHRoZSBwb3J0Cj4gbmFtZSwgYnVpbGRpbmcg
dGhlIGVudGlyZSBwYXRoIGZvciBPRiBkZXZpY2VzLgo+IAo+IFBhdGNoIDIvNigwMDAyLWllZWUx
Mjc1LWltcGxlbWVudC1GQ1AtbWV0aG9kcy1mb3ItV1dQTi1hbmQtTFVOcy5wYXRjaCk6Cj4gVGhp
cyBwYXRjaCBlbmFibGVzIHRoZSBmY3AtdGFyZ2V0cyBhbmQgZmNwLWx1bnMgbWV0aG9kcyB3aGlj
aCBhcmUKPiByZXNwb25zaWJsZSB0byBnZXQgV1dQTnMgYW5kIExVTnMgZm9yIGZpYnJlIGNoYW5u
ZWwgZGV2aWNlcy4KPiBUaG9zZSBtZXRob2RzIGFyZSBzcGVjaWFsbHkgbmVjZXNzYXJ5IGlmIHRo
ZSBib290IGRpcmVjdG9yeSBhbmQgZ3J1Ygo+IGluc3RhbGxhdGlvbiBhcmUgaW4gZGlmZmVyZW50
IEZDUCBkaXNrcywgYWxsb3dpbmcgdGhlIGRldl9pdGVyYXRlKCkKPiB0byBmaW5kIHRoZSBXV1BO
cyBhbmQgTFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51dWlkIHRvb2wuCj4gCj4gUGF0Y2gg
My82KDAwMDMtY2hhbmdlLXBhcnRpdGlvbi1wYXJzZXIucGF0Y2gpOgo+IFVzdWFsbHkgZ3J1YiB3
aWxsIHBhcnNlIHRoZSBQRlcgYXJndW1lbnRzIGJ5IHNlYXJjaGluZyBmb3IgdGhlIGZpcnN0IG9j
Y3VyZW5jZSBvZiB0aGUgY2hhcmFjdGVyICc6Jy4KPiBIb3dldmVyLCB3ZSBjYW4gaGF2ZSB0aGlz
IGNoYXIgbW9yZSB0aGFuIG9uY2Ugb24gTlFOLgo+IFRoaXMgcGF0Y2ggY2hhbmdlcyB0aGUgbG9n
aWMgdG8gZmluZCB0aGUgbGFzdCBvY2N1cmVuY2Ugb2YgdGhpcyBjaGFyIHNvIHdlIGNhbiBnZXQg
dGhlIHByb3BlciB2YWx1ZXMKPiBmb3IgTlZNZW9GQwo+IAo+IFBhdGNoIDQvNigwMDA0LWllZWUx
Mjc1LWFkZC1zdXBwb3J0LWZvci1OVk1lb0ZDLnBhdGNoKToKPiBUaGlzIHBhdGNoIGltcGxlbWVu
dHMgdGhlIGZ1bmN0aW9ucyB0byBzY2FuIGFuZCBkaXNjb3Zlcnkgb2YgTlZNZW9GQy4KPiAKPiBQ
YXRjaCA1LzYoMDAwNS1pZWVlMTI3NS1vZnBhdGgtZW5hYmxlLU5WTWVvRi1sb2dpY2FsLWRldmlj
ZS10cmFuc2xhLnBhdGNoKToKPiBUaGlzIHBhdGNoIGFkZCBjb2RlIHRvIGVuYWJsZSB0aGUgdHJh
bnNsYXRpb24gb2YgbG9naWNhbCBkZXZpY2VzIHRvIHRoZSBvZiBOVk1lb0ZDIHBhdGhzLgo+IAo+
IFBhdGNoIDYvNigwMDA2LWllZWUxMjc1LXN1cHBvcnQtYWRkZWQtZm9yLW11bHRpcGxlLW52bWUt
Ym9vdHBhdGhzLnBhdGNoKQo+IFRoaXMgcGF0Y2ggc2V0cyBtdXBsdGlwbGUgTlZNZSBib290LWRl
dmljZXMgZm9yIG1vcmUgcm9idXN0IGJvb3QuCj4gU2NlbmFyaW8gd2hlcmUgTlZNZSBtdWx0aXBh
dGhzIGFyZSBhdmFpbGFibGUsIGFsbCB0aGUgYXZhaWxhYmxlIGJvb3RwYXRocyAoTWF4IDUpCj4g
d2lsbCBiZSBhZGRlZCBhcyB0aGUgYm9vdC1kZXZpY2UuCj4gCj4gQXZuaXNoIENob3VoYW4gKDUp
Ogo+ICBpZWVlMTI3NTogaW1wbGVtZW50IEZDUCBtZXRob2RzIGZvciBXV1BOIGFuZCBMVU5zCj4g
IGllZWUxMjc1OiBjaGFuZ2UgdGhlIGxvZ2ljIG9mIGllZWUxMjc1X2dldF9kZXZhcmdzKCkKPiAg
aWVlZTEyNzU6IGFkZCBzdXBwb3J0IGZvciBOVk1lb0ZDCj4gIGllZWUxMjc1OiBvZnBhdGggZW5h
YmxlIE5WTWVvRiBsb2dpY2FsIGRldmljZSB0cmFuc2xhdGUKPiAgaWVlZTEyNzU6IHN1cHBvcnQg
YWRkZWQgZm9yIG11bHRpcGxlIG52bWUgYm9vdHBhdGhzCj4gCj4gRGllZ28gRG9taW5nb3MgKDEp
Ogo+ICBpZWVlMTI3NS9wb3dlcnBjOiBpbXBsZW1lbnRzIGZpYnJlIGNoYW5uZWwgZGlzY292ZXJ5
IGZvciBvZnBhdGhuYW1lCj4gCj4gZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgCj4g
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvb3BlbmZ3LmMgCj4gZ3J1Yi1jb3JlL29zZGVwL2xpbnV4
L29mcGF0aC5jCj4gZ3J1Yi1jb3JlL29zZGVwL3VuaXgvcGxhdGZvcm0uYyAgIAo+IGluY2x1ZGUv
Z3J1Yi91dGlsL29mcGF0aC5oCj4gaW5jbHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oICAgICAgIAo+
IDYgZmlsZXMgY2hhbmdlZAo+IAo+IC0tIAo+IDIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKPiAKPiAK
PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
