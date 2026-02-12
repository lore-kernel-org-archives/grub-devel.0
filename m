Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4A41EEA86B
	for <grub-devel@archiver.kernel.org>; Thu, 12 Feb 2026 22:52:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqfXH-0003M1-LH; Thu, 12 Feb 2026 17:51:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1vqfXF-0003KW-PU
 for grub-devel@gnu.org; Thu, 12 Feb 2026 17:51:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1vqfXD-0008BU-Vd
 for grub-devel@gnu.org; Thu, 12 Feb 2026 17:51:45 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61CDOJsg3414107
 for <grub-devel@gnu.org>; Thu, 12 Feb 2026 22:51:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Bbf7NT
 qAJxSTLrVCuUFz96ixrVUj897/H1UpkgKqSsk=; b=ktHETKcdenwSY1fFqoRKjn
 pfCwenv0Y8wfyZZHWrowkch1EdZSsCk0d2SdQXoW8pZ+L99imjmIvZ1MU9ovV7DU
 HSUNytbvp/3f1loT5soQWgLtR6avJX1a5WiJnWcXZme6LdG51SigC2Jia7e4897N
 t+KcJeSleG+iMLYs6VuJF6pchLDWmf3uAxwTRflgGJT0+FV193XoBhtw+UWBBLOV
 111w7JspzjVWGrIj/Z1ytELcLDbdK8iBlWcuurF8PuLAywLVJTbv5QPmXduf3HaI
 C5XwmBTatIJ2kj4hDQYtqr/VqmxCclcFiIo8i/HEL3CmZNKD+R+WN3UzXrhybGqA
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4c696vdm47-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 12 Feb 2026 22:51:41 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61CJjjr0002548
 for <grub-devel@gnu.org>; Thu, 12 Feb 2026 22:51:41 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4c6fqsvqxq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 12 Feb 2026 22:51:40 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61CMpdmb65405392
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 12 Feb 2026 22:51:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0AF875805A;
 Thu, 12 Feb 2026 22:51:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A447A58051;
 Thu, 12 Feb 2026 22:51:37 +0000 (GMT)
Received: from [9.124.219.71] (unknown [9.124.219.71])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 12 Feb 2026 22:51:37 +0000 (GMT)
Message-ID: <bb9b0910-e9b1-41ac-ad0b-8a06f098ba72@linux.ibm.com>
Date: Fri, 13 Feb 2026 04:21:35 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/6] NVMeoFC support on Grub
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Avnish Chouhan <avnish@linux.ibm.com>
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Sridhar Markonda <sridharm@linux.ibm.com>
References: <20250730053405.41417-1-avnish@linux.ibm.com>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <20250730053405.41417-1-avnish@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: NNdNS0BwPinv64z-3twBzBluLTk0eDKd
X-Proofpoint-ORIG-GUID: NNdNS0BwPinv64z-3twBzBluLTk0eDKd
X-Authority-Analysis: v=2.4 cv=JdWxbEKV c=1 sm=1 tr=0 ts=698e597d cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Mpw57Om8IfrbqaoTuvik:22 a=GgsMoib0sEa3-_RKJdDe:22 a=mDV3o1hIAAAA:8
 a=_MVtQiHNU3d_RgEq_agA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjEyMDE3NyBTYWx0ZWRfX8BLAtchC+7Sc
 I6snR5pL8FP09OIaakAeq9ijbftSSEMrpqDZ9rAjXaIpikZKaqSD+sp4xsixhCh8W4/2ewn+1cf
 2VgzbUvh6AFCjr0yX/aL8QGBl8rJc2xyg07p6um2uWXH6JVGckpVNs72SOdwGa5F6CVI1jFPXAX
 S39+BjmYM44OHgMlNNxeVW14JyA6YUXZG8f7JlFRgLRGQP5OHqJNAojNlbv5U6zRmBYWyCFy5Kt
 kS6jiNsRx1YP6YC44ael+cTMP05k2SHOZtl3jdhXoubrfUYX5jfBAD4O1emZeUHJH409irLEEnp
 z36z84CbGnHIhqFcofCq7WX9xNKEBxUNG3PwVujaBoBFZKPYszLE3xzl6BClJ+Oy7Mens9fAaMM
 xA4og/0XH+ckvqcKBTNYaq0E/BGXLk12taXfgXHd0vfuhXSfOSlJBc82PedtOisISm5+mu2jTGh
 Llq5Q7XTmNe1GOw8uPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-12_05,2026-02-12_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 bulkscore=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2601150000
 definitions=main-2602120177
Received-SPF: pass client-ip=148.163.158.5; envelope-from=ssrish@linux.ibm.com;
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

SGkgQXZuaXNoLAoKTm90aWNlZCB0aGUgZm9sbG93aW5nIGJ1aWxkIGVycm9yIG9uIHRoZSBwb3dl
cnBjLWllZWUxMjc1IHBsYXRmb3JtLgoKZGlzay9pZWVlMTI3NS9vZmRpc2suYzoyODg6NTA6IGVy
cm9yOiDigJhFWFRFTkRfUEFUSF82NOKAmSB1bmRlY2xhcmVkIChmaXJzdCAKdXNlIGluIHRoaXMg
ZnVuY3Rpb24pCiDCoCAyODggfMKgIMKgYnVmID0gZ3J1Yl9tYWxsb2MgKGdydWJfc3RybGVuIChh
bGlhcy0+cGF0aCkgKyBFWFRFTkRfUEFUSF82NCk7CgpkaXNrL2llZWUxMjc1L29mZGlzay5jOiBJ
biBmdW5jdGlvbiDigJhkZXZfaXRlcmF0ZV9mY3BfbnZtZW9m4oCZOgpkaXNrL2llZWUxMjc1L29m
ZGlzay5jOjM5Njo1MDogZXJyb3I6IOKAmEVYVEVORF9QQVRIXzUxMuKAmSB1bmRlY2xhcmVkIAoo
Zmlyc3QgdXNlIGluIHRoaXMgZnVuY3Rpb24pCiDCoCAzOTYgfMKgIMKgYnVmID0gZ3J1Yl9tYWxs
b2MgKGdydWJfc3RybGVuIChhbGlhcy0+cGF0aCkgKyBFWFRFTkRfUEFUSF81MTIpOwoKCkJ1aWxk
IFN0ZXBzIGZvbGxvd2VkOgoKMS4gQXBwbHkgdGhpcyBwYXRjaCBzZXJpZXMgb24gdG9wIG9mIGxh
dGVzdCBHUlVCIDIgZnJvbSAKaHR0cHM6Ly9jZ2l0LmdpdC5zYXZhbm5haC5nbnUub3JnL2NnaXQv
Z3J1Yi5naXQvCjIuIC4vY29uZmlndXJlCjMuIG1ha2UKCgpjb25maWcgb3B0aW9ucyBmb3IgdGhl
IGJ1aWxkCgoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqCkdSVUIyIHdpbGwgYmUgY29tcGlsZWQgd2l0aCBmb2xsb3dpbmcgY29tcG9uZW50czoK
UGxhdGZvcm06IHBvd2VycGMtaWVlZTEyNzUKV2l0aCBkZXZtYXBwZXIgc3VwcG9ydDogWWVzCldp
dGggbWVtb3J5IGRlYnVnZ2luZzogTm8KV2l0aCBkaXNrIGNhY2hlIHN0YXRpc3RpY3M6IE5vCldp
dGggYm9vdCB0aW1lIHN0YXRpc3RpY3M6IE5vCmVmaWVtdSBydW50aW1lOiBObyAob25seSBhdmFp
bGFibGUgb24gaTM4NikKZ3J1Yi1ta2ZvbnQ6IFllcwpncnViLW1vdW50OiBZZXMKZ3J1Yi1wcm90
ZWN0OiBObyAobmVlZCBsaWJ0YXNuMSBsaWJyYXJ5KQpzdGFyZmllbGQgdGhlbWU6IFllcwpXaXRo
IERlamFWdVNhbnMgZm9udCBmcm9tIC91c3Ivc2hhcmUvZm9udHMvZGVqYXZ1LXNhbnMtZm9udHMv
RGVqYVZ1U2Fucy50dGYKV2l0aCBsaWJ6ZnMgc3VwcG9ydDogTm8gKG5lZWQgemZzIGxpYnJhcnkp
CkJ1aWxkLXRpbWUgZ3J1Yi1ta2ZvbnQ6IFllcwpXaXRob3V0IHVuaWZvbnQKV2l0aCBsaWJsem1h
IGZyb20gLWxsem1hIChzdXBwb3J0IGZvciBYWi1jb21wcmVzc2VkIG1pcHMgaW1hZ2VzKQpXaXRo
IHN0YWNrIHNtYXNoaW5nIHByb3RlY3RvcjogTm8KKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKgoKCkFtIEkgbWlzc2luZyBzb21ldGhpbmcgaGVy
ZT8KUGxlYXNlIGxldCBtZSBrbm93LgoKdGhhbmtzLApTcmlzaC4KCk9uIDcvMzAvMjUgMTE6MDMg
QU0sIEF2bmlzaCBDaG91aGFuIHdyb3RlOgo+IFRoaXMgcGF0Y2ggc2VyaWVzIGFkZHMgc3VwcG9y
dCBvZiBOVk1lb0ZDIGFuZCBOVk1lIE11bHRpcGF0aCBzcGxpdHRlciBvbiBncnViLiBJdCBjb25z
aXN0cyBvZiBzaXgKPiBwYXRjaGVzLgo+Cj4gUGF0Y2ggMS82ICgwMDAxLWllZWUxMjc1LXBvd2Vy
cGMtaW1wbGVtZW50cy1maWJyZS1jaGFubmVsLWRpc2NvdmVyeS0ucGF0Y2gpOgo+IGdydWItb2Zw
YXRobmFtZSBkb2Vzbid0IHdvcmsgd2l0aCBmaWJyZSBjaGFubmVsIGJlY2F1c2UgdGhlcmUgaXMg
bm8KPiBmdW5jdGlvbiBjdXJyZW50bHkgaW1wbGVtZW50ZWQgZm9yIGl0Lgo+IFRoaXMgcGF0Y2gg
ZW5hYmxlcyBpdCBieSBwcml2aWRpbmcgYSBmdW5jdGlvbiB0aGF0IGxvb2tzIGZvciB0aGUgcG9y
dAo+IG5hbWUsIGJ1aWxkaW5nIHRoZSBlbnRpcmUgcGF0aCBmb3IgT0YgZGV2aWNlcy4KPgo+IFBh
dGNoIDIvNigwMDAyLWllZWUxMjc1LWltcGxlbWVudC1GQ1AtbWV0aG9kcy1mb3ItV1dQTi1hbmQt
TFVOcy5wYXRjaCk6Cj4gVGhpcyBwYXRjaCBlbmFibGVzIHRoZSBmY3AtdGFyZ2V0cyBhbmQgZmNw
LWx1bnMgbWV0aG9kcyB3aGljaCBhcmUKPiByZXNwb25zaWJsZSB0byBnZXQgV1dQTnMgYW5kIExV
TnMgZm9yIGZpYnJlIGNoYW5uZWwgZGV2aWNlcy4KPiBUaG9zZSBtZXRob2RzIGFyZSBzcGVjaWFs
bHkgbmVjZXNzYXJ5IGlmIHRoZSBib290IGRpcmVjdG9yeSBhbmQgZ3J1Ygo+IGluc3RhbGxhdGlv
biBhcmUgaW4gZGlmZmVyZW50IEZDUCBkaXNrcywgYWxsb3dpbmcgdGhlIGRldl9pdGVyYXRlKCkK
PiB0byBmaW5kIHRoZSBXV1BOcyBhbmQgTFVOcyB3aGVuIGNhbGxlZCBieSBzZWFyY2hmcy51dWlk
IHRvb2wuCj4KPiBQYXRjaCAzLzYoMDAwMy1jaGFuZ2UtcGFydGl0aW9uLXBhcnNlci5wYXRjaCk6
Cj4gVXN1YWxseSBncnViIHdpbGwgcGFyc2UgdGhlIFBGVyBhcmd1bWVudHMgYnkgc2VhcmNoaW5n
IGZvciB0aGUgZmlyc3Qgb2NjdXJlbmNlIG9mIHRoZSBjaGFyYWN0ZXIgJzonLgo+IEhvd2V2ZXIs
IHdlIGNhbiBoYXZlIHRoaXMgY2hhciBtb3JlIHRoYW4gb25jZSBvbiBOUU4uCj4gVGhpcyBwYXRj
aCBjaGFuZ2VzIHRoZSBsb2dpYyB0byBmaW5kIHRoZSBsYXN0IG9jY3VyZW5jZSBvZiB0aGlzIGNo
YXIgc28gd2UgY2FuIGdldCB0aGUgcHJvcGVyIHZhbHVlcwo+IGZvciBOVk1lb0ZDCj4KPiBQYXRj
aCA0LzYoMDAwNC1pZWVlMTI3NS1hZGQtc3VwcG9ydC1mb3ItTlZNZW9GQy5wYXRjaCk6Cj4gVGhp
cyBwYXRjaCBpbXBsZW1lbnRzIHRoZSBmdW5jdGlvbnMgdG8gc2NhbiBhbmQgZGlzY292ZXJ5IG9m
IE5WTWVvRkMuCj4KPiBQYXRjaCA1LzYoMDAwNS1pZWVlMTI3NS1vZnBhdGgtZW5hYmxlLU5WTWVv
Ri1sb2dpY2FsLWRldmljZS10cmFuc2xhLnBhdGNoKToKPiBUaGlzIHBhdGNoIGFkZCBjb2RlIHRv
IGVuYWJsZSB0aGUgdHJhbnNsYXRpb24gb2YgbG9naWNhbCBkZXZpY2VzIHRvIHRoZSBvZiBOVk1l
b0ZDIHBhdGhzLgo+Cj4gUGF0Y2ggNi82KDAwMDYtaWVlZTEyNzUtc3VwcG9ydC1hZGRlZC1mb3It
bXVsdGlwbGUtbnZtZS1ib290cGF0aHMucGF0Y2gpCj4gVGhpcyBwYXRjaCBzZXRzIG11cGx0aXBs
ZSBOVk1lIGJvb3QtZGV2aWNlcyBmb3IgbW9yZSByb2J1c3QgYm9vdC4KPiBTY2VuYXJpbyB3aGVy
ZSBOVk1lIG11bHRpcGF0aHMgYXJlIGF2YWlsYWJsZSwgYWxsIHRoZSBhdmFpbGFibGUgYm9vdHBh
dGhzIChNYXggNSkKPiB3aWxsIGJlIGFkZGVkIGFzIHRoZSBib290LWRldmljZS4KPgo+IEF2bmlz
aCBDaG91aGFuICg1KToKPiAgICBpZWVlMTI3NTogaW1wbGVtZW50IEZDUCBtZXRob2RzIGZvciBX
V1BOIGFuZCBMVU5zCj4gICAgaWVlZTEyNzU6IGNoYW5nZSB0aGUgbG9naWMgb2YgaWVlZTEyNzVf
Z2V0X2RldmFyZ3MoKQo+ICAgIGllZWUxMjc1OiBhZGQgc3VwcG9ydCBmb3IgTlZNZW9GQwo+ICAg
IGllZWUxMjc1OiBvZnBhdGggZW5hYmxlIE5WTWVvRiBsb2dpY2FsIGRldmljZSB0cmFuc2xhdGUK
PiAgICBpZWVlMTI3NTogc3VwcG9ydCBhZGRlZCBmb3IgbXVsdGlwbGUgbnZtZSBib290cGF0aHMK
Pgo+IERpZWdvIERvbWluZ29zICgxKToKPiAgICBpZWVlMTI3NS9wb3dlcnBjOiBpbXBsZW1lbnRz
IGZpYnJlIGNoYW5uZWwgZGlzY292ZXJ5IGZvciBvZnBhdGhuYW1lCj4KPiAgIGdydWItY29yZS9k
aXNrL2llZWUxMjc1L29mZGlzay5jCj4gICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncu
Ywo+ICAgZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L29mcGF0aC5jCj4gICBncnViLWNvcmUvb3NkZXAv
dW5peC9wbGF0Zm9ybS5jCj4gICBpbmNsdWRlL2dydWIvdXRpbC9vZnBhdGguaAo+ICAgaW5jbHVk
ZS9ncnViL3V0aWwvaW5zdGFsbC5oCj4gICA2IGZpbGVzIGNoYW5nZWQKPgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
