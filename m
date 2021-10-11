Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mZwXa-00005f-30
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2021 10:44:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47920)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwXT-0008W0-8x
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:44:28 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:3996)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mZwXR-0003Eg-G8
 for grub-devel@gnu.org; Mon, 11 Oct 2021 10:44:26 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19BEfO7X004529; 
 Mon, 11 Oct 2021 14:44:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=usJmMEufZATlzSbL8Pp6x3ub8Bg57/3v4WXQBBHtdpw=;
 b=QcviJSD8H3DHhGSHtyzYE/WB1VfWxtf8D8khKi0MGBxsZ/qjV17Ix2Gw8eqkvv/RIZnh
 hcmPNBhAFuWnzYRp3g/R2YY9Pb4EPFuBvZB/GKKcws0FxPud9vz2csHca3zHR5H0Ch2v
 AqUaR4KUsy6a5iA2HVLM3LV8mNbe7E8XA3Nv9I5PGqSunFJ9cznSlkfhwnamVXtPKM+J
 h7WL8qEFACFBIO8qLBChNTGJPP59HSJrEZoSE0rNCBKBV6wgKYEM6sryPdXpQbbmW3UA
 k7oz3YC/3dc84HX0c4WQD/Fkkr+aV+S85MWDCJ33h49azM98jgJjpEwQzEHvJBaT58y/ KQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bmpwn05fm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:44:22 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19BEaK0P061586;
 Mon, 11 Oct 2021 14:44:21 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by aserp3030.oracle.com with ESMTP id 3bkyxq0x30-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Oct 2021 14:44:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=D3sdIKipuouIfu7Zi5ix0lNR1MB4jUeo86tXxzLDf5yNIgDNYsBhhBWgtL60h7QYpLDENb4eEFJYxq8vTqLjtJMw9exp4EMLRAivQn9nohwu3k0VnfR9zcAfU5O6EKM8GpSIjkWPCyinsgtv0q2bZQr7ZJ+/o6lFeDVdH5K/8msqb2a956Gw7n7hDrj+lUHC7PB4K8UfxaAlb8n8q3STjjDAE26LPeVWw3QCfAphtogA6tT4aZAtgvKBBLvqxnt6BkVlUYfvyJ9YpYjx6ZWY+9FMuPLhFWgObGNf7zPtyxLd7hNvFL7hL8m1hD9lvnKbsnOn69zn4qwW+aPadx7rzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=usJmMEufZATlzSbL8Pp6x3ub8Bg57/3v4WXQBBHtdpw=;
 b=F1U4GIca4nouIMEci/VA3lznkIMYitHMeC0POPCAYBobgUifKlnwguGencXDLibXmwuHNO2kVqWQScrsJ0HqG+3ZNiIb9T+bWTgwCx3rpoVoi0aumCd7BU9Sd1oXRoan3NeAEuwXpvu1F+bgX12qupBtuGo1kVhrRX2tlnwgS3fzIAKZf6YfXnf1rTB5L8meYFkoirUdP7Wvac5irnrHKke19WT4biHYNiwBDHIijzNcEagAAyKkUeYVHrdTk03kD/W4fYsJU9QJPD5Q/Z28gfIyOaTCMt9e4O7hFDaXUBY6wCb/BwC6Kp2SJUc927WdKugvIJUK7u4815+amoUJhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=usJmMEufZATlzSbL8Pp6x3ub8Bg57/3v4WXQBBHtdpw=;
 b=DyF2zq200zbk32rlrC6Jtd9eY9AKlZ21hse4q71mWs9FvD5E+qwiSLMU7yD9rN0GNFQmF4g8JfO8ev0vx1szzGIfIXx0H1u7E3BMjaghuoxbzp4Aq3e5u/AJGwVDe0ArcdvtSBQDtPyIA4je0oUfj54xfwWC7VvXR1mnovmIojU=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR10MB1439.namprd10.prod.outlook.com (2603:10b6:300:1f::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.25; Mon, 11 Oct
 2021 14:44:18 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4587.026; Mon, 11 Oct 2021
 14:44:18 +0000
Date: Mon, 11 Oct 2021 16:44:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] More test fixes
Message-ID: <20211011144411.jmbxi3fcwq3lhzno@tomti.i.net-space.pl>
References: <20211007210732.160226-1-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211007210732.160226-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P193CA0083.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:209:88::24) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P193CA0083.EURP193.PROD.OUTLOOK.COM (2603:10a6:209:88::24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4587.21 via Frontend Transport; Mon, 11 Oct 2021 14:44:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: eb736e63-a53c-4a8b-7971-08d98cc59ad4
X-MS-TrafficTypeDiagnostic: MWHPR10MB1439:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR10MB14399E659D7BD6BEC34A55EAE3B59@MWHPR10MB1439.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: FO+X4IQ1EqfxwQLkc1WKtHmzEYkKakgQQttBeU5INv4UDppQTlceaL8cB2VBMMagtc8UVsF60nSeT1qsheppVb1/qH47pJApfGfLIApeYNjoaQJHb1yx0ggmf5Zl9/DLjLLQLS8mVSQ2lHmhiRetxC1hrqcItZHoIV2q3BB7uCAVMGtM2UGp0fx+GrmFP3Npa2bjzicyca9Yz0qnzU0ye2Glz4ojQ9vqCnCP4w1NWF98l/8QiE1ZPVHBTPRTG4CQCJo0tMZ8m54b4JP+HhIW/TIG9YK43RaDXcgc1M9JZQWdXnAj/blptxMjl/sl1g2Mo/jbdcR7qQ24Pt/9s4jXI7zVyBPYKEpR0lkdH2ha91keAc6OhZLO9GvnHTTp+uBcLtZhLf+AQGHb32bt4PqWC2pscM5fv5Fo1Q4nrtx5DDdYH4IXj9AHajqJIfa4hGqe6Jqokfl8HIEoMawPS15/gJAsCgHnGj3/+JEKTRnXDIdD5ks0dg/N5qjG4vay4iPe30NHoyip+MUOF5L2e4b9jICSk1ifRU7uop3+5YnpPxtph8le50SbmOpuGoUOOBBJIo3mW9KA+S7MpkNB2X78JXuHMmucYFxxwy7SO0SOLKawNEZdQf5VJsfdHlUlIJvRbM4yEYhu2xQTiEGM3Yo6G1o0TF5JeQvhX4tCPVa2yaerIpZwXsr2qgKllwfW8ooKb/1iiX27oikcBlS+6LSDbA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(44832011)(8936002)(8676002)(4744005)(316002)(38100700002)(38350700002)(1076003)(5660300002)(52116002)(4326008)(6506007)(7696005)(6666004)(86362001)(508600001)(186003)(956004)(55016002)(6916009)(2906002)(66556008)(66476007)(66946007)(26005)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lKFAvXADDXXJ4G00MkCOkyISFASLTUwpQ+iCe5qkESVS7NGm6kb6iOluc9Co?=
 =?us-ascii?Q?5zj+sVhTCHD3RzX+sgNatsCImjQ9eXO8Utq+NokWLbXMZOvf2uTKsxWVh3Dx?=
 =?us-ascii?Q?G35fROvpdv6JOK0Oecz5dA3D9MzkFkaxUyrEhpIGbmVBu2q982wdNI5yZGgs?=
 =?us-ascii?Q?4ZwXqyQ7goFiDibNjoHj7ghsdx0TlrdaqR9YncQuhTaqlE1PZBFc3oi+xNN9?=
 =?us-ascii?Q?ukViPMn8GIgq/w5DMSP1GNaFDRreqD7xDClewnY64EoW5D4vrl6zgjlwPi0Z?=
 =?us-ascii?Q?y0Nj+1abGxhm121DLWuVBjTqSHifle9rWI5uuvBffpk+fQvs6E2i/8kXc4lT?=
 =?us-ascii?Q?cjmq1GQ1ttmZX1pCUlkwWAU3uKdwvImJTdYCOMDyusvagCP+9LYTMMK/px6t?=
 =?us-ascii?Q?9zUpqDN/aw2HElkCYELvH3ncR9S/HgmxNYxWpu7fK8WF1KZxqgKVE0B/d5MQ?=
 =?us-ascii?Q?VK/NZ2db4C3UCCQ+Ky1xkg+TKKzq6Y8gOZ75uvwUO5eha6LjMOs+uwVePrIc?=
 =?us-ascii?Q?Z0nZMceJRFajOKmaOEP9tZS5IIgHWOFjwM2fCBVflSC8sQKgSzSBKRFQTsR4?=
 =?us-ascii?Q?yB/dy7oCLZQJs92pE34Uf5mr8Z9Pttbb5K93ffgx88m62foW4YSy1mwD81ea?=
 =?us-ascii?Q?/Ps3MueFy03QWCQ2PzolVAmwd5ZcKW095o2plI/qfukrNQH1yyWUarTDBe5q?=
 =?us-ascii?Q?1W1PfPOXAFi37YqTD6b8Ht+96tUvowEc6t01b0BhTvu7Y5BPSnXBVUOwfa1V?=
 =?us-ascii?Q?wLx4M4AW0MpPlyF75B1+CNoSJIKpbd3CufQm0kqksVCK2QzL6wks9cg21WwY?=
 =?us-ascii?Q?1mNJyoWlTdoN8ewmMB9L+MbrORM1ZldystHnFA9IVae65IQdH3/0f2lDZQxj?=
 =?us-ascii?Q?SM+96aIaNhlTYhgPxn+7FUggRIxiEe2lBXlPqFgEZUkmIgFSU7NXBE3FHZD6?=
 =?us-ascii?Q?O45GKMdL2FBkqxDc9oikcrcMTicfjnPRlm9xoPmn/CkZNSrYnVarHa03mgeM?=
 =?us-ascii?Q?Ax2hCRLgZvxTG4K1QyGvMzt6LjhDOYE4Zv7A2NxrSsPjwlrVLOdtkqrT6iEE?=
 =?us-ascii?Q?zpP9uCPLho6zvYpWvziW7OHzPa4nDXdf9XUe9X1hY6dtRhYhOIYkycuQU4dk?=
 =?us-ascii?Q?5qf/lKxBuciNbHhXmEE7l5Xwv189FhynRbjfZw3QYvLEPJotdtDzINSoziM+?=
 =?us-ascii?Q?7T0K6u4QXmNHDUPNWqa1i9f5tPBa687p4PQlwsgN6hHWb9pXQZEe0FocPQKn?=
 =?us-ascii?Q?2NnZobTNLUsWExquyx8Pgt8EJXf4IZBZZNhUnX68q7vSPrNNiJl/8iP+qzTy?=
 =?us-ascii?Q?kuOHU+hB4sDb4ZtkQxxlCmv6?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb736e63-a53c-4a8b-7971-08d98cc59ad4
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Oct 2021 14:44:18.4544 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r92QFW6BO27ycl2m9TO/do6IvOO1yllMdDlNVDMyG/aJxKWjIAn7OjZCu8to8ODr6yLdJ7YdDHfjE15uwDv9GA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1439
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10134
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2109230001
 definitions=main-2110110085
X-Proofpoint-GUID: X5KHDol3YCLXRupigrcGz6wW--4eveme
X-Proofpoint-ORIG-GUID: X5KHDol3YCLXRupigrcGz6wW--4eveme
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Oct 2021 14:44:28 -0000

On Thu, Oct 07, 2021 at 04:07:30PM -0500, Glenn Washburn wrote:
> The first patch changes the test exit status from skipped to hard error, for
> tests which fail due to missing dependencies in the environment.
>
> The second is a trivial patch to parameterize all uses of parted in the
> partmap_test.
>
> Glenn
>
> Glenn Washburn (2):
>   tests: Test aborts due to missing requirements should be marked as
>     error instead of skipped
>   tests: In partmap_test, use ${parted} variable when checking for
>     binary

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for both patches...

Daniel

