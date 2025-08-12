Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A36F4CA0EDA
	for <grub-devel@archiver.kernel.org>; Tue, 12 Aug 2025 03:47:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ulfxy-0005E6-8C; Mon, 11 Aug 2025 23:46:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ulfxv-0005Cd-NV
 for grub-devel@gnu.org; Mon, 11 Aug 2025 23:46:23 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1ulfxh-0008FE-BU
 for grub-devel@gnu.org; Mon, 11 Aug 2025 23:46:23 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57C0u7GS026632;
 Tue, 12 Aug 2025 03:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=4nrahZVbTsO20wXMWTacaME3jQ6YK
 D4mRp6hyIq5ky4=; b=UJDFZTOXXsFVvybo8sU+du3QvzI8Kuea4ivfMcjCTJJaJ
 GvD4DEtFa5kjYWusK+CGJgMVLG3BUZAM6oL8kJahFdeM5eqOcqAXDPgqI/QNu/2B
 +27xT7cfBi9cFCiy94QTWqEWtNQ3ydvniiTBPpw+SziW1Wkh476EM7snjW/RIHMA
 tBGFGmXpqH0EabbwpGMj7UVYd4JsajFHhkgznqlk9vKbHmD8P4nogQI6HPObM0OK
 mu6k1jKJ2/qSwpQINzFCGvsBAGqj296brcMuE1Zmcpqfowrox3H/BpciP1HdwPDV
 bsfTNzNN8YAqPCzEqt92kYVSGPW2uncjp6aITj+OA==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48dxcf3vnc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 03:45:56 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57C2wT3e030254; Tue, 12 Aug 2025 03:45:44 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48dvs9emhh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 12 Aug 2025 03:45:44 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 57C3jiAA040087;
 Tue, 12 Aug 2025 03:45:44 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 48dvs9emg5-1; Tue, 12 Aug 2025 03:45:43 +0000
To: grub-devel@gnu.org
Subject: [PATCH v6 0/5] Add commands to load BLS and UKI files
Date: Tue, 12 Aug 2025 03:45:31 +0000
Message-Id: <20250812034536.1785163-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-12_01,2025-08-11_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 mlxscore=0 bulkscore=0 spamscore=0 mlxlogscore=999
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2507300000 definitions=main-2508120031
X-Proofpoint-GUID: twBlooZDezHqfEFfzI5HHr30uA3LCSnc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODEyMDAzMiBTYWx0ZWRfX65qc/A7Z1Hln
 Y7LVKcQmk8qyEgMf6tvA4me2tf9Fd8JTemjAkZ6IBk06kB2OUqdOhTNG44HuHkNYPaGA//u7Uz7
 jeDkZDVCG/gcJF+LKvijNLQaYTHnC9ldlw6XNSSvR2DHwDzaK2zCHOzBj7r6Zs/XHP9w2iL1j5D
 koDgea2aIGD3/6Fm/9uJUmPNo6ie29V5R77sD2dGy0tM5NnGzfEUjbHY6KBHku10sCAykNTbNKP
 HqCIYdM7YSURt5DBI33ubwEOZp1dUASo4VzHVZf+sApaNkOKkm1JLPTFcxpTVJ7J8kn3/1Nf2Yp
 KnQFf3vslE9wnlB3v2egefblMdcUL99icUjsZD4huOa1uNx1kf+tRb1lE5LqENl0GKL15dYwkxq
 G3rEFv1Zk2jz91o8E4Ap3+HWhlZnZNQlyXheIw54k2th60cGMnmGIJ1zS9Andtr5ETVqoxMR
X-Authority-Analysis: v=2.4 cv=W8M4VQWk c=1 sm=1 tr=0 ts=689ab8f4 cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=2OwXVqhp2XgA:10 a=p17if1oMmMglLZbhsxwA:9
X-Proofpoint-ORIG-GUID: twBlooZDezHqfEFfzI5HHr30uA3LCSnc
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.299,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, christopher.obbard@linaro.org,
 daniel.kiper@oracle.com, jan.setjeeilers@oracle.com, mate.kukri@canonical.com,
 pjones@redhat.com, lsandova@redhat.com, mlewando@redhat.com,
 ross.philipson@oracle.com, 93sam@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

djY6Ci0gRG9jdW1lbnRlZCBibHN1a2lfc2F2ZV9kZWZhdWx0IGVudmlyb25tZW50YWwgdmFyaWFi
bGUuCi0gQ29tbWVudGVkIG9uIGFydGlmaWNpYWwgbGltaXRzLgotIEFkZGVkIGFkZGl0aW9uYWwg
aWZkZWZzIGZvciB0aGUgRUZJIHBsYXRmb3Jtcy4KLSBGaXhlZCB2YXJpb3VzIG5pdHMuCgpUaGlz
IHBhdGNoIHNldCBpcyBpbnRyb2R1Y2luZyBCb290TG9hZGVyU3BlYyBzdXBwb3J0IHRvIHVwc3Ry
ZWFtIEdSVUIgZnJvbQpGZWRvcmEgR1JVQi4gSSd2ZSBhbHNvIGFkZGVkIGEgdWtpIGNvbW1hbmQg
dG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJbWFnZXMgc2luY2UKaXQgc2hhcmVzIHNpbWlsYXIgY29k
ZSB0byBsb2FkaW5nIEJMUyBjb25maWcgZmlsZXMuCgpBbGVjIEJyb3duCgpBbGVjIEJyb3duICgz
KToKICAgICAga2Vybi9taXNjOiBJbXBsZW1lbnQgZ3J1Yl9zdHJ0b2soKQogICAgICB1dGlsL21p
c2MuYzogQ2hhbmdlIG9mZnNldCB0eXBlIGZvciBncnViX3V0aWxfd3JpdGVfaW1hZ2VfYXQoKQog
ICAgICBibHN1a2k6IEFkZCB1a2kgY29tbWFuZCB0byBsb2FkIFVuaWZpZWQgS2VybmVsIEltYWdl
IGVudHJpZXMKClBldGVyIEpvbmVzICgxKToKICAgICAgYmxzdWtpOiBBZGQgYmxzY2ZnIGNvbW1h
bmQgdG8gcGFyc2UgQm9vdCBMb2FkZXIgU3BlY2lmaWNhdGlvbiBzbmlwcGV0cwoKUm9iYmllIEhh
cndvb2QgKDEpOgogICAgICBibHN1a2k6IENoZWNrIGZvciBtb3VudGVkIC9ib290IGluIGVtdQoK
IGJvb3RzdHJhcC5jb25mICAgICAgICAgICAgICAgICAgfCAgICAxICsKIGRvY3MvZ3J1Yi50ZXhp
ICAgICAgICAgICAgICAgICAgfCAgMTA5ICsrKysrKysrKwogZ3J1Yi1jb3JlL01ha2VmaWxlLmNv
cmUuZGVmICAgICB8ICAgMTUgKysKIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyAgICAgfCAx
NDk1ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwog
Z3J1Yi1jb3JlL2NvbW1hbmRzL2xlZ2FjeWNmZy5jICB8ICAgIDQgKy0KIGdydWItY29yZS9jb21t
YW5kcy9tZW51ZW50cnkuYyAgfCAgICA4ICstCiBncnViLWNvcmUva2Vybi9taXNjLmMgICAgICAg
ICAgIHwgICA2MiArKysrKwogZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMgICAgICAgICB8ICAgIDYg
KwogZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYyB8ICAgIDggKwogZ3J1Yi1jb3JlL29z
ZGVwL3VuaXgvZ2V0cm9vdC5jICB8ICAgIDQgKy0KIGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oICAg
ICAgICAgfCAgICAyICstCiBpbmNsdWRlL2dydWIvbWVudS5oICAgICAgICAgICAgIHwgICAxNyAr
KwogaW5jbHVkZS9ncnViL21pc2MuaCAgICAgICAgICAgICB8ICAgIDMgKwogaW5jbHVkZS9ncnVi
L25vcm1hbC5oICAgICAgICAgICB8ICAgIDIgKy0KIGluY2x1ZGUvZ3J1Yi91dGlsL21pc2MuaCAg
ICAgICAgfCAgICAyICstCiB1dGlsL21pc2MuYyAgICAgICAgICAgICAgICAgICAgIHwgICAgMiAr
LQogMTYgZmlsZXMgY2hhbmdlZCwgMTczMCBpbnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMoLSkK
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
