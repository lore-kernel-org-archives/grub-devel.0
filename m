Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D848DCAC592
	for <grub-devel@archiver.kernel.org>; Tue, 16 Sep 2025 17:27:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uyZSg-0006IB-Qu; Tue, 16 Sep 2025 13:27:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyZSc-0006H7-PC
 for grub-devel@gnu.org; Tue, 16 Sep 2025 13:27:22 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1uyZSa-0004d1-M3
 for grub-devel@gnu.org; Tue, 16 Sep 2025 13:27:22 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 58GH142Q006714;
 Tue, 16 Sep 2025 17:27:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=pI29wn
 3GdJArrVyhKfFYF1edrY+bwYOQ0nmdcqI35mg=; b=kEg6h5EiEv/RUCSQXj1b9M
 em5D6s+D+YKgsK0JV8L4/Jz3e2DUiHlVxqA2Wap4mtpug5Yc0jCE2w4tJAbwRfi3
 MY8GNwXRuccAuJA8X2c/ezdT8OM2QqHxHyFL5R//RXvAjhCjp3lwjmfc6Jl0hBh3
 /QT7dbtCqD//ikgQXDOsYiKffDBmys39nn38PlDKiZ9nwxQ/aYKcPdvFVCn+BjN2
 VYDd2ogTydAwoLZeA4lD6eUc8/HidNhfUQjxLq6eQsZQU28G0tQgz6j0GAD5my+H
 XPj9SkaJjNhOHAUzikj2RAi7wBFzHmXfiCsteKBHe0u/1zwaLUtzYtKBMSy/XSSQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 494y1x9u57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 17:27:18 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 58GFe3xH009486;
 Tue, 16 Sep 2025 17:27:18 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 495nn3ct5h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 16 Sep 2025 17:27:18 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 58GHRH3227460274
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Sep 2025 17:27:17 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5D71F58053;
 Tue, 16 Sep 2025 17:27:17 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0185658043;
 Tue, 16 Sep 2025 17:27:17 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 16 Sep 2025 17:27:16 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 16 Sep 2025 22:57:16 +0530
From: Avnish Chouhan <avnish@linux.ibm.com>
To: mchang@suse.com
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] getroot: Skip mount points in grub_find_device
In-Reply-To: <mailman.5114.1758024225.1197.grub-devel@gnu.org>
References: <mailman.5114.1758024225.1197.grub-devel@gnu.org>
Message-ID: <86254689759ae94568547ecb66c0f3ee@linux.ibm.com>
X-Sender: avnish@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwOTEzMDAxMCBTYWx0ZWRfX3lGsABOLoqLJ
 RPwfBlqNqIxZQbKeEm9+EpZgmy8eGwgMwyEDeJcGS4I1shv2dwjjxFWF7pItnE2rViHoMCSDNtv
 AS08o468waeUKw75ZEv6c/7+9B9AV1N17WboeVuN7HniPSleSdhxQW+bxXt5nkbiKE/v+r3OUaV
 1gT1cfMTAg5nYu+xcHTw6HDM/U4RFx+R92SZtGH8QvSlp1QsxvczJI7J8HNEC6JsQeCoOei7LZr
 4JEJTPfAWr/5vzqi8iK4WqZs3u+C7G4ViS1dd3xbE2nTSTNyYZstGnAECc8IhlFN19+keoynUQx
 4b+ihTxWSqBhG57JoBcBM8eLUMWL8bY6fhZ1QbK4Qsv/ocgFYqmUEUZmlU5cQjOSkJmiZOOf0/m
 kqdfCLgW
X-Proofpoint-ORIG-GUID: zPdPB0fpUzGm8fj5KcQDfAvBl9yKc2sv
X-Authority-Analysis: v=2.4 cv=euPfzppX c=1 sm=1 tr=0 ts=68c99df7 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=yJojWOMRYYMA:10 a=mDV3o1hIAAAA:8 a=iox4zFpeAAAA:8
 a=VnNF1IyMAAAA:8 a=znpxLJSuQSGZwCK_yJIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: zPdPB0fpUzGm8fj5KcQDfAvBl9yKc2sv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1117,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-09-16_02,2025-09-12_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2507300000 definitions=main-2509130010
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
TWVzc2FnZTogMwo+IERhdGU6IFR1ZSwgMTYgU2VwIDIwMjUgMTQ6Mzg6MDUgKzA4MDAKPiBGcm9t
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gVG86IFRoZSBkZXZlbG9wbWVudCBv
ZiBHTlUgR1JVQiA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+IFN1YmplY3Q6IFtQQVRDSF0gZ2V0cm9v
dDogU2tpcCBtb3VudCBwb2ludHMgaW4gZ3J1Yl9maW5kX2RldmljZQo+IE1lc3NhZ2UtSUQ6IDwy
MDI1MDkxNjA2MzgwNS4xODEzODgtMS1tY2hhbmdAc3VzZS5jb20+Cj4gCj4gVGhlIGdydWJfZmlu
ZF9kZXZpY2UgZnVuY3Rpb24gc2NhbnMgYSBzdGFydGluZyBkaXJlY3RvcnksIHR5cGljYWxseQo+
IC9kZXYsIGZvciBkZXZpY2UgZmlsZXMgd2l0aCBtYXRjaGluZyBtYWpvciBhbmQgbWlub3IgbnVt
YmVycy4gRHVyaW5nCj4gdGhpcyBwcm9jZXNzLCBpdCByZWN1cnNpdmVseSBkZXNjZW5kcyBpbnRv
IHN1YmRpcmVjdG9yaWVzLgo+IAo+IEhvd2V2ZXIsIHRoaXMgY2FuIHNpZ25pZmljYW50bHkgc2xv
dyBkb3duIHRoZSBzY2FuIGlmIGEgc3ViZGlyZWN0b3J5IGlzCj4gYSBtb3VudCBwb2ludCBub3Qg
cmVsYXRlZCB0byBkZXZ0bXBmcywgZXNwZWNpYWxseSBpZiBpdCBjb250YWlucyBhIAo+IGxhcmdl
Cj4gbnVtYmVyIG9mIGZpbGVzLgo+IAo+IFRoaXMgcGF0Y2ggbW9kaWZpZXMgZ3J1Yl9maW5kX2Rl
dmljZSgpIHRvIHNraXAgc3ViZGlyZWN0b3JpZXMgdGhhdCBhcmUKPiBtb3VudCBwb2ludHMuIEEg
bW91bnQgcG9pbnQgaXMgZGV0ZWN0ZWQgYnkgY29tcGFyaW5nIHRoZSBzdF9kZXYgb2YgdGhlCj4g
c3ViZGlyZWN0b3J5IGFnYWluc3QgdGhhdCBvZiB0aGUgcGFyZW50IG9yIHN0YXJ0aW5nIGRpcmVj
dG9yeS4gV2hpbGUKPiB0aGlzIG1ldGhvZCBkb2VzIG5vdCBjYXRjaCBhbGwgdHlwZXMgb2YgbW91
bnRzLCBmb3IgZWcgYmluZCBtb3VudHMsIGl0Cj4gaXMgYSBwcmFjdGljYWwgc29sdXRpb24gdGhh
dCBhdm9pZHMgdGhlIG5lZWQgdG8gcGFyc2UgCj4gL3Byb2Mvc2VsZi9tb3VudHMuCj4gCj4gU2ln
bmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKUmV2aWV3ZWQtYnk6
wqBBdm5pc2jCoENob3VoYW7CoDxhdm5pc2hAbGludXguaWJtLmNvbT4KCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
