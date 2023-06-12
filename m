Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8mrw-0003dt-4A
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 15:06:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q8mru-0003dh-N1
 for grub-devel@gnu.org; Mon, 12 Jun 2023 15:06:23 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1q8mrs-0000ZJ-Kh
 for grub-devel@gnu.org; Mon, 12 Jun 2023 15:06:22 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35CISsuL029784; Mon, 12 Jun 2023 19:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-03-30;
 bh=aNu/SF/455fjdN6rdm0EXlI8fQL1tK8YLvTR7S4/ATU=;
 b=3WsdoLFlVvyWs7fZOxm0l1wj30mQqx/7USygCEE9UVNUcC2v2EMchIhiDHu1M5gNh/cP
 8I7a4g/qnPBrD3DCBq1aM2UwK3kZampGQVL3hGWyD4oXrVg6PNO29A/9UCGBe3mI5v/r
 3HhKUFBYLKOB1CplWAs7WJKW6dfqa+dyxBpa4mqIlr+gTntxvEkPlMJY1+Z51YgFw1Gf
 ElIxAKxaJa+uQvvBTOy4Bj0miZnBORrIEbL7TkHFM7BvZymUhqkkvwE/qVraA5tOyAeV
 RcFwTQjdQN8OP9mLamJmmC0nsRy2n1zV0pZ4xzPUZkqHoWrbOfGqC/eiDfdih6ZrEpRh bw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r4gstumdm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jun 2023 19:06:09 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35CI7C2m021716; Mon, 12 Jun 2023 19:06:08 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3r4fm36e9x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 12 Jun 2023 19:06:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=LTwVRNH/EAKTsQIAk7MdI43cnP+aE8j3kXCmoZqOmGYRPRfGt3Rw+QtCym2vewAJB21+hoPAYth8qLfLAn9FPcS66gaVaynmSeeoeVq5QC2W0gWjITuyDWCsnOMQMJg3g/d2vcyB8I6KTVPqiOYdq7tlOlq+LS8IfJx3aVQ84E6QwZDuo9zmPURpSIa9GkQ8/LXnUpSNJkXnP/JOWDh+17RS89mHOjBhI5D2YB/ia4sjvF7BVapZekmTeo4SAWgWH/jgDyhfdJCFXxW6sbFw33HUSZuYLUY4XoR+pF4djvKRN5h758594qKxG02Um482yqT6lvi67JIkQO5zta1uLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aNu/SF/455fjdN6rdm0EXlI8fQL1tK8YLvTR7S4/ATU=;
 b=AUkzkqRLH9xo0dvlYdHSi1XoIpOVzinDFICQT2kkBgUOnyoL1zcF9FERY8Z6AX/vfRH1iwLAD7P3jk4qlxPaRNh7000hiH0b5JcY7Wazno5UTbc+JXMfey1Z2XCPYQDl9T3enZUfzZ0u2cDyl5dOh0sDUrY8qtWX/y0LndUEJL/FMfkH8Lj3bb2mAlmc6i2wL60jzZdOSxERulOjHnaFp9YhqMOk2nTOZclvE5lKctM+0p0EArTcnHakA79tpnsNBdNkGvyeMev4d5YRVS6mGe/t6MHucDwKY15mEQeaMkq7TEse7JXWdHQaSrDxIhRnggYfZ+/T83ydRRj1c6I/BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aNu/SF/455fjdN6rdm0EXlI8fQL1tK8YLvTR7S4/ATU=;
 b=evvZgC1ZUm+1dUrRmAP6pbBoIV9WjPjNSWi75TNvYrGUGx63uQXdby8unKlwYd6jt9zg6TbAZdftFmO4bdwB9Q4lSpKK0eS6L+bgkwQmsFzG7oRrNa2imOUJR/MCqGMFFV9GAsW9tbX8eTeX3O94fIIr1veBsx92Q0y/SYVi+TA=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by DS7PR10MB5392.namprd10.prod.outlook.com (2603:10b6:5:297::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6455.46; Mon, 12 Jun
 2023 19:06:06 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6477.031; Mon, 12 Jun 2023
 19:06:06 +0000
Date: Mon, 12 Jun 2023 21:05:59 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Christian Hesse <list@eworm.de>
Cc: Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>,
 Robin Candau <antiz@archlinux.org>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Message-ID: <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-4-ardb@kernel.org>
 <20230612191953.740546c8@leda.eworm.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230612191953.740546c8@leda.eworm.net>
X-ClientProxiedBy: BE1P281CA0086.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:78::10) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|DS7PR10MB5392:EE_
X-MS-Office365-Filtering-Correlation-Id: 1969cf9d-488f-42da-e8c1-08db6b781317
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: goguvwmhKSOstpq614XID+mkvKPzcKKLgI4EaHzhKar3buE/KIlH80YWMNB6YJUt0b6LVn9+Hshi0eNN9nFz1ggX19NXX5GIwo5JcjyZVE4GduEwUcu1lmUVSbsBSAo+A01TGhlzA+yfn2s3QzEqK8gy+2XKaqsCyoWSgCjsp04BAAAhcpJp1HSqK3V/53ANK8pMjEoF7xUPgej9tPy5stxH97+5LehkQBQbqUR10TIWPefdy45yP6P+rpvzGeX9MQ0iegXBMqaph+dJyC+u6Cs0jAyxs90BOjWU0/GlQ26coq3PX+nQDHL3id+u12KC0syg10CpJ013/XTLwceu5sxxSjUd2LgDO1gW5LcwvDeEzDBufgKoZhIrsuLWZ0EMup3tz3wAPcTdWPNGMuR/7yeq6cHFuQ9Un2XAnxnxOVOUCyNeMZdmAPqymUCelM7w+wXD+bfh3DraWQwf+7JHlzxbUEeEHBK715A/vKzz1INIpmrLGTr7X9Ygi9MVgD5JerKjZj/tgishg78n3uQSX/1+1MfjTcXqAIGL/UWOkl/HaBYs6pFn76pwDUyF6x1+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(366004)(39860400002)(376002)(136003)(396003)(346002)(451199021)(6916009)(4326008)(66946007)(66476007)(66556008)(186003)(478600001)(54906003)(2906002)(8676002)(41300700001)(86362001)(6486002)(316002)(6666004)(6506007)(9686003)(44832011)(8936002)(83380400001)(5660300002)(26005)(38100700002)(6512007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZBD6kmzIq+ZAKz40nZJbMBFMhbihSKsClXMAyMypWtFO9B5MmWrH7PQz6bFJ?=
 =?us-ascii?Q?Z2u7gVBsJ/9KMJxhS19IIUt3kW2rdf83TNQ1EIxPQSp6HgIcjIBjqphnHmEj?=
 =?us-ascii?Q?6rib8drHz+Bv+8ai/xuYuGWsXgpTE1AVqoSmUtFGBCmqDFqXWgwBef3Xto5V?=
 =?us-ascii?Q?N6BZcR6+BXozc60qTOzJodcsHJ41kxomxti6XV+dTIeO4lyTJcd2Cf2ebrA7?=
 =?us-ascii?Q?c0iWLTvqESiAvRzd/FQ/Eongt4RXCd4JFr3I4Hk5e2+YVNkTjUXcpUWiePMA?=
 =?us-ascii?Q?tuYcx4Azj6rRHcr2JviA+6ox/Y5KP1YNYYtGM2U1MwBL/eCAGXUIIIOTQzLT?=
 =?us-ascii?Q?e/TBg0DuC2CjIC7dgfEbsx5xfcTfhMPXfSpdpCWWpuzpSozI3rkSUsNJOu0G?=
 =?us-ascii?Q?lExsCIRN5GOvkEJR1ME6lJ+Ik86xdzEfAMw5KP5Phc/I2gvj4yQl/+DN959W?=
 =?us-ascii?Q?MOb7TgScRnRC9/v4AZKkA1kL1EtbeIz0lxjzJr2C2Ib0e2BmaeDNxYDgSvFt?=
 =?us-ascii?Q?styXh57g59cfXcejQ69uEq/WRN+cG8CwhBueMqJKQNADir0aBSnyBDaKF4zi?=
 =?us-ascii?Q?OMSSXOSmpiRFiQe2CCwwQY0QQRdgA0YBu4OX7y4eCbZ/IgnEvxtYyGR8MVCl?=
 =?us-ascii?Q?crgyw8xgFUw1aRWBrRRGb/Mdjb11RN5ITt+FvpaRQU3dFl/35LFH97lE4JDG?=
 =?us-ascii?Q?XEwqVR0M28H0HJQnoXxHdEC52ge63EugL6odD3fPmqLhUdiA3JcsGZybmpPQ?=
 =?us-ascii?Q?nZ5E9sye1xJT1rKWmDgt/s2eyDVwQxfxbs1t3IdW81y9AGJS/f6/afURljGj?=
 =?us-ascii?Q?00GP1uajISjmFAH8xHw8N70QTUiStve4mdlS7bKQf5UaQmKqrM6sGejjBP7/?=
 =?us-ascii?Q?rmDSB1k4raX1XTon+6YmXARtFLEyIM3fuINAVzeKDeAw6kSj2CEQlJOHi7aF?=
 =?us-ascii?Q?ffxUNnZeEpsX7JSZDm2BpzWZBOvrd7woFC6l/1cXE9V4LK0Czk7vZYsmQezL?=
 =?us-ascii?Q?YYez+Ew9OYlkQNeTwQuMFx4CCCZaYuosw1X/hiaOotzY+kHcxhvpjs2oORTR?=
 =?us-ascii?Q?Pl/GcmeurwPdEu9jpLa3J3+/+/RIStdWloEKO0gmYCpKfKuqczcZSKoKRM8J?=
 =?us-ascii?Q?DQ6y5aBDetrxdbxAQBwJ5NGmMn6NdboIn/6BO+XPeG2xImooCdvUwfetJ68b?=
 =?us-ascii?Q?kYvenWpld/uZiARwy/Oe+S42tXydg5Oc1sNp5Vj7GZF5X6P2MUmILOxcUacY?=
 =?us-ascii?Q?1R890AhqXlm8wUypTd7zVM2XEJJbSdpybKKlJFWU9z0azPjaCOHVkAWYOvl3?=
 =?us-ascii?Q?N6yRhhXuujVvE1iDck7kk+AApxFXbhf4VE74keacokQj512N+MltpMfB0boE?=
 =?us-ascii?Q?SyDL5jZlF8u5qmuHE1JgnB0X/MqcWJKhCJnA2TMC/6rrtXKJeNWeGLor4Mwe?=
 =?us-ascii?Q?NrCWpiZM4srq06/bZouedL9zRKcPiyq8FgNKjPOE544tI5kNLGy0dkx7U/8S?=
 =?us-ascii?Q?uuZD8hAhBa7C1xy2AQUC44qa+lBg3aeg9bg1hCqbOwX9SeI35P9PWlL9c5IR?=
 =?us-ascii?Q?ykcFIzneI1jFUhaOCVb7/izZwVU9LMVtCgKYCfBI?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 62cnueivyCaHbclzqv+qu21lAdXcL2Z80cuAeF2Ba01C0+xjfswDe+6s7HFhCIXVRuXUNpErGpG39KAsZw/f84TzgR1ygcw20f8L919s1k3ZLZPzn7lM1VAsMY9QDMVuOBDs5J+jNNSZmDEC6UHR3UHGcXoQYZnsmaFE3wlgRKNZFDBiOCuFRHnLohki1kldrZfkRz/s4LdoBgWETEjuN/CMKiTZKHtthdRAfDhrAAXB0x5G72UekmtguGUudsuhFoUIo3enT+VKT6jwNy1blMHhTAOQhiqcDDlJ/3e9EUPj+R7pJAf7pCxVy1qU/VzOzr9OVjn5+yjiqnyYV8NrOpMB+2I47O2+QXSb0P9J700vAgGhxK7tBNRMIJbnAw/PQgoICc0QyXalbAsaQodlzvswabCKX5lkTg1I0fHbMI0ol6JqGxnti5D02yW7xIxg+3cvu3OnR3QqSYeFsChNyRWkoPcdn175Z7g4V4cPi9LX4a1hKYW31ivPHMDHJFoCigeoEQK/AbfeqtZnbEvpHVwESWPofSnM3OFPRku09IYEwM0Q/sgq97noUxFrzofnWhyp1uFs+gzGe1/6IlbIJzvCw/61RXBH558dq1trax16RqEwnKcRslEZJHj9xBWjTLc5PNtWkRQuOpIhRHFbURvZYflMFRVou4wGEEbQUNG2h3FesSZrLJkUk0ydjhQ2GEkX9bm6DCbV0ggEQjEsvL9DAXqiFeuLwyPoGW6VDf6dAXSTmLTywQQT63FcJd7OpcUxlhjhqt90SV6b8ROJSc/Rw1ONunbJRYXmFUy2Vg3bHGKgB273k74P0sYRIFQK2M1Bb2kNnqrg6bniQKS8Btzpx0G0MLEmm2TUTx2+ArbIf51/Jz6/CAzC6qHzQcfX
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1969cf9d-488f-42da-e8c1-08db6b781317
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Jun 2023 19:06:06.4808 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OqvkOncty0JK50URMM6dnfl1IvEQJ3yQzIjKnx+waZrY2bZU7qc3Qs7ErbxgKbQh2HiY2t7GeogCoSuCkG7fKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR10MB5392
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-06-12_14,2023-06-12_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=604 bulkscore=0 spamscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2305260000
 definitions=main-2306120165
X-Proofpoint-GUID: JWGIZ37YzlDrS91BRbVcYhXhGzck1_lG
X-Proofpoint-ORIG-GUID: JWGIZ37YzlDrS91BRbVcYhXhGzck1_lG
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Mon, 12 Jun 2023 19:06:23 -0000

On Mon, Jun 12, 2023 at 07:19:53PM +0200, Christian Hesse wrote:
> Ard Biesheuvel <ardb@kernel.org> on Tue, 2023/05/23 17:31:
> > Now that GCC can generate function calls using the correct calling
> > convention for us, we can stop using the efi_call_XX () wrappers, and
> > just dereference the function pointers directly.
> >
> > This avoids the untyped variadic wrapper routines, which means better
> > type checking for the method calls.
>
> Building an Arch package from current git master makes the system unbootable
> with just a black screen. We did biscect this and found this commit
> (bb4aa6e06ee3877110a1dc0eb0d766ffac978993 in master) to be the first bad one.
>
> As gcc is mentioned in the commit message... We are building with gcc
> 13.1.1-1. Any idea what is going on here?

Could you provide us more details? On which architecture/target do
you run tests? Does GRUB start? If yes which kernel version do you
try to boot? Could you send us a link to the GRUB and kernel packages
and sources? Etc...

Daniel

