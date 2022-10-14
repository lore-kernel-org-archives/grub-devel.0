Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ojMor-0006P4-0y
	for mharc-grub-devel@gnu.org; Fri, 14 Oct 2022 11:41:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1ojMob-0006Kb-7o
 for grub-devel@gnu.org; Fri, 14 Oct 2022 11:41:37 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:42278)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1ojMoW-0003mc-Ky
 for grub-devel@gnu.org; Fri, 14 Oct 2022 11:41:36 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29EFOjS7010347;
 Fri, 14 Oct 2022 15:41:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=uFaz0Aq5RI8Gj/n8VTh0i+19O+6dWJbGfd8KHIAHELI=;
 b=Z/5SEygNHdOlIBS4NQjHlcF8i0qz5wQS5PhWCr8E6AnWFZ5uc9GKRuscNqk83gWwsp1f
 tSlqtVF1NZR5yqNWWkl18QbbkDAdcG/cZOn3W+cojXhMNl5B2/pJgcFbwyaInLBiBIsF
 6sueOWYszq9lL1PwrUZOH1jnVYfrngnnFbNom6bFuZ8jA1+07x/Z3x34uOziI0cB/nlF
 /wJ0iA23vPcFxj+lEgh9lBaP7g2toDXz4buKTBFfbsYSjAo9muFcFjogG7SBXev4PF+k
 uriSJtkH9TRMhMhiaEimPBaNck8khNo9jwjCdYRYw3X8PvYVJDrwjfFrFPPTWKBROJuR Kw== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k799sg8h2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Oct 2022 15:41:29 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29EEZ5TL015006; Fri, 14 Oct 2022 15:41:28 GMT
Received: from nam02-bn1-obe.outbound.protection.outlook.com
 (mail-bn1nam07lp2044.outbound.protection.outlook.com [104.47.51.44])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3k2yne2prf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Oct 2022 15:41:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Yd/AfqcI0QzJKIePD3/eor4VqUwl8hwsCun0vv+xtAA0LaO7onRhplHsGgGkzswY8Q1gZ+zrvmBHIYTzagvOfPRnU+KnF/Vw5ejD035ToLnP+M7ND3f2ZJqioriwUyW0CM4hJQbhyDlmFKe/vcbcGryvqJSTbPAflYCHvaGm7bomQhLSpG9Ps9fShxGQJ7mCokdhj4zV+nMJH/rbz7BfPIoqxBJkg7CDvUgs+EbiXv6mUhNTCB3/nG1nM6HUSo1LCShygbs/SNOdflOyZXX7/i5fRbjzySDVkafvyRL/ecF6c39isHREll1VpV/pBw1Cm0hGjowACu9TQvlJ1RTC2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uFaz0Aq5RI8Gj/n8VTh0i+19O+6dWJbGfd8KHIAHELI=;
 b=b/1P+9XegJM0zar5n0VmG/IwCn24it9oNZiexKugUzNKyGuAGRD+k9igmeVurp9tT0MbEnQ8/cqYmRaT63awFCHqpA1MHMkYUm1dleMGQfb/mWI6mj5KoA3gptmeww3JjJhJdlRa6jXgPwtqe/4JM2azocZRWXkdDXXSGtpFHmcCyyY3RlhyMCGQrEHg/p+DWdfd97VploDJyhJnhRfq8DzTE2zybARaFnka2xf5TruyoFvvCTD9DkyIPaxezOrmDP07H9VBmb2vv+6+Z0MXsQ/uAQnBFuHt4QDxy3UGEdtXJNYO3vzwWl7HVWN7/zNFjGY/39aN7+8JdjdzsuiDgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uFaz0Aq5RI8Gj/n8VTh0i+19O+6dWJbGfd8KHIAHELI=;
 b=W3QGszySDwend5HFnsqzDmpTy4NnmPvCTliMtSyL8IealuAGtXeSZzAlMgn6N/sMPRx3bdK2Kq1vhVGF0YOp4a9+mqFCv5n56QPUa/9+eaCDYCqOKA/oY0XGyPEJctD0dqWUCy++ypJu3shrzSPMuCuX3GGPgWu+OxeIYdpcHKY=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by PH7PR10MB6626.namprd10.prod.outlook.com (2603:10b6:510:209::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.26; Fri, 14 Oct
 2022 15:41:26 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::c843:ed24:5250:26c6]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::c843:ed24:5250:26c6%2]) with mapi id 15.20.5723.026; Fri, 14 Oct 2022
 15:41:26 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>,
 Robbie Harwood <rharwood@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 2/2] configure: Fix building with clang
Date: Fri, 14 Oct 2022 15:41:12 +0000
Message-Id: <fa2903a6d452bd0b0d90d2d1b5c0acb0e4ba7e30.1665761422.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1665761421.git.darren.kenny@oracle.com>
References: <cover.1665761421.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0091.namprd04.prod.outlook.com
 (2603:10b6:806:122::6) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BLAPR10MB5138:EE_|PH7PR10MB6626:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e6f4c86-ea42-4130-8136-08daadfa8dfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ezKBI6hm/oT6HE1b/nQx1lvQ3czHu/EXUXhSjgo5kv50TZnLnHm6XYpqRse9047E8JAbOrshRHOYAXtU1sURnQ7PnATJE0aPNcDQ5Mauyhf2a2RhacRyksQAf6yERKfawSkys0k3U3Yf1OZWZa41Q9vywZSKEuUs7+aNN9Z5mMcesTpPEFvfrKWTMBNyWBc1O/PzjxyUlzyP0GcIzGG5cdmBAzMI7DPxu36fjVRfANKQDXbbEmKJcNUeUGjz2M46gi67qwxoqkdegD+EGdAODyq+16Y7rK9ASWzBBJ2jTmeB7MqCFox79mNjrcpSyo7x7Tr6NrFten9YhSBIzmBwBsaHeGDzSPDP2BFvv+A5bq4VN/hvPD9I5i295l256UnRWp9QwnkimCuRuvsaD2Jtsbar9cXtvE1EFtPWDwSC2JDVBCJrKFneTJ2Ai0kXdcA4tta8aAjiH8nLUwHzLDElKIOgygwuZHcsWbJsPfUtaXSJ0VEHCCgDdbuuU+yJ4oxJuESUFQPmxZZJHA7w6hZPKdI3ouKpZLWX0maNgQDikbzc4DBoHMnjxgZ5Kyn57oELHJmto6Byy7xv9FniBdxXb6reDxLBngV9FBURsOaD6MfJqFxKF2qeShCbysqfGUfkjq0tWEK6H1i4WLqEgGZH2uuzt4S/tHct7S5TCHayK+WhWaza9ZfyjJJvEYS/5PEwFeGgQruWH/Y046FvkSXRXBluHEFlH1uCrEj0ivwE54rt38ZldhuyfnCbS89ydYKdxoy9rZ2eH317EeLS2h6feQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(346002)(136003)(396003)(39860400002)(376002)(366004)(451199015)(36756003)(2616005)(52116002)(6512007)(26005)(186003)(66946007)(316002)(6916009)(66556008)(54906003)(41300700001)(66476007)(86362001)(4326008)(8676002)(8936002)(38350700002)(6666004)(38100700002)(107886003)(6506007)(478600001)(5660300002)(2906002)(6486002)(44832011)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yfYFvYTwKFAxNTp+1gDNefbiSpoPI5iI8KS2maroFLODKOFpiihExP6x/q/V?=
 =?us-ascii?Q?5PD8WYeAHtwvX2GL68JjGH5CDSvAzBIKDb3SYZEN8P5pSOJwBjaAna9fSz1S?=
 =?us-ascii?Q?ZqPk6Sq3hMmLNAJVK0rkYzp5wVd8xJj60Ah6r+qBqIE5hG5sCLec294GSG53?=
 =?us-ascii?Q?VkdkJrvztb9H7MuLv1SkTdjxlxFcdhljLQyC6VyjkbxtjQr1/BxKAIPSCpQx?=
 =?us-ascii?Q?x5REJQHdgadqxVo45YMoP5N44/FSdtmRv+OB6w0LWx3dsC3Aj+6nyDdtgWKw?=
 =?us-ascii?Q?pH+i0yad729zIus+Ij/D9Eo/vSfaLiXX5pRFcXzBcpzabCN08WrLksY16uAT?=
 =?us-ascii?Q?jJgFu6SRlzh9lMwBAI2Wy/6vHbqe9jzEa24Xb7k4PNlOEdmC3htno1pWFomh?=
 =?us-ascii?Q?i7FCRY8nMYxm+wXzCfrxtpf9GlGg8fjY+WrKUXx7sfVMrOCtPqFkTD6MEI0u?=
 =?us-ascii?Q?370sAttulk9xRc3uBHJAHEI7DOApFqJeZiW6WFU0rQpL0CUuX5bM8UvQsadf?=
 =?us-ascii?Q?KJ96c8+vyKKrGRRodmbCyWeFE8p5ThKZOr/fYTOeCVIgtrDBa3S6fkX1Rv92?=
 =?us-ascii?Q?0aGfn0sTWhmRtOTrNCcc/nDIABk3B0zSvjgZ2guT5eGtQ6KY0uKpJ2jAqPZk?=
 =?us-ascii?Q?DQKXV0wwcYRKNN2v7FlbHkLxVz9BY9K9gPprxF5rAgUCpbf741ll/w1o7pjc?=
 =?us-ascii?Q?oJ9hMIlvBn6W0QTWmBGTWmd2Rt0NeXjtHmZnzP+LasTprnW/lt8/R/+JhTpE?=
 =?us-ascii?Q?dgD9Koa1zhjhJXw2yKkF2UyXxJBxJffPUIkeS1js6HSJBA2n55sSxNhJ27D3?=
 =?us-ascii?Q?Sm9sqr+sYtjMIIdDk7lMjrvFw1lIolQIz0K1jj5Jm/EirRhPW292cOmDeh7+?=
 =?us-ascii?Q?aLs8FsxL5YVstWMrQjqSVLZHxV7bwiuEz/NdqWOzRSiviuZ8QLw6zzb0UM1k?=
 =?us-ascii?Q?zcigcEryeikIp+Ev3+vP6P/S2d1G61i6o/3HQH87iUdAXrFy+Jsm7uK+AJLV?=
 =?us-ascii?Q?zp1G3i5R+18GjgMo6c6ZSuhiWh9gRREwVPlyhZRO74iEv7tKi5a/8KX9DgyR?=
 =?us-ascii?Q?AtuVCXsWHdTLXDK8fu2+5esLGPYbCDKl6NLMcwXWZNqcp1IdnQDpp7aBu+xg?=
 =?us-ascii?Q?pZHkBiaRRcrQ/KNVn03+WXRqjKEWmqeXqRcqtGwt4X2mpdpuOURhDTFFnzQo?=
 =?us-ascii?Q?PlRstf16+Bj4L1EDjolfxVh2z1rk0jacpaodfDAx4VeU8Uz9SbWJg+YldhqY?=
 =?us-ascii?Q?ZrIxpSS6GWEIA+J9Gl5Z5pLLrPDMacMQMdFHlliRA15uvwePT9NoWy+JOpbs?=
 =?us-ascii?Q?lBESV4MaeBI0hP9+Olpm3vw3qhIHWvVx+TGJXm/wsAUIwmqEAOJwuNieul4k?=
 =?us-ascii?Q?ASdwg2LXy2Cs3dJ9yC6xYy742UIMT/rXGlmeqA8btBCfY9t6EBpBtX32ylrB?=
 =?us-ascii?Q?JdmR75ngnNOWEGR/PZQggLE4Y+MgSjEzeE5Yjd/GqqvJwkVxqyNMit2NhbFE?=
 =?us-ascii?Q?+F8z039SXBmahDU8bZVyJ9RjA5v1EWhmmyWUGnD/a0S73MS/k5OxyMT/nlka?=
 =?us-ascii?Q?6xin3FDggPIxlhXjeUXriSiAvNs3sYbkF85tQRwEZbJQHPydQKtVVsH9N4+r?=
 =?us-ascii?Q?6g=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e6f4c86-ea42-4130-8136-08daadfa8dfa
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Oct 2022 15:41:26.5685 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EJxPSzEKEE1BARiPapDNbFJUEL94q6jLwgOML75yg/YaphMb2xmQaAZxAy3/IaUsAffr3MxIOnKVJLOSEjpLcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6626
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-14_09,2022-10-14_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 mlxscore=0 spamscore=0 bulkscore=0 mlxlogscore=999
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2209130000 definitions=main-2210140086
X-Proofpoint-GUID: QzoBEAt9y2veKEtZABeXcV-K03TKD6ma
X-Proofpoint-ORIG-GUID: QzoBEAt9y2veKEtZABeXcV-K03TKD6ma
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 14 Oct 2022 15:41:37 -0000

Building the current code with clang and the latest gnulib fails due to
the use of a variable-length-array (vla) warning, which turns in to an
error due to the presence of the -Werror during the build.

The gnulib team stated that their code should not be built with -Werror.

At present, the only way to do this is for the complete code-base, by
using the --disable-werror option to configure.

Rather than doing this, and failing to gain any benefit that it
provides, instead, if building with clang, this patch makes it possible
to specifically not error on vlas, while retaining the -Werror
functionality otherwise.

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 configure.ac | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/configure.ac b/configure.ac
index 1348b06a985a..93626b7982d4 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1939,6 +1939,10 @@ AC_ARG_ENABLE([werror],
 if test x"$enable_werror" != xno ; then
   TARGET_CFLAGS="$TARGET_CFLAGS -Werror"
   HOST_CFLAGS="$HOST_CFLAGS -Werror"
+  if test "x$grub_cv_cc_target_clang" = xyes; then
+    TARGET_CFLAGS="$TARGET_CFLAGS -Wno-error=vla"
+    HOST_CFLAGS="$HOST_CFLAGS -Wno-error=vla"
+  fi
 fi
 
 TARGET_CPP="$TARGET_CC -E"
-- 
2.31.1


