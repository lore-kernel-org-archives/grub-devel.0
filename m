Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DBE67C27C79
	for <grub-devel@archiver.kernel.org>; Thu, 20 Jun 2024 10:41:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKFEc-0002No-SK; Thu, 20 Jun 2024 06:41:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1sKFEa-0002NW-JW; Thu, 20 Jun 2024 06:41:41 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1sKFEX-0005Uu-Ng; Thu, 20 Jun 2024 06:41:40 -0400
Received: from pps.filterd (m0353723.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45K8R6j4011996;
 Thu, 20 Jun 2024 09:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=date
 :from:to:cc:subject:in-reply-to:references:message-id
 :content-type:content-transfer-encoding:mime-version; s=pp1; bh=
 JRKPBr23abv3Mp+c/czftJbO+1T6drW9Cb5mepJSdEw=; b=aTHleGzPaFDCCj1b
 lFvH29PACCjnDuTKuoLcVthoNa8H/cVlw+0JFQfTBm4c3gw/IWWS7p676LRxXdw7
 hOuaYUqxFUHD3hc50XJ/tbzIzRlGLm4E3VhPINwg8ShAO8/xzzlT3B3uCwWhDOpN
 NLYl2zUiOc9GvZc/m4Ot38i2ta2lMRTAKaSnPtTja7VyvWVknyD/Qw8cg8uMKZGq
 dfgJ+64eIqE+rgi0OwYgl2YpNJGX6vRbsOjl66NdMvlgqKLNEDUg53ns7l7Lzplg
 f/KBI5SKsJ6qndri4/iahKPECEB1DW9Hxbrk78IF9RPFzwHCy9SCC/uAWyjSpKNy
 gUhgzA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3yvg2s8asd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Jun 2024 09:45:06 +0000 (GMT)
Received: from m0353723.ppops.net (m0353723.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 45K9j6C8011891;
 Thu, 20 Jun 2024 09:45:06 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3yvg2s8asc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Jun 2024 09:45:06 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 45K83ZEa023889; Thu, 20 Jun 2024 09:45:05 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ysp9qmr62-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 20 Jun 2024 09:45:05 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 45K9j0Uw38207808
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Thu, 20 Jun 2024 09:45:02 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 46E5658068;
 Thu, 20 Jun 2024 09:45:00 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EC50A5803F;
 Thu, 20 Jun 2024 09:44:59 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 20 Jun 2024 09:44:59 +0000 (GMT)
Date: Thu, 20 Jun 2024 15:14:59 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: phcoder@gmail.com
Cc: grub-devel-request@gnu.org, daniel.kiper@oracle.com, diegodo@br.ibm.com,
 brking@linux.ibm.com, meghanaprakash@in.ibm.com, grub-devel@gnu.org, Avnish
 Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v3 2/6] ieee1275/powerpc: enables device mapper discovery
In-Reply-To: <mailman.2999.1717752901.1278.grub-devel@gnu.org>
References: <mailman.2999.1717752901.1278.grub-devel@gnu.org>
Message-ID: <7373f34e49262a459a9efedac77f15b1@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: PXqJLpv0ubQoBCDAVPkv_m091Dfzkx66
X-Proofpoint-ORIG-GUID: BbzUG9lf5xf3nytxX-MMgWilaSgPx4PB
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-20_07,2024-06-19_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 mlxscore=0
 clxscore=1034 impostorscore=0 lowpriorityscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2405170001 definitions=main-2406200066
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

SGkgVmxhZGltaXIsCgpXZSBoYXZlIGltcGxlbWVudGVkIHRoaXMgY29kZSB0byBlbmFibGUgdGhl
IGllZWUxMjc1IGhpbnQgZm9yIGdydWIuIFdlIApoYWQgc2NlbmFyaW9zIChpbiBTTEVTKSBsaWtl
IHRoZSBkaXNrIGhhZCBQUmVQIHBhcnRpdGlvbiBmb2xsb3dlZCBieSBhbiAKTFZNIGFuZCwgaW5z
aWRlIHRoaXMgTFZNICwgdGhlIGJvb3QgcGFydGl0aW9uLiBTbywgd2UgaW1wbGVtZW50ZWQgdGhp
cyAKY29kZSB0byBtYWtlIGdydWIgYWJsZSB0byBnZW5lcmF0ZSB0aGUgaGludC4gV2l0aG91dCB0
aGlzIGNvZGUsIHdlIHdlcmUgCnVuYWJsZSB0byBmaW5kIHRoZSBoaW50IGZvciB0aGUgYm9vdCBw
cm9jZXNzLiBBbmQsIGluIHNvbWUgc2NlbmFyaW9zLCAKZHVlIHRoZSBhbW91bnQgb2YgZGlza3Mg
aW4gdGhlIG1hY2hpbmUsIHRoZSBwcm9jZXNzIGNvdWxkIHRha2UgYSBsb3QgdG8gCmZpbmlzaC4K
U2hhbGwgd2UgbGltaXQgdGhpcyBmdW5jdGlvbiBjYWxsIHNwZWNpZmljIHRvIFBvd2VyUEM/IFNv
bWV0aGluZyBsaWtlIAp0aGlzIGJlbG93OgoKI2lmZGVmIF9fcG93ZXJwY19fCiAgIHJlYWxuYW1l
ID0gZ2V0X3NsYXZlX2Zyb21fZG0gKG5hbWVfYnVmKTsKICAgaWYgKHJlYWxuYW1lKQogICAgIHsK
ICAgICAgIGZyZWUgKG5hbWVfYnVmKTsKICAgICAgIG5hbWVfYnVmID0gcmVhbG5hbWU7CiAgICAg
fQojZW5kaWYKClBsZWFzZSBzdWdnZXN0IHVzLgpUaGFuayB5b3Ugc28gbXVjaCEKClJlZ2FyZHMs
CkF2bmlzaCBDaG91aGFuCgoKT24gMjAyNC0wNi0wNyAxNTowNSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0
QGdudS5vcmcgd3JvdGU6Cj4gU2VuZCBHcnViLWRldmVsIG1haWxpbmcgbGlzdCBzdWJtaXNzaW9u
cyB0bwo+IAlncnViLWRldmVsQGdudS5vcmcKPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0KPiAKPiBNZXNzYWdlOiA0Cj4gRGF0ZTogRnJpLCA3IEp1biAyMDI0IDExOjM0OjQ1ICswMjAw
Cj4gRnJvbTogIlZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIiA8cGhjb2RlckBnbWFpbC5j
b20+Cj4gVG86IGF2bmlzaCA8YXZuaXNoQGltYXAubGludXguaWJtLmNvbT4KPiBDYzogVGhlIGRl
dmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+LCBEYW5pZWwgS2lwZXIK
PiAJPGRhbmllbC5raXBlckBvcmFjbGUuY29tPiwgYnJraW5nQGxpbnV4LmlibS5jb20sCj4gCW1l
Z2hhbmFwcmFrYXNoQGluLmlibS5jb20sIERpZWdvIERvbWluZ29zIDxkaWVnb2RvQGJyLmlibS5j
b20+Cj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MyAyLzZdIGllZWUxMjc1L3Bvd2VycGM6IGVuYWJs
ZXMgZGV2aWNlIG1hcHBlcgo+IAlkaXNjb3ZlcnkKPiBNZXNzYWdlLUlEOgo+IAk8Q0FFYUQ4Sk4x
QnVPWUN4U0VQMGRRVHY3Vk1MNnZ5Q05GZzN0U1VyTGlnYnJOOXVZN0FRQG1haWwuZ21haWwuY29t
Pgo+IENvbnRlbnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD0idXRmLTgiCj4gCj4gTGUgdmVu
LiA3IGp1aW4gMjAyNCwgMTA6MzQsIGF2bmlzaCA8YXZuaXNoQGltYXAubGludXguaWJtLmNvbT4g
YSDDqWNyaXQgCj4gOgo+IAo+PiBPbiAyMDI0LTA2LTA2IDIxOjA0LCBWbGFkaW1pciAncGhjb2Rl
cicgU2VyYmluZW5rbyB3cm90ZToKPj4gPiAyIHByb2JsZW1zOiAqIEhvdyBkb2VzIGRtIGRldmlj
ZSBlbmRzIHVwIG9uIG9mcGF0aG5hbWU/IEl0IHNob3VsZCBiZQo+PiA+IGhhbmRsZWQgYnkgZ3J1
YiBpbnRlcm5hbCBsb2dpYyBpbiBtb3N0IGNhc2VzIGFuZCBub3QgZW5kIHVwIGluCj4+ID4gb2Yt
c3BlY2lmaWMgcGF0aHMgKiBXaHkgbm90IHVzZSBleGlzdGluZyBkZXZtYXBwZXIgZnVuY3Rpb25z
IGFscmVhZHkKPj4gPiBwcmVzZW50IGluIGNvZGViYXNlPyBMZSBqZXUuIDYganVpbiAyMDI0LAo+
PiA+IAo+PiA+IDIgcHJvYmxlbXM6Cj4+ID4gKiBIb3cgZG9lcyBkbSBkZXZpY2UgZW5kcyB1cCBv
biBvZnBhdGhuYW1lPyBJdCBzaG91bGQgYmUgaGFuZGxlZCBieQo+PiA+IGdydWIgaW50ZXJuYWwg
bG9naWMgaW4gbW9zdCBjYXNlcyBhbmQgbm90IGVuZCB1cCBpbiBvZi1zcGVjaWZpYyBwYXRocwo+
PiA+ICogV2h5IG5vdCB1c2UgZXhpc3RpbmcgZGV2bWFwcGVyIGZ1bmN0aW9ucyBhbHJlYWR5IHBy
ZXNlbnQgaW4KPj4gPiBjb2RlYmFzZT8KPj4gPgo+PiAKPj4gSGkgVmxhZGltaXIsCj4+IFRoYW5r
IHlvdSBzbyBtdWNoIGZvciB5b3VyIHJlc3BvbnNlIQo+PiAKPj4gV2UgaGF2ZSBvYnNlcnZlZCB0
aGF0IHdoZW5ldmVyIHdlIGFyZSBkZWFsaW5nIHdpdGggdGhlIGRldmljZXMgbGlrZQo+PiAiL2Rl
di9kbS0qIiwgdGhlIG9mcGF0aCByZXR1cm5zIG51bGwuCj4+IAo+IEl0J3MgZXhwZWN0ZWQgYmVo
YXZpb3IKPiAKPj4gVG8gcmVzb2x2ZSB0aGlzLCBhcyBubyBzdWNoIHJlcXVpcmVkIGZ1bmN0aW9u
cyBoYXMgYmVlbiBpbXBsZW1lbnRlZCB0bwo+PiBoYW5kbGUgdGhpcyBraW5kIG9mIGNhc2UuIFdl
IGhhdmUgZG9uZSBjaGFuZ2VzIGJhc2VkIG9uIHRoZSAKPj4gcmVxdWlyZW1lbnQKPj4gdGhhdCB3
aWxsIGxvb2sgaW50byAvc3lzL2Jsb2NrL2RtLSogZGV2aWNlcyBhbmQgc2VhcmNoIHNsYXZlCj4+
IGRldmljZXMgcmVjdXJzaXZlbHkgaW5zaWRlIHNsYXZlcyBkaXJlY3RvcnkgdG8gZmluZCB0aGUg
cm9vdCBkaXNrLgo+IAo+IEluc3RhbGxpbmcgb24gZS5nLiBMVk0gaXMgaW52YWxpZC4gT25seSAz
IGNhc2VzIGNhbiB5b3VyIGFwcHJvYWNoIHdvcms6Cj4gMSkgbXVsdGlwYXRoCj4gMikgbWF5YmUg
UkFJRDEgYXMgd2VsbCBpbiBzb21lIGNhc2VzCj4gMykgaWYgb2Z3IGFzc2VtYmxlcyByYWlkIHNv
bWVob3cKPiBXaGljaCBvbmUgZG8geW91IGhhdmU/IFdlIG5lZWQgbW9yZSBkZXRhaWxzLgo+IFRo
aXMgcGF0Y2ggZW5hYmxlcyBpbnZhbGlkIGNvbmZpZ3MgbGlrZSBpbnN0YWxsaW5nIG9uIExWTQo+
IAo+PiAKPj4gUmVnYXJkcywKPj4gQXZuaXNoIENob3VoYW4KPj4gCj4+ID4gTGUgamV1LiA2IGp1
aW4gMjAyNCwgMTQ6NDAsIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4gYQo+
PiA+IMOpY3JpdCA6Cj4+ID4KPj4gPj4gVGhpcyBwYXRjaCBlbmFibGVzIHRoZSBkZXZpY2UgbWFw
cGVyIGRpc2NvdmVyeSBvbiBvZnBhdGguYy4KPj4gPj4gQ3VycmVudGx5LAo+PiA+PiB3aGVuIHdl
IGFyZSBkZWFsaW5nIHdpdGggYSBkZXZpY2UgbGlrZSAvZGV2L2RtLSogdGhlIG9mcGF0aCByZXR1
cm5zCj4+ID4+IG51bGwKPj4gPj4gc2luY2UgdGhlcmUgaXMgbm8gZnVuY3Rpb24gaW1wbGVtZW50
ZWQgdG8gaGFuZGxlIHRoaXMgY2FzZS4KPj4gPj4KPj4gPj4gVGhpcyBwYXRjaCBpbXBsZW1lbnRz
IGEgZnVuY3Rpb24gdGhhdCB3aWxsIGxvb2sgaW50byAvc3lzL2Jsb2NrL2RtLSoKPj4gPj4gZGV2
aWNlcyBhbmQgc2VhcmNoIHJlY3Vyc2l2ZWx5IGluc2lkZSBzbGF2ZXMgZGlyZWN0b3J5IHRvIGZp
bmQgdGhlCj4+ID4+IHJvb3QKPj4gPj4gZGlzay4KPj4gPj4KPj4gPj4gU2lnbmVkLW9mZi1ieTog
RGllZ28gRG9taW5nb3MgPGRpZWdvZG9AYnIuaWJtLmNvbT4KPj4gPj4gU2lnbmVkLW9mZi1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+PiA+PiAtLS0KPj4gPj4gZ3J1
Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jIHwgNjQKPj4gPj4gKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKystCj4+ID4+IDEgZmlsZSBjaGFuZ2VkLCA2MyBpbnNlcnRp
b25zKCspLCAxIGRlbGV0aW9uKC0pCj4+ID4+Cj4+ID4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
b3NkZXAvbGludXgvb2ZwYXRoLmMKPj4gPj4gYi9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRo
LmMKPj4gPj4gaW5kZXggMGY1ZDU0ZTlmMmQuLmNjODQ5ZDljOTRjIDEwMDY0NAo+PiA+PiAtLS0g
YS9ncnViLWNvcmUvb3NkZXAvbGludXgvb2ZwYXRoLmMKPj4gPj4gKysrIGIvZ3J1Yi1jb3JlL29z
ZGVwL2xpbnV4L29mcGF0aC5jCj4+ID4+IEBAIC0zNyw2ICszNyw3IEBACj4+ID4+ICNpbmNsdWRl
IDxmY250bC5oPgo+PiA+PiAjaW5jbHVkZSA8ZXJybm8uaD4KPj4gPj4gI2luY2x1ZGUgPGN0eXBl
Lmg+Cj4+ID4+ICsjaW5jbHVkZSA8ZGlyZW50Lmg+Cj4+ID4+Cj4+ID4+ICNpZmRlZiBfX3NwYXJj
X18KPj4gPj4gdHlwZWRlZiBlbnVtCj4+ID4+IEBAIC03NTUsMTMgKzc1Niw3NCBAQCBzdHJpcF90
cmFpbGluZ19kaWdpdHMgKGNvbnN0IGNoYXIgKnApCj4+ID4+IHJldHVybiBuZXc7Cj4+ID4+IH0K
Pj4gPj4KPj4gPj4gK3N0YXRpYyBjaGFyICoKPj4gPj4gK2dldF9zbGF2ZV9mcm9tX2RtIChjb25z
dCBjaGFyICogZGV2aWNlKQo+PiA+PiArewo+PiA+PiArICBjaGFyICpjdXJyX2RldmljZSwgKnRt
cDsKPj4gPj4gKyAgY2hhciAqZGlyZWN0b3J5Owo+PiA+PiArICBjaGFyICpyZXQgPSBOVUxMOwo+
PiA+PiArICBkaXJlY3RvcnkgPSBncnViX3N0cmR1cCAoZGV2aWNlKTsKPj4gPj4gKyAgdG1wID0g
Z2V0X2Jhc2VuYW1lIChkaXJlY3RvcnkpOwo+PiA+PiArICBjdXJyX2RldmljZSA9IGdydWJfc3Ry
ZHVwICh0bXApOwo+PiA+PiArICAqdG1wID0gJ1wwJzsKPj4gPj4gKwo+PiA+PiArICAvKiBSZWN1
cnNpdmVseSBjaGVjayBmb3Igc2xhdmVzIGRldmljZXMgc28gd2UgY2FuIGZpbmQgdGhlIHJvb3QK
Pj4gPj4gZGV2aWNlICovCj4+ID4+ICsgIHdoaWxlICgoY3Vycl9kZXZpY2VbMF0gPT0gJ2QnKSAm
JiAoY3Vycl9kZXZpY2VbMV0gPT0gJ20nKSAmJgo+PiA+PiAoY3Vycl9kZXZpY2VbMl0gPT0gJy0n
KSkKPj4gPj4gKyAgICB7Cj4+ID4+ICsgICAgICBESVIgKmRwOwo+PiA+PiArICAgICAgc3RydWN0
IGRpcmVudCAqZXA7Cj4+ID4+ICsgICAgICBjaGFyKiBkZXZpY2VfcGF0aDsKPj4gPj4gKyAgICAg
IGRldmljZV9wYXRoID0gZ3J1Yl94YXNwcmludGYgKCIvc3lzL2Jsb2NrLyVzL3NsYXZlcyIsCj4+
ID4+IGN1cnJfZGV2aWNlKTsKPj4gPj4gKyAgICAgIGRwID0gb3BlbmRpciAoZGV2aWNlX3BhdGgp
Owo+PiA+PiArCj4+ID4+ICsgICAgICBpZiAoZHAgIT0gTlVMTCkKPj4gPj4gKyAgICAgICAgewo+
PiA+PiArICAgICAgICAgIGVwID0gcmVhZGRpciAoZHApOwo+PiA+PiArCj4+ID4+ICsgICAgICAg
ICAgd2hpbGUgKGVwICE9IE5VTEwpCj4+ID4+ICsgICAgICAgICAgICB7Cj4+ID4+ICsgICAgICAg
ICAgICAgIC8qIGF2b2lkIHNvbWUgc3lzdGVtIGRpcmVjdG9yaWVzICovCj4+ID4+ICsgICAgICAg
ICAgICAgIGlmICghc3RyY21wKGVwLT5kX25hbWUsIi4iKSkKPj4gPj4gKyAgICAgICAgICAgICAg
ICBnb3RvIG5leHRfZGlyOwo+PiA+PiArICAgICAgICAgICAgICBpZiAoIXN0cmNtcChlcC0+ZF9u
YW1lLCIuLiIpKQo+PiA+PiArICAgICAgICAgICAgICAgIGdvdG8gbmV4dF9kaXI7Cj4+ID4+ICsK
Pj4gPj4gKyAgICAgICAgICAgICAgZnJlZSAoY3Vycl9kZXZpY2UpOwo+PiA+PiArICAgICAgICAg
ICAgICBmcmVlIChyZXQpOwo+PiA+PiArICAgICAgICAgICAgICBjdXJyX2RldmljZSA9IGdydWJf
c3RyZHVwIChlcC0+ZF9uYW1lKTsKPj4gPj4gKyAgICAgICAgICAgICAgcmV0ID0gZ3J1Yl94YXNw
cmludGYgKCIlcyVzIiwgZGlyZWN0b3J5LAo+PiA+PiBjdXJyX2RldmljZSk7Cj4+ID4+ICsgICAg
ICAgICAgICAgIGJyZWFrOwo+PiA+PiArCj4+ID4+ICsgICAgICAgICAgICAgIG5leHRfZGlyOgo+
PiA+PiArICAgICAgICAgICAgICBlcCA9IHJlYWRkaXIgKGRwKTsKPj4gPj4gKyAgICAgICAgICAg
ICAgY29udGludWU7Cj4+ID4+ICsgICAgICAgICAgICB9Cj4+ID4+ICsgICAgICAgICAgY2xvc2Vk
aXIgKGRwKTsKPj4gPj4gKyAgICAgICAgfQo+PiA+PiArICAgICAgZWxzZQo+PiA+PiArICAgICAg
ICBncnViX3V0aWxfd2FybiAoXygiY2Fubm90IG9wZW4gZGlyZWN0b3J5IGAlcyciKSwKPj4gPj4g
ZGV2aWNlX3BhdGgpOwo+PiA+PiArICAgICAgZnJlZSAoZGV2aWNlX3BhdGgpOwo+PiA+PiArICAg
IH0KPj4gPj4gKyAgZnJlZSAoZGlyZWN0b3J5KTsKPj4gPj4gKyAgZnJlZSAoY3Vycl9kZXZpY2Up
Owo+PiA+PiArCj4+ID4+ICsgIHJldHVybiByZXQ7Cj4+ID4+ICt9Cj4+ID4+ICsKPj4gPj4gY2hh
ciAqCj4+ID4+IGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAoY29uc3QgY2hhciAqc3lzX2Rl
dm5hbWUpCj4+ID4+IHsKPj4gPj4gLSAgY2hhciAqbmFtZV9idWYsICpkZXZpY2UsICpkZXZub2Rl
LCAqZGV2aWNlbm9kZSwgKm9mcGF0aDsKPj4gPj4gKyAgY2hhciAqbmFtZV9idWYsICpkZXZpY2Us
ICpkZXZub2RlLCAqZGV2aWNlbm9kZSwgKm9mcGF0aCwKPj4gPj4gKnJlYWxuYW1lOwo+PiA+Pgo+
PiA+PiBuYW1lX2J1ZiA9IHhyZWFscGF0aCAoc3lzX2Rldm5hbWUpOwo+PiA+Pgo+PiA+PiArICBy
ZWFsbmFtZSA9IGdldF9zbGF2ZV9mcm9tX2RtIChuYW1lX2J1Zik7Cj4+ID4+ICsgIGlmIChyZWFs
bmFtZSkKPj4gPj4gKyAgICB7Cj4+ID4+ICsgICAgICBmcmVlIChuYW1lX2J1Zik7Cj4+ID4+ICsg
ICAgICBuYW1lX2J1ZiA9IHJlYWxuYW1lOwo+PiA+PiArICAgIH0KPj4gPj4gKwo+PiA+PiBkZXZp
Y2UgPSBnZXRfYmFzZW5hbWUgKG5hbWVfYnVmKTsKPj4gPj4gZGV2bm9kZSA9IHN0cmlwX3RyYWls
aW5nX2RpZ2l0cyAobmFtZV9idWYpOwo+PiA+PiBkZXZpY2Vub2RlID0gc3RyaXBfdHJhaWxpbmdf
ZGlnaXRzIChkZXZpY2UpOwo+PiA+Pgo+PiA+PiBfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwo+PiA+PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+PiA+PiBH
cnViLWRldmVsQGdudS5vcmcKPj4gPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo+PiA+Cj4+ID4KPj4gPiBMaW5rczoKPj4gPiAtLS0tLS0KPj4gPiBb
MV0KPj4gPgo+PiBodHRwczovL3VzLXBoaXNoYWxhcm0tZXd0LnByb29mcG9pbnQuY29tL0VXVC92
MS9BZGhTMVJkLSEtWEZWSEhpWWZJNTB1bDlYRGdvRE1mNUhUR244M3hzUFBSNFhUOXdQem11OGVh
cm5OMEdnTG1HamdKMXdyWTBPRWVWQ0R0WVF2WnV5NTFCRXV3YkoyUTM2cmpncWhnRVROWFFMMThI
bjJRT2ZwRTZmMkg5WE9uOE1pY2k1JAo+PiAKPiAtLS0tLS0tLS0tLS0tLSBuZXh0IHBhcnQgLS0t
LS0tLS0tLS0tLS0KPiBBbiBIVE1MIGF0dGFjaG1lbnQgd2FzIHNjcnViYmVkLi4uCj4gVVJMOgo+
IDxodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvYXR0YWNobWVu
dHMvMjAyNDA2MDcvZDZkYjFjNzEvYXR0YWNobWVudC5odG0+Cj4gCj4gLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tCj4gCj4gU3ViamVjdDogRGlnZXN0IEZvb3Rlcgo+IAo+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4gCj4gCj4gLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tCj4gCj4gRW5kIG9mIEdydWItZGV2ZWwgRGlnZXN0LCBWb2wgMjQ0LCBJc3N1ZSAxMgo+
ICoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
