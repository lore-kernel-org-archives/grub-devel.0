Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B422CD58E73
	for <grub-devel@archiver.kernel.org>; Mon,  2 Mar 2026 07:12:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vwxS3-0004a6-O9; Mon, 02 Mar 2026 02:12:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vwxS1-0004Yy-7f
 for grub-devel@gnu.org; Mon, 02 Mar 2026 02:12:21 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vwxRz-0004zg-Hg
 for grub-devel@gnu.org; Mon, 02 Mar 2026 02:12:20 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 621J13dW1684077
 for <grub-devel@gnu.org>; Mon, 2 Mar 2026 07:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=0wqVXT
 Q9U7i/yXKk7v/PEWtDBazLq3LQ8dTslqdhE74=; b=i11ghXst/8VPRi/yEksLVT
 pV8Vgkvd3LVAmmwJql/vREoaYyhp49A5bQSNwYDW3JKrX3PaWdyAAlHf55Hk1IAv
 t8niA763pRqPdcATrb0g6oR7WWdvjmC7YTdCavS7y6YbbC440wnC3dk384Axepjm
 tefGpSF+80AZy5TDgF9yDo9tdvmvzY4xbhsgoojkMvDhOs3qrqUvUQXJ6DEwcOgC
 F/bJlfyWHNBpm2VilUlja9gaTUGWiusthQzjqvbomd/2lvK08gw8sdsy25+umfpZ
 w8AjuM1EoqfUGmeGE8a9iegWnliJB46AVDZxnfYNZg1roDhERUYxWrtc/v0BmixA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cksjd5bcu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 02 Mar 2026 07:12:15 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 6224ThCi029096;
 Mon, 2 Mar 2026 07:12:14 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4cmaprvwfj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 02 Mar 2026 07:12:14 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6227CDfx11207346
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 2 Mar 2026 07:12:13 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 84F3E5805D;
 Mon,  2 Mar 2026 07:12:13 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5438558056;
 Mon,  2 Mar 2026 07:12:13 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  2 Mar 2026 07:12:13 +0000 (GMT)
MIME-Version: 1.0
Date: Mon, 02 Mar 2026 12:42:13 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: phcoder@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v8 6/6] ieee1275: support added for multiple nvme bootpaths
In-Reply-To: <mailman.67988.1772117602.1191.grub-devel@gnu.org>
References: <mailman.67988.1772117602.1191.grub-devel@gnu.org>
Message-ID: <e93b9773adc462de2a3e0b298f9beb18@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=M9BA6iws c=1 sm=1 tr=0 ts=69a5384f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=Yq5XynenixoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=mDV3o1hIAAAA:8
 a=pGLkceISAAAA:8 a=H7y2WROPuMMEfr-D-LsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: sF-2nD6puxlQeXFB_vV1j9cirC4RUC4s
X-Proofpoint-GUID: w0dLgk3bLIZJVej94C4Q2WVXtjgy6HQE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMzAyMDA2MSBTYWx0ZWRfX/gMJYcQYJ1dc
 KUi+xrVopOV0ei5i/RHkZBg26iAVeybFksGLIaU9jPPoRz4IaNIhyT/dS6CXnH+3Ghr1F2EqZMh
 2/12KFBbWfKMwtU+jXmRaadpUIot6rBaX4CECZTV2HVUn/UQ4S77rnTw5EBSfpFsr9mt9gU3PKP
 Ztif1b0aU+wXuvEt7PdDiQa6/EsaQozrDRSHLMAyuUXWU/bVqdZe9ecrC7R/54DPxZSmHHPCY5V
 NsC+oepQwvqSJyXw8u2YAkWp8+F0X2lJg1xc1rKlBvtQl5FbhItC6aqRAeLxg08Q/zpDJbC14X3
 cJWnC4f7WobQzbjxm1IWOVoYqCIYXeGa/a4IW/SNhb0ZdrbYP/rpQWkkLttIGKusEqyWcTobu12
 amRW0OeQnKqeQRvN6HJkmNK2PGFcKCy0GXCCGFFTVHHZNgi8uz6XtKG1sIqfgTCuve3eAnowRTO
 HoJecBUDe/A6rurB42A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-03-02_02,2026-02-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 adultscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2602130000 definitions=main-2603020061
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.012, RCVD_IN_VALIDITY_RPBL_BLOCKED=1.188,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gMjAyNi0wMi0yNiAyMDoyMywgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IFRodSwgMjYgRmViIDIwMjYgMTc6NTA6NTggKzAzMDAKPiBGcm9t
OiAiVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNvbT4KPiBU
bzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+Cj4gU3Vi
amVjdDogUmU6IFtQQVRDSCB2OCA2LzZdIGllZWUxMjc1OiBzdXBwb3J0IGFkZGVkIGZvciBtdWx0
aXBsZSBudm1lCj4gCWJvb3RwYXRocwo+IE1lc3NhZ2UtSUQ6Cj4gCTxDQUVhRDhKUEw2Rys5NkVD
clVYMDFBRF9kaG1DK2tTdEg2b1lNT2ctemQ2TGNraDYxREFAbWFpbC5nbWFpbC5jb20+Cj4gQ29u
dGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PSJ1dGYtOCIKPiAKPiBSZWdhcmRzCj4gVmxh
ZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28KPiAKCkhpIFZsYWRpbWlyLApUaGFuayB5b3Ugc28g
bXVjaCBhIHJldmlldyEKCkknbGwgZG8gdGhlIGNoYW5nZXMgYXMgc3VnZ2VzdGVkIGluIG5leHQg
dmVyc2lvbiEKCj4+ICB2b2lkCj4+ICBncnViX2luc3RhbGxfcmVnaXN0ZXJfaWVlZTEyNzUgKGlu
dCBpc19wcmVwLCBjb25zdCBjaGFyIAo+PiAqaW5zdGFsbF9kZXZpY2UsCj4+ICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgaW50IHBhcnRubywgY29uc3QgY2hhciAqcmVscGF0aCkKPj4g
QEAgLTIxNSw4ICszMjAsMTkgQEAgZ3J1Yl9pbnN0YWxsX3JlZ2lzdGVyX2llZWUxMjc1IChpbnQg
aXNfcHJlcCwgCj4+IGNvbnN0Cj4+IGNoYXIgKmluc3RhbGxfZGV2aWNlLAo+PiAgICAgICAgIH0K
Pj4gICAgICAgICpwdHIgPSAnXDAnOwo+PiAgICAgIH0KPj4gKyAgZWxzZSBpZiAoZ3J1Yl9zdHJz
dHIgKGluc3RhbGxfZGV2aWNlLCAibnZtZSIpKQo+PiArICAgIHsKPj4gKyAgICAgIGJvb3RfZGV2
aWNlID0gYWRkX211bHRpcGxlX252bWVfYm9vdGRldmljZXMgKGluc3RhbGxfZGV2aWNlKTsKPj4g
Cj4gV2hhdCBoYXBwZW5zIGlmIEkgaW5zdGFsbCB2aWEgYW4gVVVJRCBzeW1saW5rPyBXaGF0IGhh
cHBlbnMgaWYgSSAKPiBpbnN0YWxsIG9uCj4gYSBmaWxlIChkaXNrIGltYWdlKSBuYW1lZCBudm1l
MT8KClJlZ2FyZGluZyB0aGUgYWJvdmUgcXVlcnkuIFVubGVzcyB3ZSBoYXZlIGEgdmFsaWQgTlZN
ZS9OVk1lT0YgaW5mbyBpbiAKIi9kZXZpY2UiIGFuZCAiL3N1YnN5c3RlbSIsIHRoZSBmdW5jdGlv
biB3b3VsZCBub3QgaGF2ZSBhbnkgaW1wYWN0IG9uIApib290cGF0aHMuCgpSZWdhcmRzLApBdm5p
c2ggQ2hvdWhhbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
