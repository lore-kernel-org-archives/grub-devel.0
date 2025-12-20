Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E4350E668B8
	for <grub-devel@archiver.kernel.org>; Sat, 20 Dec 2025 17:11:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vX0Tr-0000Qy-8I; Sat, 20 Dec 2025 12:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vX0Tp-0000Qo-6E
 for grub-devel@gnu.org; Sat, 20 Dec 2025 12:10:57 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vX0Tn-00048K-Ic
 for grub-devel@gnu.org; Sat, 20 Dec 2025 12:10:56 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BK2xstW008659;
 Sat, 20 Dec 2025 17:10:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=rjX045
 B8XH/C2BErw9/8J5Zzwy+4qEwBQ2+Jn1LRcY4=; b=gGiURlqVASn0dADFyJC/2O
 l+oOtiHNyWL8REMnhQPlKQ02NPzCGGLxrB3zwqd5Y0xdoC5waNO8kE6PvDx1jxD+
 UqAPY2sg/y9BDesPpbqV4o2q2vIuUfvUAXw6WJIriCHIte9dSFIuIcpwS8auiWlt
 l7kbgmVmwtxXHeGcSFr51YlbGy4DJwmUpd7/85P81KOGChxJtUEoZHEnIOHpzWUM
 YAhvtvhFnakma08Dlw4XM66NQ2xiTJrrnL+nuPJyekK5o9n8zy4Emuo3CvjMJPfd
 PqOjFtwsnbhu+vpmA7cd4p09cUr/MCj2kepJplEyONeSsbr/mUbUKwryuSX8okZA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b5kfpss9y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 20 Dec 2025 17:10:53 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BKEb9ON006137;
 Sat, 20 Dec 2025 17:10:52 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4b4qvqs44m-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 20 Dec 2025 17:10:52 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BKHAmg746268908
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 20 Dec 2025 17:10:48 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 04F3520049;
 Sat, 20 Dec 2025 17:10:48 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2E6A620040;
 Sat, 20 Dec 2025 17:10:47 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.21.142])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sat, 20 Dec 2025 17:10:46 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] appendedsig: Fix grub-mkimage with an unaligned appended
 signature size
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251220134738.hs4bzvjtri7byio7@tomti.i.net-space.pl>
Date: Sat, 20 Dec 2025 22:40:35 +0530
Cc: grub-devel@gnu.org, sridharm@linux.ibm.com, ssrish@linux.ibm.com
Message-Id: <5301F063-3223-4AA9-878B-B63F7FE1DB20@linux.ibm.com>
References: <20251203143036.30898-1-sudhakar@linux.ibm.com>
 <20251220134738.hs4bzvjtri7byio7@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=carfb3DM c=1 sm=1 tr=0 ts=6946d89d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=HyhSged0LRuixNWtYYEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 99-oR34RwqN43rVFWvYl6iChmp-zsJO2
X-Proofpoint-GUID: 99-oR34RwqN43rVFWvYl6iChmp-zsJO2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjIwMDE0NiBTYWx0ZWRfX7dO3+fioRfLr
 pkZ1z7XkL77nOM7x9Dc/p/ZioedjHucbNkVNRlvshLdDI5bNW7NakcfGENhYgOliA69nOWayies
 HTDt9wU9ptiKSSmVtwhCM7Z5ejkE2KXYc6YeAurZEjQz87uondGgAxMuCozvms34WP2hpJN5XyJ
 rnO6+Xw8vNpHNtJSws0wkieTmk7CpjLKRVmBlFoEs8Kufqbt1c8N6vxcSpL/Z3VoHsQQIB37nhE
 ldJGT9vgdKRFLcJiZgdzgMwx98pBQS6olPKa8Zb4x90O9oVRYpuhiE28abPzRpKqFCtdDwpdlAi
 9Vhw1zJT+cYpDUyPWUyzScNv+MGt/XCZkDGVv9K4yfLYKoI5EICZ2sovvRsNHsAfn+bPgvsB7Il
 0B0asqj+Agw0WrpcWH30cpYagWV1LX8tU5Rz/ibSXfgj16j8zamQStt6QZfDZp5IGLv7QJjcKdF
 8Q5v/IYc3OuehqoSb3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-20_03,2025-12-19_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 suspectscore=0 spamscore=0 clxscore=1015
 malwarescore=0 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512200146
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDIwIERlYyAyMDI1LCBhdCA3OjE34oCvUE0sIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4gCj4gT24gV2VkLCBEZWMgMDMsIDIwMjUgYXQgMDg6MDA6MzZQ
TSArMDUzMCwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+PiBUaGUgZ3J1Yi1ta2ltYWdlIGRv
ZXMgbm90IGFkZCB6ZXJvIHBhZGRpbmcgd2hlbiBjcmVhdGluZyBjb3JlLmVsZiB3aXRoIGFuCj4+
IGFwcGVuZGVkIHNpZ25hdHVyZSBzaXplIHRoYXQgaXMgbm90IGFsaWduZWQgdG8gYSBtdWx0aXBs
ZSBvZiA0IGJ5dGVzLgo+PiBGaXJtd2FyZSBpcyB1bmFibGUgdG8gcmVhZCB0aGUgbWFnaWMgc3Ry
aW5nICJ+TW9kdWxlIHNpZ25hdHVyZSBhcHBlbmRlZH4iCj4+IGZyb20gY29yZS5lbGYuCj4+IAo+
PiBUbyBmaXggdGhpcywgcm91bmQgYW4gYXBwZW5kZWQgc2lnbmF0dXJlIHNpemUgKyBhcHBlbmRl
ZCBzaWduYXR1cmUgRUxGIG5vdGUKPj4gc2l6ZSB1cCB0byB0aGUgbmVhcmVzdCBtdWx0aXBsZSBv
ZiBhIDQtYnl0ZSBhbGlnbm1lbnQgYW5kIHRydW5jYXRlIGl0IHRvIHRoZQo+PiBhcHBlbmRlZCBz
aWduYXR1cmUgc2l6ZS4KPj4gCj4+IEV4YW1wbGU6Cj4+IGdydWItbWtpbWFnZSAtTyBwb3dlcnBj
LWllZWUxMjc1IC1vIGNvcmUuZWxmIC1kIGdydWItY29yZSAtcCAvZ3J1YjIgLXggXAo+PiAga2Vy
bmVsLmRlciAtLWFwcGVuZGVkLXNpZ25hdHVyZS1zaXplIDQ5MCAuLi4KPj4gCj4+IFNpZ25lZC1v
ZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPj4gLS0t
Cj4+IHV0aWwvZ3J1Yi1ta2ltYWdleHguYyB8IDggKysrKysrKy0KPj4gMSBmaWxlIGNoYW5nZWQs
IDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+PiAKPj4gZGlmZiAtLWdpdCBhL3V0aWwv
Z3J1Yi1ta2ltYWdleHguYyBiL3V0aWwvZ3J1Yi1ta2ltYWdleHguYwo+PiBpbmRleCA3ZmUyZTM1
ZTYuLjA3YTgwYTM2ZCAxMDA2NDQKPj4gLS0tIGEvdXRpbC9ncnViLW1raW1hZ2V4eC5jCj4+ICsr
KyBiL3V0aWwvZ3J1Yi1ta2ltYWdleHguYwo+PiBAQCAtMjQ4LDcgKzI0OCwxMyBAQCBTVUZGSVgg
KGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2lt
YWdlX3RhcmdldF9kZXNjCj4+ICAgaWYgKGFwcHNpZ19zaXplKQo+PiAgICAgewo+PiAgICAgICBw
aG51bSsrOwo+PiAtICAgICAgZm9vdGVyX3NpemUgKz0gQUxJR05fVVAgKHNpemVvZiAoc3RydWN0
IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUpLCA0KTsKPj4gKyAgICAgIC8qCj4+ICsgICAg
ICAgKiBSb3VuZHMgYSBhcHBlbmRlZCBzaWduYXR1cmUgc2l6ZSArIGFwcGVuZGVkIHNpZ25hdHVy
ZSBub3RlIHNpemUgdXAgdG8KPj4gKyAgICAgICAqIHRoZSBuZWFyZXN0IG11bHRpcGxlIG9mIGEg
NC1ieXRlIGFsaWdubWVudC4KPj4gKyAgICAgICAqLwo+PiArICAgICAgZm9vdGVyX3NpemUgKz0g
QUxJR05fVVAgKHNpemVvZiAoc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUpICsg
YXBwc2lnX3NpemUsIDQpOwo+PiArICAgICAgLyogVHJ1bmNhdGluZyB0byBhcHBlbmRlZCBzaWdu
YXR1cmUgc2l6ZS4gKi8KPj4gKyAgICAgIGZvb3Rlcl9zaXplIC09IGFwcHNpZ19zaXplOwo+IAo+
IFNob3VsZCBub3QgdGhpcyBiZQo+IAo+ICBmb290ZXJfc2l6ZSArPSBBTElHTl9VUCAoc2l6ZW9m
IChzdHJ1Y3QgZ3J1Yl9hcHBlbmRlZF9zaWduYXR1cmVfbm90ZSksIDQpOwo+ICBhcHBzaWdfc2l6
ZSArPSBBTElHTl9VUCAoYXBwc2lnX3NpemUsIDQpOwo+IAo+ID8KClRoYW5rIHlvdSBEYW5pZWwg
Zm9yIHRoZSByZXZpZXcuCgpEaWQgeW91IG1lYW50IGZvb3Rlcl9zaXplICs9IEFMSUdOX1VQIChh
cHBzaWdfc2l6ZSwgNCk7IGlmIHllcywgdGhlbiBpdCBzaG91bGQgYmUgbGlrZQoKZm9vdGVyX3Np
emUgKz0gQUxJR05fVVAgKHNpemVvZiAoc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25v
dGUpLCA0KTsKZm9vdGVyX3NpemUgKz0gQUxJR05fVVAgKGFwcHNpZ19zaXplLCA0KTsKZm9vdGVy
X3NpemUgLT0gYXBwc2lnX3NpemU7CgoKVGhhbmtzLApTdWRoYWthcgo+IAo+IERhbmllbAoKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
