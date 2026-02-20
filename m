Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70FF1C55AB9
	for <grub-devel@archiver.kernel.org>; Fri, 20 Feb 2026 13:02:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vtQ7A-0008RO-LU; Fri, 20 Feb 2026 08:00:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vtQ6t-00086R-US
 for grub-devel@gnu.org; Fri, 20 Feb 2026 07:59:58 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@linux.ibm.com>)
 id 1vtQ6s-0007b9-91
 for grub-devel@gnu.org; Fri, 20 Feb 2026 07:59:55 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 61K1u5E33294233; Fri, 20 Feb 2026 12:59:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=3D2ei53iMcy+ThrQo
 CnM3QwPqPtNhyqSq7rGFzSxuxk=; b=Xx3wsajVlzZEQYTVOS7cJDAyIZxxl5MPy
 08VGyKYgsjgK6NeQOIis8ipBAoPxtw3f3vre92HSfVhyIANeyzcAqMosRawU9zhT
 JumyFN/jdAZNYmLtqLq0YqEW7kBR86txDPq+eEKwAb+bo3zGaZ5MM98ktGLmzRSg
 iX10FVdBXbEB7Ik16mNHH01KT2Pxsc6kiWdlph38ceSDmUF+kSqQh2aOuIux/lxD
 4fN/ItOUnH9JMySyLtBhAduWOWe6n1MoXCpH/HHG6HI4PCs1ACTEM0L0XjO3bC1y
 jM5kXCQGYc+CgwALc0eNh12whs7cWut2l41p8yxfVJ6PzSewoWFnQ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4caj4ksj8q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Feb 2026 12:59:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 61K9MUSu001391;
 Fri, 20 Feb 2026 12:59:52 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ccb2bre44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 20 Feb 2026 12:59:52 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 61KCxlJh24248592
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Feb 2026 12:59:47 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 425182004B;
 Fri, 20 Feb 2026 12:59:40 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B36DD20040;
 Fri, 20 Feb 2026 12:59:29 +0000 (GMT)
Received: from 192.168.225.10 (unknown [9.43.103.89])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 20 Feb 2026 12:59:29 +0000 (GMT)
From: Avnish Chouhan <avnish@linux.ibm.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, mlewando@redhat.com,
 Avnish Chouhan <avnish@linux.ibm.com>, Diego Domingos <diegodo@br.ibm.com>
Subject: [PATCH v7 3/6] ieee1275: change the logic of ieee1275_get_devargs()
Date: Fri, 20 Feb 2026 18:28:25 +0530
Message-ID: <20260220125828.62283-4-avnish@linux.ibm.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260220125828.62283-1-avnish@linux.ibm.com>
References: <20260220125828.62283-1-avnish@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMjIwMDExMCBTYWx0ZWRfX3TOFc7DfjT9j
 8252ONPP9E0R6B7QmONb9UWvuKwLiQhcgQArY0Q4SQpw5HDEDSRxWwhd81h4odalsPuzsOr17NT
 XH94cesLSE5tvSalGaWd4PFZ7K1W7yjFVmQOm+SXyDP4fjB7EsOdJXqban7kMQcpuyeSkPmkuxM
 bsvHa0xHaG89AjkevYz4D6g357sw7tX7xGNFdXe0D1CyX/afSNJVTVvlkc3zOQCsZAzPrQdHCzs
 XFTL9j/CNOtBOMJwrGAow+VsxYvHyz4fMOAhLSHkYc7APBFT6z9++VSUmFRXbDmmYVChPOdaZFa
 76q8u7jNcfXqkT/5JB8CjJpa/5o3hbEtF6j381MrgPwVVXCkLJh091JK8yszGllLvIQGIl5sF5h
 XKjSxKtA0s2DgYOkHkwJSPZYUMBS/flfHQRi0OrVYn6k1rGKpKzGi7SfASg9fSlGyIq7N03BoUY
 IT2c9mcOQr5B8DrSumA==
X-Proofpoint-ORIG-GUID: TASHIS2vCsFdanInUicc0Vox8Luf0p6V
X-Proofpoint-GUID: TASHIS2vCsFdanInUicc0Vox8Luf0p6V
X-Authority-Analysis: v=2.4 cv=M7hA6iws c=1 sm=1 tr=0 ts=69985ac9 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=HzLeVaNsDn8A:10 a=VkNPw1HP01LnGYTKEx00:22 a=Mpw57Om8IfrbqaoTuvik:22
 a=GgsMoib0sEa3-_RKJdDe:22 a=VnNF1IyMAAAA:8 a=wz9XmjxeAwFrORu178sA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.51,FMLib:17.12.100.49
 definitions=2026-02-20_01,2026-02-20_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 lowpriorityscore=0 clxscore=1011 phishscore=0
 impostorscore=0 suspectscore=0 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2601150000 definitions=main-2602200110
Received-SPF: pass client-ip=148.163.158.5; envelope-from=avnish@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXN1YWxseSBncnViIHdpbGwgcGFyc2UgdGhlIFBGVyBhcmd1bWVudHMgYnkgc2VhcmNoaW5nIGZv
ciB0aGUgZmlyc3Qgb2NjdXJlbmNlIG9mIHRoZSBjaGFyYWN0ZXIgJzonLgpIb3dldmVyLCB3ZSBj
YW4gaGF2ZSB0aGlzIGNoYXIgbW9yZSB0aGFuIG9uY2Ugb24gTlFOLgpUaGlzIHBhdGNoIGNoYW5n
ZXMgdGhlIGxvZ2ljIHRvIGZpbmQgdGhlIGxhc3Qgb2NjdXJlbmNlIG9mIHRoaXMgY2hhciBzbyB3
ZSBjYW4gZ2V0IHRoZSBwcm9wZXIgdmFsdWVzCmZvciBOVk1lb0ZDCgpTaWduZWQtb2ZmLWJ5OiBE
aWVnbyBEb21pbmdvcyA8ZGllZ29kb0Bici5pYm0uY29tPgpTaWduZWQtb2ZmLWJ5OiBBdm5pc2gg
Q2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEy
NzUvb3BlbmZ3LmMgfCAxOSArKysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgMTcg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vy
bi9pZWVlMTI3NS9vcGVuZncuYyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCmlu
ZGV4IDAyNzgwNTQuLmI5NzEwNGMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1
L29wZW5mdy5jCisrKyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L29wZW5mdy5jCkBAIC0zMjQs
NyArMzI0LDcgQEAgZ3J1Yl9jbGFpbW1hcCAoZ3J1Yl9hZGRyX3QgYWRkciwgZ3J1Yl9zaXplX3Qg
c2l6ZSkKIHN0YXRpYyBjaGFyICoKIGdydWJfaWVlZTEyNzVfZ2V0X2RldmFyZ3MgKGNvbnN0IGNo
YXIgKnBhdGgpCiB7Ci0gIGNoYXIgKmNvbG9uID0gZ3J1Yl9zdHJjaHIgKHBhdGgsICc6Jyk7Cisg
IGNoYXIgKmNvbG9uID0gZ3J1Yl9zdHJyY2hyIChwYXRoLCAnOicpOwogCiAgIGlmICghIGNvbG9u
KQogICAgIHJldHVybiAwOwpAQCAtMzM5LDYgKzMzOSwyMSBAQCBncnViX2llZWUxMjc1X2dldF9k
ZXZuYW1lIChjb25zdCBjaGFyICpwYXRoKQogICBjaGFyICpjb2xvbiA9IGdydWJfc3RyY2hyIChw
YXRoLCAnOicpOwogICBpbnQgcGF0aGxlbiA9IGdydWJfc3RybGVuIChwYXRoKTsKICAgc3RydWN0
IGdydWJfaWVlZTEyNzVfZGV2YWxpYXMgY3VyYWxpYXM7CisKKyAgLyogQ2hlY2sgc29tZSBzcGVj
aWFsIGNhc2VzICovCisgIGlmIChncnViX3N0cnN0ciAocGF0aCwgIm52bWUtb2YiKSkKKyAgICB7
CisgICAgICBjaGFyICpuYW1lc3BhY2Vfc3BsaXQgPSBncnViX3N0cnN0ciAocGF0aCwgIi9uYW1l
c3BhY2VAIik7CisgICAgICBpZiAobmFtZXNwYWNlX3NwbGl0KQorICAgICAgICB7CisgICAgICAg
ICAgY29sb24gPSBncnViX3N0cmNociAobmFtZXNwYWNlX3NwbGl0LCAnOicpOworICAgICAgICB9
CisgICAgICBlbHNlCisgICAgICAgIHsKKyAgICAgICAgICBjb2xvbiA9IE5VTEw7CisgICAgICAg
IH0KKyAgICB9CisKICAgaWYgKGNvbG9uKQogICAgIHBhdGhsZW4gPSAoaW50KShjb2xvbiAtIHBh
dGgpOwogCkBAIC01NzksNyArNTk0LDcgQEAgZ3J1Yl9pZWVlMTI3NV9nZXRfYm9vdF9kZXYgKHZv
aWQpCiAgICAgICByZXR1cm4gTlVMTDsKICAgICB9CiAKLSAgYm9vdHBhdGggPSAoY2hhciAqKSBn
cnViX21hbGxvYyAoKGdydWJfc2l6ZV90KSBib290cGF0aF9zaXplICsgNjQpOworICBib290cGF0
aCA9IChjaGFyICopIGdydWJfbWFsbG9jICgoZ3J1Yl9zaXplX3QpIGJvb3RwYXRoX3NpemUgKyA2
NCArIDI1Nik7CiAgIGlmICghIGJvb3RwYXRoKQogICAgIHsKICAgICAgIGdydWJfcHJpbnRfZXJy
b3IgKCk7Ci0tIAoyLjUwLjEgKEFwcGxlIEdpdC0xNTUpCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
