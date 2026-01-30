Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C648AD49C9D
	for <grub-devel@archiver.kernel.org>; Fri, 30 Jan 2026 10:39:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vllto-0004VR-V2; Fri, 30 Jan 2026 05:38:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vlltP-0004OP-RD
 for grub-devel@gnu.org; Fri, 30 Jan 2026 05:38:25 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vlltN-0006T9-UN
 for grub-devel@gnu.org; Fri, 30 Jan 2026 05:38:23 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60U1Rj7t024725;
 Fri, 30 Jan 2026 10:38:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=P+YHO7
 6yFySDVR4IKfofzemFmAjrvFWxTAAkx/JPvbM=; b=My/IiwWVyXUAyj46TIj6HB
 fT1tCUY4ehwhyIhrzAtnc8JxtSsYQVAP/+1zSqfksG7KJQniz2XLmoUI4/1Rrkqf
 HfDfYciNVc9VSIPcOLtFumwMq8cUmxKzVZk08RJrbPzQ6zeqqk3Ai+3ho/5P7JC2
 SkKZg5gHOhOBSLEg1FdgXg5fZvPsso7mqgPBtylc+Yj1ro/DCCKTwea53R0/obxE
 x+bOcYM0/ixXMpb6eLfE9KC74S8xhvBkLbuhnsGgfI5U2oxY+CqCn3qvWmNEfS5F
 dMdPIvxdmr43dnNrBAm5V/vm/wGIpUDB4JHKRVYb8ejsk8fdhVHR1x/c22yqxqRw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bvnrtwbrs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Jan 2026 10:38:14 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 60UAcEa0022778;
 Fri, 30 Jan 2026 10:38:14 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bvnrtwbrn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Jan 2026 10:38:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60U73g48019733;
 Fri, 30 Jan 2026 10:38:13 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4bw9dndu8f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 Jan 2026 10:38:13 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60UAcCQS22151768
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 30 Jan 2026 10:38:12 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6887858063;
 Fri, 30 Jan 2026 10:38:12 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 136595805A;
 Fri, 30 Jan 2026 10:38:12 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 30 Jan 2026 10:38:11 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 30 Jan 2026 16:08:11 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: =?UTF-8?Q?Michal_Such=C3=A1nek?= <msuchanek@suse.de>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>, The development of
 GRUB 2 <grub-devel@gnu.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Michael Chang <mchang@suse.com>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH v4] Mandatory install device check for PowerPC
In-Reply-To: <aXtBFzNZZHI9lQQV@kitsune.suse.cz>
References: <20260127134814.2312-1-avnish@linux.ibm.com>
 <CAEaD8JNudbWx=vrma-cZHOe_UB-vP7ewPhYdBg+W5TZQKX5CNg@mail.gmail.com>
 <aXtBFzNZZHI9lQQV@kitsune.suse.cz>
Message-ID: <ad8abf1d62cc7bb87a76c688e94465a2@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: TZF0NbGLrK3czjhqtYai-UqIM4W7Dh88
X-Authority-Analysis: v=2.4 cv=Uptu9uwB c=1 sm=1 tr=0 ts=697c8a16 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=CT84qMA5Iv633UHqPqUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 68z_nqOv848DtDsJKwjmZPS8RhsbYzJU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTMwMDA4MyBTYWx0ZWRfX9FCsTXjYZVao
 4QZ0adT4Mr0tkn0kgm/DzyNFi+Zc4oqb+GDDpdzvcoEFwwdzL1GSelEs0jai+qRAkFYK757jQ7M
 MwKTUMWFJtXJUpVkGuM2LmeDSuZnRVZNuiuN9oJmEPS4FNHf6Da2reCZOJV+8pdNqED2X+FZtNy
 2rywjXvsCi9boDYh260c7YEYhoYsoyBLSIf3a3coK+0pJ+dRcHytUH7E0eH4toZW8FkVqLj3Xt1
 aJeShnf+v5kszdFYYPsxKI4jJ53owln08o+e0/KFsBun2f69GDIpk1MNMwyh5cFr3rR+yE5/a80
 UZED4sx5Ct67GTf7DeDwftD3bQ8ll7VBG7lQr1vek3fpUb/hDTXPQipgZOArQ8p/k/sTb5Di2eK
 sgjCzTV0eu+lHeJDVNJWlfliwEkKWJxugXs+OX3sAA/B2UrcQmYq0jmn+IabLBuzSFD3aIHlm13
 U/p1XMPYLNLkS/NcvqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-01-30_01,2026-01-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 lowpriorityscore=0
 phishscore=0 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2601150000
 definitions=main-2601300083
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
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

T24gMjAyNi0wMS0yOSAxNjo0NCwgTWljaGFsIFN1Y2jDoW5layB3cm90ZToKPiBPbiBUaHUsIEph
biAyOSwgMjAyNiBhdCAxMjo1MjozMFBNICswMzAwLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmlu
ZW5rbyAKPiB3cm90ZToKPj4gSG93IGRvZXMgaXQgaGFuZGxlIFBQQyBtYWNzPyBUaGV5IGRvbid0
IHVzZSBpbnN0YWxsIGRldmljZQo+IAo+IEFzIGFscmVhZHkgY29tbWVudGVkIG9uIHYzIHRoaXMg
aXMgaW4gdGhlIGVsc2UgYnJhbmNoIG9mIHRoZSBQUEMgTWFjCj4gZGV0ZWN0aW9uIHdoaWNoIGlz
IG5vdCBjbGVhciBmcm9tIGhvdyB0aGUgcGF0Y2ggaXMgd3JpdHRlbi4KPiAKPiBJdCBjb3VsZCBi
ZSBiZXR0ZXIgaW4gdGhhdCByZWdhcmQgYnV0IHRoYXQgcGFydCBvZiBmZWVkYmFjayB3YXMKPiBy
ZWplY3RlZC4KCkhpIE1pY2hhbCwKClBsZWFzZSBkb24ndCBnZXQgbWUgd3JvbmcuIEkgZGlkbid0
IHJlamVjdCB5b3VyIGZlZWRiYWNrLiBKdXN0IHRoYXQgSSAKZmVsdCBpdCB3aWxsIGJlIGJldHRl
ciBpZiB3ZSBkbyB0aGlzIHdheS4gQnV0IGFmdGVyIG15IHJlcGx5LCBJIGhhdmVuJ3QgCmhlYXJk
IGZyb20geW91LiBZb3UgcmVwbGllZCB0byBpdCBhZnRlciBJIHNlbnQgdjQuIEkgaGF2ZSBzaGFy
ZWQgdGhlIAp3aG9sZSBjb2RlIGJsb2NrIHdoZXJlIEkgaGF2ZSBhZGRlZCBhbiBlbHNlIGNvbmRp
dGlvbiBpbiBteSBlYXJsaWVyIApyZXBseS4KCklmICJpZiAobWFjcHBjZGlyKSIgZXZhbHVhdGVz
IHRydWUgKHdoZXJlIEkgaGF2ZSBhZGRlZCBhbiBlbHNlKS4gdGhpcyAKbWVhbnMgaXQgaXMgaW5k
ZWVkIGEgTWFjIG1hY2hpbmUuIEFuZCBpbiB0aGlzICJpZiAobWFjcHBjZGlyKSIgYmxvY2ssIHdl
IApzZXQgImlzX3ByZXAgPSAwOyIuIFNvIGFkZGluZyBhbiBpZiBjb25kaXRpb24gYmFzZWQgb24g
ImlzX3ByZXAiIGFmdGVyIAp0aGlzICJpZiAobWFjcHBjZGlyKSIgcmF0aGVyIHRoYW4gYWRkaW5n
IG5ldyBlbHNlIGNvbmRpdGlvbi4gSSBmb3VuZCB0aGUgCmxhdHRlciBiZXR0ZXIsIGhhdmluZyBh
biBlbHNlIHJhdGhlciB0aGFuIGlmIHdpdGggImlzX3ByZXAgPSAwOyIuCgpCdXQgSSByZWFsbHkg
ZG9uJ3QgbWluZCBjaGFuZ2luZyB0aGUgd2F5IHlvdSBsaWtlIDopIFBsZWFzZSBsZXQgbWUga25v
dywgCkknbGwgY2hhbmdlIGl0IHY1LgpUaGFuayB5b3UhCgoKUmVnYXJkcywKQXZuaXNoIENob3Vo
YW4KCgo+IAo+IFRoYW5rcwo+IAo+IE1pY2hhbAo+IAo+PiAKPj4gUmVnYXJkcwo+PiBWbGFkaW1p
ciAncGhjb2RlcicgU2VyYmluZW5rbwo+PiAKPj4gTGUgbWFyLiAyNyBqYW52LiAyMDI2LCAxNjo0
OCwgQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPiBhCj4+IMOpY3JpdCA6Cj4+
IAo+PiA+IFRoaXMgcGF0Y2ggYWRkcyBhIGNoZWNrIG9uIGluc3RhbGxfZGV2aWNlIHdoaWxlIGlu
c3RhbGxpbmcgZ3J1YiBmb3IKPj4gPiBQb3dlclBDLgo+PiA+IElmIGluc3RhbGxfZGV2aWNlIGlz
IG5vdCBtZW50aW9uZWQgaW4gZ3J1YjItaW5zdGFsbCBhbmQgbWFjaGluZSBpcyBkZXRlY3RlZAo+
PiA+IGFzIFBvd2VyUEMsIHRoZSBlcnJvciB3aWxsIGJlIHRocm93biBhbmQgaXQgd2lsbCB0ZXJt
aW5hdGVzIHRoZQo+PiA+IGdydWIyLWluc3RhbGwKPj4gPiBvcGVyYXRpb24uIFJ1bm5pbmcgZ3J1
YjItaW5zdGFsbCBvbiBQb3dlclBDIHdpdGhvdXQgdGhlIGluc3RhbGxfZGV2aWNlIG1heQo+PiA+
IHJlc3VsdCBpbiBib290bGlzdCBjb3JydXB0aW9uLiBXaGVuIG5vIGluc3RhbGwgZGV2aWNlIGlz
IHNwZWNpZmllZCwgaXQKPj4gPiBhdHRlbXB0cwo+PiA+IHRvIGxvYWQgaW1hZ2VzIGZyb20gdGhl
IGZpbGVzeXN0ZW0sIHdoaWNoIGxlYWRzIHRvIG52cmFtIGJvb3RsaXN0Cj4+ID4gY29ycnVwdGlv
bi4KPj4gPiBUaGUgaWRlYSBpcyB0byBmYWlsIHRoZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNyZWF0
aW5nIHRoZSBpbnZhbGlkIGJvb3QKPj4gPiBlbnRyeS4KPj4gPgo+PiA+IFNpZ25lZC1vZmYtYnk6
IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KPj4gPiAtLS0KPj4gPiAgdXRp
bC9ncnViLWluc3RhbGwuYyB8IDEzICsrKysrKysrKysrKysKPj4gPiAgMSBmaWxlIGNoYW5nZWQs
IDEzIGluc2VydGlvbnMoKykKPj4gPgo+PiA+IGRpZmYgLS1naXQgYS91dGlsL2dydWItaW5zdGFs
bC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+PiA+IGluZGV4IDA2MDI0NjUuLmY3Mzg5YjMgMTAw
NjQ0Cj4+ID4gLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYwo+PiA+ICsrKyBiL3V0aWwvZ3J1Yi1p
bnN0YWxsLmMKPj4gPiBAQCAtMTI4OSw2ICsxMjg5LDE5IEBAIG1haW4gKGludCBhcmdjLCBjaGFy
ICphcmd2W10pCj4+ID4gICAgICAgICAgICAgICBpc19wcmVwID0gMDsKPj4gPiAgICAgICAgICAg
ICB9Cj4+ID4gICAgICAgICB9Cj4+ID4gKyNpZiBkZWZpbmVkKF9fcG93ZXJwY19fKQo+PiA+ICsg
ICAgIGVsc2UKPj4gPiArICAgICAgIHsKPj4gPiArICAgICAgICAgLyoKPj4gPiArICAgICAgICAg
ICogQXMgdGhlIG1hY2hpbmUgaGFzIGJlZW4gZGV0ZWN0ZWQgYXMgUG93ZXJQQyBhbmQgbm90IGEK
Pj4gPiBQb3dlck1hYy4gV2UgbmVlZCB0byBjaGVjawo+PiA+ICsgICAgICAgICAgKiB3aGV0aGVy
IHRoZSBpbnN0YWxsX2RldmljZSBoYXMgYmVlbiBtZW50aW9uZWQgd2hpbGUKPj4gPiBpbnN0YWxs
aW5nLiBJZiBubyBkZXZpY2UgaGFzIGJlZW4KPj4gPiArICAgICAgICAgICogbWVudGlvbmVkLCB3
ZSBuZWVkIHRvIGV4aXQgYW5kIG1hcmsgaXQgYXMgYW4gZXJyb3IgYXMgdGhlCj4+ID4gaW5zdGFs
bF9kZXZpY2UgaXMgcmVxdWlyZWQgZm9yCj4+ID4gKyAgICAgICAgICAqIFBvd2VyUEMgaW5zdGFs
bGF0aW9uLiBBbiBpbnN0YWxsYXRpb24gd2l0aCBubyBkZXZpY2UKPj4gPiBtZW50aW9uZWQgbWF5
IGxlYWQgdG8gY29ycnVwdGlvbnMuCj4+ID4gKyAgICAgICAgICAqLwo+PiA+ICsgICAgICAgICAg
aWYgKCFpbnN0YWxsX2RldmljZSkKPj4gPiArICAgICAgICAgICAgZ3J1Yl91dGlsX2Vycm9yICgi
JXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVjaWZpZWQsCj4+ID4gcmVxdWlyZWQgZm9y
IFBvd2VyUEMiKSk7Cj4+ID4gKyAgICAgICB9Cj4+ID4gKyNlbmRpZiAvKiBfX3Bvd2VycGNfXyAq
Lwo+PiA+ICAgICAgfQo+PiA+Cj4+ID4gICAgc2l6ZV90IG5kZXYgPSAwOwo+PiA+IC0tCj4+ID4g
Mi41MC4xIChBcHBsZSBHaXQtMTU1KQo+PiA+Cj4+ID4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
