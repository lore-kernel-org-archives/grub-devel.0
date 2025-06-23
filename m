Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C676AC77B7C
	for <grub-devel@archiver.kernel.org>; Mon, 23 Jun 2025 17:46:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uTlFC-000461-Cc; Mon, 23 Jun 2025 13:46:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uTlFA-00045K-2T
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:46:08 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uTlF8-0001HW-KV
 for grub-devel@gnu.org; Mon, 23 Jun 2025 13:46:07 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55NGXZOr013274
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:46:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=+fpsGyjZG+FYCfNgFjJIrCotG0Sb3
 ahptDCObo7bYlM=; b=LlHac1Due02U6bUj+cJvIConiq66n/hca9K/mAk3HIQTr
 7R47qKFGbur8ocrP5Tmg7EFx+TPhhAAaptY47Oi2RN4bvpV1OXu2+9QAmsmmiz1I
 oC1QwTGncUXBFyt7E7l/DgainkeEFhUYivoEvEbOofogH/tNeJxig3xM2YQ72nC2
 fNwzXzIqGAAAlAnQzWF0kfk1AKaJBFPo+RHfHrE2pLsGvLZCUpmwFBa3GxcxkiDP
 RtikPf+01ieOF1hfHQEqCfWlNtWcVhlFYV/TlMWfH8AxHJF/ufFr1G6ZW34gaX85
 raTadXkvN8pV662pomGlyL0POdHuuJAgVoRZTOkdA==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47egt1a5d7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:46:05 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55NGYXbP024408
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:46:04 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 47ehkpnbnm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:46:04 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55NHk4Iw025926
 for <grub-devel@gnu.org>; Mon, 23 Jun 2025 17:46:04 GMT
Received: from lidochen-ol9.osdevelopmeniad.oraclevcn.com
 (lidochen-ol9.testiad.osdevelopmeniad.oraclevcn.com [100.100.238.46])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 47ehkpnbnb-1; Mon, 23 Jun 2025 17:46:04 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH] loader/i386/pc/linux: Fix resource leak
Date: Mon, 23 Jun 2025 17:46:01 +0000
Message-ID: <20250623174601.1082626-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-06-23_05,2025-06-23_07,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 bulkscore=0
 suspectscore=0 adultscore=0 malwarescore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2506230110
X-Proofpoint-GUID: VYyIBmzb7TOv7hiFF5O2ur5wmoeP29IO
X-Proofpoint-ORIG-GUID: VYyIBmzb7TOv7hiFF5O2ur5wmoeP29IO
X-Authority-Analysis: v=2.4 cv=cpebk04i c=1 sm=1 tr=0 ts=685992dd b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=MfzhL_KkOA7EvRAz10sA:9 cc=ntf
 awl=host:13207
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjIzMDEwOSBTYWx0ZWRfX7UnOTQ7Y+x/7
 1P7kB9898+zZeZQfukAWer2bGhKmXbh1OndMfVNnV78Q2UkWZLgINDFX61/GaOGkvkT65Scgqyv
 kdXZF1g4utOiIf3PWF5Uz10NgLO6nTQgrca9izNU/MDG5pWKQ5xcblLNwxKKeJ2Bz8cZH+R7ZP+
 xDMqqkpM4qW2VUBcNFV4bCv7jciwfBUBbGw9pJ3StAGw+JJ7K8r9k4JCCUHiFTtIc55hvl1t9Vf
 2xj5oVLofrNW/G6jOlBoOZO6fc03pogwi72WeZQsdLTWtsLC6qpGXFFVC92NZ63zxg7cbrFKCrK
 HWgfCY8W6n9qjYt59EMkH1+jHIcqYck7BmiRxvW2cDW/UQ73l3faHcYx8QWntLZaOjnoAhaEDtc
 HcvdRE62d7iF7ozuhLNpTcW/U/ju1SV9XEAC2fOl8t9v+R5I6ZvL/1kqh8QdjP2jAyKEb5J0
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gZ3J1Yl9jbWRfaW5pdHJkKCksIG1lbW9yeSBpcyBhbGxvY2F0ZWQgZm9yIHZhcmlhYmxlIGlu
aXRyZF9jdHgKYmVmb3JlIGNhbGxpbmcgZ3J1Yl9yZWxvY2F0b3JfYWxsb2NfY2h1bmtfYWxpZ25f
c2FmZSgpLiBXaGVuIHRoZQpmdW5jdGlvbiBjYWxsIGZhaWxzLCBpbml0cmRfY3R4IHNob3VsZCBi
ZSBmcmVlZCBiZWZvcmUgZXhpdGluZwpncnViX2NtZF9pbml0cmQoKS4KCkZpeGVzOiBDSUQgNDcz
ODUyCgpTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlkb25nLmNoZW5Ab3JhY2xlLmNvbT4K
LS0tCiBncnViLWNvcmUvbG9hZGVyL2kzODYvcGMvbGludXguYyB8IDIgKy0KIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9sb2FkZXIvaTM4Ni9wYy9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3BjL2xpbnV4
LmMKaW5kZXggNGFkZWVlOWFlLi4wYzJhNGFlNTEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9sb2Fk
ZXIvaTM4Ni9wYy9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2FkZXIvaTM4Ni9wYy9saW51eC5j
CkBAIC00NTcsNyArNDU3LDcgQEAgZ3J1Yl9jbWRfaW5pdHJkIChncnViX2NvbW1hbmRfdCBjbWQg
X19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAgIGVyciA9IGdydWJfcmVsb2NhdG9yX2FsbG9j
X2NodW5rX2FsaWduX3NhZmUgKHJlbG9jYXRvciwgJmNoLCBhZGRyX21pbiwgYWRkcl9tYXgsIHNp
emUsCiAJCQkJCQkgMHgxMDAwLCBHUlVCX1JFTE9DQVRPUl9QUkVGRVJFTkNFX0hJR0gsIDApOwog
ICAgIGlmIChlcnIpCi0gICAgICByZXR1cm4gZXJyOworICAgICAgZ290byBmYWlsOwogICAgIGlu
aXRyZF9jaHVuayA9IGdldF92aXJ0dWFsX2N1cnJlbnRfYWRkcmVzcyAoY2gpOwogICAgIGluaXRy
ZF9hZGRyID0gZ2V0X3BoeXNpY2FsX3RhcmdldF9hZGRyZXNzIChjaCk7CiAgIH0KLS0gCjIuNDMu
NQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
