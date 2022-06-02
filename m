Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nwmbG-0008Bc-Ib
	for mharc-grub-devel@gnu.org; Thu, 02 Jun 2022 11:19:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1nwmb5-00085g-Ar
 for grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:54 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:13220)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1nwmax-00075U-7n
 for grub-devel@gnu.org; Thu, 02 Jun 2022 11:18:46 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 252DUKo6022497
 for <grub-devel@gnu.org>; Thu, 2 Jun 2022 15:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : content-transfer-encoding : content-type :
 mime-version; s=corp-2021-07-09;
 bh=EFIgoEPs8JGPmGDK5FhiaHgpvO2rgjGlr5ZwOxPj1CU=;
 b=R9+PyRX0fwYs1Oo3t1Eds6wDo4C1IJY51YDutSaXzKv/EaRjWXDbGyGyaSsb0u2QtbRQ
 +S5yql7/rV8MeioZk34lrsN5B/KizSg11Dp5nADH0BvnZUNZ5CA7govvY7miKonVqGwB
 UgiS2qLe1iVt3vg/GyvyqDI0U0Pm3iTy4cgSLuwNIGyDK57V0FdryXog7ppyvEqaGKSl
 /dylYlVWL81SGG6sXyi9UhEC+5X2j64SaOoAvhFeGRQXzyqflg4ui7McirYF4Hh2dw+d
 XswN69sXzADzWRBoV+f2iK637hrlQxqNQmj8PIu58/8129Gfh6/dJz1jDSNuQBxbQSQp zw== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3gbcahtr61-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Jun 2022 15:18:39 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 252FAHl2024600
 for <grub-devel@gnu.org>; Thu, 2 Jun 2022 15:18:38 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2176.outbound.protection.outlook.com [104.47.55.176])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com with ESMTP id
 3gc8hy97gc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 02 Jun 2022 15:18:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nKx34v9Sxxt0ioXMGaJ8nArwWjoG4YnHWudWVvcTaUZbdQyfFYUeoi780EfDZbC4kJAaci3CPcI+SRrsAzQi+N1QJRHosNLd8CJvDR1loaHflJuABipkIeSvkGGpFtY0xoaR7S93HOcQWnJeEE99Nyskn1mgt+UAnwKYLc0fQkSGeZ1QsiVq+cSIvFClc4xHzID0y8v4KMwvRlf85U+Euy4RAnArnrdwHWczJYxIKvRqgH7zbt5S8208/9T//hsX9r2CNfp1xRbrdZi1HzNql41VL2l/Eu6icXdIMf+0CnzTrF3yfTrzQoU0xeBAtvIg2PHzv5ikgZI9ynRDDLDFsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EFIgoEPs8JGPmGDK5FhiaHgpvO2rgjGlr5ZwOxPj1CU=;
 b=GedmpOk/c6LTgJYeXLfxsaoEFYDTYCzbL9eiVSmrakiIYt89bgImRR4NZn5Frl5heLiDj/Wx8o2zkaSnH0WYFyGzzsukrVHOCw7Xcn3Q+toH5QwTUAlnlBGCKQmBllxXUoVRIEaC+JsmMDJS8N22NyidhhmJ4p9F8aNp4tGK/6H6RyDFs8sSOsIkzPGpg21HfudYjxnd1ojjwg4n1ahilqBAIMmE0KnR1lhCPgf8vD7HqNvJ/NQL0HVfKjsTIZ+cm9KY7jRfJrIhruah/f7WWFnCndRcvwy84uotf8ygtaWFDSwRi6sBb52zPe/038W4+NulWsN8UZE4fQ9Itp1L4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EFIgoEPs8JGPmGDK5FhiaHgpvO2rgjGlr5ZwOxPj1CU=;
 b=RLYTHvRApq9PocgSX987GfuRdcFJmt58ccbXahc8Cs+UY7rY0vGstf5zUOk35NJ7j0qYfjCeoSvQP/9dJyEntFNykz4K/4LoJwyvmCxmHYKufiGUJXdFjEJuRNTS7CLtCYBySryOif1jjkZbH9Se3YKud3A8qojDOVGzD3n51OM=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by DM6PR10MB3114.namprd10.prod.outlook.com (2603:10b6:5:1a1::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5293.13; Thu, 2 Jun
 2022 15:18:36 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::e9cb:e1ca:8189:f191]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::e9cb:e1ca:8189:f191%7]) with mapi id 15.20.5293.020; Thu, 2 Jun 2022
 15:18:36 +0000
From: Jagannathan Raman <jag.raman@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: GRUB coverity fixes for CIDs 314020 and 314023
Date: Thu,  2 Jun 2022 15:18:25 +0000
Message-Id: <cover.1654182611.git.jag.raman@oracle.com>
X-Mailer: git-send-email 2.31.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR13CA0135.namprd13.prod.outlook.com
 (2603:10b6:806:27::20) To MN2PR10MB4013.namprd10.prod.outlook.com
 (2603:10b6:208:185::25)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 8e7fa254-dc85-42a1-e860-08da44ab2a1c
X-MS-TrafficTypeDiagnostic: DM6PR10MB3114:EE_
X-Microsoft-Antispam-PRVS: <DM6PR10MB3114AF12849E883EE54DC11690DE9@DM6PR10MB3114.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 3yTviHp/IijEqeXgrthG5l+K3uGHxVytNFb/SOyWMsW756vgAWTGxqy1eyABIAUXP76VK1f6zOGSNRPbYHroy4iVa+2k4EmSziykiyEYDba62mu20ORg87IZM1bNLZHelvjBJaMVRYb2Q4viHOgT7KLt/ETQgcXsNAFEOSG+dK+P7Dnq0r0sisgG8HIz4zYKePVILZOTfVggJdKhunBbFgPWMYgVKZkKxvgsP1VIv9pB2+DSpgBiimRMCu4+70/1JEQDPlxbpQ7p38qJ89R/P440x7qP+RjTBoHyLkX3Y+kjztW9LHuUJF+3MVLYpKBKbsc65s9FD/ix4qne6ARbuypIqn61+7Bo/rlo41cXW5lKHDP38wOcLXQ2yMJZJIObNx+z9aSsutyNIC6M/kUU4UShEdK0zOV9Ux9hkof9yxAoKMrMSv+U1FPzDCt2cxlnB41Vt5HOuHMkpSy5kvZC74+mkB//wCy0w8QYTyuNTXfJWJuGACJOxAYdle3wyPGewuPWiuM1+mSCUPUy/iq0Fdl1ojTO8FxGdvrdG2CaWEtCBCr0ioCq8D6jJ+cKnZp92R/W2WXZhTa0zFkLVGz+SJ3Jzq32UDqBxqJRdW+goH7kd1Pj5TXfeTMMIcPtWblk+EL3/MLLYttMclrdslNmSA93l21docfUsET6wDBvEPJKOY00qFoYbYN6i3fNyV9FoXuqwuEj6S5138BHwOp9EQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(508600001)(4326008)(2906002)(83380400001)(6512007)(6486002)(26005)(6506007)(316002)(38350700002)(36756003)(66476007)(66556008)(66946007)(6666004)(38100700002)(4744005)(2616005)(6916009)(107886003)(5660300002)(52116002)(8936002)(186003)(86362001)(8676002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nL082D49qCn40snlzQ6sUAJsAeILbxoskembeih3NIa3QMT2Egmsqu3L+pb8?=
 =?us-ascii?Q?4LwFO1Bljn0jLot7KQZyLNzcP+l7vHW5wdhstqz3FfJEbyxSsgAZzeHwZ8SP?=
 =?us-ascii?Q?D1kucrH6f0ejQtVEnbNPXujdLU/wrb+17bVg76oK2sSbZaXqtoPNGtFlHTzJ?=
 =?us-ascii?Q?r46OM7IJgBMcGXoALin85tROUKTbAH0UgBLhe55fUV+WG9+XHfqwsHOKHsNY?=
 =?us-ascii?Q?3i/A+6ITYFp20T/upAukfPKCtjAcKNxY1WKyFqSfDLSLT6S8rWlCFL6PbRWe?=
 =?us-ascii?Q?1JSbBQoIgvJ07tnOjl5N6gYM/bn7/+si5dEK/Uj/6dMCvV8hKs/uYFvgL8VL?=
 =?us-ascii?Q?lL0JRN9TBo178mOPmH9MjAtc1uBTQ+QAvqPakMPy0Mcrbw9gQ2jar+XueZlF?=
 =?us-ascii?Q?2jN8pCsRzf19kW4Uq+u2VRJC4XlJMQZp4Z7QtcfpwFrUELyzLAX8fD3dLsfW?=
 =?us-ascii?Q?N+kqwtsUXJgH5E4B+L3SXwCCnkjrXYrBXPoW+pSdtDvs5cmMMBQZNPVUJfCO?=
 =?us-ascii?Q?hzzjXFmAb2mcnAUJqCTXwxnd8bCzpqRHjL5ZyQNSrTkvGIjdqK3u+qo8jLqZ?=
 =?us-ascii?Q?geMX2F4ucHsrTUfcmQqdOJHnAbkKBhnbu846SI0JYBy+FeONYuNoOsOarpKp?=
 =?us-ascii?Q?79Egl0wrNtJCPdK/HSnWxA+XNCcBjjoTBfIjzNSO19ds7Q5NFuer8UqQW6MH?=
 =?us-ascii?Q?gja1PFLe1A23W+UtID5DnNSdohJl6Nt+XhM2un6JHvUHQlh1VA0wEZtROFaw?=
 =?us-ascii?Q?8KV/3RQOWvmOtblxKs/pL84Iq5X9w8wX2qXqWSNMKBwZbb4Sj/Qapc4x6um+?=
 =?us-ascii?Q?IbVsPkR8TSvNpLCJkE7thWCj2DhP3mVVkd0bzdIh6AOl9J6qBqXDYlLoFYcA?=
 =?us-ascii?Q?37gfWxzyzh1H+BeTSfkZDmDlALYg2XuEzQLd7NkEYaCrZgoy1jqxeM3HxbCC?=
 =?us-ascii?Q?uFe0hcWXYzJTbr4XIuK++vQx2e5hxAI/fa3zX7S5ILgB+7ihF2ACCyJ4OUG4?=
 =?us-ascii?Q?0agm5C9kJi/JQ4qQAXNsYUUeoqKe9fpPa15s3OPJMEX0V4S0Hg5JqxIfosh7?=
 =?us-ascii?Q?6KyDMyr1iySrAnErxKGLNky5NWAUuYVgnKp2lEJ9v/hrqW7+0QHexpmCh6Vq?=
 =?us-ascii?Q?AmjwDZx1RrTDfhMB7+k9PkXo1cUjUmEBXl2YQXlv4GufHf0NdlJyWgOiqbCJ?=
 =?us-ascii?Q?pPlVAGFhozgHnQkTIoU2TLDGRmE8ghEP7UQDyz1FsYJ3B6QqPXbpDeVSE5Xo?=
 =?us-ascii?Q?RjnHPrRsVYYJwTobZ6AO5TqXBEDZbT1yq7Yh1npumLgq+iGeRiX4i42hcahv?=
 =?us-ascii?Q?vYnKumUKzPmP99Tnn5flwcr85ytVBg+8+T2BNnWCm+Sx8JGlsu8Xa9KxG47G?=
 =?us-ascii?Q?ERUIV/VZ9BHD1Bp5ThrWFwFoS4elQ3ETrJltBGbTIsgX0Tm4BFFXavqAvSxd?=
 =?us-ascii?Q?EX8rLjrn+ypN78y9VVz3SGr0HHqDoQuvDsJBJ6gy04p3vrNvgwfsY1x7NDZE?=
 =?us-ascii?Q?0ZcRIe1t8W0O6ZafPAAa+AFSyvn7vL5uQ909gR4PBu51q3QZbVUpv0MhjS+I?=
 =?us-ascii?Q?zk5sOQRfJQLBSCXhtCo2JfpR/Lkdp2cZYLgIQIGcgf6dCEDBXcjfvXCgADqG?=
 =?us-ascii?Q?29RvsNBesX6zZHF1gpl/zQYkI3OJRKKfkX/cvgwMyEeSrydf2TiGvOTQsqZ8?=
 =?us-ascii?Q?bihQOMFlerzmKbCuJ40PsrAWkjbvGXZuNx9uTMQfWUNtkdvB5h9TMeMldFXQ?=
 =?us-ascii?Q?m5U/C0nN3Q=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e7fa254-dc85-42a1-e860-08da44ab2a1c
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jun 2022 15:18:36.5167 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z9UZFBB8peFBKNPMSb0n6SD61AGioOUMtu5RwACcACndiIZXidH8/MP8kecMDNz0x8PR+5wMDdnXncMm6OQI4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB3114
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.517, 18.0.874
 definitions=2022-06-02_04:2022-06-02,
 2022-06-02 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 suspectscore=0
 mlxlogscore=480 mlxscore=0 spamscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2204290000
 definitions=main-2206020065
X-Proofpoint-ORIG-GUID: 51gxDz89UjFcDvI-iUi5n6OJAb4r8cot
X-Proofpoint-GUID: 51gxDz89UjFcDvI-iUi5n6OJAb4r8cot
Received-SPF: pass client-ip=205.220.165.32; envelope-from=jag.raman@oracle.com;
 helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 02 Jun 2022 15:18:54 -0000

Hi,

This series addresses a couple of untrusted loop bounds flagged by
Coverity in "grub-core/fs/zfs". Both the bugs addressed in this series
are of the same type - caused by downcast of pointer from a strict type
to a less strict type.

Please share your thoughts on this.

Thank you!
--
Jag

Jagannathan Raman (2):
  fs/zfs/zfs.c: make_mdn() - avoid pointer downcasting
  fs/zfs/zfs.c: zfs_mount() - avoid pointer downcasting

 grub-core/fs/zfs/zfs.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

-- 
2.31.1


