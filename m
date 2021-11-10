Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mkuXi-0003P8-CK
	for mharc-grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:02 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59326)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1mkuXg-0003N6-Px
 for grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:00 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:62360)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1mkuXf-00082Y-6p
 for grub-devel@gnu.org; Wed, 10 Nov 2021 15:50:00 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 1AAKnM3c032063
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : subject :
 date : message-id : content-type : mime-version; s=corp-2021-07-09;
 bh=eWSGui3plAYCkxiWqxSD3nMKgXRdzqPhGTTbt//PQiI=;
 b=kbj2Fl1ywpaVU9GYRUCNtJr1k58o0M1vR2ZkU74ZYI+OEt3kw8TU45ImU5lgKev9AUaN
 aG9rNYSfGfSeEEg1Fp4G0zeNEEhvxcz2WvKj8wEmPU5VzeikPRR08JYfGeVd0BWAudjc
 pHqaRQKU7IZX6Jee7KmTDy+k4NY+alRl175taG7Pdk6sX3F1DmDnT8AYVDzXNqyIwLpd
 ViSr/mkxg6plGkQnKRLSOCdTluhGh7vL5ywI3Edd+Uf3U2qRgP5YS7uURu3s+T74pD3G
 B6dAuWYLg7bXCTJ8PQdZVoyKr6DnciBgP2lktePYro4UZe2vj7VRebdM6sVPLT6nCocx IQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3c89bqdga8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:55 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 1AAKe6jB063352
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:54 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam08lp2048.outbound.protection.outlook.com [104.47.74.48])
 by aserp3030.oracle.com with ESMTP id 3c5frg62pj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 20:49:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KWqjFrQ4febdfRBq29JlKlsPinUB/qemP5/OAvajIb1KSxuCa7ISpbw4ig1SoaJDBUhJwi5i29R/hJbz5xtDv+DLD8LNlYw7/9Ym3n4TJCzeGlQKHZAVJkoh4Y9tWckG4kZb0/ifdDcd2HYi0T4FfFT34n3U+wjyIXAJRovVOC1ImUbCfTDzyOuTxhHdo08fXd22h7CrZwu3Yfncm/1hX2OAohY3dTgtEoyOkLQNBN6lierEOwGjYPwv2RjotmId5TyviCCSYmwylqteLlRTRzC0od5tcYxTGhU4I64KmX0y8bE6j1DJBIws9mPKk4zeq2WAb7FGbmk/XySuJ/+IDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eWSGui3plAYCkxiWqxSD3nMKgXRdzqPhGTTbt//PQiI=;
 b=i17ZdNeOhS/SA22CkHjDEUEB5E+XiLUroXTD6tfp2+6yEOH6M4+3Nce8wR2M+EkCD637o53sU4vA089oGUgZHHF/Wxx6o8OwFUofPXuNhYbXkNRf2WIgXYvt/L4KumbSApQOcfENC+UUDMZkoeko6OkL/Q0LKeeuGLaatXKshU4rdSMl9TRr9k1AH9RtxtOFnLUGrjS55U4P7C5v6dcKJjS9pNPTZ++KYnZlNskAQhO92D+pi5SNbzMICONQmsH68Y93XD1X9unRQDefoNSUhcB4QSPKdvCXNdAvqIX/ix5HK/B5FkeTeWbAS8ZkdaI8uAEl1bVjC1Xui7X/ISHGjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eWSGui3plAYCkxiWqxSD3nMKgXRdzqPhGTTbt//PQiI=;
 b=vBNYCD9qf6m85Js4oFGRY4u82o6htT+FX650OUHY8xzgPxvVTUMblwH23TOchd7uNrtdugMbqvubUDOd4bxuSfYjtT9bSw4Zm0+DzUgbjz2QJs8juuTitYaI+FI8VkBmeKYuSOKos/v23sfWhwCETVrkyOmq5vl0lmD1VslGh/0=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from DM6PR10MB2986.namprd10.prod.outlook.com (2603:10b6:5:6b::26) by
 DM6PR10MB3851.namprd10.prod.outlook.com (2603:10b6:5:1fb::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4669.13; Wed, 10 Nov 2021 20:49:52 +0000
Received: from DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::4962:3775:18b3:ccc8]) by DM6PR10MB2986.namprd10.prod.outlook.com
 ([fe80::4962:3775:18b3:ccc8%6]) with mapi id 15.20.4690.016; Wed, 10 Nov 2021
 20:49:52 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/2] Fix some Coverity resource leak bugs 
Date: Wed, 10 Nov 2021 15:49:27 -0500
Message-Id: <1636577369-15390-1-git-send-email-alec.r.brown@oracle.com>
X-Mailer: git-send-email 1.8.3.1
Content-Type: text/plain
X-ClientProxiedBy: BL0PR02CA0100.namprd02.prod.outlook.com
 (2603:10b6:208:51::41) To DM6PR10MB2986.namprd10.prod.outlook.com
 (2603:10b6:5:6b::26)
MIME-Version: 1.0
Received: from localhost (73.100.89.41) by
 BL0PR02CA0100.namprd02.prod.outlook.com (2603:10b6:208:51::41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4669.11 via Frontend Transport; Wed, 10 Nov 2021 20:49:52 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: c88c8a67-7939-490d-3dac-08d9a48ba4c9
X-MS-TrafficTypeDiagnostic: DM6PR10MB3851:
X-Microsoft-Antispam-PRVS: <DM6PR10MB38513DE5DA57869A57FD7997BC939@DM6PR10MB3851.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4125;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ylXehQ03f6pjL9juZpjdEoDpfziN6fz6It9g84/XvyiMeQ4gwEWSPb+dwOS0S8KhkxpN5x9vXmIul2tEoikdOtja0E484QGomh5sANtifgeE9aVyFRMLV5UC93BpYqaITElXXHEWmRAhEKMQWLzc33bS0G8n0A6PbjGxgIxRSFdaS5enaPMdNixiJYM23fNUGxIUfZQ+6GL44uqXQckzLI7IY+nw7PhU8cchBiUFGFUB4915aBtTz5670b7svZ2J22737QAy5wRcGT/qMKsKydyhTesHEsQKziMGJStjOvPcwTyjVK+EhBgbQhdhcaMrpgdGkQh+63akZyhErGiM27iaaYaiGVFfhhQknUm1VHoAXPI0MS3sE2sspoTuLop7jwjREo5y7KqBOh6CHWGC2vFt3KgIjPyJWm7IMljKQlmMZevpV2RFo2/eOREfRehHJQPn1H3epnDgyLhak3no8UWkcT+ljZIWt+KUF/38Q3lBtZ3Zlbt1heRq82JYFa7mW3l1iL1kuGec0z5rmvWIe6UzNNqqZh7AgQwNt0HtPBJn9dHtv9lN5skuQW0IVHAjl3/Bc5zDSGeMZbvBdeM/59k6uOoUtjUdYvJFoTa54FZWRfuokIIq/a36m/g6H9jt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2986.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(26005)(8676002)(186003)(2616005)(956004)(2906002)(86362001)(6666004)(508600001)(38100700002)(83380400001)(8936002)(316002)(36756003)(4743002)(6916009)(66556008)(6496006)(66946007)(6486002)(66476007)(5660300002)(4744005);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NxVvHQm45sR2kSjiZ83B8RyljrcprdyUzEbaQXq6RzfthPSJpSPaXjaKe++W?=
 =?us-ascii?Q?EZo97ymtTzCQqGCgeqkCDTo1+ybR7ZoXd8+bYADVDOUmNLVIaV2/BX2PYNVM?=
 =?us-ascii?Q?pJPGHbLwU3N4/YTN4GZ85Mo9tzKFrD7EpqOWviLeLIZC5yrVyUwyN0IZdP1K?=
 =?us-ascii?Q?/DAlm10yFdjZUHsw4Qm2YddZoD6dRZL4fdg5mk6/lx6Z5rP9frnBb2+pr3g7?=
 =?us-ascii?Q?5iyYO5WI2yNz1U9kffIUQJq/YloiD00NI4p9kw9s2HrCKkUdU2+x8uNk9guF?=
 =?us-ascii?Q?JWlft/sIduUBXjBXbRVaf5lCBCZV9C0SKH/j92ZTC7Pbv4TZK9ZjwnzFKY2u?=
 =?us-ascii?Q?xY095uCS7UjhASfpfc//D23LDXMf/dv/hjF1NVfYsVRjaG9N0fm2olkuF02/?=
 =?us-ascii?Q?r3LbPvCWFpK9MLwMzjk1hMjNr6YR7ZDWg848Mnx4+knSNk58kk28ucEyl9S/?=
 =?us-ascii?Q?qQy59wpdOHNaRAy5mLJSQUVN2qsmb3JGo+a36id8g9fGR6Tl+INqlzknCviE?=
 =?us-ascii?Q?RVV7E90EXvCW5vadcQ0p4nl+9J7ALiEjNgg9SVDsSJnnhrfXY0ZjXXbv2iVt?=
 =?us-ascii?Q?+c9Rt+Ck059RnJSYIrbGT2+iqQmLVD1BPh2c8MhhCjtCyR+drMrKbxW1fwRI?=
 =?us-ascii?Q?D3S09c+mKciUGt9Jbn/HWAMMqKUYGk6YpiqVijKfUiBS2E5qyZZERsdRKHKZ?=
 =?us-ascii?Q?06S7Lk9PS+s0u3+uRoVf2isRZHJYsY15n/QxgICmekMMvdvBNvqR9ECYU0Kh?=
 =?us-ascii?Q?CvjBBaJ8SqVstZMFV/vAtpvewixN1xdWaoZyyQIhZMo6fXfAL4OIz+NNzjgz?=
 =?us-ascii?Q?sozGJRPGxyoVZBYXJDnXtQwZuZoM2nd+0JJNU3maedIMvhVCTD8FKRT5loPm?=
 =?us-ascii?Q?/lEmBr18sQNRKIaj39UJWocLR/7Fq2Rh2NnQIkC0s3y33UsS6AWlJFXkBDkr?=
 =?us-ascii?Q?kJrVkUbsKiTa4ZnH01EH1eOQSwZiIrCiPEa/0OYXnIHjfZ3K+59iTtkqNCsc?=
 =?us-ascii?Q?29Obh8/zXjS6WQJwSFL+YcELYYiD4fnHME1o0jmFLgpM3QqqYs+pqZEfGfim?=
 =?us-ascii?Q?eme22NuUVapJY61NzCXSorlmFmgSofWx6wfzg3GxFTRm6Iyrs6IFoGBEHcKz?=
 =?us-ascii?Q?A0DWrMT2HtPBo8qJ7TB2ePMKrPkXWfqDPkZpY4ECrcK174+mKd1qoRzQxWLh?=
 =?us-ascii?Q?V5m6vazs+6l6JDXqjUupkRIPiF/QKZUMd6O8X8RSVL/ALJYPCV9sWZuYOBeR?=
 =?us-ascii?Q?NFYevAPvgyLy5VhiSCBafy1ijVfGNbo/gzeXvz5xT0/No4emOgrZJMlHkab2?=
 =?us-ascii?Q?BXz22UtiQkluKkpKCYvur+XEStgmZqlmlUD0sTf5aATLL0LncCLawXTrrWCv?=
 =?us-ascii?Q?qCA9Yp3nejfugj42GVLEF6jLjJGbYOpaJGICWkJ3cG9VWvcCP2hmRegWXJ0T?=
 =?us-ascii?Q?q9E4DEvVoZP76t3CRYHo/PgCZd0qs0JQu3KqVeqmcY1FgyGLofZXTRFeWvjy?=
 =?us-ascii?Q?KXYSue5pTFR/6d65wVOFt/peMiBnuMpk0HDhhNwMiMUJ8Q5eFCD0GOKfV3Gc?=
 =?us-ascii?Q?jgvt3NSYJ/aqs/cxtKfjoFRmXxIkez5UljrfG3EmJn86c6aNYqMr7eaNmSMp?=
 =?us-ascii?Q?kSg6F4I2QjmdHLHAp1I4GuU=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c88c8a67-7939-490d-3dac-08d9a48ba4c9
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2986.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Nov 2021 20:49:52.2966 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nyYJ0RCRYGYZoJO9S/hnC2J4jW6idwIW8rmraugB7gXmrm9hi19VzjGeR5cA2A2idOxC0JFJSI+bFkXRrgUQYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB3851
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10164
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=772
 mlxscore=0
 suspectscore=0 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2110150000 definitions=main-2111100099
X-Proofpoint-GUID: UKW3g7Yh2fCgl-1MGTKE0QECJ8acemWG
X-Proofpoint-ORIG-GUID: UKW3g7Yh2fCgl-1MGTKE0QECJ8acemWG
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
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
X-List-Received-Date: Wed, 10 Nov 2021 20:50:01 -0000

There were a couple of commits which made fixes to a few Coverity bugs
addressing resource leaks, but missed some cases where a variable was not being
freed before a return statement was called. 

The Coverity Bugs being addressed are:
CID 292443
CID 73804

Alec Brown (2):
      commands/probe: Fix resource leaks
      disk/ldm: Fix resource leak

 grub-core/commands/probe.c | 57 +++++++++++++++++++++++++++++++++++++++++++--------------
 grub-core/disk/ldm.c       |  1 +
 2 files changed, 44 insertions(+), 14 deletions(-)



