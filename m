Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2B675C25B5F
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 11:06:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5O5E-0004RC-Pw; Fri, 10 May 2024 07:06:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O5A-0004Qb-Vf
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:32 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1s5O59-0005r2-5X
 for grub-devel@gnu.org; Fri, 10 May 2024 07:06:32 -0400
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AAb3Cj012580; Fri, 10 May 2024 11:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=pp1;
 bh=aHC8bRMhmo0H0vlykW8aH9wiRHRpwLLbFOgINRD0d3M=;
 b=tKdNBo/spOWJlj7IGU25FasEwVNEYfXiZXsSnbhrEo/c0Bp6PC72VjbAg0c8o/1AMc+W
 yIhwo3nc7iY8/zZt9p8uuTrgXPCCwC2wAhqr2l9sEUawLU5TViCIWqz5QfchajqpVabU
 7Z7iSv9H9/+lwdRgeOadEk2ibMhhBegs/3DauKT2tfMPL0UYMnptQfzwXKq1yGJ5V6Qh
 3IxuBDv+5bZ2BHYQZ+fuYYcmgR3JTFnQXR33/x/PoeDPjJY/XqAtwIh68yS9EgmzIIG4
 Vc0ESHS3FtTr+9bgVOPtZc+z+RvG0SleA2OH++0P7vsj46xrjFV4ySx6XCtfgSHuXNv8 6g== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3y1hyr027d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:29 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 44AB2INv009517; Fri, 10 May 2024 11:06:28 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3xysfxrt7j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 10 May 2024 11:06:28 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 44AB6HeQ37486942
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 10 May 2024 11:06:19 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 12FAC20063;
 Fri, 10 May 2024 11:06:17 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7A25F2004B;
 Fri, 10 May 2024 11:06:15 +0000 (GMT)
Received: from li-5fd77d4c-2a67-11b2-a85c-de894c326bed.ibm.com.com (unknown
 [9.43.119.86]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 10 May 2024 11:06:15 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 Avnish Chouhan <avnish@linux.vnet.ibm.com>,
 Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v2 3/6] ieee1275: implement FCP methods for WWPN and LUNs
Date: Fri, 10 May 2024 16:34:48 +0530
Message-Id: <20240510110451.47007-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240510110451.47007-1-avnish@linux.ibm.com>
References: <20240510110451.47007-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: mEAzSJ9ciSIjlg2WXL1F7aXsURE5J_8n
X-Proofpoint-GUID: mEAzSJ9ciSIjlg2WXL1F7aXsURE5J_8n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-10_07,2024-05-10_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0
 priorityscore=1501 clxscore=1015 suspectscore=0 mlxlogscore=966
 impostorscore=0 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2405010000 definitions=main-2405100079
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

RnJvbTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC52bmV0LmlibS5jb20+IAoKVGhpcyBw
YXRjaCBlbmFibGVzIHRoZSBmY3AtdGFyZ2V0cyBhbmQgZmNwLWx1bnMgbWV0aG9kcyB3aGljaCBh
cmUKcmVzcG9uc2libGUgdG8gZ2V0IFdXUE5zIGFuZCBMVU5zIGZvciBmaWJyZSBjaGFubmVsIGRl
dmljZXMuCgpUaG9zZSBtZXRob2RzIGFyZSBzcGVjaWFsbHkgbmVjZXNzYXJ5IGlmIHRoZSBib290
IGRpcmVjdG9yeSBhbmQgZ3J1YgppbnN0YWxsYXRpb24gYXJlIGluIGRpZmZlcmVudCBGQ1AgZGlz
a3MsIGFsbG93aW5nIHRoZSBkZXZfaXRlcmF0ZSgpCnRvIGZpbmQgdGhlIFdXUE5zIGFuZCBMVU5z
IHdoZW4gY2FsbGVkIGJ5IHNlYXJjaGZzLnV1aWQgdG9vbC4KClNpZ25lZC1vZmYtYnk6IERpZWdv
IERvbWluZ29zIDxkaWVnb2RvQGJyLmlibS5jb20+ClNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91
aGFuIDxhdm5pc2hAbGludXgudm5ldC5pYm0uY29tPgotLS0KIGdydWItY29yZS9kaXNrL2llZWUx
Mjc1L29mZGlzay5jIHwgMTExICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAxMTAgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2llZWUxMjc1L29mZGlzay5j
IGIvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKaW5kZXggNTUzNDY4NC4uNTk1OGU1
ZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKKysrIGIvZ3J1
Yi1jb3JlL2Rpc2svaWVlZTEyNzUvb2ZkaXNrLmMKQEAgLTIwOSw3ICsyMDksMTE2IEBAIGRldl9p
dGVyYXRlX3JlYWwgKGNvbnN0IGNoYXIgKm5hbWUsIGNvbnN0IGNoYXIgKnBhdGgpCiBzdGF0aWMg
dm9pZAogZGV2X2l0ZXJhdGUgKGNvbnN0IHN0cnVjdCBncnViX2llZWUxMjc1X2RldmFsaWFzICph
bGlhcykKIHsKLSAgaWYgKGdydWJfc3RyY21wIChhbGlhcy0+dHlwZSwgInZzY3NpIikgPT0gMCkK
KyAgaWYgKGdydWJfc3RyY21wIChhbGlhcy0+dHlwZSwgImZjcCIpID09IDApCisgICAgeworICAg
ICAgLyoKKyAgICAgICAqIElmIHdlIGFyZSBkZWFsaW5nIHdpdGggZmNwIGRldmljZXMsIHdlIG5l
ZWQKKyAgICAgICAqIHRvIGZpbmQgdGhlIFdXUE5zIGFuZCBMVU5zIHRvIGl0ZXJhdGUgdGhlbQor
ICAgICAgICovCisgICAgICBncnViX2llZWUxMjc1X2loYW5kbGVfdCBpaGFuZGxlOworICAgICAg
Z3J1Yl91aW50NjRfdCAqcHRyX3RhcmdldHMsICpwdHJfbHVucywgaywgbDsKKyAgICAgIHVuc2ln
bmVkIGludCBpLCBqLCBwb3M7CisgICAgICBjaGFyICpidWYsICpidWZwdHI7CisgICAgICBzdHJ1
Y3Qgc2V0X2ZjcF90YXJnZXRzX2FyZ3MKKyAgICAgIHsKKyAgICAgICAgc3RydWN0IGdydWJfaWVl
ZTEyNzVfY29tbW9uX2hkciBjb21tb247CisgICAgICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IG1l
dGhvZDsKKyAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgaWhhbmRsZTsKKyAgICAgICAgZ3J1
Yl9pZWVlMTI3NV9jZWxsX3QgY2F0Y2hfcmVzdWx0OworICAgICAgICBncnViX2llZWUxMjc1X2Nl
bGxfdCBuZW50cmllczsKKyAgICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgdGFibGU7CisgICAg
ICB9IGFyZ3NfdGFyZ2V0czsKKworICAgICAgc3RydWN0IHNldF9mY3BfbHVuc19hcmdzCisgICAg
ICB7CisgICAgICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9uOworICAg
ICAgICBncnViX2llZWUxMjc1X2NlbGxfdCBtZXRob2Q7CisgICAgICAgIGdydWJfaWVlZTEyNzVf
Y2VsbF90IGloYW5kbGU7CisgICAgICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHd3cG5faDsKKyAg
ICAgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qgd3dwbl9sOworICAgICAgICBncnViX2llZWUxMjc1
X2NlbGxfdCBjYXRjaF9yZXN1bHQ7CisgICAgICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IG5lbnRy
aWVzOworICAgICAgICBncnViX2llZWUxMjc1X2NlbGxfdCB0YWJsZTsKKyAgICAgIH0gYXJnc19s
dW5zOworCisgICAgICBzdHJ1Y3QgYXJnc19yZXQKKyAgICAgIHsKKyAgICAgICAgZ3J1Yl91aW50
NjRfdCBhZGRyOworICAgICAgICBncnViX3VpbnQ2NF90IGxlbjsKKyAgICAgIH07CisKKyAgICAg
IGlmKGdydWJfaWVlZTEyNzVfb3BlbiAoYWxpYXMtPnBhdGgsICZpaGFuZGxlKSkKKyAgICAgICAg
eworICAgICAgICAgIGdydWJfZHByaW50ZigiZGlzayIsICJmYWlsZWQgdG8gb3BlbiB0aGUgZGlz
ayB3aGlsZSBpdGVyYXRpbmcgRkNQIGRpc2sgcGF0aD0lc1xuIiwgYWxpYXMtPnBhdGgpOworICAg
ICAgICAgIHJldHVybjsKKyAgICAgICAgfQorCisgICAgICAvKiBTZXR1cCB0aGUgZmNwLXRhcmdl
dHMgbWV0aG9kIHRvIGNhbGwgdmlhIHBmdyovCisgICAgICBJTklUX0lFRUUxMjc1X0NPTU1PTiAo
JmFyZ3NfdGFyZ2V0cy5jb21tb24sICJjYWxsLW1ldGhvZCIsIDIsIDMpOworICAgICAgYXJnc190
YXJnZXRzLm1ldGhvZCA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgImZjcC10YXJnZXRzIjsKKyAg
ICAgIGFyZ3NfdGFyZ2V0cy5paGFuZGxlID0gaWhhbmRsZTsKKworICAgICAgLyogU2V0dXAgdGhl
IGZjcC1sdW5zIG1ldGhvZCB0byBjYWxsIHZpYSBwZncgKi8KKyAgICAgIElOSVRfSUVFRTEyNzVf
Q09NTU9OICgmYXJnc19sdW5zLmNvbW1vbiwgImNhbGwtbWV0aG9kIiwgNCwgMyk7CisgICAgICBh
cmdzX2x1bnMubWV0aG9kID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSAiZmNwLWx1bnMiOworICAg
ICAgYXJnc19sdW5zLmloYW5kbGUgPSBpaGFuZGxlOworICAgICAgaWYgKElFRUUxMjc1X0NBTExf
RU5UUllfRk4gKCZhcmdzX3RhcmdldHMpID09IC0xKQorICAgICAgICB7CisgICAgICAgICAgZ3J1
Yl9kcHJpbnRmKCJkaXNrIiwgImZhaWxlZCB0byBnZXQgdGhlIHRhcmdldHMgd2hpbGUgaXRlcmF0
aW5nIEZDUCBkaXNrIHBhdGg9JXNcbiIsIGFsaWFzLT5wYXRoKTsKKyAgICAgICAgICBncnViX2ll
ZWUxMjc1X2Nsb3NlKGloYW5kbGUpOworICAgICAgICAgIHJldHVybjsKKyAgICAgICAgfQorICAg
ICAgYnVmID0gZ3J1Yl9tYWxsb2MgKGdydWJfc3RybGVuIChhbGlhcy0+cGF0aCkgKyAzMiArIDMy
KTsKKyAgICAgIGlmICghYnVmKQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9pZWVlMTI3NV9j
bG9zZShpaGFuZGxlKTsKKyAgICAgICAgICByZXR1cm47CisgICAgICAgIH0KKyAgICAgIGJ1ZnB0
ciA9IGdydWJfc3RwY3B5IChidWYsIGFsaWFzLT5wYXRoKTsKKworICAgICAgLyoKKyAgICAgICAq
IEl0ZXJhdGUgb3ZlciBlbnRyaWVzIHJldHVybmVkIGJ5IHBmdy4gRWFjaCBlbnRyeSBjb250YWlu
cyBhCisgICAgICAgKiBwb2ludGVyIHRvIHd3cG4gdGFibGUgYW5kIGhpcyBsZW5ndGguCisgICAg
ICAgKi8KKyAgICAgIHN0cnVjdCBhcmdzX3JldCAqdGFyZ2V0c190YWJsZSA9IChzdHJ1Y3QgYXJn
c19yZXQgKikoYXJnc190YXJnZXRzLnRhYmxlKTsKKyAgICAgIGZvciAoaT0wOyBpPCBhcmdzX3Rh
cmdldHMubmVudHJpZXM7IGkrKykKKyAgICAgICAgeworICAgICAgICAgIHB0cl90YXJnZXRzID0g
KGdydWJfdWludDY0X3QqKShncnViX3VpbnQzMl90KSB0YXJnZXRzX3RhYmxlW2ldLmFkZHI7Cisg
ICAgICAgICAgLyogSXRlcmF0ZSBvdmVyIGFsbCB3d3BucyBpbiBnaXZlbiB0YWJsZSAqLworICAg
ICAgICAgIGZvcihrPTA7azx0YXJnZXRzX3RhYmxlW2ldLmxlbjtrKyspCisgICAgICAgICAgICB7
CisgICAgICAgICAgICAgIGFyZ3NfbHVucy53d3BuX2wgPSAoZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qp
ICgqcHRyX3RhcmdldHMpOworICAgICAgICAgICAgICBhcmdzX2x1bnMud3dwbl9oID0gKGdydWJf
aWVlZTEyNzVfY2VsbF90KSAoKnB0cl90YXJnZXRzID4+IDMyKTsKKyAgICAgICAgICAgICAgcG9z
ID0gZ3J1Yl9zbnByaW50ZiAoYnVmcHRyLCAzMiwgIi9kaXNrQCUiIFBSSXhHUlVCX1VJTlQ2NF9U
LAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICpwdHJfdGFyZ2V0cysrKTsKKyAg
ICAgICAgICAgICAgLyogR2V0IHRoZSBsdW5zIGZvciBnaXZlbiB3d3BuIHRhcmdldCAqLworICAg
ICAgICAgICAgICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFyZ3NfbHVucykgPT0gLTEp
CisgICAgICAgICAgICAgICAgeworICAgICAgICAgICAgICAgICAgZ3J1Yl9kcHJpbnRmKCJkaXNr
IiwgImZhaWxlZCB0byBnZXQgdGhlIExVTlMgd2hpbGUgaXRlcmF0aW5nIEZDUCBkaXNrIHBhdGg9
JXNcbiIsIGJ1Zik7CisgICAgICAgICAgICAgICAgICBncnViX2llZWUxMjc1X2Nsb3NlIChpaGFu
ZGxlKTsKKyAgICAgICAgICAgICAgICAgIGdydWJfZnJlZSAoYnVmKTsKKyAgICAgICAgICAgICAg
ICAgIHJldHVybjsKKyAgICAgICAgICAgICAgICB9CisgICAgICAgICAgICAgIHN0cnVjdCBhcmdz
X3JldCAqbHVuc190YWJsZSA9IChzdHJ1Y3QgYXJnc19yZXQgKikoYXJnc19sdW5zLnRhYmxlKTsK
KworICAgICAgICAgICAgICAvKiBJdGVyYXRlIG92ZXIgYWxsIExVTnMgKi8KKyAgICAgICAgICAg
ICAgZm9yKGo9MDtqPGFyZ3NfbHVucy5uZW50cmllczsgaisrKQorICAgICAgICAgICAgICAgIHsK
KyAgICAgICAgICAgICAgICAgIHB0cl9sdW5zID0gKGdydWJfdWludDY0X3QqKSAoZ3J1Yl91aW50
MzJfdCkgbHVuc190YWJsZVtqXS5hZGRyOworICAgICAgICAgICAgICAgICAgZm9yKGw9MDtsPGx1
bnNfdGFibGVbal0ubGVuO2wrKykKKyAgICAgICAgICAgICAgICAgICAgeworICAgICAgICAgICAg
ICAgICAgICAgIGdydWJfc25wcmludGYgKCZidWZwdHJbcG9zXSwgMzAsICIsJSIgUFJJeEdSVUJf
VUlOVDY0X1QsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKnB0cl9sdW5z
KyspOworICAgICAgICAgICAgICAgICAgICAgIGRldl9pdGVyYXRlX3JlYWwoYnVmLGJ1Zik7Cisg
ICAgICAgICAgICAgICAgICAgIH0KKyAgICAgICAgICAgICAgICB9CisgICAgICAgICAgICB9Cisg
ICAgICAgIH0KKyAgICAgIGdydWJfaWVlZTEyNzVfY2xvc2UgKGloYW5kbGUpOworICAgICAgZ3J1
Yl9mcmVlIChidWYpOworICAgICAgcmV0dXJuOworICAgIH0KKyAgZWxzZSBpZiAoZ3J1Yl9zdHJj
bXAgKGFsaWFzLT50eXBlLCAidnNjc2kiKSA9PSAwKQogICAgIHsKICAgICAgIHN0YXRpYyBncnVi
X2llZWUxMjc1X2loYW5kbGVfdCBpaGFuZGxlOwogICAgICAgc3RydWN0IHNldF9jb2xvcl9hcmdz
Ci0tIAoyLjMxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
