Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D5A8C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 27 Nov 2023 14:27:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r7cZy-0004hY-2i; Mon, 27 Nov 2023 09:27:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7cZv-0004gZ-0F
 for grub-devel@gnu.org; Mon, 27 Nov 2023 09:27:15 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r7cZt-0007Yk-1C
 for grub-devel@gnu.org; Mon, 27 Nov 2023 09:27:14 -0500
Received: from pps.filterd (m0353722.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3ARE3Oka014922; Mon, 27 Nov 2023 14:27:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=VJxx9ssOeQQ6ZPw1ifZQ1gwMFYSY9q9EQHnPBBDi3vg=;
 b=lV41xLiWizJOyG2IPxvI/BGaFGOm+bnXXpFpSPsoKVtjoujmuOlrNCtHmGoRiUOCkCXg
 Z3/jAJ/wMKpk1KpX6/g2bvH0+hXDooCn7AsaJtipenp6cOQyhcR491mDcJ7wuns1Xx2p
 fNdC2z/6JXAprVowF6xwDX7IS2sKleBuPNx7DQGx/0v8vz2E6PwVTNZ0ahdlPWJj/VbE
 5Q84yNTcz5iJLpwm7xZGjfRu6EErE06De6CUZXWbeONJBOCerGJmLRIqQcji0qDXWg+2
 Ptuv1T22CONOhIYoQIIsbKC+N2nhADTfgsMuA/kzq2x8zBx/lgotm34gk/nloxTp2DjC UQ== 
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3umv989djj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 14:27:04 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AREJtQd009217; Mon, 27 Nov 2023 14:27:03 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ukumy9bd8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 27 Nov 2023 14:27:03 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3ARER1ar26214660
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 27 Nov 2023 14:27:01 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 254395805F;
 Mon, 27 Nov 2023 14:27:01 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 739435805A;
 Mon, 27 Nov 2023 14:27:00 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 27 Nov 2023 14:27:00 +0000 (GMT)
Message-ID: <9f7d4cfe-7f8e-4187-afb5-40d14a415c53@linux.ibm.com>
Date: Mon, 27 Nov 2023 09:26:59 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Content-Language: en-US
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
References: <20231127115853.718827-1-stefanb@linux.ibm.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231127115853.718827-1-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZQAw4uHSDleA0IttE6xOIwY0rmahrHuT
X-Proofpoint-GUID: ZQAw4uHSDleA0IttE6xOIwY0rmahrHuT
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-27_11,2023-11-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 bulkscore=0 mlxscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 spamscore=0 mlxlogscore=999 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2311060000 definitions=main-2311270097
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

CgpPbiAxMS8yNy8yMyAwNjo1OCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiBUaGlzIHNlcmllcyBv
ZiBwYXRjaGVzIGNvbnZlcnRzIHRoZSBQb3dlclBDIGllZWUxMjc1IG1lbW9yeSBhbGxvY2F0b3IK
PiBmb3Iga2VybmVsIGFuZCBpbml0cmQgdG8gdXNlIHRoZSAoUG93ZXJQQykgcmVnaW9uc19jbGFp
bSBtZW1vcnkgYWxsb2NhdG9yCj4gdGhhdCB0YWtlcyBpbnRvIGFjY291bnQgbWVtb3J5IHJlZ2lv
bnMgdGhhdCBhcmUgbm90IGFsbG93ZWQgdG8gYmUgdXNlZCwKPiBzdWNoIGFzIHRoZSBnYXAgYmV0
d2VlbiA2NDBNQiBhbmQgNzY4TUIgYXMgd2VsbCBhcyBtZW1vcnkgcmVnaW9ucyBiZXlvbmQKPiBh
biBhZGRyZXNzIGluIGNhc2UgYW4gZmFkdW1wIGlzIHByZXNlbnQuIE90aGVyd2lzZSB0aG9zZSB0
d28gY291bGQgYmUKPiBsb2FkZWQgaW50byByZXN0cmljdGVkIG1lbW9yeSByZWdpb25zIGFuZCBl
aXRoZXIgY2F1c2UgYSBjcmFzaCBvcgo+IGNvcnJ1cHRpb24gb2YgdGhlIGZhZHVtcC4KPiAKPiBJ
IGFkanVzdGVkIHRoZSBrZXJuZWwgYW5kIGluaXRyZCBsb2FkIGluIGxvYWRlci9wb3dlcnBjL2ll
ZWUxMjc1IHRvIHVzZQo+IHRoZSBuZXcgbWVtb3J5IGFsbG9jYXRvciBvbmx5IG9uIFBvd2VyVk0g
YW5kIFBvd2VyS1ZNIHNpbmNlIHRoaXMgY29kZSBpcwo+IHNoYXJlZCB3aXRoIG90aGVyIHBsYXRm
b3Jtcywgc3VjaCBhcyBvbGQgUG93ZXJNQUNzIGFuZCBpMzg2Lgo+IAo+IFJlZ2FyZHMsCj4gICAg
IFN0ZWZhbgo+IAo+IHY3Ogo+ICAgIC0gMS8xMDogTW92ZSBoZWFkZXIgZmlsZSB0byBpbmNsdWRl
L2dydWIvaWVlZTEyNzUvYWxsb2MuaCBmb3IgaWVlZTEyNzUvaTM4Ngo+ICAgIC0gNi8xMDogTWFr
ZSBuZXcgI2RlZmluZXMgYXZhaWxhYmxlIGZvciBpZWVlMTI3NS9pMzg2IGJ1dCBzZXQgS1ZNIG9u
IFBvd2VyCj4gICAgICAgICAgICBmbGFnIG9ubHkgaWYgX19wb3dlcnBjX18gaXMgZGVmaW5lZAoK
VGhpcyBpcyB0aGUgZGlmZiBiZXR3ZWVuIHY2IGFuZCB2NzoKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvTWFrZWZpbGUuYW0gYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0KaW5kZXggNGY5ZjNmOTYzLi5m
YzlmYzZhOTAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5hbQorKysgYi9ncnViLWNv
cmUvTWFrZWZpbGUuYW0KQEAgLTE1Myw2ICsxNTMsNyBAQCBlbmRpZgogIGlmIENPTkRfaTM4Nl9p
ZWVlMTI3NQogIEtFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3BfYnVpbGRkaXIpL2luY2x1ZGUv
Z3J1Yi9tYWNoaW5lL2tlcm5lbC5oCiAgS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNk
aXIpL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oCitLRVJORUxfSEVBREVSX0ZJTEVT
ICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKICBLRVJORUxf
SEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL3Rlcm1pbmZvLmgKICBL
RVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2V4dGNtZC5o
CiAgS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9saWIv
YXJnLmgKQEAgLTI0MCw3ICsyNDEsNyBAQCBlbmRpZgoKICBpZiBDT05EX3Bvd2VycGNfaWVlZTEy
NzUKICBLRVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2ll
ZWUxMjc1L2llZWUxMjc1LmgKLUtFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9p
bmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCitLRVJORUxfSEVBREVSX0ZJTEVT
ICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKICBLRVJORUxf
SEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL3Rlcm1pbmZvLmgKICBL
RVJORUxfSEVBREVSX0ZJTEVTICs9ICQodG9wX3NyY2RpcikvaW5jbHVkZS9ncnViL2V4dGNtZC5o
CiAgS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9saWIv
YXJnLmgKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgCmIvZ3J1
Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYwppbmRleCBjYzdjMzI4NzMuLmU3NGRlMzI0OCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvY21haW4uYworKysgYi9ncnViLWNv
cmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jCkBAIC0xOTYsNyArMTk2LDkgQEAgZ3J1Yl9pZWVlMTI3
NV9maW5kX29wdGlvbnMgKHZvaWQpCiAgICAgICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JV
Ql9JRUVFMTI3NV9GTEFHX05PX1BSRTFfNU1fQ0xBSU0pOwoKICAgICAgICBncnViX2llZWUxMjc1
X3NldF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfSEFTX0NVUlNPUk9OT0ZGKTsKKyNpZiBkZWZp
bmVkKF9fcG93ZXJwY19fKQogICAgICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVF
RTEyNzVfRkxBR19QT1dFUl9LVk0pOworI2VuZGlmCiAgICAgIH0KICB9CgpkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCmluZGV4IDcyZTAyOTJhMy4uYTNjYjJhMTFhIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5j
CkBAIC00Niw4ICs0Niw4IEBACiAgI2lmZGVmIF9fc3BhcmNfXwogICNpbmNsdWRlIDxncnViL21h
Y2hpbmUva2VybmVsLmg+CiAgI2VuZGlmCi0jaWZkZWYgX19wb3dlcnBjX18KLSNpbmNsdWRlIDxn
cnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaD4KKyNpZiBkZWZpbmVkKF9fcG93ZXJwY19fKSB8
fCBkZWZpbmVkKF9faTM4Nl9fKQorI2luY2x1ZGUgPGdydWIvaWVlZTEyNzUvYWxsb2MuaD4KICAj
ZW5kaWYKCiAgLyogVGhlIG1heGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5nIHRvIGNsYWltIGF0
IGJvb3QuIE5vdCB1c2VkIGJ5IApzcGFyYy4gKi8KZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2Fk
ZXIvcG93ZXJwYy9pZWVlMTI3NS9saW51eC5jIApiL2dydWItY29yZS9sb2FkZXIvcG93ZXJwYy9p
ZWVlMTI3NS9saW51eC5jCmluZGV4IGRlMTc0NDE2ZC4uNDg2NGU1ZmIwIDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYworKysgYi9ncnViLWNvcmUv
bG9hZGVyL3Bvd2VycGMvaWVlZTEyNzUvbGludXguYwpAQCAtMzAsNyArMzAsNyBAQAogICNpbmNs
dWRlIDxncnViL2xpYi9jbWRsaW5lLmg+CiAgI2luY2x1ZGUgPGdydWIvY2FjaGUuaD4KICAjaW5j
bHVkZSA8Z3J1Yi9saW51eC5oPgotI2luY2x1ZGUgPGdydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxv
Yy5oPgorI2luY2x1ZGUgPGdydWIvaWVlZTEyNzUvYWxsb2MuaD4KCiAgR1JVQl9NT0RfTElDRU5T
RSAoIkdQTHYzKyIpOwoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1
L2FsbG9jLmggCmIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKc2ltaWxhcml0eSBpbmRl
eCA4NyUKcmVuYW1lIGZyb20gaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaApy
ZW5hbWUgdG8gaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKaW5kZXggYzdmZWU1NWRmLi42
N2E3ODU2NTcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9j
LmgKKysrIGIvaW5jbHVkZS9ncnViL2llZWUxMjc1L2FsbG9jLmgKQEAgLTEsNCArMSw0IEBACi0v
KiBhbGxvYy5oIC0gTWVtb3J5IGFsbG9jYXRpb24gZm9yIFBvd2VyVk0vS1ZNICovCisvKiBhbGxv
Yy5oIC0gTWVtb3J5IGFsbG9jYXRpb24gZm9yIFBvd2VyVk0sIEtWTSBvbiBQb3dlciwgYW5kIGkz
ODYgKi8KICAvKgogICAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCiAgICog
IENvcHlyaWdodCAoQykgMjAyMyAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCkBAIC0x
OCw4ICsxOCw4IEBACiAgICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8v
d3d3LmdudS5vcmcvbGljZW5zZXMvPi4KICAgKi8KCi0jaWZuZGVmIEdSVUJfUE9XRVJQQ19JRUVF
MTI3NV9BTExPQ19IRUFERVIKLSNkZWZpbmUgR1JVQl9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hF
QURFUiAgICAgMQorI2lmbmRlZiBHUlVCX0lFRUUxMjc1X0FMTE9DX0hFQURFUgorI2RlZmluZSBH
UlVCX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAgICAgMQoKICAjaW5jbHVkZSA8c3RkYm9vbC5oPgoK
QEAgLTM2LDQgKzM2LDQgQEAgc3RydWN0IHJlZ2lvbnNfY2xhaW1fcmVxdWVzdCB7CiAgaW50IEVY
UE9SVF9GVU5DKGdydWJfcmVnaW9uc19jbGFpbSkgKGdydWJfdWludDY0X3QgYWRkciwgZ3J1Yl91
aW50NjRfdCAKbGVuLAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJf
bWVtb3J5X3R5cGVfdCB0eXBlLCB2b2lkICpkYXRhKTsKCi0jZW5kaWYgLyogR1JVQl9QT1dFUlBD
X0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLworI2VuZGlmIC8qIEdSVUJfSUVFRTEyNzVfQUxMT0Nf
SEVBREVSICovCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCAK
Yi9pbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAppbmRleCA1YjdhMzZhZDguLmRkZGIz
ODUxNCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIv
aW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKQEAgLTE0MCwxMSArMTQwLDExIEBAIGVu
dW0gZ3J1Yl9pZWVlMTI3NV9mbGFnCiAgICAgKiBvbmx5IDI1Nk1CIGluIHNpemUsIHRyeSBhc2tp
bmcgZm9yIG1vcmUgd2l0aCBDQVMuCiAgICAgKi8KICAgIEdSVUJfSUVFRTEyNzVfRkxBR19DQU5f
VFJZX0NBU19GT1JfTU9SRV9NRU1PUlksCisjZW5kaWYKCiAgICBHUlVCX0lFRUUxMjc1X0ZMQUdf
UE9XRVJfVk0sCgogICAgR1JVQl9JRUVFMTI3NV9GTEFHX1BPV0VSX0tWTSwKLSNlbmRpZgogIH07
CgogIGV4dGVybiBpbnQgRVhQT1JUX0ZVTkMoZ3J1Yl9pZWVlMTI3NV90ZXN0X2ZsYWcpIChlbnVt
IApncnViX2llZWUxMjc1X2ZsYWcgZmxhZyk7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
