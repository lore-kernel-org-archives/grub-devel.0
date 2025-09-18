Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 804B2CAC5A8
	for <grub-devel@archiver.kernel.org>; Thu, 18 Sep 2025 06:27:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uz87G-0004cW-MD; Thu, 18 Sep 2025 02:27:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz87F-0004cJ-P0
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:27:37 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uz87C-000891-Ts
 for grub-devel@gnu.org; Thu, 18 Sep 2025 02:27:36 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58I5kFAH011288;
 Thu, 18 Sep 2025 06:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=BvTim9
 MxziKRM9ztCdNs0SX67PeXWole3tqVwfslA4Q=; b=JjmYNTGvyrVAD/BFwMEaqK
 SN9aIYpItebqquPFxNoyMrDk1gONxCjnHZ1uv4MnvDHvyFLUAq2smz6ch/BGHxnQ
 arNAs4YRzzBZ5oaRdXKp/lTUf86oHxXIr/VuGFDO49HpgReWxeDrAgaetEfEayDR
 8ujiE9+0UJZXcpeHK/yYdOmIzfzbdTkUe3sck072kJOk3slyzHeYgSfIaaJKSe/s
 X6O3lrcSllsxa2LgJnJpslieeQE+Co62S7xKj63reMbEjK8jKoIyaFFYnyHgCtKc
 /+PyVOfxx6GdVROW3V1GQC9MHV7fHbD1NsJC+qJqJDlIQ4eHviqR1z7an+p0Uhbg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4ng067-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:27:31 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58I51LpE029498;
 Thu, 18 Sep 2025 06:27:31 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 495kb15ecx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 18 Sep 2025 06:27:31 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58I6RTMF23003674
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 18 Sep 2025 06:27:30 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D5A6158065;
 Thu, 18 Sep 2025 06:27:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4537D58059;
 Thu, 18 Sep 2025 06:27:29 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 18 Sep 2025 06:27:29 +0000 (GMT)
MIME-Version: 1.0
Date: Thu, 18 Sep 2025 11:57:29 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, jan.setjeeilers@oracle.com,
 julian.klode@canonical.com, mate.kukri@canonical.com,
 pjones@redhat.com, msuchanek@suse.com, mlewando@redhat.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 sridharm@linux.ibm.com, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v11 20/22] docs/grub: Document signing GRUB under UEFI
In-Reply-To: <20250915110129.20898-21-sudhakar@linux.ibm.com>
References: <20250915110129.20898-1-sudhakar@linux.ibm.com>
 <20250915110129.20898-21-sudhakar@linux.ibm.com>
Message-ID: <daf8cf62d50bda26d9f093830b8e3758@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=MN5gmNZl c=1 sm=1 tr=0 ts=68cba653 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=T71Xw-UECeocL8Rl1AsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-GUID: Mq136M0_JrNxm9Vbp9IgPEAY4uYfewgr
X-Proofpoint-ORIG-GUID: Mq136M0_JrNxm9Vbp9IgPEAY4uYfewgr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfXwktw+oEzQkUX
 Qas/7hY8Gpef4uRM91xmc5YrWoKQ4MgrAn/byBdNXxjn/+8K9/8oMMiXXiGogxHps7I+EYr07Is
 1mil89VGW1G6gxpVEAcBx7s1il0PKvoaEHYA9wb+UzmLX5+Cr16C4XloxQ5BGF2eyxcaOBvVQxN
 ctll8tQC1LuW1MPfpxnhtUjTummQoHeGkiLj/Sa0Mbir36jXZ/fBtc14jFVI7aYi4fROwxx2vo6
 TNxT226UIifQwgUR8+RUeN3lNfX2dg0qnCxx7pI0GX3FEJmfTeqNUEoaENVvSljDcgI+CjiB6wD
 8XtGwm4Aav9MI9fuE0gP+BssV8HPyFbINWHbWblKpDCiLim5kOz+CzpvOEs2Yojh8RXUMQ2+SMT
 GfVhVLx/
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-18_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0
 malwarescore=0 adultscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509160204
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

T24gMjAyNS0wOS0xNSAxNjozMSwgU3VkaGFrYXIgS3VwcHVzYW15IHdyb3RlOgo+IEZyb206IERh
bmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IAo+IEJlZm9yZSBhZGRpbmcgaW5mb3JtYXRp
b24gYWJvdXQgaG93IEdSVUIgaXMgc2lnbmVkIHdpdGggYW4gYXBwZW5kZWQKPiBzaWduYXR1cmUg
c2NoZW1lLCBpdCdzIHdvcnRoIGFkZGluZyBzb21lIGluZm9ybWF0aW9uIGFib3V0IGhvdyBpdAo+
IGNhbiBjdXJyZW50bHkgYmUgc2lnbmVkIGZvciBVRUZJLgo+IAo+IFNpZ25lZC1vZmYtYnk6IERh
bmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0Pgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1
cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiBSZXZpZXdlZC1ieTogU3RlZmFuIEJl
cmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIg
PGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKUmV2aWV3ZWQtYnk6wqBBdm5pc2jCoENob3VoYW7C
oDxhdm5pc2hAbGludXguaWJtLmNvbT4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
