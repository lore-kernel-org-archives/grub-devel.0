Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57992C54F30
	for <grub-devel@archiver.kernel.org>; Fri, 30 May 2025 06:48:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uKtWr-0001aS-0m; Fri, 30 May 2025 02:47:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uKtWn-0001aB-AV
 for grub-devel@gnu.org; Fri, 30 May 2025 02:47:43 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uKtWh-0003Ue-EW
 for grub-devel@gnu.org; Fri, 30 May 2025 02:47:38 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54U3mYFx024583;
 Fri, 30 May 2025 06:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=PPDvR/
 3g7xlB2+ZIeLJ8rGpKrBG71IfjXT6rakwZPaM=; b=n4wG1s1lR+3h3fFtbR1IaL
 Rq2QKS33abY4vYEJhMHpHfVu6MFTMj6jMreoluH9GjLmqAsNINMgFeUy/Ze9TZ3C
 nQU5R9vx4WfmEj7cawkjPYSY164Cb0Jml/dfYy660jbv7En2cXNFYy3i77f+uydw
 ep9uftpRD+JcTZHl3cddH8SMYJLBitfXv9XX0HHypfdCQRuRjLHLWC+MrlRKTzhx
 d6+zZxa9/9fheR5CBaZutJpX2RvS1xQAM6KvG6Y+ISw92WV8ongSkzGT9DQG6SHU
 0PL87Bbz+FDnOBZXHzixlobd3GywcVWhgrEYfaZOuAcTe6k5lGx9JoHZ8RkBQaOQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 46x40k1y2r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 May 2025 06:47:30 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 54U2BddH026870;
 Fri, 30 May 2025 06:47:29 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 46uu53ftjh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 30 May 2025 06:47:29 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 54U6lSCU4981272
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 30 May 2025 06:47:29 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8AFA1580D7;
 Fri, 30 May 2025 06:47:28 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2FFF1580D6;
 Fri, 30 May 2025 06:47:28 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 30 May 2025 06:47:28 +0000 (GMT)
MIME-Version: 1.0
Date: Fri, 30 May 2025 12:17:27 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: alec.r.brown@oracle.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v4 4/4] blsuki: Add uki command to load Unified Kernel
 Image entries
In-Reply-To: <mailman.2987.1747831921.3741.grub-devel@gnu.org>
References: <mailman.2987.1747831921.3741.grub-devel@gnu.org>
Message-ID: <66db7b0a6a30af80ec3b36f5b3339aac@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=SdL3duRu c=1 sm=1 tr=0 ts=68395482 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=dt9VzEwgFbYA:10 a=nv23E9fyAAAA:8 a=yPCof4ZbAAAA:8
 a=mDV3o1hIAAAA:8 a=KKAkSRfTAAAA:8 a=DfNHnWVPAAAA:8
 a=20KFwNOVAAAA:8 a=xNf9USuDAAAA:8 a=pGLkceISAAAA:8 a=vq1_hJo0XhOuKmZ7vYoA:9
 a=CjuIK1q_8ugA:10 a=ehkDpipTsgk7cDPTKqUC:22 a=cvBusfyB2V15izCimMoJ:22
 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: y_LsZTAXKh9EthZWmXX6GQ6JF-CxhlAa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTMwMDA1MyBTYWx0ZWRfXygWstGiPo9jf
 gMNpTFAygbjdnzu1hVl2lY40IqLj6u+RHQ6TyAl8Zgtw3dR/64Y1Yo9OVPojahlRQ3lqorxhK+Q
 4jFJaZI1YXZoGn4k4bf9yMNBjXYbXslzxob6MhermIYfnvQ4D9nGukeWxG9uoCID0pL0GvF6+So
 rSIuyDd1ex/kasxl1WS1wqGKF3lmIXVEcaY0kZmvnTu4c/3ZndeA2mlNsFZmQn36edtAWP0cg0O
 MW/YnSDluate7v51V++M9SmjwN0W/0JI7y25Q23nxzuKiNM7xS9oU3nEQCwZ3Uxl0pAJoPIgKQF
 trdu2eFtjiMnM5FQRZsbf9HyJvlFM/gG4f56Qw8ZqMp07qOe8PyRcOJG5t32zrtfdndMevhMLRq
 +L3o2vu4m3QdoN+EBRnhaoBsAh0EcDH3Y1ZLiekz5BMfkVcbIqjBhkUOJPMHfA/J7NGxuYPe
X-Proofpoint-ORIG-GUID: y_LsZTAXKh9EthZWmXX6GQ6JF-CxhlAa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-30_02,2025-05-29_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0
 lowpriorityscore=0 mlxscore=0 adultscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 mlxlogscore=999 suspectscore=0 bulkscore=0
 spamscore=0 clxscore=1015 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505160000
 definitions=main-2505300053
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

PiBNZXNzYWdlOiAxCj4gRGF0ZTogV2VkLCAyMSBNYXkgMjAyNSAxMjo1MToyNiArMDAwMAo+IEZy
b206IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgo+IFRvOiBncnViLWRldmVs
QGdudS5vcmcKPiBDYzogY2hyaXN0b3BoZXIub2JiYXJkQGxpbmFyby5vcmcsIGRhbmllbC5raXBl
ckBvcmFjbGUuY29tLAo+IAlqYW4uc2V0amVlaWxlcnNAb3JhY2xlLmNvbSwgYWxlYy5yLmJyb3du
QG9yYWNsZS5jb20sCj4gCW1hdGUua3VrcmlAY2Fub25pY2FsLmNvbSwgcGpvbmVzQHJlZGhhdC5j
b20sCj4gCXJvc3MucGhpbGlwc29uQG9yYWNsZS5jb20sIDkzc2FtQGRlYmlhbi5vcmcsIHBoY29k
ZXJAZ21haWwuY29tCj4gU3ViamVjdDogW1BBVENIIHY0IDQvNF0gYmxzdWtpOiBBZGQgdWtpIGNv
bW1hbmQgdG8gbG9hZCBVbmlmaWVkIEtlcm5lbAo+IAlJbWFnZSBlbnRyaWVzCj4gTWVzc2FnZS1J
RDogPDIwMjUwNTIxMTI1MTI2LjM5MjgzNTAtNS1hbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KPiAK
PiBBIFVuaWZpZWQgS2VybmVsIEltYWdlIGlzIGEgc2luZ2xlIFVFRkkgUEUgZmlsZSB0aGF0IGNv
bWJpbmVzIGEgVUVGSSAKPiBib290IHN0dWIsCj4gYSBMaW51eCBrZXJuZWwgaW1hZ2UsIGFuIGlu
aXRyZCwgYW5kIGZ1cnRoZXIgcmVzb3VyY2VzLiBUaGUgdWtpIGNvbW1hbmQgCj4gd2lsbAo+IGxv
Y2F0ZSB3aGVyZSB0aGUgVUtJIGZpbGUgaXMgYW5kIGNyZWF0ZSBhIEdSVUIgbWVudSBlbnRyeSB0
byBsb2FkIGl0Lgo+IAo+IFRoZSBVbmlmaWVkIEtlcm5lbCBJbWFnZSBTcGVjaWZpY2F0aW9uOgo+
IGh0dHBzOi8vdWFwaS1ncm91cC5vcmcvc3BlY2lmaWNhdGlvbnMvc3BlY3MvdW5pZmllZF9rZXJu
ZWxfaW1hZ2UvCj4gCj4gU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9y
YWNsZS5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgICB8ICAzMyArKysK
PiAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgNDYzICsrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKy0tLQo+ICBpbmNsdWRlL2dydWIvbWVudS5oICAgICAgICAgfCAgIDIgKwo+
ICAzIGZpbGVzIGNoYW5nZWQsIDQ2MyBpbnNlcnRpb25zKCspLCAzNSBkZWxldGlvbnMoLSkKPiAK
LgouCi4KPiAKPiArLyoKPiArICogVGhpcyBmdW5jdGlvbiBzZWFyY2hlcyBmb3IgdGhlIC5jbWRs
aW5lLCAub3NyZWwsIGFuZCAubGludXggCj4gc2VjdGlvbnMgb2YgYQo+ICsgKiBVS0kuIFdlIG9u
bHkgbmVlZCB0byBzdG9yZSB0aGUgZGF0YSBmb3IgdGhlIC5jbWRsaW5lIGFuZCAub3NyZWwgCj4g
c2VjdGlvbnMsCj4gKyAqIGJ1dCB3ZSBhbHNvIG5lZWQgdG8gdmVyaWZ5IHRoYXQgdGhlIC5saW51
eCBzZWN0aW9uIGV4aXN0cy4KPiArICovCj4gKyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCj4gK3N0
YXRpYyBncnViX2Vycl90Cj4gK3VraV9wYXJzZV9rZXl2YWxzIChncnViX2ZpbGVfdCBmLCBncnVi
X2Jsc3VraV9lbnRyeV90ICplbnRyeSkKPiArewouCi4KLgo+ICsKPiArICBmb3IgKGludCBpID0g
MDsgaSA8IGNvZmZfaGVhZGVyLT5udW1fc2VjdGlvbnM7IGkrKykKPiArICAgIHsKPiArICAgICAg
a2V5ID0gTlVMTDsKPiArICAgICAgdmFsID0gTlVMTDsKPiArICAgICAgc2VjdGlvbiA9IGdydWJf
emFsbG9jIChzaXplb2YgKCpzZWN0aW9uKSk7Cj4gKyAgICAgIGlmIChzZWN0aW9uID09IE5VTEwp
Cj4gKwl7Cj4gKwkgIGVyciA9IGdydWJfZXJybm87Cj4gKwkgIGdvdG8gZmluaXNoOwo+ICsJfQo+
ICsKPiArICAgICAgaWYgKGdydWJfZmlsZV9zZWVrIChmLCBzZWN0aW9uX29mZnNldCkgPT0gKGdy
dWJfb2ZmX3QpIC0xIHx8Cj4gKyAgICAgICAgICBncnViX2ZpbGVfcmVhZCAoZiwgc2VjdGlvbiwg
c2l6ZW9mICgqc2VjdGlvbikpICE9IHNpemVvZiAKPiAoKnNlY3Rpb24pKQo+ICsJewo+ICsJICBl
cnIgPSBncnViX2Vycm9yIChHUlVCX0VSUl9GSUxFX1JFQURfRVJST1IsICJmYWlsZWQgdG8gcmVh
ZAo+IHNlY3Rpb24gaGVhZGVyIik7Cj4gKwkgIGdvdG8gZmluaXNoOwo+ICsJfQo+ICsKPiArICAg
ICAga2V5ID0gZ3J1Yl9zdHJuZHVwIChzZWN0aW9uLT5uYW1lLCA4KTsKPiArICAgICAgaWYgKGtl
eSA9PSBOVUxMKQo+ICsJewo+ICsJICBlcnIgPSBncnViX2Vycm5vOwo+ICsJICBnb3RvIGZpbmlz
aDsKPiArCX0KPiArCj4gKyAgICAgIGZvciAoaW50IGogPSAwOyB0YXJnZXRbal0gIT0gTlVMTDsg
aisrKQo+ICsJewo+ICsJICBpZiAoZ3J1Yl9zdHJjbXAgKGtleSwgdGFyZ2V0W2pdKSA9PSAwKQo+
ICsJICAgIHsKPiArCSAgICAgIC8qCj4gKwkgICAgICAgKiBXZSBkb24ndCBuZWVkIHRvIHJlYWQg
dGhlIGNvbnRlbnRzIG9mIHRoZSAubGludXggUEUgc2VjdGlvbiwgCj4gYnV0IHdlCj4gKwkgICAg
ICAgKiBzaG91bGQgdmVyaWZ5IHRoYXQgdGhlIHNlY3Rpb24gZXhpc3RzLgo+ICsJICAgICAgICov
Cj4gKwkgICAgICBpZiAoZ3J1Yl9zdHJjbXAgKGtleSwgIi5saW51eCIpID09IDApCj4gKwkJewo+
ICsJCSAgaGFzX2xpbnV4ID0gdHJ1ZTsKPiArCQkgIGJyZWFrOwo+ICsJCX0KPiArCj4gKwkgICAg
ICB2YWwgPSBncnViX3phbGxvYyAoc2VjdGlvbi0+cmF3X2RhdGFfc2l6ZSk7Cj4gKwkgICAgICBp
ZiAodmFsID09IE5VTEwpCj4gKwkJewo+ICsJCSAgZXJyID0gZ3J1Yl9lcnJubzsKPiArCQkgIGdv
dG8gZmluaXNoOwo+ICsJCX0KPiArCj4gKwkgICAgICBpZiAoZ3J1Yl9maWxlX3NlZWsgKGYsIHNl
Y3Rpb24tPnJhd19kYXRhX29mZnNldCkgPT0gCj4gKGdydWJfb2ZmX3QpIC0xIHx8Cj4gKwkJICBn
cnViX2ZpbGVfcmVhZCAoZiwgdmFsLCBzZWN0aW9uLT5yYXdfZGF0YV9zaXplKSAhPSAoZ3J1Yl9z
c2l6ZV90KQo+IHNlY3Rpb24tPnJhd19kYXRhX3NpemUpCj4gKwkJewo+ICsJCSAgZXJyID0gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfRklMRV9SRUFEX0VSUk9SLCAiZmFpbGVkIHRvIHJlYWQgCj4gc2Vj
dGlvbiIpOwo+ICsJCSAgZ290byBmaW5pc2g7Cj4gKwkJfQo+ICsKPiArCSAgICAgIGVyciA9IGJs
c3VraV9hZGRfa2V5dmFsIChlbnRyeSwga2V5LCB2YWwpOwo+ICsJICAgICAgaWYgKGVyciAhPSBH
UlVCX0VSUl9OT05FKQo+ICsJCWdvdG8gZmluaXNoOwo+ICsKPiArCSAgICAgIGJyZWFrOwo+ICsJ
ICAgIH0KPiArCX0KPiArCj4gKyAgICAgIHNlY3Rpb25fb2Zmc2V0ICs9IHNpemVvZiAoKnNlY3Rp
b24pOwo+ICsgICAgICBncnViX2ZyZWUgKHNlY3Rpb24pOwo+ICsgICAgICBncnViX2ZyZWUgKHZh
bCk7Cj4gKyAgICAgIGdydWJfZnJlZSAoa2V5KTsKPiArICAgICAgc2VjdGlvbiA9IE5VTEw7Cj4g
KyAgICAgIHZhbCA9IE5VTEw7Cj4gKyAgICAgIGtleSA9IE5VTEw7CgpIaSBBbGVjLAoKVGhlc2Ug
Y291cGxlIG9mIE5VTEwgc3RhdGVtZW50cyBhYm92ZSBzZWVtcyByZWR1bmRhbnQgYXMgeW91IGFy
ZSBkb2luZyAKdGhlIHNhbWUgaW4gdGhlIHN0YXJ0aW5nIG9mIHRoZSBsb29wIQoKQW5kIGl0IHNl
ZW1zIHRoZXJlIGFyZSBzb21lIGluZGVudGF0aW9uIGlzc3VlcyBpbiAiaWYiIGNvbmRpdGlvbnMg
YW5kIAoibG9vcHMiIGluIG11bHRpcGxlIHBsYWNlcyB3aGljaCBwcm9iYWJseSBuZWVkcyB0byBi
ZSBjaGVja2VkL2ZpeGVkLgoKU3VnZ2VzdGlvbiA6IEFkZGluZyBhIG5ldyBsaW5lIGFmdGVyIHRo
ZSBsb29wIG9yIGEgY29uZGl0aW9uIHdvdWxkIGJlIApnb29kISBJIHNlZSBzb21lIHN0YXRlbWVu
dHMgaGFzLCBzb21lIGRvZXNuJ3QuCgpUaGFuayB5b3UsCgpSZWdhcmRzLApBdm5pc2ggQ2hvdWhh
bgoKCgouCi4KLgo+ICB9Owo+ICB0eXBlZGVmIHN0cnVjdCBncnViX2Jsc3VraV9lbnRyeSBncnVi
X2Jsc3VraV9lbnRyeV90Owo+IC0tCj4gMi4yNy4wCj4gCj4gCj4gCj4gCj4gLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
