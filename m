Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83E38F3C989
	for <grub-devel@archiver.kernel.org>; Tue, 24 Feb 2026 15:05:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vutyB-0001uz-9m; Tue, 24 Feb 2026 10:05:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krishang@imap.linux.ibm.com>)
 id 1vuswq-00048m-Pl
 for grub-devel@gnu.org; Tue, 24 Feb 2026 08:59:37 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <krishang@imap.linux.ibm.com>)
 id 1vuswp-0002AC-0H
 for grub-devel@gnu.org; Tue, 24 Feb 2026 08:59:36 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61O8xOTb2615756; Tue, 24 Feb 2026 13:53:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=vSCaxw
 uJpwa9M8H3em2haLTcDXeJDbHKkzE8SOb2QuA=; b=aWAftPs2uAp+GlK6ds9fF8
 6ECEryebnD3XpN2BA52lqPIWKfnaDE+x5C2+0dV7ASsbNneeL75UjFQHNaokmkaX
 yw2FR7IQtqE/7wdL0VbLq0hmoQmV5ZC+IsfwjitPc9Ch2xzNZ27tE3CxgaeRWimu
 nrvHo4vkmVKup57aJNDn+QNLxf1I+oNGK+dzSpdaOE4PZe1ZPEfTWdD0ynOdC6fP
 IVgHG2xa/I4YdPis7LAVOFxa/U42bmQ2Lk+g9I0WlNFi2XD9N4zwOJ4d7LVX4vRo
 naRHV3hdQYAkjnFUl7C68kB3/djz8BIdS0AoX7OmD3HRDji+GpjX69Hj7FyQrdHA
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4cf471uts7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 24 Feb 2026 13:53:17 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61OD8A8e030259;
 Tue, 24 Feb 2026 13:53:16 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4cfrhk8yw2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 24 Feb 2026 13:53:15 +0000
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61ODrEaL27394636
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 24 Feb 2026 13:53:14 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A5C1758050;
 Tue, 24 Feb 2026 13:53:14 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2D6E958045;
 Tue, 24 Feb 2026 13:53:14 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 24 Feb 2026 13:53:14 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 24 Feb 2026 19:23:13 +0530
From: krishang <krishang@imap.linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: brking@linux.ibm.com, mlewando@redhat.com, Avnish Chouhan
 <avnish@linux.ibm.com>
Subject: Re: [PATCH v8 0/6] NVMeoFC support on Grub
In-Reply-To: <20260223134411.90884-1-avnish@linux.ibm.com>
References: <20260223134411.90884-1-avnish@linux.ibm.com>
Message-ID: <ca9388a139c32951ec45d02a9183b086@imap.linux.ibm.com>
X-Sender: krishang@imap.linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: dB2kRsXjvVRBH1SOC0C57Ei1fA5u6sE9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjI0MDExMiBTYWx0ZWRfX8vu9KA43pCGz
 AZtNHlVEAClZEXdpBmBqYeMzkML/Wa/NPMb7bUmXJktcapHDs8EuOoFnZzn/NB1RV/GssA646Rq
 Sf+u9dfHB2Nb9U3ZqsZNp15bNFxtBzREnW7c7fFGf/OPWQ11e9HrTIlR0XuGvmojH9YGnKQbkV9
 2XrrDQqvnz0MzWuhKR7kcUgho0IDlVFcPLyp5pUejHkarsgsAvXBy7/tLEAjI4J7kYSbKYWdFoj
 dF8Nwq/UTIh5oxUb+bcB/+u1WO8mSJRA7yD+uz0lPHViA1GXGBoUBfGuOZhBdU3oOHQUi9x+UV3
 l8T93iwEc0nvuKJ4eqfj1pBdinm6wCyoxIXlWtJF1lNE/Y4I1C54Gfi3A17TsgNmtkWYaXjzrhS
 Yh0UO9F90bntS3vuIE25kYablP9nW89GMu9vhmjfvrPOlXGGn4qgcQLrYBmclc+w2Sg/Ex7W/96
 KhWreCtl+ftBG3Pn8wA==
X-Authority-Analysis: v=2.4 cv=R7wO2NRX c=1 sm=1 tr=0 ts=699dad4d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=VnNF1IyMAAAA:8
 a=9U3DQWDlU42_1T2GWD4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: dB2kRsXjvVRBH1SOC0C57Ei1fA5u6sE9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-24_02,2026-02-23_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1034 impostorscore=0 phishscore=0 spamscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602240112
Received-SPF: none client-ip=148.163.156.1;
 envelope-from=krishang@imap.linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.358, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.659,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 24 Feb 2026 10:04:57 -0500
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

T24gMjAyNi0wMi0yMyAxOToxNCwgQXZuaXNoIENob3VoYW4gd3JvdGU6CgpUZXN0ZWQtYnk6IEty
aXNoYW4gR29wYWwgU2FyYXN3YXQgPGtyaXNoYW5nQGxpbnV4LmlibS5jb20+CgpSZWdhcmRzLApL
cmlzaGFuCgo+IFRoaXMgcGF0Y2ggc2VyaWVzIGFkZHMgc3VwcG9ydCBvZiBOVk1lb0ZDIGFuZCBO
Vk1lIE11bHRpcGF0aCBzcGxpdHRlcgo+IG9uIGdydWIuIEl0IGNvbnNpc3RzIG9mIHNpeAo+IHBh
dGNoZXMuCj4gCj4gUGF0Y2ggMS82IAo+ICgwMDAxLWllZWUxMjc1LXBvd2VycGMtaW1wbGVtZW50
cy1maWJyZS1jaGFubmVsLWRpc2NvdmVyeS0ucGF0Y2gpOgo+IGdydWItb2ZwYXRobmFtZSBkb2Vz
bid0IHdvcmsgd2l0aCBmaWJyZSBjaGFubmVsIGJlY2F1c2UgdGhlcmUgaXMgbm8KPiBmdW5jdGlv
biBjdXJyZW50bHkgaW1wbGVtZW50ZWQgZm9yIGl0Lgo+IFRoaXMgcGF0Y2ggZW5hYmxlcyBpdCBi
eSBwcml2aWRpbmcgYSBmdW5jdGlvbiB0aGF0IGxvb2tzIGZvciB0aGUgcG9ydAo+IG5hbWUsIGJ1
aWxkaW5nIHRoZSBlbnRpcmUgcGF0aCBmb3IgT0YgZGV2aWNlcy4KPiAKPiBQYXRjaCAyLzYoMDAw
Mi1pZWVlMTI3NS1pbXBsZW1lbnQtRkNQLW1ldGhvZHMtZm9yLVdXUE4tYW5kLUxVTnMucGF0Y2gp
Ogo+IFRoaXMgcGF0Y2ggZW5hYmxlcyB0aGUgZmNwLXRhcmdldHMgYW5kIGZjcC1sdW5zIG1ldGhv
ZHMgd2hpY2ggYXJlCj4gcmVzcG9uc2libGUgdG8gZ2V0IFdXUE5zIGFuZCBMVU5zIGZvciBmaWJy
ZSBjaGFubmVsIGRldmljZXMuCj4gVGhvc2UgbWV0aG9kcyBhcmUgc3BlY2lhbGx5IG5lY2Vzc2Fy
eSBpZiB0aGUgYm9vdCBkaXJlY3RvcnkgYW5kIGdydWIKPiBpbnN0YWxsYXRpb24gYXJlIGluIGRp
ZmZlcmVudCBGQ1AgZGlza3MsIGFsbG93aW5nIHRoZSBkZXZfaXRlcmF0ZSgpCj4gdG8gZmluZCB0
aGUgV1dQTnMgYW5kIExVTnMgd2hlbiBjYWxsZWQgYnkgc2VhcmNoZnMudXVpZCB0b29sLgo+IAo+
IFBhdGNoIDMvNigwMDAzLWNoYW5nZS1wYXJ0aXRpb24tcGFyc2VyLnBhdGNoKToKPiBVc3VhbGx5
IGdydWIgd2lsbCBwYXJzZSB0aGUgUEZXIGFyZ3VtZW50cyBieSBzZWFyY2hpbmcgZm9yIHRoZSBm
aXJzdAo+IG9jY3VyZW5jZSBvZiB0aGUgY2hhcmFjdGVyICc6Jy4KPiBIb3dldmVyLCB3ZSBjYW4g
aGF2ZSB0aGlzIGNoYXIgbW9yZSB0aGFuIG9uY2Ugb24gTlFOLgo+IFRoaXMgcGF0Y2ggY2hhbmdl
cyB0aGUgbG9naWMgdG8gZmluZCB0aGUgbGFzdCBvY2N1cmVuY2Ugb2YgdGhpcyBjaGFyCj4gc28g
d2UgY2FuIGdldCB0aGUgcHJvcGVyIHZhbHVlcwo+IGZvciBOVk1lb0ZDCj4gCj4gUGF0Y2ggNC82
KDAwMDQtaWVlZTEyNzUtYWRkLXN1cHBvcnQtZm9yLU5WTWVvRkMucGF0Y2gpOgo+IFRoaXMgcGF0
Y2ggaW1wbGVtZW50cyB0aGUgZnVuY3Rpb25zIHRvIHNjYW4gYW5kIGRpc2NvdmVyeSBvZiBOVk1l
b0ZDLgo+IAo+IFBhdGNoIAo+IDUvNigwMDA1LWllZWUxMjc1LW9mcGF0aC1lbmFibGUtTlZNZW9G
LWxvZ2ljYWwtZGV2aWNlLXRyYW5zbGEucGF0Y2gpOgo+IFRoaXMgcGF0Y2ggYWRkIGNvZGUgdG8g
ZW5hYmxlIHRoZSB0cmFuc2xhdGlvbiBvZiBsb2dpY2FsIGRldmljZXMgdG8KPiB0aGUgb2YgTlZN
ZW9GQyBwYXRocy4KPiAKPiBQYXRjaCAKPiA2LzYoMDAwNi1pZWVlMTI3NS1zdXBwb3J0LWFkZGVk
LWZvci1tdWx0aXBsZS1udm1lLWJvb3RwYXRocy5wYXRjaCkKPiBUaGlzIHBhdGNoIHNldHMgbXVw
bHRpcGxlIE5WTWUgYm9vdC1kZXZpY2VzIGZvciBtb3JlIHJvYnVzdCBib290Lgo+IFNjZW5hcmlv
IHdoZXJlIE5WTWUgbXVsdGlwYXRocyBhcmUgYXZhaWxhYmxlLCBhbGwgdGhlIGF2YWlsYWJsZQo+
IGJvb3RwYXRocyAoTWF4IDUpCj4gd2lsbCBiZSBhZGRlZCBhcyB0aGUgYm9vdC1kZXZpY2UuCj4g
Cj4gQXZuaXNoIENob3VoYW4gKDUpOgo+ICAgaWVlZTEyNzU6IGltcGxlbWVudCBGQ1AgbWV0aG9k
cyBmb3IgV1dQTiBhbmQgTFVOcwo+ICAgaWVlZTEyNzU6IGNoYW5nZSB0aGUgbG9naWMgb2YgaWVl
ZTEyNzVfZ2V0X2RldmFyZ3MoKQo+ICAgaWVlZTEyNzU6IGFkZCBzdXBwb3J0IGZvciBOVk1lb0ZD
Cj4gICBpZWVlMTI3NTogb2ZwYXRoIGVuYWJsZSBOVk1lb0YgbG9naWNhbCBkZXZpY2UgdHJhbnNs
YXRlCj4gICBpZWVlMTI3NTogc3VwcG9ydCBhZGRlZCBmb3IgbXVsdGlwbGUgbnZtZSBib290cGF0
aHMKPiAKPiBEaWVnbyBEb21pbmdvcyAoMSk6Cj4gICBpZWVlMTI3NS9wb3dlcnBjOiBpbXBsZW1l
bnRzIGZpYnJlIGNoYW5uZWwgZGlzY292ZXJ5IGZvciBvZnBhdGhuYW1lCj4gCj4gIGdydWItY29y
ZS9kaXNrL2llZWUxMjc1L29mZGlzay5jCj4gIGdydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5m
dy5jCj4gIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+ICBncnViLWNvcmUvb3NkZXAv
dW5peC9wbGF0Zm9ybS5jCj4gIGluY2x1ZGUvZ3J1Yi91dGlsL29mcGF0aC5oCj4gIGluY2x1ZGUv
Z3J1Yi91dGlsL2luc3RhbGwuaAo+ICA2IGZpbGVzIGNoYW5nZWQKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
