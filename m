Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5407AC2D0CD
	for <grub-devel@archiver.kernel.org>; Wed, 21 May 2025 12:52:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHivX-0006Dn-Es; Wed, 21 May 2025 08:52:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uHivL-0005ww-6J
 for grub-devel@gnu.org; Wed, 21 May 2025 08:51:55 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1uHivH-0004xK-KR
 for grub-devel@gnu.org; Wed, 21 May 2025 08:51:54 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 54LCgXwI005624;
 Wed, 21 May 2025 12:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=iqVaClSM/Z4eaieOXx5lVhAIiIepI
 r91B8A9lKuSB7Y=; b=kzriyEnsUcY6eBEhzv+Ai76QeupzfgWyB93fDlPFWVehB
 d4qy6VjtPkuAknvqBPrShXx9bl4jCEKqEuaWZbye9H3QUMjfjrDsE/YmhLMf31Jl
 ac/NJhsQbM4KVxtKp+71hi+rcIF5iUeih7vyAG5Sj4MtXpQOoMOjFj29nFMK6WkB
 j1pStrliGzkbb4qr8WPG7bVDVi/QsqtpOZV6BqYizFWhPeGAzTzsUT1vfK2FqOvA
 prxbGtDdOUIbeQEKb9o2AHTkPGJkjx0H0+0mvpdmrGVl25y14VHp2HcbjuqRNsFD
 2pgfchb+SwAvkWRKCb3/PIW1nlOU0o8J91uNmyArw==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 46sf2m0142-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 21 May 2025 12:51:36 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 54LC2Gab020298; Wed, 21 May 2025 12:51:29 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 46rwettcj1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 21 May 2025 12:51:29 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 54LCj2u9026576;
 Wed, 21 May 2025 12:51:28 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 46rwettchs-1; Wed, 21 May 2025 12:51:28 +0000
To: grub-devel@gnu.org
Subject: [PATCH v4 0/4] Add commands to load BLS and UKI files
Date: Wed, 21 May 2025 12:51:22 +0000
Message-Id: <20250521125126.3928350-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-05-21_04,2025-05-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 phishscore=0 spamscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2505160000 definitions=main-2505210124
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNTIxMDEyNSBTYWx0ZWRfXwKDW3MKDHreL
 xbzEjdrkkfwrgQyvNvM8SUVY1fHF7hFHqQCeO7BkKeBC8IiVoYXAzCxmufPQzWd7NT/BH/goeIH
 8L2cWQZLEsjowOplX4ezoo8LxfeYYTSLfcROtSpvGVlAs8Sgjyz1+ibpiGC7mz5fpxu+1VepEI3
 2TxjyhHBryGM8+QcXbgkxdWkMlgYsLdwnExVitnmxvWE9EqAA0NgAdi73dmJlC5uR+Is+ugL3rt
 n24YTDUyyHKk547Q7cbqe7PJGp5vuD91d47vgcsfSzwpY9uF/xJaO0DUQJnE/kaPeidkQadygUH
 maPEOmc+Cvs8YzTnthI2/JeJ+9BT977jRNz9hPibpt9vaX2u8NUmdvI2bD8OIWv2Dg4g7VwWZXF
 L47Ee0XAAJkzkDpNl0DeLiirDCQMzHqjBsY426Je/ZgsfYBC0XQiHtJchhoe35tBNb/r46YF
X-Authority-Analysis: v=2.4 cv=CZwI5Krl c=1 sm=1 tr=0 ts=682dcc58 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=dt9VzEwgFbYA:10 a=F0tj3zJ0jdQUB3hAOGoA:9 cc=ntf awl=host:13207
X-Proofpoint-GUID: C_XAIl166cQuPUwS2NbbU7ovPTcknLIw
X-Proofpoint-ORIG-GUID: C_XAIl166cQuPUwS2NbbU7ovPTcknLIw
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -32
X-Spam_score: -3.3
X-Spam_bar: ---
X-Spam_report: (-3.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.5,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, ross.philipson@oracle.com, 93sam@debian.org,
 phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

djQ6CiAtIEFkZGVkIGNvbW1lbnRzIHRvIGRlc2NyaWJlIHdoYXQgbW9zdCBmdW5jdGlvbnMgYXJl
IHRyeWluZyB0byBhY2hpZXZlIGluCiAgIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYy4KIC0g
TW92ZWQgdmVyY21wLmMgY29kZSB0byBpdCdzIG93biBwYXRjaC4KIC0gTW92ZWQgYWxsIEVNVSBz
dXBwb3J0IHRvIHRoZSBwYXRjaCAzIChibHN1a2k6IENoZWNrIGZvciBtb3VudGVkIC9ib290IGlu
IGVtdSkKIC0gU3BsaXQgdXAgY29kZSBpbiBibHNfY3JlYXRlX2VudHJ5KCkgaW50byBtdWx0aXBs
ZSBoZWxwZXIgZnVuY3Rpb25zLgogLSBTd2FwcGVkIGZhbGxiYWNrIGdvdG8ncyB3aXRoIGZvci93
aGlsZSBsb29wcy4KIC0gRml4ZWQgdmFyaW91cyBuaXRzLiAKClRoaXMgcGF0Y2ggc2V0IGlzIGlu
dHJvZHVjaW5nIEJvb3RMb2FkZXJTcGVjIHN1cHBvcnQgdG8gdXBzdHJlYW0gR1JVQiBmcm9tCkZl
ZG9yYSBHUlVCLiBJJ3ZlIGFsc28gYWRkZWQgYSB1a2kgY29tbWFuZCB0byBsb2FkIFVuaWZpZWQg
S2VybmVsIEltYWdlcyBzaW5jZQppdCBzaGFyZXMgc2ltaWxhciBjb2RlIHRvIGxvYWRpbmcgQkxT
IGNvbmZpZyBmaWxlcy4KCkFsZWMgQnJvd24KCkFsZWMgQnJvd24gKDEpOgogICAgICBibHN1a2k6
IEFkZCB1a2kgY29tbWFuZCB0byBsb2FkIFVuaWZpZWQgS2VybmVsIEltYWdlIGVudHJpZXMKClBl
dGVyIEpvbmVzICgxKToKICAgICAgYmxzdWtpOiBBZGQgYmxzY2ZnIGNvbW1hbmQgdG8gcGFyc2Ug
Qm9vdCBMb2FkZXIgU3BlY2lmaWNhdGlvbiBzbmlwcGV0cwoKUm9iYmllIEhhcndvb2QgKDEpOgog
ICAgICBibHN1a2k6IENoZWNrIGZvciBtb3VudGVkIC9ib290IGluIGVtdQoKIE1ha2VmaWxlLnV0
aWwuZGVmICAgICAgICAgICAgICAgfCAgIDE2ICsrCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAg
ICAgICAgIHwgICA4MCArKysrKysrKysrCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAg
IHwgICAxNCArKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jICAgICB8IDE2NjcgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysKIGdydWItY29yZS9jb21tYW5kcy9sZWdhY3ljZmcuYyAgfCAgICA0ICstCiBncnVi
LWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMgIHwgICAgOCArLQogZ3J1Yi1jb3JlL2tlcm4vdmVy
Y21wLmMgICAgICAgICB8ICAzMTYgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KwogZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMgICAgICAgICB8ICAgIDYgKwogZ3J1Yi1jb3JlL29z
ZGVwL2xpbnV4L2dldHJvb3QuYyB8ICAgIDggKwogZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9v
dC5jICB8ICAgMTAgKysKIGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oICAgICAgICAgfCAgICAyICst
CiBpbmNsdWRlL2dydWIvbWVudS5oICAgICAgICAgICAgIHwgICAxNyArKwogaW5jbHVkZS9ncnVi
L25vcm1hbC5oICAgICAgICAgICB8ICAgIDIgKy0KIGluY2x1ZGUvZ3J1Yi92ZXJjbXAuaCAgICAg
ICAgICAgfCAgIDM1ICsrKysrCiB0ZXN0cy92ZXJjbXBfdW5pdF90ZXN0LmMgICAgICAgIHwgICA2
NSArKysrKysrKwogMTUgZmlsZXMgY2hhbmdlZCwgMjI0MyBpbnNlcnRpb25zKCspLCA3IGRlbGV0
aW9ucygtKQoKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
