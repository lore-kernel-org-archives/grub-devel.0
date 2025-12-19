Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 283C6D74960
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 07:03:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWUVs-0003Gp-Tj; Fri, 19 Dec 2025 02:02:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWUVq-0003GB-CW
 for grub-devel@gnu.org; Fri, 19 Dec 2025 02:02:54 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vWUVo-0000ZS-ID
 for grub-devel@gnu.org; Fri, 19 Dec 2025 02:02:54 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5BIJmcU4004237;
 Fri, 19 Dec 2025 07:02:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BDgP60
 2jCZ8/qmifvnLQwreIwUdV/ra20P1VU1LYSr0=; b=aQ3t0grkD0mVtJuhQ7GaSD
 LvDM9bsftlpKtOscsOCzhs8XnNjheTa28IeyhF/9ds3Sf+nV/CyDYkV9muYpyGRu
 m3qHa155s5laIdZ7R/AW7QHv+q0R4FkiJrR7SMzgg7muTJZbJD/euUb58HhgCDx5
 7auZApY+TRee+2phEiewsCDceMcYEc2KxAo+NjRbV0RPYBvp0Dyu8a1a7hdnSwLO
 ovSSyZyjxJMfmssgjtOxwMtq7OO2b8qhZfeCR6xLCZYLSuzTBjfpnrKwa1lzMDDl
 zr5yHdn+xwXbRb23DRZDrw+4fPf/tPr7kdRCuYRkyyuy2rBTaegerokFdUVnPoTQ
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4b4r3aj869-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 07:02:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5BJ3OumE006340;
 Fri, 19 Dec 2025 07:02:48 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4b4qvqjf86-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 19 Dec 2025 07:02:48 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5BJ72ifK27525738
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 19 Dec 2025 07:02:44 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8FDEB2004D;
 Fri, 19 Dec 2025 07:02:44 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DC94120040;
 Fri, 19 Dec 2025 07:02:43 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.209.81])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Fri, 19 Dec 2025 07:02:43 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] disk/ieee1275 : Add a fix for memory leaks in ofdisk
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251201094123.46464-1-avnish@linux.ibm.com>
Date: Fri, 19 Dec 2025 12:32:31 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <0A077871-7287-4C03-B5E5-0F44CCA07A53@linux.ibm.com>
References: <20251201094123.46464-1-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: R9AcV-rK8v9GkzsAF47lTeZhuN594cMf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjE5MDA1NCBTYWx0ZWRfX6vpHIZv+WeGR
 KlmeA5bNUsAvq6jm9+LjMVn989OlFKt8Bk+rbbLYFlNXBSFum1eu4dfg17rFKOotPKsXd64nrXS
 jS0ozHVpotJVte87qA/xeQi8ptT+T2f2LWx67B44alpDPIB9QHytd2m6yjx5j+mto5f3B892UqG
 sl/mGJbZn1jFZiFXnVIHRh6K7/11JeT/HDits7G/PZT8tTElyWJ07ACySk5uG4h+nW1sBxUj7/i
 fxPW6LqJ3h7ak7cpYil19fzRDS7wt700Av/b/sjgbjXe/yGj7kVCbNkWvEdlls0PXYcvV9EnTgF
 3wrkpHpTyZ8+wm1gMcumA2USy7Hsqol6NIVjft5HYrW1S96WeEe6RB4ZtisrdwsiaXdqhf11BF3
 69eSxf6CoQJZvu0jxT5OiaKl3u1LcfPxtglcIpO8WvWUBQL8FIEZNWE0heYRIjiUZqdA8vSn6jR
 VCaQGABLNQTX9sU4Z2Q==
X-Authority-Analysis: v=2.4 cv=XuX3+FF9 c=1 sm=1 tr=0 ts=6944f899 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=GlyNKqwXzN1xg2VdBSUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: R9AcV-rK8v9GkzsAF47lTeZhuN594cMf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-12-19_02,2025-12-17_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2512190054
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

Cgo+IE9uIDEgRGVjIDIwMjUsIGF0IDM6MTHigK9QTSwgQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC5pYm0uY29tPiB3cm90ZToKPiAKPiBBZGRpbmcgYSBmaXggZm9yIG1lbW9yeSBsZWFrcy4g
SW4gY2FzZSBvZiBvdmVyZmxvdyBjaGVjayBmYWlscywgCj4gbm90IGZyZWVpbmcgJ3AnIGFuZCAn
cC0+Z3J1Yl9kZXZwYXRoJyB3aWxsIHJlc3VsdCBpbiBtZW1vcnkgbGVha3MuCj4gCj4gU2lnbmVk
LW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKClJldmlld2Vk
LWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgoKVGhhbmtz
LApTdWRoYWthciAgCj4gLS0tCj4gZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMgfCA3
ICsrKysrLS0KPiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYyBiL2dy
dWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4gaW5kZXggZGJjMGYxYS4uM2E5MGE3MSAx
MDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvZGlzay9pZWVlMTI3NS9vZmRpc2suYwo+ICsrKyBiL2dy
dWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4gQEAgLTkzLDYgKzkzLDcgQEAgb2ZkaXNr
X2hhc2hfYWRkX3JlYWwgKGNoYXIgKmRldnBhdGgpCj4gICAgICAgZ3J1Yl9hZGQgKHN6LCBzaXpl
b2YgKCJpZWVlMTI3NS8iKSwgJnN6KSkKPiAgICAgewo+ICAgICAgIGdydWJfZXJyb3IgKEdSVUJf
RVJSX09VVF9PRl9SQU5HRSwgTl8oIm92ZXJmbG93IGRldGVjdGVkIHdoaWxlIG9idGFpbmluZyBz
aXplIG9mIGRldmljZSBwYXRoIikpOwo+ICsgICAgICBncnViX2ZyZWUgKHApOwo+ICAgICAgIHJl
dHVybiBOVUxMOwo+ICAgICB9Cj4gCj4gQEAgLTEwOCw4ICsxMDksMTAgQEAgb2ZkaXNrX2hhc2hf
YWRkX3JlYWwgKGNoYXIgKmRldnBhdGgpCj4gICAgIHsKPiAgICAgICBpZiAoZ3J1Yl9hZGQgKGdy
dWJfc3RybGVuIChwLT5kZXZwYXRoKSwgMywgJnN6KSkKPiB7Cj4gLSAgZ3J1Yl9lcnJvciAoR1JV
Ql9FUlJfT1VUX09GX1JBTkdFLCBOXygib3ZlcmZsb3cgZGV0ZWN0ZWQgd2hpbGUgb2J0YWluaW5n
IHNpemUgb2YgYW4gb3BlbiBwYXRoIikpOwo+IC0gIHJldHVybiBOVUxMOwo+ICsgICAgICAgICAg
Z3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygib3ZlcmZsb3cgZGV0ZWN0ZWQg
d2hpbGUgb2J0YWluaW5nIHNpemUgb2YgYW4gb3BlbiBwYXRoIikpOwo+ICsgICAgICAgICAgZ3J1
Yl9mcmVlIChwLT5ncnViX2RldnBhdGgpOwo+ICsgICAgICAgICAgZ3J1Yl9mcmVlIChwKTsKPiAr
ICAgICAgICAgIHJldHVybiBOVUxMOwo+IH0KPiAKPiAgICAgICBwLT5vcGVuX3BhdGggPSBncnVi
X21hbGxvYyAoc3opOwo+IC0tIAo+IDIuNTIuMAo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBH
cnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
