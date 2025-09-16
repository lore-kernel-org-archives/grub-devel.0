Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7AC5BCAC592
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 16:39:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyYhs-0002vX-7S; Tue, 16 Sep 2025 12:39:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyYhp-0002uv-Iv
 for grub-devel@gnu.org; Tue, 16 Sep 2025 12:39:01 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyYhn-00058v-I9
 for grub-devel@gnu.org; Tue, 16 Sep 2025 12:39:01 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58GEiAZG019915;
 Tue, 16 Sep 2025 16:38:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=xw8xUC
 5iVJrXE1VX5+s6AiaOw4mfTBjbpH+4kd2wgy0=; b=BjvqJ4IauVCqxbkhTLk0JG
 TsSv8A5GK05MGH3nMkg+G0toMzex2G1DNpiEyJIz2OjCtgSTE1yAtOUdbJsNCaju
 z4QnsqnyfBgzczGaOuCPuSOrU8WVhNka2rgJOWfT91Q86hISv/b9NZCHEJJRW41m
 fSWvVIWAL5YBdYv1WFjs5MuD/xGeEUYzRvPuhpx/634ede4DvjRQo4ozEazWgwz7
 t8XmKjI/GjvmQz1FR+M8rak1EnjKkezqAbei3F+13CikmgzJEOteAW0RwdF7p7au
 egcBQAF2Yr1Dc7AIiNfd0tV39Eq6ggGtBHGAllSV13ronvyGLkCGLHnc67zr/k1g
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 496g538fp7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 16:38:56 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58GGVjM9017775;
 Tue, 16 Sep 2025 16:38:56 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 496g538fp3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 16:38:56 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58GFUKW7018625;
 Tue, 16 Sep 2025 16:38:55 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 495n5mcq06-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 16:38:55 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58GGcsQg19530356
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Sep 2025 16:38:54 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4A6C15805A;
 Tue, 16 Sep 2025 16:38:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D53B45803F;
 Tue, 16 Sep 2025 16:38:53 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Sep 2025 16:38:53 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 16 Sep 2025 22:08:53 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: sridharm@linux.ibm.com
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 sudhakar@linux.ibm.com, stefanb@linux.ibm.com, nayna@linux.ibm.com,
 ssrish@linux.ibm.com
Subject: Re: [PATCH] docs/grub.texi: Fix build warnings in libgcrypt and
 blsuki doc
In-Reply-To: <mailman.5114.1758024225.1197.grub-devel@gnu.org>
References: <mailman.5114.1758024225.1197.grub-devel@gnu.org>
Message-ID: <16364e08987013223b397ce591ca6271@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: V_GFoUnGt2tQ3YTYpV_gusPpyJJn0biC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE1MDA4NiBTYWx0ZWRfX46yz3KQDaFg9
 9iEAd5bSscolhd9WwpBjpCFvHh6msUnkKfkuDWdURClLcAuersSFcaZ2+be67umfoeVnvIc84WM
 e5t/UyhaCBU4NFErTNMddm2jgf9PV1rAXeUgnAub1byyCJIYtHELH/AGN4nMdlGCbPSisZI9DoW
 LF8tAm5jGXkksffKVNJB7FlkqxxOAwwr1iB11X9u6jg86QTyBIR9c4KWgnxTppNb+iFbqeOPrNm
 yn4f5Zdiy45Jmom5bnoTTrC4uzUiyAYtI+wC6vSkk+6vcheCDkGF9ZhmZLBdtPbh0sxIpkTr0f6
 5en5t9ghfpWZnVVgEhKNyuEwd4gkH7rdMuihK+MwqKsBN/jmbJdXEHdrE33oAkIcVvAnuAPqc1v
 ZzN+iKLc
X-Proofpoint-ORIG-GUID: 13VidUR4g2ITruRO_a0y1-sCVc1vOa_S
X-Authority-Analysis: v=2.4 cv=UJ7dHDfy c=1 sm=1 tr=0 ts=68c992a0 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8 a=yJmC3voKJJ7djRrNAZ0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-16_02,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 suspectscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509150086
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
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

T24gMjAyNS0wOS0xNiAxNzozMywgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMQo+IERhdGU6IE1vbiwgMTUgU2VwIDIwMjUgMTE6NTg6MzIgLTA1MDAKPiBGcm9t
OiBBbmRyZXcgSGFtaWx0b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KPiBUbzogVGhlIGRldmVsb3Bt
ZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+Cj4gQ2M6IGRhbmllbC5raXBlckBv
cmFjbGUuY29tLCBwaGNvZGVyQGdtYWlsLmNvbSwKPiAJc3VkaGFrYXJAbGludXguaWJtLmNvbSwg
IHN0ZWZhbmJAbGludXguaWJtLmNvbSwgbmF5bmFAbGludXguaWJtLmNvbSwKPiAJc3NyaXNoQGxp
bnV4LmlibS5jb20KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBkb2NzL2dydWIudGV4aTogRml4IGJ1
aWxkIHdhcm5pbmdzIGluIGxpYmdjcnlwdAo+IAlhbmQgYmxzdWtpIGRvYwo+IE1lc3NhZ2UtSUQ6
Cj4gCTxDQSswND1EYVJXeEpRNWJmczRrbmIyaUN5MXRtQnZxVE9VTjhyVXVXeXpmV0dRY1kyRVFA
bWFpbC5nbWFpbC5jb20+Cj4gQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PSJVVEYt
OCIKPiAKPiBMb29rcyBnb29kIHRvIG1lLgo+IAo+IFJldmlld2VkLWJ5OiBBbmRyZXcgSGFtaWx0
b24gPGFkaGFtaWx0QGdtYWlsLmNvbT4KClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8
YXZuaXNoQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
