Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEXGi-0002KM-29
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 11:39:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEXGf-0002K1-UC
 for grub-devel@gnu.org; Wed, 28 Jun 2023 11:39:41 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qEXGd-0008Ji-1R
 for grub-devel@gnu.org; Wed, 28 Jun 2023 11:39:41 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35SBTYur000832; Wed, 28 Jun 2023 15:39:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=z81PAT772EPV/eQ5LS2Wk/jgIEhFq7519Wrodg8VC4M=;
 b=R3pTwEfWU4vWt56hO3IvKzeJZJNe8ZGbX9ZoxmgBIV0rwnQxyNskNUwrAxMD4i1SSSH+
 r411FC+MVTHVPcJODAGJFUmArG05dOzL5ghygw4u5y2ioAUs0y6wiU3QxjmZ14WsYjW3
 TLxWFiAOr+VxF5Hhn14/N8mhNK6kLOpw4ZcFXtcLRa9RnEQglX3tzbBq6yHAeXEnEFEK
 8RyoU6b4smrjmeLMAEddcZnrQGtqfYxb0SX/41lUzsPPAdBtvBYw7wlJhxcEvaSw+OLI
 Kf46TyhIpZ8Y06Lq7pWZJgeRBHAHaUI7pXlfv0Bm+81pDMIA8O9ml9FLZfs35aTsM3k2 rQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3rdq30yx92-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 28 Jun 2023 15:39:31 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35SEg59J029736; Wed, 28 Jun 2023 15:39:30 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2040.outbound.protection.outlook.com [104.47.66.40])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3rdpx661kx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 28 Jun 2023 15:39:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jfCPVS2oq7gEAEz2WMUNaVw5q5sYaSYgsiwhkWcAV689oQx5F0Z9AxKqz3O6rQsETv1SLzl4dWUsGTfsYGrDGUDbBpkQWTWIJ0eFL670+rjtrk5iITnrFY32mYeBozcHwNEV/LKYOMhgrnKXGiwomMAZP+F4nbBvdiDLhV1TmwJFhqL+dEWSkD+LcA3vj9snbH23JDVBdO7KyO9yjZQlpnQJkPDOOtmT2PI1cmfKLt8wuhwoVfQzopWCjKmFmmxYUvBy+VMj0D94tkyY/RlyyQmiSpo7lMV809YA/AmiNCAlVDufA5ZQ/Ehk2owlOYvacrXMh929aONRfX5RgrYx9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z81PAT772EPV/eQ5LS2Wk/jgIEhFq7519Wrodg8VC4M=;
 b=jdPgzV2+Kcxnl4ulUh39jnLLG1ECKxebeMfEUVICcCx/GDsNVrNTbe5mtzVuZLi1tqltyGCTZfYiGpp3uiO7V3EaW7FRqqByxpzYgOhmBzbL3mAGCdqqviYq5ziZ7ifaWRkltDD3l+JDPUnqOPNm13nKjHzipbd1MYGhRm3IVrhh+RhKnMXgG3JuBCLRnPPE25+qh/W7csNgqCVbz1gCs/dVm+/NDqgbUU7qn5d0vIvJuKAJKGWIw39bTOu/uhSiEDzRxkCMVinkFKYOi/EsOlOaAGlqSALJSSPPIEJzC5ltGymsKxg5fgDV/8a31uqUYV9yCtX7GtuRfMirs3sNSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z81PAT772EPV/eQ5LS2Wk/jgIEhFq7519Wrodg8VC4M=;
 b=m4BrbwIOU8GSbhKgEF53UeFCfwAx90lzFzwEtXn2rLA0VcO2CBrk0v4pNqZnAivJUSzW0FYWIJ8GPsWhkjoY+BorI/3nRixN2sf/SPsa6j7Acb2DpY4vg6hHDyNd9G/TNJVyK6KoL5JwIl4ytzH6GhlCqaYdEIztwTJz6wA/9gE=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA1PR10MB6027.namprd10.prod.outlook.com (2603:10b6:208:389::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6521.23; Wed, 28 Jun
 2023 15:39:27 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6521.026; Wed, 28 Jun 2023
 15:39:27 +0000
Date: Wed, 28 Jun 2023 17:39:19 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: grub-devel@gnu.org, development@efficientek.com,
 dimitri.ledkov@canonical.com, julian.klode@canonical.com,
 mjg59@srcf.ucam.org, pjones@redhat.com, rshailu.yash@gmail.com,
 tobias.powalowski@googlemail.com, thomas.frauendorfer@gmail.com
Subject: Re: [PATCH 2/2] efi: Fallback to legacy mode if shim is loaded on
 x86 archs
Message-ID: <ZJxUJwTRJh/lpoyd@tomti.i.net-space.pl>
References: <20230628132915.28651-1-daniel.kiper@oracle.com>
 <20230628132915.28651-3-daniel.kiper@oracle.com>
 <CAMj1kXEWwP_FG5-NsAqXKx8fjGha5M1+0HF=WNUuYysoKyjvNw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMj1kXEWwP_FG5-NsAqXKx8fjGha5M1+0HF=WNUuYysoKyjvNw@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0127.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7a::7) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA1PR10MB6027:EE_
X-MS-Office365-Filtering-Correlation-Id: 18fd9408-a519-428d-b76e-08db77eddb6d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: boFzDxx5YQ4gDQaLVnPYcPj2xf1mPUKhPi02wVRMfZRptotMo8g0s58/42QKnJePoymk2Q3zF9tzxw+apE9abt9yjbjLD64m0PbWwwLpc4J7QVlH9C4U+pg2MsYkOK3zabUG2hb69Iu4KuNolZbZnZxsC8QNFoaKlLO8sHxOi1C09blRLWfbCuVBtwpQgL75hu7Xfj5xxd0KXmYLacfIsQBxkuA31U801Sya5VonYdr1ZWRwAaRJg6pEs0U+MwNtb4Uqzxl8pv2vxnjtrk10DUYzit1mjQawZfYnDetQk+HlG8QozE+YiNCOk7q5H8IscpmHoL8pYOByAvEVHAm9GqgRLBjk17TySeyeGq1karl8RwsubgiAQpjDCz6K7eYAeOSZ8Bm5NOxtaO0SOtr5+yxJ8sGj530o0byPwBAx3FzYZPC7NtevcazmlFTtr9BIgzy79/W2sxMqA17H4Rvm4hMYc3AZV1P9yHybsd3P3++Gkv58h0Z8qbPnQjd5aVRxyeBEx8ISYsQZZc9ew/tnWNeoyuvNZvYwp6PrFYT0fVuRoltFpNaoJlepEjMtbv+b
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(376002)(346002)(366004)(39860400002)(396003)(136003)(451199021)(2906002)(186003)(6486002)(9686003)(83380400001)(38100700002)(6506007)(6512007)(6666004)(26005)(86362001)(41300700001)(478600001)(316002)(66946007)(66556008)(4326008)(66476007)(6916009)(44832011)(7416002)(5660300002)(8676002)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xYPQAophByGtWGDnqiniugex8twvZ1hISVRP7Jjt54XUJGW/g0no33FZrpsS?=
 =?us-ascii?Q?xK0mT6YWjKfgaN9KLLGsPHWmR1mGz9CUsp36qsVSRFkwwqs0RWB+0gc5HaJF?=
 =?us-ascii?Q?XoenYxKBQMPTxSH2Dr+PSCz01CO0Xsw7Jm/WbmZ5Z5sho949F0KtzI54VPPC?=
 =?us-ascii?Q?eUHtr09AnAlL+a939btBqkIDTMgNokyUbSvhQyhvrMeoA3x2QUxT15y9h4lB?=
 =?us-ascii?Q?EG1wbZTcR1h9RLxyekf8jPc9mpUrAyQwvitTPCGuk/uhUXqrO5QMsP/gampj?=
 =?us-ascii?Q?A7bswWGqa4Y5wqOaZfInoNDK1F8Qxs3Os6dZQ27AgFeACn0lYU9wjnLqVLNm?=
 =?us-ascii?Q?Z/p0xsM/JOYHFrpARr3g8/eiXRY9x7nXu2iXmAL0y/dUOoCmXcxshnHJHVK0?=
 =?us-ascii?Q?ahLRfz2H8VVigzpCfDG51+NO3DQ8h3uL8UA7emIH639hy3pbOG5BmvvYVOka?=
 =?us-ascii?Q?P4pZD7qBVGQFyPEuXHBqVr9g1B2sbwuAutMggdcwksjzNqjRSXZ5JLozwYb1?=
 =?us-ascii?Q?2JitS7cxTJY2jbIS8bn0aE/+3OWmTnaCq873PSxf3OsYSFSNl+HotTUi+8f9?=
 =?us-ascii?Q?goeA72tDAM4mxCDQv6IWeTkdBIG8+x7yG+7nEle2FE5tR3fcHF40XcM2Yy2c?=
 =?us-ascii?Q?lIEaZVkZ/M+YyXPM6XndVwFQK3a1rSciDmUgCWf/CxpFSfXREVjmxm5p+uJx?=
 =?us-ascii?Q?ISxeVeZjBdN9oOBrQLW5aGSdoSsd8adCGes3Z2fzBtU2k1QXZ/Rg4fSynTzy?=
 =?us-ascii?Q?h/ZigXhaVSUFZUPzI+0HBGYgBeMulPrrqFxo5Ui5NAcxxWlUIYpcPn7lZMcZ?=
 =?us-ascii?Q?O8F7r4tJPsdWl/WcreUoYu+K6JxxTkIV6e2SwobOXW4RKM/aIaAwpSzCzyLC?=
 =?us-ascii?Q?9sMmegTMXkGet6wjfuYv6B44SOLyhAN1oCo+RneZ3A+jVDx+DdG1ps6RKuxd?=
 =?us-ascii?Q?CPM1hz7tzJsfn40Y9gHPk7Q5tWK2NWUlgb4MaVGzqh4w9xlLPS2W/r0gXxbT?=
 =?us-ascii?Q?65PFWgogYDKDPlm+EHxsHk+R5HFknJ2mKK2T5qANDXze0O1S90up8kRz3ZlN?=
 =?us-ascii?Q?jW4CHIwoHWxgNSciJOwLRkOHub1C9FnLLbFmLjdKOCm02UuSikcUfQOYZRzN?=
 =?us-ascii?Q?S7WKFJ2A1uh8E2Ayf7EVHRYLMLTyq+YGwALQUTEhKotHBtieu0vZgCmHP0ZI?=
 =?us-ascii?Q?OHQOFUFaE1spl2jI1NB6wiHemm3vxI8Rkw2I3ntyKYSU0fYZZBhzQkH8c0Dy?=
 =?us-ascii?Q?+bKgJXpu16TEAkvLdRAWFcpRoHvMOvXfmwBh/vqEnVvlk30QxslNiwMhOO09?=
 =?us-ascii?Q?gFgxSYaTWSpnr/efGAEwvN4U6+WakpJdmFsb33M6vO/lfyz0nIu4kx/pR9zZ?=
 =?us-ascii?Q?RETrlrmuOzAT7ynngscK9dzOQjmah8iJl3PmyUVbXFEnIOYwuscNdB+0U9kc?=
 =?us-ascii?Q?QE72Y5eNcuk7ADfEy0FfS3BYsj6vCvfWSlgNpRh7mo38T1jGBMEDjWfGdPEi?=
 =?us-ascii?Q?kjmMvGT8pujB38BMIhcBvcXb49OyA2mno8iEacHt4KCJYmhukFoeNMzFzf12?=
 =?us-ascii?Q?pMGib4oxq3/nWqq1PHrJLUMzYwtkcif1YkYxQWPr?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?b3bEhRqNolOCJwXolQmg99ZXtsjZJKiDeTIGzrOqJRZOywup0eFIIvD8w1UU?=
 =?us-ascii?Q?tZ6fbD05IR6XQSDvQjAAJSkk5nz7OW+rqp9xxNYUnB2w0WADxb0P1L9eh4Vd?=
 =?us-ascii?Q?9FIvG7su2S5GizXWN6n9415LHfaE57FT/0eBdt4qqwCd1+APgUw8z2cZyRqs?=
 =?us-ascii?Q?e/aeoJ/Pnr1B44Nbv095X/DMUMo3Gi+xorw0K9j4vYKJmEVcF+Cc6XiVTRYq?=
 =?us-ascii?Q?d/q8DDwV0FEVGEjawuZZJBjzmJCrQdX+RySYQyTV6jbTcDOauz9VDKlxdy6e?=
 =?us-ascii?Q?LcS9XxrRTi8u/eWgukkDwZmJPk8+JBjs9o5BTsBzSyBf+Zyqh22N/q5uDOo/?=
 =?us-ascii?Q?NEh8M0U6knAvz1rVx+CI+kZXedJbxXei+8hLv80GSGp0QADCIh2RACrByPgr?=
 =?us-ascii?Q?HfqJWo3g3W3Pz344juwhfSko1P89biLFxamBxTzwjxbx+cAynv8muKhjOI/t?=
 =?us-ascii?Q?L34mMmH8MknV89jLWQaBdH4ZQO3m0jHajYWPYRWFdic5bLqXGKQGE+KoOtzx?=
 =?us-ascii?Q?PtdnOaYC+m4HSoSIM21TvKfXKdvN2JjHsGxNSfFqv7uidg+yGvr0rxqb+gPe?=
 =?us-ascii?Q?CN55r3PMq4eqzqV0AjN1ZMwpEd3kAusGlroJssTB/7tobmxFMY0KkQk6BHDg?=
 =?us-ascii?Q?FCu2HhUrn1jnywNeONsr1KRvTcnFoszrGOQ8RxZBQqW2ISmBIWVpX3eVSK4B?=
 =?us-ascii?Q?bMqEXT9oRusbzQ6SKzCGQ621K4nrHHowq+/y38yb5lWBA5OfKhJzskpDn+6c?=
 =?us-ascii?Q?4KigLTXtuxokjRI8ZnJQdRpAnnq0Iv7OyepmY3dJiuReOGqDI0ucXVNYsZAV?=
 =?us-ascii?Q?o/enWMKSfZ9xqhOC8oqQihPCBi/N5VzyQL+3FJTzNbz1xfy9p/W26k1t/yid?=
 =?us-ascii?Q?I7Dn6SLXwUsYeH4Ch+UTGA92BaWO0/aTp7SY5V5zp6KMcgKzepkQ9vzDoO/M?=
 =?us-ascii?Q?2sQXKh2dsMLd//r8UAtSCrPM2EhUxYV3TBI6ZfpEhS4=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18fd9408-a519-428d-b76e-08db77eddb6d
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Jun 2023 15:39:27.6760 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G9LFSK7VD5w5yeJzx9G9PiE9lytSbDnx2TFJBQQxubg8C6yJkRePWLxDwJXBmUq3SoSVrPwxH8iDKaOUF7atJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6027
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-28_11,2023-06-27_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 malwarescore=0 adultscore=0 mlxlogscore=999 phishscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2306280140
X-Proofpoint-ORIG-GUID: 5_Zly_9QxHadYPje1i2FgYulIiHTtrUR
X-Proofpoint-GUID: 5_Zly_9QxHadYPje1i2FgYulIiHTtrUR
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
X-List-Received-Date: Wed, 28 Jun 2023 15:39:42 -0000

On Wed, Jun 28, 2023 at 05:19:49PM +0200, Ard Biesheuvel wrote:
> On Wed, 28 Jun 2023 at 15:29, Daniel Kiper <daniel.kiper@oracle.com> wrote:
> >
> > The LoadImage() provided by the shim does not consult MOK when loading
> > an image. So, simply signature verification fails when it should not.
> > This means we cannot use Linux EFI stub to start the kernel when the
> > shim is loaded. We have to fallback to legacy mode on x86 architectures.
> > This is not possible on other architectures due to lack of legacy mode.
> >
> > This is workaround which should disappear when the shim provides
> > LoadImage() which looks up MOK during signature verification.
> >
> > On the occasion align constants in include/grub/efi/sb.h.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/kern/efi/sb.c      | 10 ++++++++++
> >  grub-core/loader/efi/linux.c | 13 +++++++++++++
> >  include/grub/efi/sb.h        |  5 ++++-
> >  3 files changed, 27 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> > index 80cfa0888..60550a6da 100644
> > --- a/grub-core/kern/efi/sb.c
> > +++ b/grub-core/kern/efi/sb.c
> > @@ -32,6 +32,8 @@
> >
> >  static grub_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
> >
> > +static bool shim_lock_enabled = false;
> > +
> >  /*
> >   * Determine whether we're in secure boot mode.
> >   *
> > @@ -215,6 +217,14 @@ grub_shim_lock_verifier_setup (void)
> >    /* Enforce shim_lock_verifier. */
> >    grub_verifier_register (&shim_lock_verifier);
> >
> > +  shim_lock_enabled = true;
> > +
> >    grub_env_set ("shim_lock", "y");
> >    grub_env_export ("shim_lock");
> >  }
> > +
> > +bool
> > +grub_is_shim_lock_enabled (void)
> > +{
> > +  return shim_lock_enabled;
> > +}
> > diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> > index c1eef7c98..5fb2ad01f 100644
> > --- a/grub-core/loader/efi/linux.c
> > +++ b/grub-core/loader/efi/linux.c
> > @@ -29,6 +29,7 @@
> >  #include <grub/efi/fdtload.h>
> >  #include <grub/efi/memory.h>
> >  #include <grub/efi/pe32.h>
> > +#include <grub/efi/sb.h>
> >  #include <grub/i18n.h>
> >  #include <grub/lib/cmdline.h>
> >  #include <grub/verify.h>
> > @@ -458,6 +459,18 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
> >
> >    grub_dl_ref (my_mod);
> >
> > +#if defined(__i386__) || defined(__x86_64__)
> > +  if (grub_is_shim_lock_enabled () == true)
> > +    {
> > +      err = grub_cmd_linux_x86_legacy (cmd, argc, argv);
> > +
>
> Even if we only have a fallback on x86, we may encounter this
> condition on other architectures too, so I think the check should be
> generic, and only the fallback specific.
>
> Not sure what to do on other architecures, though - there is no
> backward compatibility concern here (at least not wrt users of
> mainline GRUB), so we could still *try* to use the firmware's
> loadimage/startimage, but perhaps issue a diagnostic message at the
> very least?

Good point! I will add this in v2.

Daniel

