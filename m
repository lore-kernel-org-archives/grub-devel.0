Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9F91CAC5A0
	for <grub-devel@archiver.kernel.org>; Wed, 17 Sep 2025 17:28:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyvwX-0002qw-4D; Wed, 17 Sep 2025 13:27:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyvwT-0002qG-M9
 for grub-devel@gnu.org; Wed, 17 Sep 2025 13:27:41 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyvwS-0004h3-3s
 for grub-devel@gnu.org; Wed, 17 Sep 2025 13:27:41 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58H9r4va031219;
 Wed, 17 Sep 2025 17:27:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=lTuG+k
 qLsIHajFJLyzqCBrnA1/FkYWPSYX+PW993L0Y=; b=JPIZrQn2tjUcO0bIk/EmvT
 HeJOQ+q7QfxwmVQ5syozzjHrHI8ZYug3jGbnvaRENIM15131sh9Gnv4Qi5+q2gq/
 YGbMIKdhqOhf9SfPvRUjt05miLNItp3s2wwcxNsJt++ejmAg8tTMvErrmcJUxYkM
 AszgFKGgz/UmhTpY9oKrrW4Nn84RJkBPFoi+NFVlwPTxKSiKfGa7J68esfriUqIX
 enDlcH/xy6g+g2pxZQj8VSp5g4Uxna5VqryHPp2mXJ7ldDlZrO6xFIUdy5+K+2rD
 fBgUudCT7CbLhOKKXXMOqtTwSWTmb9gt7ae/sf2T+RUdTJ6+pich56aTTGlApCsA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4hna1x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:27:37 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 58HHRD8n010286;
 Wed, 17 Sep 2025 17:27:37 GMT
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 497g4hna1u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:27:37 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58HF1ATa018649;
 Wed, 17 Sep 2025 17:27:36 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 495n5mj8fn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 17 Sep 2025 17:27:36 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58HHRZg65702258
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 17 Sep 2025 17:27:35 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 85CBC58055;
 Wed, 17 Sep 2025 17:27:35 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 40F075804B;
 Wed, 17 Sep 2025 17:27:35 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 17 Sep 2025 17:27:35 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 17 Sep 2025 22:57:34 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 ngompa13@gmail.com, mlewando@redhat.com
Subject: Re: [PATCH v2 6/9] util/grub-editenv: wire list_variables to optional
 fs_envblk
In-Reply-To: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
References: <mailman.4164.1757927381.1199.grub-devel@gnu.org>
Message-ID: <a28d7837cf31d401b5faa1bca4a841f3@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: tVxxCDLVLa1sa2Lx5PlOS0uxHwiVla66
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTE2MDIwNCBTYWx0ZWRfXxopWIZ5FhO2L
 dxjtXOmSoKfvIl93aVmRmsBkX+3BiMUc0655yrM18z5kO9XM/CPdPUrnLsMFZ+g9Clg2AqiVhuo
 +kvII3SHBdmEj0QRNfbOe5RGNDdS9EfPzatI8EA+3bhHIqLnq4BxLsR796mSUlSdXcu0ahFlyIi
 FtTcMsnwzfOJpjFs1ZRoov6e+nHMHGrrKghn7px9o5N400uVbFl2SZR4qvupeRzZ/QOqlnO+hae
 qrs+9D36VjI7Z6q+rIunNWr2CS9bd62Mly5yAm8Ks3XUiDQ1XLYH9JRIyuNkmvumD8xgKl+Thmr
 d9y81IlA8WNP1VZN2QWbTwnM/sP34DQrpdilzLFg+2DWvr5MNCPDdz0WmDCriUAIhI3S30oa3lf
 iiTCV2b5
X-Proofpoint-GUID: HY1IooJSQpw0EHk5jhLhR1404ZIYnJCN
X-Authority-Analysis: v=2.4 cv=co2bk04i c=1 sm=1 tr=0 ts=68caef89 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=PuxJYK_05NVlO_ucwJMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-17_01,2025-09-17_02,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0
 phishscore=0 malwarescore=0 spamscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2507300000 definitions=main-2509160204
Received-SPF: pass client-ip=148.163.156.1; envelope-from=avnish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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

T24gMjAyNS0wOS0xNSAxNDozOSwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcgd3JvdGU6Cj4g
TWVzc2FnZTogMgo+IERhdGU6IE1vbiwgMTUgU2VwIDIwMjUgMTc6MDg6NDUgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IENjOiBOZWFsIEdvbXBhIDxuZ29tcGEx
M0BnbWFpbC5jb20+LAlNYXJ0YSBMZXdhbmRvd3NrYQo+IAk8bWxld2FuZG9AcmVkaGF0LmNvbT4K
PiBTdWJqZWN0OiBbUEFUQ0ggdjIgNi85XSB1dGlsL2dydWItZWRpdGVudjogd2lyZSBsaXN0X3Zh
cmlhYmxlcyB0bwo+IAlvcHRpb25hbCBmc19lbnZibGsKPiBNZXNzYWdlLUlEOiA8MjAyNTA5MTUw
OTA4NDguMTMxOTM3LTctbWNoYW5nQHN1c2UuY29tPgo+IAo+IFRoaXMgcGF0Y2ggdXBkYXRlcyBs
aXN0X3ZhcmlhYmxlcyBzbyB0aGF0IGl0IGFsc28gcHJpbnRzIGVudHJpZXMgZnJvbQo+IHRoZSBl
eHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIG9uZSBpcyBwcmVzZW50LiBUaGUgZnVuY3Rp
b24gZmlyc3QKPiBsaXN0cyBhbGwgdmFyaWFibGVzIGZyb20gdGhlIGZpbGUgYmFzZWQgZW52Ymxr
LCB0aGVuIGl0ZXJhdGVzIG92ZXIgdGhlCj4gZXh0ZXJuYWwgZW52YmxrIGFuZCBwcmludHMgdGhv
c2UgYXMgd2VsbC4KPiAKPiBUaGUgb3V0cHV0IGZvcm1hdCByZW1haW5zIHRoZSBzYW1lIGFzIGJl
Zm9yZS4gVGhlIGNoYW5nZSBtYWtlcyBpdAo+IHBvc3NpYmxlIHRvIGluc3BlY3QgdmFyaWFibGVz
IHJlZ2FyZGxlc3Mgb2Ygd2hldGhlciB0aGV5IGFyZSBzdG9yZWQgaW4KPiB0aGUgZmlsZSBlbnZi
bGsgb3IgaW4gdGhlIHJlc2VydmVkIGJsb2NrLgo+IAo+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwg
Q2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KClJldmlld2VkLWJ5OsKgQXZuaXNowqBDaG91aGFuwqA8
YXZuaXNoQGxpbnV4LmlibS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
