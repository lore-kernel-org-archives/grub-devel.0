Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLPIb-0000Gv-2R
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2022 09:29:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59854)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1oLPIY-0000Dt-IH
 for grub-devel@gnu.org; Tue, 09 Aug 2022 09:29:30 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:14442)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <darren.kenny@oracle.com>)
 id 1oLPIV-00007p-9Y
 for grub-devel@gnu.org; Tue, 09 Aug 2022 09:29:30 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 279D5FVs004557
 for <grub-devel@gnu.org>; Tue, 9 Aug 2022 13:29:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references :
 content-transfer-encoding : content-type : mime-version; s=corp-2022-7-12;
 bh=IM0YtvPKOiJC6Rpvta6aYMHa0iTl48T3q1BhKMubQXg=;
 b=JSV4Ntx4PtWFLo6GnMzhrIEqVypthxv8tUIpoo4iD1iaXjPCAKhM3STmvQaeIblf7Uo5
 XKB6/Oebf3niXOm+olxVOAMaHMGKNmWmrUnZJ4duMzITwElc8tcK3ernvNYcju2ZXSfV
 Kah0U1vYq2CLXNsA2lwbaolaQcBDS59oGNpD9yjGacXnuVc1J9KvGaOENF19nGuwhNU1
 89pHpehgJbx7zISOiXC3iHYhG3zlU90t3xv5IOh1rYxR+oKcafjSydD9NdyAUsjvQdUY
 prrt08UZLQ7DM+RNhIlTI1Xk+DR8Bpu/fe5AJMIgr05jbufSl0aQK+ZrjCZMsl97YpAj HA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3hsgut6gea-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 09 Aug 2022 13:29:22 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 279Aj2KJ038190
 for <grub-devel@gnu.org>; Tue, 9 Aug 2022 13:29:21 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2102.outbound.protection.outlook.com [104.47.70.102])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3hu0n3hp7v-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 09 Aug 2022 13:29:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DTCGjIlxRVkkQjJQ1XWf3SunSL+JAI2VL0TkmlszqI4f33qR3ifFh69TZvcC0oxg9pGvxDMjPws1SBNcEk65NDFL/Nc7/z9YHDa79o3XbiIWlRrZk+hAkhXOGXmB/1a3O6DytmhXIaLWt0Pa44gFM2TxjgKHv5ntjDqZrZecfL9CEPlyuxG4JzqrrK7vbeV6AHbZeqgbe88UpmPECQEjF6/1vchnIoRj+XZy+qdZOUuT3+V5HQsfNIy5VdZuB7wSU6h7tGvFwtY/ROqPNDx2CieWnTalOZPwFWML8Rw7DuFgVdaBwg7ipywjXK9s8aRfkA58HlZ606SWZalxGUYIig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IM0YtvPKOiJC6Rpvta6aYMHa0iTl48T3q1BhKMubQXg=;
 b=dUtbOPYDdSMWY0HC1HijICg+CEX3ifwVAHmogCkNc7kXIa429PwdlH9oVsVaQB7ctXsIM9F3umJdxVQLfRtz0kBK+pBdhuHlHtoIB00b/uc/WB70/hxMCVpXbRMWalU0rOCX0inmPHaxpd76GUsubdSEZj7QXZuYflQgTK0ioUzHqQRQKzdh/TskpXPUIGFqArKwCROxkABcJORn43HA0ZzMIxAG81IWIyK+ESAVDFp+2kidrPeaUAi7fR1PrH6ntstNW+L2PRiSPTW/+fiWx9o7kcPCknQxOEZmMvmZ/nd7J7MZ2nlJ1sLJXSdqVSiNh7btcBlPt3FJTIPWWpFSuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IM0YtvPKOiJC6Rpvta6aYMHa0iTl48T3q1BhKMubQXg=;
 b=w57TdbM2O4QZP+xPLLa5Ah0jwIu3D995mzTuiR5bZUNJ1c5d6/4FdvVCWs38jsOK80o9IRbmRdMrs9YHC/fp9gKpkHenq7BKivmB97QYoY/yAVPb19wvuJ+C7rV7/fjhPs720HeJ/72TfQBgT29i7s3VdUCPTWLlRXa7ylidPAc=
Received: from BLAPR10MB5138.namprd10.prod.outlook.com (2603:10b6:208:322::8)
 by DM5PR1001MB2268.namprd10.prod.outlook.com (2603:10b6:4:2f::36)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5504.14; Tue, 9 Aug
 2022 13:29:16 +0000
Received: from BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0]) by BLAPR10MB5138.namprd10.prod.outlook.com
 ([fe80::89fe:338:779d:6bb0%8]) with mapi id 15.20.5504.021; Tue, 9 Aug 2022
 13:29:16 +0000
From: Darren Kenny <darren.kenny@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com
Subject: [PATCH 1/2] util: Ignore return value for grub_util_mkdir() on all
 platforms
Date: Tue,  9 Aug 2022 13:29:04 +0000
Message-Id: <68603b2669de55f1881e6fd1a9b75806f74fbbcf.1660050047.git.darren.kenny@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1660050047.git.darren.kenny@oracle.com>
References: <cover.1660050047.git.darren.kenny@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SN7PR04CA0221.namprd04.prod.outlook.com
 (2603:10b6:806:127::16) To BLAPR10MB5138.namprd10.prod.outlook.com
 (2603:10b6:208:322::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 728a35e3-09b2-4455-eacc-08da7a0b280c
X-MS-TrafficTypeDiagnostic: DM5PR1001MB2268:EE_
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 5LnvF44wspi9qis+efka0+6TYZsI3JvOBTJhQHoiI6KCyBPrNUd18VA2qL8tqnxjLbHsGW+nIg99t4BOENAbcz2ZCCxFnhxPuBYIEYg/2bV+PpsS00u3dB889Q+28UfBDQpp/PQM9j1X5dQzdpY19a8MmVQrbJKRMPUjXshCeosCef12FVOquDbnWO5OCPDTikhK8Mh6ipg+n08KOC7D+ImYynwEyAtz3iwu1BdWogYrNgChrHMUn65vn4HuAKTIFf0na5jhRCdCMk+9sfcDu64Ws7AIc2rfYOdqr+SgCp9COAljnH4nJaz+056DhInmMDslHug1a75tXuK34EMia3zSHaIfTzLDeq4O5fVyQXbQ5mnxoGiXWMl+fCkrqe9ksdA4076s8eAsVFzpYDyLlhSbsSbVmZ5+CyUXWnbqZmAux0FuphCZwZ1JQkE2D1OMgfNZc2A0RVgKcWYpNPVFZY6baPJYz3aDPPr54/JqTM1gLDehIw0IKKkSfcPZtpQH1F2Vp3P7TYnRleRuxznoc89O53PftIXCtgNJwtbs3fAv5yQwgOd/T6/hX3BmHEiCkRImbXbsXThKaGT/6u25gWd9JUatcR8HAMIOxXhbuB570QVMv+2OFGg2PfivrqWAL+vJKI0FtAFqY7MzzEHmRo76awisXDz3eurSr8tOw4fWgQuToS3lMSsUJkaaEWhmMCBBTiGOjEUbwD0nsnIDisyjq/9CnyPvK3li4EeUdo4mLSBH0XM2oMm7VVH52QR4RcX/6Koa0+69UX9Si51p0C+ZEsTLcd9I72uaWSHSJkSTBd+2zBC1WP6Z6BLu2GUY
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BLAPR10MB5138.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(346002)(136003)(396003)(366004)(39860400002)(376002)(52116002)(41300700001)(186003)(6666004)(6506007)(6512007)(107886003)(26005)(2616005)(316002)(66556008)(6916009)(86362001)(66476007)(8676002)(478600001)(4326008)(2906002)(38350700002)(66946007)(83380400001)(6486002)(36756003)(8936002)(44832011)(38100700002)(5660300002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Sqv3AlyJULkYPtRR/OE6xD8ZIUauQTF5zYsit4KRMrEOWloqHRW/H1lGXk1z?=
 =?us-ascii?Q?6/OHjeLzNpwDte/uNBciU4VMjxCUDPDw/V32M3PUeHexPgP0r8tWAgbwGwRj?=
 =?us-ascii?Q?YOtrVRhQfIpti5oEY3IlwVbo54k9tRNkYWfL86MxQH4Jy17c7o5s0pPwLV59?=
 =?us-ascii?Q?vvH2PLnHsdiV8ZthYZiToqtm9jo2a6tw+zyQE8Bq3+K6gfJH0I26MHZoPfA4?=
 =?us-ascii?Q?U4mWOLP4x6nYKpWLT69MATgf0jmoiaQ8K3FjLVR/ymRAY49OoJb+1gIVDOkN?=
 =?us-ascii?Q?DK+bg9xSL3aoeUaKWxycIuAQ2QsO0KrQGMrPlD4DIygnli5+TopOm+KukW+8?=
 =?us-ascii?Q?3IkgMlO4GH2b+zcaY3i7TNkKDHg0eonEJzt2H5J2D4brlXNeO3dc5iOM6xmS?=
 =?us-ascii?Q?2lV3BgOMgT3+dBLH1vcTUzCC4KO2VNrEyTL390eScitJvUmYl7poi8PqSOSQ?=
 =?us-ascii?Q?4zJ+BMSMMgQaFFr17x7O4/Vi7BQV4q4z/8uSq3kbIifLVdFbdeqCqcft4tMt?=
 =?us-ascii?Q?/NiVj1BL3dQs2HsNG6K/mKiLty70Pnw3VIbnJOVtkz6/mrPFpr8vLzcqV1Oe?=
 =?us-ascii?Q?zU+6jgve6pYoNBn+vkrnn674Fq18mCnfL3fLBEc+BgA3pObyAoUmx34O3POg?=
 =?us-ascii?Q?PK+odekGsS7tZlyJM/Ngp6O/+uDedT7m3UDG08/SnZXPd5khgVJAKb3kEZAW?=
 =?us-ascii?Q?BO/4n11KQqOREEHX5K3T/GCwW4n1bqebhLt3ArWVdwuTLibM5Y64c2niwbck?=
 =?us-ascii?Q?iAh9DY3oboBbeNuKbrXy271cZ5l/H3HDuR6pDJCPMuxDBY+rmXg1TAzd8Tgt?=
 =?us-ascii?Q?biBkyEB2LSoIkXhjjpkf9mOJOs4LeHjWT6zH6/Bc1jf5ZAMt4YS9+j2HoTCX?=
 =?us-ascii?Q?EM+jYcWxHWhkH7wpNqU3juWYz+149UiNmFBZO5co3HWKKHPp3YP+5MMLLVpM?=
 =?us-ascii?Q?3hYxndzFHUBd5TolsHl6YZj1M00rBYk+5zljJn8mqauoAdSUF0T5qtblaum4?=
 =?us-ascii?Q?jmFPALZuVxeXz5AP12nm8M2Z0OrlH5cI0eGAvffM9ZRFbwTYidO08G9s3Bpt?=
 =?us-ascii?Q?sBf+88aPmDMAJIZqfPzqRY61I25Am4guIT6otpipNxkLm7alyo1VKWgnpSt5?=
 =?us-ascii?Q?VlZQ87lfRzV0hmrQq2I6fKAPP5v3XSE3jmObpo6stN5Y/IRuVZ5V/5tu8rci?=
 =?us-ascii?Q?hNp75uqH6B9ObhyfPaGvOFVN0QfcW9s1VN1FDWviHUOwsP2Dpef+8TjPfIA4?=
 =?us-ascii?Q?q3kgYo0hPBpqDQg1/NQOGL5qzKeeZjeRYmJjwSyb/OMvKMmjDzh5Uq13A7+o?=
 =?us-ascii?Q?N7jQrSVnZzl6ZIHoibWWFv3vtHVECu370s+aHuNcf80IksCfALYMXaXFoag/?=
 =?us-ascii?Q?J1Dy8EpbcveM2uHn/9NwXRCDq45MpdRZVrS1zazrXF+vc+E7AU+oVG1uhY/t?=
 =?us-ascii?Q?US0IrfE7IatbAI4+0lU/PmU627JqM9gEwQ7UnodZ/rN0limFHTgoHhXTsbQj?=
 =?us-ascii?Q?QKswkCZ7h4YSqihHaE8YROAy+B94+t6voLoS9fkvcJm6e8msA1q63tclki12?=
 =?us-ascii?Q?v/noUi3WktvDoLYvGs0SuxgaLuDbowcEUnjY4f1C79Vj5kmZLobf2896zMnk?=
 =?us-ascii?Q?Dg=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 728a35e3-09b2-4455-eacc-08da7a0b280c
X-MS-Exchange-CrossTenant-AuthSource: BLAPR10MB5138.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Aug 2022 13:29:16.2760 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +CFjB9PE8vqq1s3nysnLwfVApIVrWaNJZhnpL4bd2J7uMRWYXk3/E+Ls8vJNga9+AjW5Q7fKtUJAmqnxkzc3cw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR1001MB2268
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.883,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-09_03,2022-08-09_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999
 phishscore=0 malwarescore=0 suspectscore=0 adultscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2206140000 definitions=main-2208090058
X-Proofpoint-ORIG-GUID: rSNpVIk2alqqyUuyzUTOLz7Y3mblHMii
X-Proofpoint-GUID: rSNpVIk2alqqyUuyzUTOLz7Y3mblHMii
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=darren.kenny@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 09 Aug 2022 13:29:30 -0000

Coverity signaled 2 issues where the return value of grub_util_mkdir()
was not being tested.

The Windows variant of this code defines the function as having no
return value (void), but the UNIX variants all are mapped using a macro
to the libc mkdir() function, which returns an int value.

To be consistent, the mapping should cast to void to for these too.

Fixes: CID 73583
Fixes: CID 73617

Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
---
 include/grub/osdep/hostfile_aros.h | 2 +-
 include/grub/osdep/hostfile_unix.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/grub/osdep/hostfile_aros.h b/include/grub/osdep/hostfile_aros.h
index 161fbb7bdfd6..bd2c62c9a716 100644
--- a/include/grub/osdep/hostfile_aros.h
+++ b/include/grub/osdep/hostfile_aros.h
@@ -74,7 +74,7 @@ grub_util_readlink (const char *name, char *buf, size_t bufsize)
   return readlink(name, buf, bufsize);
 }
 
-#define grub_util_mkdir(a) mkdir ((a), 0755)
+#define grub_util_mkdir(a) (void)mkdir ((a), 0755)
 
 struct grub_util_fd
 {
diff --git a/include/grub/osdep/hostfile_unix.h b/include/grub/osdep/hostfile_unix.h
index 17cd3aa8b304..e6f082f259cb 100644
--- a/include/grub/osdep/hostfile_unix.h
+++ b/include/grub/osdep/hostfile_unix.h
@@ -77,7 +77,7 @@ grub_util_readlink (const char *name, char *buf, size_t bufsize)
   return readlink(name, buf, bufsize);
 }
 
-#define grub_util_mkdir(a) mkdir ((a), 0755)
+#define grub_util_mkdir(a) (void)mkdir ((a), 0755)
 
 #if defined (__NetBSD__)
 /* NetBSD uses /boot for its boot block.  */
-- 
2.31.1


