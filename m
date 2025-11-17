Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75D35CE8D6B
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 07:12:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKtP9-0007fg-EB; Mon, 17 Nov 2025 02:12:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vKtOq-0007dA-7p
 for grub-devel@gnu.org; Mon, 17 Nov 2025 02:11:47 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vKtOm-0001IM-Hy
 for grub-devel@gnu.org; Mon, 17 Nov 2025 02:11:41 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AH1wvg4007560
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=A+4k7/2KWlmyGI398O0ym05M1acik
 85bg2vqjlQPz1g=; b=rTfOkLcbTb1+8vz5bfTz0KaD+/t8PA/rcZE8aBS9kKi+w
 C3lYNcLR1QqS6i10T/2aYoG0JAJ+5bWCppFCmK+ySsHmdSe+CnivHoqrmw7/JNmN
 0ofK/lWAj5C1wmTyptqfBXcHWNj4wfwoQc6MZkw973Im4eJicx7LDELSUJay1CWI
 pZj8CqBcO8FeyBfxrFfOQX6gY3BBBZSkT1Vov/g6NPZvuWK+kr5t4sY1Ly/Fkpu+
 JISabpntKNXuusGO1u6Itbi/IfO2yuHq9EkMStz0yI4ruL87WC6AS3qvsL7ThvSf
 ZpMA9YTXkJYG1bIOxGZRG/h9uXI7nG0kB0SlTcxgA==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aej901v9n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:20 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AH5gsSl009651
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:19 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefybaf2y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:18 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 5AH7BIXp024419
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 07:11:18 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 4aefybaf2e-1; Mon, 17 Nov 2025 07:11:18 +0000
To: grub-devel@gnu.org
Subject: [PATCH 0/2] Fix misc. Coverity issues
Date: Mon, 17 Nov 2025 07:11:13 +0000
Message-Id: <20251117071115.4029271-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-17_02,2025-11-13_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=497 spamscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511170059
X-Authority-Analysis: v=2.4 cv=OMAqHCaB c=1 sm=1 tr=0 ts=691aca99 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117
 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=uDbgVpzL08BMHWwSCccA:9
 a=zZCYzV9kfG8A:10 cc=ntf awl=host:13643
X-Proofpoint-ORIG-GUID: geCS_Ay0wRsQJSCZUfy66txEKFJu7vYH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfX1WJWzyl60iFh
 HrsRI2538U3WPXQ1UjaxIp/mWtvupXM14nMJzeayf9Ar1/S6V0bQE9cRL/KWzPTvG7a5uoddNJt
 OWd1K0FtYy8caZmdibiewQj8Dn7ZsDvJVz+1tsK4Io/b6OSJss6VVMmIzCsKXfjmAwonDIzHS0y
 pmKxxT4vq46tZpS3GtBfgmlWWkFaxYkOBT4/u9Yr46dYysD0d/qkHOISVTYnrs115CLDataYeb7
 ph6rtyDcsdZjXIXnWd1qN+yp77KQgeqjLz4Si/j6oCvNedHhk79dBaqcGLzSh4Ec5ow3DYyaz5B
 B9RuydvkC8MRVHzeunMnG35D/qT7oH3rFVypgY2ddukxEBX8Gdbx7FLKZK6VIjx4rvCLSkALJ7o
 BAoXKGJa5RopcY7vsqJhTyuj9FwwN8UbNVTvU0MtjVYN4QPWn60=
X-Proofpoint-GUID: geCS_Ay0wRsQJSCZUfy66txEKFJu7vYH
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q292ZXJpdHkgbWFya2VkIG11bHRpcGxlIGlzc3VlcyBpbiBncnViLWNvcmUvZnMvemZzL3pmcy5j
IGFuZApncnViLWNvcmUvbW1hcC9tbWFwLmMuIFRoZXNlIHBhdGNoZXMgaGVscCByZXNvbHZlIHRo
ZXNlIGlzc3Vlcy4KClRoaXMgcGF0Y2ggc2V0IGZpeGVzIHRoZSBmb2xsb3dpbmcgQ0lEczoKQ0lE
IDk2NjU1CkNJRCA4OTYzMzAKQ0lEIDg5NjMzMQpDSUQgODk2MzM0CkNJRCA4OTYzMzYKQ0lEIDg5
NzMzNwpDSUQgODk2MzQwCkNJRCAzMTQwMjAKCkFsZWMgQnJvd24KCkFsZWMgQnJvd24gKDIpOgog
ICAgICBtbWFwL21tYXA6IEZpeCByZXNvdXJjZSBsZWFrCiAgICAgIGZzL3pmczogQXZvaWQgcG9p
bnRlciBkb3duY2FzdGluZyBpbiBkbm9kZV9nZXQoKQoKIGdydWItY29yZS9mcy96ZnMvemZzLmMg
fCA2ICsrKy0tLQogZ3J1Yi1jb3JlL21tYXAvbW1hcC5jICB8IDggKysrKysrLS0KIDIgZmlsZXMg
Y2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
