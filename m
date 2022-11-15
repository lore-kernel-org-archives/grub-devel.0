Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0Gr-0001gq-6b
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:02:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fz-0001Kp-4I
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:59 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ov0Fw-0007PG-AF
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:01:58 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AFFweEW023866
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : in-reply-to : references : content-type :
 mime-version; s=corp-2022-7-12;
 bh=XLBfCYuETUvYjb4wYCz7Z1q99L0ZYpptNo1JbM1osq4=;
 b=NUky74wxm4fDq+xVWvJ739NTGrLqXiay6nyumf6fCSzK0EBZW4AETMQdFr9YBMhvVmB7
 +sMdsVGFdXglkV+UVJYIuz8Y/8x7CLqcSGYWRxcTiZlyysfyMdBV+cfdp7YnDb3792P0
 sJUnrYvCVZlb9Ky/S7cBf3fIFkpd7GjAvTGqo0NNvnx8dWkbQeANI0jXjN4VjR3Pl+N3
 YLdr9N3poAr75ZnM1bmJSp3+NzeJQeuXfqBsyibXYPJP8mddh+9Woy/JvUgUYVi0mVsO
 L6KMROBVyjyruS/hA7z1wWugB+pe1BcUbH450AEYG0wLh1NneueJixf7tstDejTMZVnB WQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3kv3hdt5cy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:53 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2AFHWSuA019307
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:52 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2169.outbound.protection.outlook.com [104.47.55.169])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3kt1x643km-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 15 Nov 2022 18:01:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Bsn+xyeZaXE05ZoBIVe1ZD8KitPjV7ORyrXpi4tFbV2W/euk/AQDsnCOJF4HkIcY0jbHuA7/bNEvXfkcg+doT3qEANKFXCJ1aRpQXHdO0gaApPGAtcNFD9ERHKnTpvRloglLyfS4I4j8z+qJzWuYr1KFLUs3AwdDKCXksctSvSe85MgZN9SJ2K2S+Hecb5pGjvQ4SaKVh8NSniRefk+n6+LF5x1PhRqIYU6Hasfo05t8Kdv/TrlnnwYUm8NsDl3BAqENg+fhD4rmUmVY02y20DtrEE9jij3VA1T11xkeSGDmX7oxJINwqnrbwfQuuV48ycSGn3xORNNl3XYlnFBJew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XLBfCYuETUvYjb4wYCz7Z1q99L0ZYpptNo1JbM1osq4=;
 b=kEocDQ7Tm+KimMxHTH4ISc4X6FV9yDEL9fU2eYwWp7uIni/bHxgdT6g8PgfBkKPeUUKIkw4hQTFcVgxD7DSP9rNT65ElpkUK0za4lRybgtJDNjRWRyQUFI91wP4i1rDFfLMoWbMV8ODw0Fuq4s8cO2HEXmt1PZTb5AfH2xp1YwMgqvSLVbmRanPz2+ptasWZzBpCVTx9uhWZhMc473ZRsc/Wytg6/HDNAgx5oX10QjaQxg2D6yeGipTl4aOtVGgGpU1WtTL+44+Pxb36UfrepUgQ+NoVVxoQNDnNY73iPAFRB2ymDGfam97PGrZx0U/vKOkbJw2y+wzpDR/aiNoECA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLBfCYuETUvYjb4wYCz7Z1q99L0ZYpptNo1JbM1osq4=;
 b=CpqUIqBA1UgPqqx+d8OceBTZoHUA793ex8iD2DPAXuedKzG5b999JF56uznhccUjtCDIKEPVCoI1iTiqp4AM5zetRBWmx925HMUB7BRmagL07+hvahv4ogE7F2zLCf3Eiu0wwpoVrQm3Z6xv7z/UV9PL+8oSWxJVzm9DVoF0mHo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH0PR10MB4711.namprd10.prod.outlook.com (2603:10b6:510:3c::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5813.17; Tue, 15 Nov
 2022 18:01:48 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::57f4:23ef:5614:96a0%2]) with mapi id 15.20.5813.018; Tue, 15 Nov 2022
 18:01:48 +0000
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 09/13] fbutil: Fix integer overflow
Date: Tue, 15 Nov 2022 19:01:06 +0100
Message-Id: <20221115180110.26303-9-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
References: <Y3PTtCjpSbg2T9LZ@tomti.i.net-space.pl>
Content-Type: text/plain
X-ClientProxiedBy: BE1P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:15::19) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH0PR10MB4711:EE_
X-MS-Office365-Filtering-Correlation-Id: 2677c4dc-3ec9-48f3-1c32-08dac73376fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: LWKeaKK+hsurVwec37Zm5w3clI8vyujXP3Augn+4qGzMNDIzCbMhZxx+vqPQLJF0Ev6ANDSu6b4zF1eSXSCHuCqFCs8Qp992Sa+9gO5v/nxLRvCKPtjyMwFdeBi17dDzzzejsGwQwIDL7n3YJT6SCxR3AGze6LumT0K+b/40Srfh/WQ37IRDgeGjahAuL48gLTNKakpJFbTrq6yQxrh+wc9yrmF1CoCP6P+YuyQ/fCjxnuc9I5saAFMtkEaGO65F9WllkfwM6Mga9+R3WA96uKle/iBKdlrM7jMqcjvl9zWdhFrBiM8Rj0bFHQhoHozZZX1P36tb0anwRpqfY+L91cJs9tYebJtNJYCVhx8xVXFyasitcUWhGr8yQbKFOfDMsISq7+dEQOPbzNx+41wD3rR/WyLkv3ZyhSIxMJFX/6qkl+Wrj9pSE4O9Q3t9kiLSwlKQCB+GokskpjcI5eg7H0tyu4fBYq7rCpdhFqrvGTYZysT6DBSwvMQqcJ6QSFDTO46yLCylLJd1ZCKw9oVLUf9p7CPzlWzWjBqw5qYGK9piFWeB5vwquhb8/2XzSPKwV3SM72SCZrmbYd7cBGNNiY8W3WGIBWaWHPBnYnjUsEAUZ4jC197A5cptWV+ly6jDe7+kE3Oi/uiLliEjcljZXUHeFuGyKqHUqcC7cW5JUze2wgFK5Qfvuo4DVuYfpEW+MDFHgEUq6xN9StRE5gLc8Q==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(366004)(376002)(39860400002)(396003)(136003)(346002)(451199015)(36756003)(66556008)(5660300002)(38100700002)(86362001)(2906002)(44832011)(186003)(1076003)(66476007)(41300700001)(6506007)(8676002)(66946007)(6916009)(316002)(8936002)(2616005)(6486002)(26005)(83380400001)(6666004)(478600001)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6elLTeBWZD7JPmWWl+FL9CuVSRPm6qFnKX2QRRcNfjNKm2h9CAMRanNGSE9x?=
 =?us-ascii?Q?35rpWLCg5EI5uCml4B2+FSbvDF8UcpPNxTJJOxnHXwT1loZqOibBjutlIMC3?=
 =?us-ascii?Q?KSOBFmxMbnCeAQxfs0vBc0moPq+E93+naKHVdO/JJxtJumawA5GhGDOffluZ?=
 =?us-ascii?Q?ztJq/cDOPjK0t3jPuLzICkcT1Hgw8Tm+OhtPCeyxDv2hab8Qj7IBfv/8k7Q3?=
 =?us-ascii?Q?NexMgUrbVSCJm5eb4FF8d23uPxiNV0qOW/Q9HflUAaGnJMlnLY3uH8j5Q5KM?=
 =?us-ascii?Q?TEpUF2dBbNL68/WEm9HRd21xTsrYngcqdgHCy02BKJsMPv3soioCRJA7AXNI?=
 =?us-ascii?Q?colwBgleLQfPTZY+UT8JAaYeo8Cf+eQMnbkfN3xblyP8KamR+o0kfIR1nQut?=
 =?us-ascii?Q?GwTSHRVeswWfUIGHL/gqv2Aye4i9NDCN66P6juw0VNOOFVjYZyW/JGiQCWTD?=
 =?us-ascii?Q?Y7Ud/L3jvlfNae2ZDwl9EE0rm3Mc/mY463QdiUudvBQEZ0e9S9QnUMltjBC8?=
 =?us-ascii?Q?0NOzxxgepJTsKliKYT+TbQMKxvwFgbjx6fotEIdsZo5jRO4QbKFdxsuuC2KX?=
 =?us-ascii?Q?bXIl2y5ycNbPdBx42bbGU7Ny18/rsDg5O2B2BmNR1i+2UZiLh1+WwNs/DNSf?=
 =?us-ascii?Q?UjubpLuvgJVCuGCwPeq6ap9NuA+S2sLQkcj6JZymvmEsFm3e6z/Stcowwjgv?=
 =?us-ascii?Q?PycFfrBWIJHs+TehuALQ+/RAoTH5xxYB3CO/3wpg31rCIGvkDJX1bLcfkR5H?=
 =?us-ascii?Q?U9BNr8abY6UVQeWwznXCjY0ltSnJ+uS5MIFFagWA4nirLBfnVKY+kPUr4NW+?=
 =?us-ascii?Q?W7tT6sTZDoar5c5/k62c4250RZvWrvT8D9XvTZ2QBMZptO4tfA5g1IYbubvM?=
 =?us-ascii?Q?JdM8d1VAMmgHF+ixIIKLkM2pep1hMF4FxD2XF8327NQAsWr+9Z5rTXelFUCv?=
 =?us-ascii?Q?E2ReqfIftWlEu8kS3x0Ftyko2qv/9TcxhPxbqJQJcBFDZW2siVL6BtqOFEM/?=
 =?us-ascii?Q?x5akE2kxvJKEWer3fYa5CH7aDIPwLEM7IMQvNmmLaB0dRb8lQLfFfR6ZMqEY?=
 =?us-ascii?Q?Q+J8qr8s46oobb4j2a61ZoyPNfjl55GyqYsw3C3nXTN9kN806TYpyM/u0CYZ?=
 =?us-ascii?Q?HuAPx3u5L86Y+22LForfd+i7VzHjLHyTMZ6Rc6yRuG3aVQxWNAiVu4RKJVH2?=
 =?us-ascii?Q?CsAIR/Pzj5rO6Lwi5lOlIMcRK5KTPBaUMxffwSEZP4H9RQ8+vesDm7B9ZpON?=
 =?us-ascii?Q?md0xoJFtUDytRd/ObKoXKMvAc9cCybh2cszIBUNIi7B11doIPK8H02o1nIPn?=
 =?us-ascii?Q?LghA64wzZBe6BF644tlEBw218mQJRGKZMIEM54Z2VMwF/YFao9bhWbKMvZrs?=
 =?us-ascii?Q?UbnTU0m7v2erZ7jyQqMB1jxVqrzc1yfMiqUhNecSgNeO1udDgWoaCcFAlJkq?=
 =?us-ascii?Q?QUtiWK+CxCrEw6Ge9OKJ19lRRrSkYk1cWz+P6bRdJFDIgDv+n45ljC0zwyI8?=
 =?us-ascii?Q?YlamiGXFUz7XPYndSy0pDeH0qvWuWk2dup8869slMx7wcpKRJ6ayK4qaGSpe?=
 =?us-ascii?Q?kvEwKnlbT29etDsWgTV6tN3oCTewTXZ/1lpA1cIR?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Se/aSWgiv+qqUW971KXluxC1VDbQw6g7odPYNqqB86z7GLc/2WRSBfss+Gkgozfw0xP5d0BQedoLXEgn/LUl/aedCfHfKFtPg1FwIcojjpPPIne7fGy2yhcGEajStvNsk6Rq5WSrjK1NLMcr8AVbkmk1/9vR5uv0zeDdH+G89+LN4CdkHR1pF+4HlofbtMpBmOqipwG16Rp28mdSJLf0vwqbxzEuzd/hmZoI9ZLgC/gFsXEQOWf79pKot2j8994elVW2+Ih9vnPOq3rl8Luf7kQ7df21QdsRR9u5U/ecvw/wIk1BY+zX+0yjSHkTSpCGo8E4QAcLa4R6L4QvvetooR0dZZLsszeQxR827400g5xqMezNvbLp/+aQml365eFSa9+9b1yrVg7BZVuebJHCIvRW/8mz4f/erPhJcPWIrdaw2UVadKtouPkULmEmF/j6T/rU8SBnmlZ1mIigzm/PRrhHQ9wjs2oDer4/fU2vYfLIWpQsoyQnND+fRPjhNEEiF0zEzMXCyNapde1DKd2LGUT9GQK45/kSllhv4+91n2C+1LolRqakyDZsZgW8J/oWlMJWK/qF+ujTZ46aE8OCrrSbLzUJ73nFmNYjhGptFnRW1KlDdBue+hEfJvdG/4bQm6gavEifLCb0jbVQ6KRrwaYwYatMU+FyhG6gV+4UkosGkK0ozTsul2GwxSriJ/PWIzhEv8Ywdi6Fuei7UilnsUvd3RQSk4+atmPjyhoLV8a69SicrlyRaU/NQ/driyyE
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2677c4dc-3ec9-48f3-1c32-08dac73376fa
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Nov 2022 18:01:48.0489 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tyUAig3qSoR09dlsO6L39aXTMIpZJJqlySgh0Z0/r4eEP8QAzZ18NElSZdSrbyX98NVWrJ4r0e8kI6HrNJivLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4711
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-15_08,2022-11-15_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 bulkscore=0
 mlxlogscore=999 spamscore=0 adultscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2211150122
X-Proofpoint-ORIG-GUID: YtCcR_V0ilnjWIYz6Md7_9z_gxfa_UzF
X-Proofpoint-GUID: YtCcR_V0ilnjWIYz6Md7_9z_gxfa_UzF
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 15 Nov 2022 18:01:59 -0000

From: Zhang Boyang <zhangboyang.id@gmail.com>

Expressions like u64 = u32 * u32 are unsafe because their products are
truncated to u32 even if left hand side is u64. This patch fixes all
problems like that one in fbutil.

To get right result not only left hand side have to be u64 but it's also
necessary to cast at least one of the operands of all leaf operators of
right hand side to u64, e.g. u64 = u32 * u32 + u32 * u32 should be
u64 = (u64)u32 * u32 + (u64)u32 * u32.

For 1-bit bitmaps grub_uint64_t have to be used. It's safe because any
combination of values in (grub_uint64_t)u32 * u32 + u32 expression will
not overflow grub_uint64_t.

Other expressions like ptr + u32 * u32 + u32 * u32 are also vulnerable.
They should be ptr + (grub_addr_t)u32 * u32 + (grub_addr_t)u32 * u32.

This patch also adds a comment to grub_video_fb_get_video_ptr() which
says it's arguments must be valid and no sanity check is performed
(like its siblings in grub-core/video/fb/fbutil.c).

Signed-off-by: Zhang Boyang <zhangboyang.id@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/video/fb/fbutil.c |  4 ++--
 include/grub/fbutil.h       | 13 +++++++++----
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/grub-core/video/fb/fbutil.c b/grub-core/video/fb/fbutil.c
index b98bb51fe..25ef39f47 100644
--- a/grub-core/video/fb/fbutil.c
+++ b/grub-core/video/fb/fbutil.c
@@ -67,7 +67,7 @@ get_pixel (struct grub_video_fbblit_info *source,
     case 1:
       if (source->mode_info->blit_format == GRUB_VIDEO_BLIT_FORMAT_1BIT_PACKED)
         {
-          int bit_index = y * source->mode_info->width + x;
+          grub_uint64_t bit_index = (grub_uint64_t) y * source->mode_info->width + x;
           grub_uint8_t *ptr = source->data + bit_index / 8;
           int bit_pos = 7 - bit_index % 8;
           color = (*ptr >> bit_pos) & 0x01;
@@ -138,7 +138,7 @@ set_pixel (struct grub_video_fbblit_info *source,
     case 1:
       if (source->mode_info->blit_format == GRUB_VIDEO_BLIT_FORMAT_1BIT_PACKED)
         {
-          int bit_index = y * source->mode_info->width + x;
+          grub_uint64_t bit_index = (grub_uint64_t) y * source->mode_info->width + x;
           grub_uint8_t *ptr = source->data + bit_index / 8;
           int bit_pos = 7 - bit_index % 8;
           *ptr = (*ptr & ~(1 << bit_pos)) | ((color & 0x01) << bit_pos);
diff --git a/include/grub/fbutil.h b/include/grub/fbutil.h
index 4205eb917..78a1ab3b4 100644
--- a/include/grub/fbutil.h
+++ b/include/grub/fbutil.h
@@ -31,14 +31,19 @@ struct grub_video_fbblit_info
   grub_uint8_t *data;
 };
 
-/* Don't use for 1-bit bitmaps, addressing needs to be done at the bit level
-   and it doesn't make sense, in general, to ask for a pointer
-   to a particular pixel's data.  */
+/*
+ * Don't use for 1-bit bitmaps, addressing needs to be done at the bit level
+ * and it doesn't make sense, in general, to ask for a pointer
+ * to a particular pixel's data.
+ *
+ * This function assumes that bounds checking has been done in previous phase
+ * and they are opted out in here.
+ */
 static inline void *
 grub_video_fb_get_video_ptr (struct grub_video_fbblit_info *source,
               unsigned int x, unsigned int y)
 {
-  return source->data + y * source->mode_info->pitch + x * source->mode_info->bytes_per_pixel;
+  return source->data + (grub_addr_t) y * source->mode_info->pitch + (grub_addr_t) x * source->mode_info->bytes_per_pixel;
 }
 
 /* Advance pointer by VAL bytes. If there is no unaligned access available,
-- 
2.11.0


