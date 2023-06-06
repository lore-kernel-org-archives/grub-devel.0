Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6XbO-00018U-5l
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 10:24:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q6XbK-00018G-Uv
 for grub-devel@gnu.org; Tue, 06 Jun 2023 10:23:59 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q6XbI-0007zc-Qj
 for grub-devel@gnu.org; Tue, 06 Jun 2023 10:23:58 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 356DEKaH028413; Tue, 6 Jun 2023 14:23:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=q4DGLjsN9NJ5v8Jw+9FekQlCePlOIiy4q+RBNmkTNYU=;
 b=r39PiZP1d65BH5R6X7MDhL79MROF6wycpD/jBbBcm48XVfZtt+mzXHAwcsOjN7aCabRR
 UfjUuEUzzqYc712BDTn1ZJ3FKR5XYTtSmnjjEnoDpT65hE7/5EkneD1ylC1JxFmcwV9r
 vLaWCutowPHHqdqeNIzuI7FGckrfLz6UB548+SIsTbvX4WC+QL0Q67bs8/c5S4tMSnwT
 TyTFWbqHW0bMsSFt1Zd+HKVmmDMrcCpPls0Jc2geABoS3gviVPYeBOO04zpLdFgLpV5t
 HCvdwAPKIRdcwqnXjzXzKpXCwBurGrRIFRWLrBZ/fuo0VaKWHqt0qYWNo7y65L0w9y0U Ww== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3qyx5enc01-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 06 Jun 2023 14:23:53 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 356E2AKX001639; Tue, 6 Jun 2023 14:23:52 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2046.outbound.protection.outlook.com [104.47.74.46])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3r0tr0pja0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 06 Jun 2023 14:23:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ilNs0P1xFqFnH59aukcdH126z53QoQWvtzgeZq0WfDSW1gL3ZOVSXfEJTfLgtG9b5fIrhC8umPmknm/Ij34TGpm+kcnlXFqfKKmApkjCHUHjnzEL+0/7xIM0D+WiYbwxrjaP1xcTwl7ADnPmwYG/cWJfM0Ox51UExsLmFegQ2+J0+ArtI56VDET0YNCvi93los88DPRQUiN/TPMha4b2dmmPGb4ppV1u7UKSIBvbY/vnFioawZIzWLJJIEyGZu2CZZQ/sJe7vwD0Do4dluicgt1/KE5V0qDTkIzDFwU1QUlokL49VcTQcRAXauiCYcwiNrVG/RnE0vF44TCyxxZIdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4DGLjsN9NJ5v8Jw+9FekQlCePlOIiy4q+RBNmkTNYU=;
 b=X9YRVZW9kK1NE8fiIsC4kjNhfY3msvJFw+Z+n+0W+TBRL+uJFpUmCGOwPGrFxFnFEmJaT24HL4WY1YEDOQ1t2hwa/zA/aEgizIauD8+DxBm1+QFRjMAipNyHcIE3UZ3bYv62DgKrBNF21IYfFOS6oFB09YsCkKwVA66qYo25TkpN77KEE31edJZXFU+7iicjaC09XCdQR7qjc7ZnipEB9TKJ3kp2AwZshfsz8A5Csiin5ltK9whoLGg8WVal1jX+U9PDGAX+uJJnYyKSMdTdo2ki9v4IfEz+sguyfTins7uDyEys+bpdzz6SD1tsVHOBiaHywFyi8xVougb++PCaFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4DGLjsN9NJ5v8Jw+9FekQlCePlOIiy4q+RBNmkTNYU=;
 b=RQjYZeqdeMNi2SRRA+oPFSV96OYYsDnTVMS8gQTktUSPdG3sY5SA6miHc49d8YSXaCY8PCukDpo3tqJWVDdAPK09OluY5rLmqmGcDQUQsMPX/agPslPCrCA2picJx6oFsOljrbffNN65WE3kRnQT9bZu/ykNnAOU+Yh+Zo7nZq0=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CO1PR10MB4771.namprd10.prod.outlook.com (2603:10b6:303:95::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6455.32; Tue, 6 Jun
 2023 14:23:49 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6477.016; Tue, 6 Jun 2023
 14:23:49 +0000
Date: Tue, 6 Jun 2023 16:23:43 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Lidong Chen <lidong.chen@oracle.com>
Cc: grub-devel@gnu.org, mlewando@redhat.com, darren.kenny@oracle.com
Subject: Re: [PATCH v2 1/1] xfs: Fix issues found while fuzzing the XFS
 filesystem
Message-ID: <ZH9BbywCtEgxG0+v@tomti.i.net-space.pl>
References: <20230602180844.172279-1-lidong.chen@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230602180844.172279-1-lidong.chen@oracle.com>
X-ClientProxiedBy: BE1P281CA0353.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7d::13) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CO1PR10MB4771:EE_
X-MS-Office365-Filtering-Correlation-Id: f5929095-092c-4b54-62b3-08db6699a57f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 956tVIzDiUjk9ZWHmISWjAPH2+U+tVoauV+nMPg1Z41I9RXHZvO4nTXMYqV1dqjKJLUlnefH5xTvFPIYnlIH/tNRGC3hlvREfyLeor1rbTeOIoMdm3t/jfGpSyLZRkRzgsFLYUYrvTE5k7w+Yv3hHoWbJsoQrt8A1qBbfC14yjdOnXHdulC5cDW6F2Ysb1MdDYwH9+gDxfx4z0dqGj//0ZmsYUWPp8rOeF3pf7LoZmaRDBeGjxm+qJd2EMYdoy3TDE+I2WqRj7AvqM+0X9nMUoJedUNpsRwoazWZmD3MeYM+g4A6LZPbL2jNPSyFkTYJJkXUlyBjIh6IaMPQW5YrBIICWK1veqYgtYfumIekchIHsvKyL5VWAgIszPXhOcfYG/KCIqRMIRY15tdGyBNQtEdpeGQY2wq7BVigYxEAsDC18ywGF9olYly8NUuqz+gmQjcT2fOGXksgotUPBlmoD4i/bDzkg5K11tuJQ/ZagJ3oyKRPJGnjYxHQFG6RHyGtMvb+hMaexXEfISuejBuYze99sfwfgT+epdIoTIzmNrXvF9AUh6WCriHGAf5VGQRVdsaCT0OHIAxUx9e8yKDVx7+oQ9v9ZvZjdHV+BvQNb04=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(366004)(346002)(376002)(39860400002)(136003)(396003)(451199021)(107886003)(6512007)(6506007)(26005)(186003)(9686003)(83380400001)(6666004)(6486002)(2906002)(4744005)(6862004)(8676002)(8936002)(44832011)(478600001)(6636002)(66476007)(38100700002)(5660300002)(86362001)(66556008)(4326008)(41300700001)(316002)(66946007)(67856001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?niOee+wFt9ODMHlaMOZ7EIEFhd5FlJb62bF9nuXrBvnpVWaZ1+3P3fkF8cax?=
 =?us-ascii?Q?oe2tE781ljJ9eyTjP9jPsdQYw2BEUYeB641zXjcJQ6HUSuajUJQ/lgBFHxAO?=
 =?us-ascii?Q?wJ538BIWcDMN/sUpszzPBbDvoOhwZgY2XptYnaeAODMVYnmsGUP3Nyo78Kj2?=
 =?us-ascii?Q?+YxfByl1DAdCXNW4ugOD434fNEBvzhlsPRBRxot8jKxqQ7/qxqcNuy2ENI1f?=
 =?us-ascii?Q?3jMoUoJOluhuVJfk18cBkGtaUxfPMp5KHaGv3yLbbxVnyd/O5ktMoVJ++SEe?=
 =?us-ascii?Q?pSuLWV4DneYf66zIkRU7Yb/qjsnb1jEWJAWk956CrhCqT4rFEKT01rRBLeUI?=
 =?us-ascii?Q?OVzfEeRm0Fe/9rudDXxb+BC4/kkCndjgEQYywf16sjTr76wiw/ycP3UjtO+w?=
 =?us-ascii?Q?6nhZT0ABJeE+t+7cOp8rniXdE2c4s7tI40+9xFqJXA34suAGAhYldnGQwjEb?=
 =?us-ascii?Q?oY598ifyaLeszdmG6VKFC8rgv5c7mquzW1VS4syNKfOJOyMwTc+uU4mpg3yF?=
 =?us-ascii?Q?HyBovVZqgE83mZ2NNGnshtoy7A+xJx85qq+YTs18yUCN6k+15Syl/Wcooy7d?=
 =?us-ascii?Q?ySlWuTiAjDXjTG/HFcfTbm0VvIFxhPXizuxKy0JdcvkKWbpt/+ADirobZA+o?=
 =?us-ascii?Q?/YGKAIcH/x7G5k7z46Wt3gQK6qWsrJF3eSJh7jHFXZfad75j+4HFJjD3B899?=
 =?us-ascii?Q?25E4MvflyKjhYb/ax6Y/Q3/zx/39kGDK0e7rH0apca+Y1u0Gptad2UikC45m?=
 =?us-ascii?Q?pLKDNTHur6SR/CnBQn3AqAkFCTTvQD3t/9wWV7UffDp2zi3Xb5u5O8ENW/Cr?=
 =?us-ascii?Q?xEqTHOTHxeRV9awZCL67Vkf0uwE4sgTOm9yqJwED4LGkoW8HF3kPlB17i8x0?=
 =?us-ascii?Q?hHwz+kSRcLbAgVP0FblOcqyGKuuLcnJvAm/xEEiVxTBgIvSEw4wNinDApIu7?=
 =?us-ascii?Q?AVcmuMyFl2KIBPQsGkLsRxRkoFaoV11KWtYshQII8atxPC0W2DR7nPPp5Sjd?=
 =?us-ascii?Q?O7M4DZqWZr3hIYwNCd/0DdOmGmeH8WbmGl/msSF4YywW5yet7MRGMqAkn+X3?=
 =?us-ascii?Q?Q410NDqImOQS3anhuSnNWL5jys50Es3pIFJp/zI1r2w12uxT4WUMz9cxmi7b?=
 =?us-ascii?Q?Mm+I9mMVrkVDGui8ZztQTPUuIWWb8RuCMHWSqwdBVp1acVvScwFXIAMujLfc?=
 =?us-ascii?Q?mK1id6tX3YiphQzQW78+9yZ34vVxC72DxWRBQjHyfE5Hs5CPPK4StL3orQuV?=
 =?us-ascii?Q?DTwiTmx3B5DcmQx4Zqs1Z4Mc1j1fu34on7NawIqaKrLhkIUdUTktyaC9nnSV?=
 =?us-ascii?Q?rF0WhVjTlDUADcO3W92krDIRh/IQMODIfs6Sci57U27rS0HvYkYt+qKG6hYD?=
 =?us-ascii?Q?l4JQhxrE3IoEcCpfltvlt4UxAVpN7+FnDpOznl2ClWVvLlpUzA6YUZvSNanO?=
 =?us-ascii?Q?G8fEUnqq3xTxqYq0zQpzi9Id1tU5MwjjiAosvcIc7xjnAD9FKSSsZNjAoh2u?=
 =?us-ascii?Q?LcHHRpmNlb5WPv6ahMAV0M7SVjhCu8fkZ8mRmsYn3p42jJrgkPM1dMCmmyxs?=
 =?us-ascii?Q?NDqkZq2URqjsD0nLi1E3FLppCp3eeSoGElvj1+Nx?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ZLTVfJ2n5gDDmVkn7iqeqiYiFlbBi7F3K8u47/Kg2RMSDPnZq6XvyHSE0f2mlGV4iVpqEztyaIKdGb1THZReGQx5Kc8kKNrGhHJGF7XdDep1G63yBoc1xcDU5V8IKCIC56x0988bUp7jIMpxsyp6rfUM3yAfoob5i7sEC9QK0Vvv4qDDtyb7BshNDNPdcvo53cTLRzPmk6q5Rud9iTrXSwKkT4oSPCLNYZFPJ3Q+c+q8ILejCXVypNC2oVMcRixNcGDeJEHVoyfjxvS8TMG05haUV8g8O0D8DCEoDB4GAQ/p86iZ6JdZohg4gUHHa3O9vFey7CpeHFZOGMqtKU/+SMu/E9EEwj0gb53G3R6w2cGjc/C/Rp/v6VY4crjP7ak+lqYJi38LnCFxcFId4I8+qOKa982gi573zX7IuZBSjsKhALPWRkaPkv1Usw8LM/wuEs5yDVz8lFqZn4Y1eH1iW/vmfGsAth0LerHb9Z6lNusEEygl9Xq6v56UTq+XtoBth/hjBrTNd9jYTCQMfXUjV+Kkf/gZl1kK7zZlXXp2Z6cWAfqgWu0a7hlsQTCY2WHCpDlnWRDZjc62Va/uf1gzPkwRG+cCZYQm0n8j4obBwwlxEqKtLdy5XZcoXCW+HTIurBVCxCojOij+9CwPRW7L9e8DTyhYCapkGhKUV5coiZxkK0NXS/C9wDNlY7pVY5zzPxWQS1ItF0arMYVMs75dBwMC082twmq5Ia65XyoVxsshkhEOiVFCWLOr/tFQUdultDFcJGic6XT5LL++HiJToA==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5929095-092c-4b54-62b3-08db6699a57f
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Jun 2023 14:23:49.6686 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eeOsukRonMay+PPbsMb09JTB9w4+K13KQ8rwxxlNsuWGMwRCj2xjMqy6gKuR31oMZQdI8Nkakf8oLWx3HqNHoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4771
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-06-06_10,2023-06-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 bulkscore=0
 suspectscore=0 spamscore=0 mlxscore=0 adultscore=0 phishscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2304280000 definitions=main-2306060122
X-Proofpoint-ORIG-GUID: QsySBBZMrdAs2ibeQGY3aoycJnPfCJlO
X-Proofpoint-GUID: QsySBBZMrdAs2ibeQGY3aoycJnPfCJlO
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 06 Jun 2023 14:23:59 -0000

On Fri, Jun 02, 2023 at 06:08:44PM +0000, Lidong Chen wrote:
> From: Darren Kenny <darren.kenny@oracle.com>
>
> While performing fuzz testing with XFS filesystem images with ASAN
> enabled, several issues were found where the memory accesses are made
> beyond the data that is allocated into the struct grub_xfs_data
> structure's data field.
>
> The existing stucture didn't store the size of the memory allocated into
> the buffer in the data field and had no way to check it. To resolve
> these issues, the data size is stored to enable checks into the data
> buffer.
>
> With these checks in place, the fuzzing corpus no longer cause any
> crashes.
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
> Signed-off-by: Lidong Chen <lidong.chen@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

