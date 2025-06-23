Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3976FC77B7C
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 19:09:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTmXo-0003mv-5g; Mon, 23 Jun 2025 15:09:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uTmXl-0003mf-OR
 for grub-devel@gnu.org; Mon, 23 Jun 2025 15:09:25 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uTmXj-0004zi-Q7
 for grub-devel@gnu.org; Mon, 23 Jun 2025 15:09:25 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGtaWf020202;
 Mon, 23 Jun 2025 19:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BWqEtR
 5pO2T8ZBVxAWtfmhcFhyO5CSGy0P/WZHAHJQ4=; b=V0k+0igH0nby06E44y28Fk
 far1q3qHcQFEZnVP+uRRQUvfct/1ah1z+0T7I8b9xpU3RaJZIufNODwfOirZsjAt
 4/uINzBw9/2jngPJAtboljYsBATMx1cxX+WxRO0KPN92Hgj4MSm9naZ90y3lH3bb
 feHr4moShOxgnYujZNVqo4MB+zc6bzsK8TAxmqDlT78/5daz6d65nKCQee0mzT5Q
 GzWq8GFZsjW7peWYdCOqZcH5aqp9cG0LE9nni2z2mDfEgRgaPhPAWUiPKbWuI/Yi
 DZ/KHm6Mky0NdT8W3hijbAR7z0G4l14Llk9cAqnGfh9l/+du75e+b+E6OHLQmXXg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47dk63m3qq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Jun 2025 19:09:21 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGPFXv030552;
 Mon, 23 Jun 2025 19:09:20 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47e7eyre72-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 23 Jun 2025 19:09:20 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55NJ9KSi10420764
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 23 Jun 2025 19:09:20 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9972D58059;
 Mon, 23 Jun 2025 19:09:20 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 43FB65804B;
 Mon, 23 Jun 2025 19:09:20 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 23 Jun 2025 19:09:20 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 24 Jun 2025 00:39:19 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, Lidong Chen <lidong.chen@oracle.com>
Subject: Re: [PATCH] normal/charset: Fix underflow and overflow in loop init
In-Reply-To: <20250618192423.735494-1-lidong.chen@oracle.com>
References: <20250618192423.735494-1-lidong.chen@oracle.com>
Message-ID: <bc2f4f7a86e6fc8fdd161710e845b1ba@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDExOSBTYWx0ZWRfX0SKJfyH2mzE1
 rvx/RDhruHAVSDv6Xv6RyaAmKgXrnm0uuNbpHd2pSThPsmwulC36/vFBLu8wY29HLfhpa1XNU1b
 hOiIRXdWnbD13ECCCrs0Mn0wrr6Xo7t6kbpoPy8e2c/X61QsfXm+2qBpr6eJnpw5C0+PgCHSpjP
 5MjPdW1ybsK7DFWuESEPa+ZWD2zDqy52QSGTtu2kZUWRhua9l6nE7rggehAtOby/etZ7fYXHl3s
 ALrm9N1NndwGs4KIDn+XKjtFGMfNdcZWhkFFhIg9wwHsb0MoBw6NkRpABgWydhDLcKwGUW8UjCJ
 SoIGtEPwTTFaCx3vTEXtYz2bqTNlHjLHN1pxJBJaT+o7P7/M04+2pxNWydUoVrg1tAYaC5YcpPG
 +s7mb43XzW4bKFLZTRGIlwT5gmr4/7r32L4XDn92NsPhvdzfSkFPWX77YIxF7nCzB/Nhwx9d
X-Proofpoint-ORIG-GUID: V-b5LwT3YDVNy_5hiWcfLlJGjFlGb9XP
X-Proofpoint-GUID: V-b5LwT3YDVNy_5hiWcfLlJGjFlGb9XP
X-Authority-Analysis: v=2.4 cv=BfvY0qt2 c=1 sm=1 tr=0 ts=6859a661 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8
 a=tXwJLCYBw_aMxXUUUGIA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 priorityscore=1501
 lowpriorityscore=0 clxscore=1015 suspectscore=0 adultscore=0 spamscore=0
 impostorscore=0 mlxlogscore=999 malwarescore=0 phishscore=0 bulkscore=0
 classifier=spam authscore=0 authtc=n/a authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506230119
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

T24gMjAyNS0wNi0xOSAwMDo1NCwgTGlkb25nIENoZW4gdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4g
SW4gYmlkaV9saW5lX3dyYXAoKSwgImtrIC0gMSIgaW4gdGhlIGZvciBsb29wIGluaXQsICJpID0g
a2sgLSAxIiwKPiB1bmRlcmZsb3dzIHdoZW4gJ2trJyAodW5zaWduZWQgaW50KSBpcyAwLiBBc3Np
Z25pbmcgdGhlIHJlc3VsdCBvZgo+ICdrayAtIDEnIHRvIHNpZ25lZCBpbnQgJ2knIG1heSBjYXVz
ZSBvdmVyZmxvdy4gVG8gYWRkcmVzcyBib3RoCj4gaXNzdWVzLCBjYXN0ICdraycgdG8gYSBzaWdu
ZWQgdHlwZSBiZWZvcmUgc3VidHJhY3Rpb24gdG8gZW5zdXJlCj4gc2FmZSBhcml0aG1ldGljIGFu
ZCBhc3NpZ25tZW50Lgo+IAo+IEZpeGVkOiBDSUQgNDczODc0Cj4gCj4gU2lnbmVkLW9mZi1ieTog
TGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9u
b3JtYWwvY2hhcnNldC5jIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9jaGFyc2V0
LmMgYi9ncnViLWNvcmUvbm9ybWFsL2NoYXJzZXQuYwo+IGluZGV4IDRmNjY0NzExNi4uYTMyMWM4
NDM4IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9ub3JtYWwvY2hhcnNldC5jCj4gKysrIGIvZ3J1
Yi1jb3JlL25vcm1hbC9jaGFyc2V0LmMKPiBAQCAtNzM4LDcgKzczOCw3IEBAIGJpZGlfbGluZV93
cmFwIChzdHJ1Y3QgZ3J1Yl91bmljb2RlX2dseXBoIAo+ICp2aXN1YWxfb3V0LAo+ICAJICB7Cj4g
IAkgICAgaW50IHJpZ2h0X2pvaW4gPSAwOwo+ICAJICAgIHNpZ25lZCBpOwo+IC0JICAgIGZvciAo
aSA9IGtrIC0gMTsgaSA+PSAwICYmICh1bnNpZ25lZCkgaSArIDEgPiBsaW5lX3N0YXJ0Owo+ICsJ
ICAgIGZvciAoaSA9IChzaWduZWQpIGtrIC0gMTsgaSA+PSAwICYmICh1bnNpZ25lZCkgaSArIDEg
PiAKPiBsaW5lX3N0YXJ0Owo+ICAJCSBpLS0pCj4gIAkgICAgICB7Cj4gIAkJZW51bSBncnViX2pv
aW5fdHlwZSBqb2luX3R5cGUgPSBnZXRfam9pbl90eXBlICh2aXN1YWxbaV0uYmFzZSk7CgoKUmV2
aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
