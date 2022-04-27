Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1njgVh-0006Th-SH
	for mharc-grub-devel@gnu.org; Wed, 27 Apr 2022 08:11:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53360)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1njgVY-0006N6-49
 for grub-devel@gnu.org; Wed, 27 Apr 2022 08:11:03 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:35614)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1njgVC-0000Ln-CB
 for grub-devel@gnu.org; Wed, 27 Apr 2022 08:10:40 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 23R97X94018590;
 Wed, 27 Apr 2022 12:10:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=CSwG+5S80G/zCqIayA9t3I15O4GndNuNnkKNYvUguus=;
 b=EqsmAobDMfRNY7owMK0XuqOj8gipeRKyZ8Z6bpeXqjwVZkN62QfiO+IXh50c2/FYkOFj
 YzIDhgywiFsStXVhk1AjVIDiNttdkW/k8GB68HIjFZBpb7c3EW7Np7KXkvkYQR/7J6/R
 WM45pXLmvFg1yyZYIkJOW09cYf7zc8rC6DiDUFmti4TxKHYw3UwuYM/TakO/JDsXyRKO
 yw/mJiNCRzS2xwZqyufuykuedzL6m2blWZemgkXTHeUAo3lREXyd6FXRz4Vv7l2QhtzQ
 JFD48YD1rINJhX8BchHLu3sXd7fuc74oHZmNQ5Fey8pNnfBDbPAu7VALGYDcNcwQ6LRa 8A== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3fmb5k0uae-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Apr 2022 12:10:32 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.16.1.2/8.16.1.2)
 with SMTP id 23RC6khC039881; Wed, 27 Apr 2022 12:10:31 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2171.outbound.protection.outlook.com [104.47.55.171])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com with ESMTP id
 3fp5ykrw2x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 27 Apr 2022 12:10:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aVAMSIyGDHP4o55735mUT6h3YJKpIzgDjKgoaKugoE6pFF9EycFhKkAvKTPpxVxK1b4tu1BgByplBCD9Iqvpx2X2GFg+AHrnYM/NhDH0V9sCnqV/R02vsPHhvrBXiVjFQT4AEoClTfs4MMLAJH27hQD2Jt9B8HuVQ0riT9/RfxytvDGVPB/Ll6Of4RMdq1nzrVrl17ZMA8lmnIitTRHVezA7efjCNBvO3jc5kDsVVLoyqjlwO2R0o1lNZLCihZZJbnk3PEDWY2oJjgrFAP9tOahAYmZ5jtuwNqbX9HWGAixhxwzRK1A2sosQyIikkQGqTtjqxp9i/I7wfKH/lt5TXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CSwG+5S80G/zCqIayA9t3I15O4GndNuNnkKNYvUguus=;
 b=B9SSudc0uO4//+IH8VV8YcrST0jASCK/ieJVle3bRoSwF10R5xkrYecIVkX49Tog8iOhCEUD2HvY4VcR5OR7fg/KETcdg13Ew/Baw6y5vWDo7AyBSAMc+hpE+M6M5+yUyW0cOm7zgDkhtp81jl/zeXMzHfVRORNecuacY4bwW7YdpyZeQNsOOWgba4nTxX0lEBQ4dL/aOGcjH6Nfxs3JZ050F/x04rb8fTlQKHoU0KN1CkfEskOSLNqzMU6q7Sum5e/B/jT9oFm2yBqkQLOAUZVAGshVIzFo2aZ4Hd3IcWdw8lHEFyyl5hF7yaegznRUeE7jY9mxqBCwxR1MI+lKxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CSwG+5S80G/zCqIayA9t3I15O4GndNuNnkKNYvUguus=;
 b=aZ/InkyiW0+uLLLU0D2Ta6KHZD9eOxpwZndULUISHhwo4ASPKFJh8d9X/9wt3krNZFvBkI2MstTUijsVRqEhTE4iaycSYoTuHVmBxueJlduFkQL2MgENfT5dO7Aq76KLeN5oynSkppN7PvYnAHAYQWCdOdFthxgSlKMBKlu56uc=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BY5PR10MB4065.namprd10.prod.outlook.com (2603:10b6:a03:1f6::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5206.12; Wed, 27 Apr
 2022 12:10:29 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4db2:3f71:aae0:7f91]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4db2:3f71:aae0:7f91%8]) with mapi id 15.20.5186.021; Wed, 27 Apr 2022
 12:10:29 +0000
Date: Wed, 27 Apr 2022 14:10:22 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org, Selva Ganesan <selvaganesan89@gmail.com>
Subject: Re: [PATCH 1/1] grub-mkimage: Creating aarch64 images from x86 host
 is broken
Message-ID: <20220427121022.xn3vggfzv4evzjx2@tomti.i.net-space.pl>
References: <5ab774f418416f331a60d3059421d1334edcfb7f.1651056203.git.darren.kenny@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5ab774f418416f331a60d3059421d1334edcfb7f.1651056203.git.darren.kenny@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: MM0P280CA0067.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::34) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 9c33a273-535d-4636-ddb4-08da2846eb5b
X-MS-TrafficTypeDiagnostic: BY5PR10MB4065:EE_
X-Microsoft-Antispam-PRVS: <BY5PR10MB4065525CCF197124474EC7DEE3FA9@BY5PR10MB4065.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Sl1h6jLVr4XdAv4trOLoyKwP9rFTWm87c7bNhektXewmvHuJe5dvKQoLsI7lNadF3p/uYMwH0N5dIpliM9DK+ZmsNNVUML35tKF4futhZm/90YaUP+W+J5o28D5213oH+iUIlAbHhprh+RF43WjEZeIcAWMJj3Qg2UAvnXcXVNY0ISAX+2WoWWhLzTH/rHiPbgOMrbU8ZscnPlkDThtlr2lPT+oKKVRrUm3PPKtEd0YUf+fAFx7LxfHan1qSUQyeeF5Oj/NPrY+qkQpLVXc6pxuQhJo5nDL+WhLXh9sZNR26jpIJKy7SFvN/ck7/0ZED6v89fjkIabYB5fxkyHhuqHaQv+Ed7MwNdC6WPgxLIR6bWXcwu/GfalZYSGzuS5vqP+uJc81XvgEw+Mvi7r2Goj3lP4NfPbxW2SeuFpfNrFJN+VpWLUflOibQR0Sb0Ta6W2x/ly4Dre/HWBi4wlLhZ9Q4pVS6IzxgFpZ4Go9t3+HGhFUsK8GHS5lbQEvQkxzveVxLfL6Okpep3KCsdvZiFszr/RWOvhANIbHSTbQA6hDKrAshF5HaTHpoL08OxQUYnRzeXVfJn7SNc3T70E3inGDbTEbv6QFyvlPF7jvvRelpZ6fKPwQnd64qc5pJp+ALXMGGLUPbxhgkYSxBC07p7tBheX/IvSD9VmWkBW01oMPHQagZZGaUxIv6SYXBsNkoGza3+z+IE7gzyS1bmUteAA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(38350700002)(26005)(6506007)(52116002)(2906002)(86362001)(6666004)(9686003)(38100700002)(6512007)(4326008)(186003)(1076003)(316002)(6636002)(8676002)(508600001)(6862004)(66556008)(66476007)(66946007)(6486002)(5660300002)(4744005)(8936002)(44832011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?N87Lh1QGu/KdbOEW4VCeZBWRiUyS6gzUXJhWxsbTmAjQH6n++wg1KTj7L3Pw?=
 =?us-ascii?Q?kdl3JGO2B1cTKdpEO9pqOCbh3N2NKWCd/02YBo1A7fCOVu4UM/PJxBVRDpIK?=
 =?us-ascii?Q?shVLS1QjBjahYHS8Do5zzMQXpBdO+0KkVjQcAUpNzPNGawwRfX6aGqRtM91H?=
 =?us-ascii?Q?5wg8eGmSqADA04kVrNiPNFoBAoZgF1nwBeZkZAmUX0SuwQ7tpeCplCnjdOAK?=
 =?us-ascii?Q?sihR2+aPslX9VnO4Z82PJJcDkoASCi1GjaPubLu35h4vuqh+wu0R7jb7FAnY?=
 =?us-ascii?Q?g9XEr9mqBMEtzS8sZKwXjnrdJY+n9IOdomK4QSwkP0CbT+OoeiLUzm5+b8an?=
 =?us-ascii?Q?MZmrhj7atQ8GTex9EYItnJcVpu231Xesw8f2kcoqQlBR2Jz2mKgtYqji1Uu5?=
 =?us-ascii?Q?SVGXfsi7nhzMl0mdZZ7ON4RNwGtdcl+v+Y/TWn7sE0lrPYmGaQ4lQ3Cw/iNi?=
 =?us-ascii?Q?ctVRRO5QQmdjQowQkYG+h5WrJu91/yY3Ow1nNKWxs/30GJf8/aZrcZZ/w3nU?=
 =?us-ascii?Q?GinsF0S3tOPMtN5/TbGXY8g6IbLBAVYbEc2XXihDI7SMeXtDf5rmy9yoYoHq?=
 =?us-ascii?Q?6k4PffW2t75Dx3Uqbtn1dqlnYZh4iKTWDj8TKmJLwL/sAOP2i0JJoseOjGWk?=
 =?us-ascii?Q?+9YR27oGakdISjSYsuM/0F8R/lwuhTODMu2Zm7mrK2wmJzoo9T0CUu5kfzYo?=
 =?us-ascii?Q?Qt/CVyrIoBk0VDQi/6kLstDxBRszK0MS1xPMNaU2FpHbUxLf/SoawZiC/Cfg?=
 =?us-ascii?Q?x5C3yVyArT+JK9f5AjGowi2LaWgFbl2Vxo5eLw2maATBsjoYGOyNBjYE+Vm3?=
 =?us-ascii?Q?S7dKDNm6KFnWID6U9ibOpXiGNCfqXyJY4AKz1RZh0pzr3F87BElF1UDFdC6C?=
 =?us-ascii?Q?uxRB6g+ZC5TAY0x2yFZJALBibUi87nNR30JNzpU76OvbPscN4N1g9tj4AYtU?=
 =?us-ascii?Q?C1fdOofkNGT9IPX+sY+PazDp+CZfySXt9kEzGL0hHb+oK5xsBPrn4Pzlam9Z?=
 =?us-ascii?Q?iFR+CfVidLc3yTf/TdYvdoV/EdDAAW3r9Tnv4o6eVHbSndOGIvumgNzITaq1?=
 =?us-ascii?Q?551d1iGMB0cRdncDI2CDZSySzpx2voRqIVWkxzRLzwTdR5iXoGoDSQSWCNVY?=
 =?us-ascii?Q?hdtP8Z9Yacg34lC0FdzijwzVbMG2Pgf42bA+lY74EuF5uMpu3ApBZgnhxe9K?=
 =?us-ascii?Q?HTpXBqNj9OIvaiFPi3GDIem9xPpQ+RNnKxVYZDMTsWNckq3vFaZ5LMKSdBLU?=
 =?us-ascii?Q?zOqp+LPzW5qhw4zvC6VUsNBeANqpwai6TPKSyRMGca7paGwETu6LUHAin/Up?=
 =?us-ascii?Q?DABNuwtZCuYoiBSmJEffbv43QZFcL2wj7cwoOfJqNzqgzsetl+geuvQlslW3?=
 =?us-ascii?Q?ASUUKT8dHtyG59RTU9lo6E78Qu5WGPy7OHgNnqkVYlBNjzlQCM0xCChcbnxl?=
 =?us-ascii?Q?9VTom8uy/1n3TZam49o+5msWFlxicDR6gSPZeRJngxeihp3Dgk1hx0Bs2Njd?=
 =?us-ascii?Q?0hnqKLrLgKIzPRibxdO8IRJbvZExLDInOMtbYrFPNCGfT5iXjPMXBrrt2xgJ?=
 =?us-ascii?Q?val7aUj1MUSxNn9BCx07AVUvIv4Blz7ZQcdQqq0+3tTMd0u82BQLqao3FRPT?=
 =?us-ascii?Q?qJO4vBrsBwZhP+MQa8CDAX8zOyAelqm/zHLO3N43HoAawYKsIuOu8QcGbYEs?=
 =?us-ascii?Q?feJfl2nQL+06abZGX8gZbw0NkJUatu5QUn+MC6l82O0TPAJZPcHs1Ca3PkEa?=
 =?us-ascii?Q?aNT6U2SQ9g=3D=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c33a273-535d-4636-ddb4-08da2846eb5b
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Apr 2022 12:10:28.9240 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S0Gu+YHPaZbqhjyOqNDI/8QFO0la2jODouMrd/xbOYgS6KjDRCBnwNO91k3eoUvM+MsMGeAZDTPGB53sX5UyPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4065
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.486, 18.0.858
 definitions=2022-04-27_04:2022-04-27,
 2022-04-27 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999 mlxscore=0
 suspectscore=0 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2202240000
 definitions=main-2204270080
X-Proofpoint-GUID: qP93oVzze0p_R90neDvLgkBNe7ub1HNB
X-Proofpoint-ORIG-GUID: qP93oVzze0p_R90neDvLgkBNe7ub1HNB
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 27 Apr 2022 12:11:06 -0000

On Wed, Apr 27, 2022 at 10:46:48AM +0000, Darren Kenny wrote:
> A recent fix that made appears to have broken the ability to create an
> aarch64 boot image on a x86-based host.
>
> This was due to an overzealous testing of the architecture when building
> grub-mkimage and removing the code that build an Arm image when not
> built on Arm.
>
> Fixes: 8541f319 ("grub-mkimage: Only check aarch64 relocations when built for aarch64")
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> Tested-by: Selva Ganesan <selvaganesan89@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

