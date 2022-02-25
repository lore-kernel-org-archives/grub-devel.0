Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNZKV-000787-Vo
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 07:04:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47832)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nNZKT-00071M-F3
 for grub-devel@gnu.org; Fri, 25 Feb 2022 07:04:09 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:46930)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1nNZKQ-0005XA-Hv
 for grub-devel@gnu.org; Fri, 25 Feb 2022 07:04:08 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 21PBgCpj028590; 
 Fri, 25 Feb 2022 12:04:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=nA2M9AEWqKL16AsJWsA4klQF1i2RKm6PfDQjW9Kmlh4=;
 b=mVuq3RW7wouOE00jfjIazhP4Y909XRbAeiI4W9Fuo88e+9LHNeqrnOrQtYRwfGEDhxKr
 r0Nj1yfQ9jI51REgyCzFj8XwBR2VM2Q03yScuef4vD8ijfjd71t25Ixg1igohm5Obs4z
 pwQr9d7lxNPcfV9Y/UB2Vz0OaMNHWYuKuWezz+LKBBFIjD52yCYxUXhR+zPHecc39OQA
 N/eZkaWKIaE8X18HGZjIgneWV6y6w0JlyYwNnfbCwUVLH8lp/d9ccJw6OaXQa28tcbRy
 D3UBfV+k1JsrLc+T8dDTkqN82tBg+bByznWGiJjhU2fovGCHBxvj3OPUTUWk+NGm+6Gt WA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3ecvara5f7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 25 Feb 2022 12:03:59 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 21PC13Ul179129;
 Fri, 25 Feb 2022 12:03:58 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2172.outbound.protection.outlook.com [104.47.56.172])
 by userp3020.oracle.com with ESMTP id 3eat0s1jy0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 25 Feb 2022 12:03:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ARtaujK5rvSyNWn5PBfboA8flETdnQ9c1l4f4AsaoH1H91lYfepUb8ihhbYdpG+k6PNkDzktkSneQPhEQeruRkWtnjCmJeZjCCXc4F9Rsg6T6kohYKJpM4KF36qFZkZ/mJ1XnJs4//D0d1Qwb6Wd+13HtlC18WwYjUVRmy/2ElIK+2c1e44bwQmSVzD88n/IsvXiZIYi5VdPXWuLtnnV0uzQE5hGATvyZPRofTWE1K6ntMlV8OYiRzhQYSkUUPBjb0E/2WLgwZh79mLHQF9BsOX8Xg0nYAUsX5+U2Wj3JPwsi5fy9eU4IZB/48iECArn2KyO5dlSXjDE1TNeByNkbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nA2M9AEWqKL16AsJWsA4klQF1i2RKm6PfDQjW9Kmlh4=;
 b=MdbtIg2GWH1GNhl6TI1bAwrSdD2CWaNkhaJilGXj5lYERjSG2+uf/to5jxFiWS9SxfXdlmUfzUXDBUKaTvy7+Sca6dK0EcLQy3+aHg9ogxor8dxuk/7N/lYEf5rZQSPuxQkOPWx7qPKneYeUEJXYVPPNe2tWXl8JU+GQhi4Jjr7HBWRDASiJBM8fhgGwqcWy238NXXuA03IPlFHhxumw14fS0JAw6XnWLSmKKOdSZiCLN5oRA374aqG7cGwWdSwoheDt7MN1SOd0PfuPblay/4yk2omVyH+DwNcStH5InJInPIwmsohvBUTyhQ9Gnw/18j3bqvsjcr0BuxJK+kuqJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nA2M9AEWqKL16AsJWsA4klQF1i2RKm6PfDQjW9Kmlh4=;
 b=bjXa+qQU0gzHM4MPT1lX63mAfZe5Kmbge+soZ3IlY9KmNauPyGs/fjeOyRNanOv5He12EfrjhOGy3w5k+bxK2AOuPcR4OBjEZZh6B+T0Hbujv7qpxYKkTmyZCgA/SVzNn/ZmnkauktT+ne4kf0Djt4PS72Om/PzD5wXNzUfOOPM=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by BYAPR10MB2470.namprd10.prod.outlook.com (2603:10b6:a02:ae::27)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5017.22; Fri, 25 Feb
 2022 12:03:55 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::2934:d61e:32ea:5152%7]) with mapi id 15.20.5017.026; Fri, 25 Feb 2022
 12:03:55 +0000
Date: Fri, 25 Feb 2022 13:03:48 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Peter Jones <pjones@redhat.com>, Daniel Axtens <dja@axtens.net>,
 Robbie Harwood <rharwood@redhat.com>
Subject: Re: [PATCH] Retire ChangeLog-2015
Message-ID: <20220225120348.zofuoe4njt4wfrgo@tomti.i.net-space.pl>
References: <20220224215010.872285-1-pjones@redhat.com>
 <20220224215558.1248126-1-pjones@redhat.com>
 <aad4b76f-d009-8d53-4884-970c0515ec6d@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aad4b76f-d009-8d53-4884-970c0515ec6d@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS8PR04CA0208.eurprd04.prod.outlook.com
 (2603:10a6:20b:2f3::33) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 7e3d1c96-ae0e-4c2b-019a-08d9f856e58b
X-MS-TrafficTypeDiagnostic: BYAPR10MB2470:EE_
X-Microsoft-Antispam-PRVS: <BYAPR10MB2470DB9E33D588FBD2BEAF4BE33E9@BYAPR10MB2470.namprd10.prod.outlook.com>
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xkSHU99fe2D7CigsinC8YyfVP68/Ay915fIyc2dw9dDjHTOA7uWnYWYTyqOhjqtT4dMGsRKxAtKS3xPfTL5OW1D9Wm9x+Al2oSgF4d2vechrXs+6zkpxXD7QAvkVFEI3M7aFl/nonVpwzpdAdyHxnp+PXnS4SClM2MGtX/x315hxUS3ZIj7ny2j8ihwLcvvp0iQRfvqLc3TrE73X36JfpV9tOO5QGP8zsUPbCagtCvsmvaOFZNL140pek+ZY+W80IWlcxrV//139px/dldMLAeaMzJL8FW0XnIdGAQ7LXYXprOKBgkTJAZtpW1BBj/Km6JTqShcyc/red1s/zB8t2t/zD6mN5Wc4xxhrNxmYFx3BwEODekHAxDbLTeVK3OCi6esBVgTUXvM/BBppXNND2UPsAlETheu+6rUlH2FGILfOpXksyB9RdnYdXkIFNzpEUcMbfrTcBj8EoD/0sGAwBfB6r+vXDDu/yGCgwCJyjajSc2esSffiA5xxwtTDWaoGKKAtmFHeYxqg/xySPGE/pgKCWZ0D5Yfucn3PfFXhNFPABxHnTU9kzgKcRPqRHE/0JHIqM+7nK4uHfFHz94MNseEx9zwQ2fKVHELhhg6SJn327xDg7lA/skJ+xoEVkWdFPLaV3wE3ncpInWOxBk2t/0gzcjMTKNu7NNtq5x4ryc/St4tUHC/QcygZPZQea+nH4GFyT8VPZgqPjnKkCFRq1hB+ZF4lEv7cjpN1DZY2ngX/NJjgpeUsCjr/UCVhQ7dq+WUUQK/4DePZuioFE5+s2SXTwOyiTfuu3wLUJb4LkqmfQf20Kujji3vDqpAnArif/XpcLgY2FK1GYlXtQt8x0oA3WnkTtIVP0qsff6kbBu/rYbcS5PYfbyVq3YzEy9GF6dlQHT+ftk3nmZRM134tQw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(8936002)(86362001)(38100700002)(38350700002)(2906002)(966005)(508600001)(66946007)(66556008)(66476007)(44832011)(6486002)(53546011)(54906003)(5660300002)(4326008)(6916009)(83380400001)(8676002)(6512007)(9686003)(6666004)(52116002)(316002)(26005)(1076003)(6506007)(186003)(59356011)(219803003)(207903002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Y7cNFBYA340wiHLUGAyC6uANqjnjbMFtDxer0qvHlKmtywETXg3Ay3TFWHeo?=
 =?us-ascii?Q?PK1Ab1aSPLhwTkoKI8Y8yRloF42k0OGRPI/J7kPcGuZ1NRksmz1iSYz649Y4?=
 =?us-ascii?Q?cSUNNH1+tYUcIMG1WLiOJxGP0WK27L3L5Boe7wL7CuPOaV75M5yUUKWjvDa+?=
 =?us-ascii?Q?3wB91PTZjc53iMnej4erk51VyY39R92Z+zLjZgF0WqC7Z9jqtNIKM+DD4/2G?=
 =?us-ascii?Q?L2MPeIpAK+g4F2fCH+fOSfpYJxurzGWBcUdmaUAS7lh6iDYBgLgkk+NjDvNm?=
 =?us-ascii?Q?4KvR/H48ZzqOe4ggw6SJAoXoHQsUZjngIRzxSLeh+ywJbrLK7Dvv6yQGRsFc?=
 =?us-ascii?Q?4u30WAFl/vxNMl1hPC3gpKyghI5FbUdalDzDY8kvZm4FgJBSfy0wRgf0U1Cc?=
 =?us-ascii?Q?uP/4n+OiYZf+wckR8c8BZiD3MNgWQnshRXnoVQhMZAxLOlznBDjXZ0x8JB0y?=
 =?us-ascii?Q?RrKwVUhIoOLZHjksG9LyXtkNb0a/+pZdxG01OgBK6Cn7cWCuR+59Btowbo4A?=
 =?us-ascii?Q?Du4FVrXm52Joj1ju6Q05Uz/I/nyn8a4KLjJHX0j6zNKJyn2Scx4kY5c9CxCv?=
 =?us-ascii?Q?pKpeygj+00F7mGbOZd0TD/+2ueqjYldzebgPDG59bWZ4UKPJiD0pDExfLxC7?=
 =?us-ascii?Q?+iAPlgToOJUW0eyLCcUkxOzyXQdYsuYRAAnOXwyF2BX8M/wBNSgbRkieb/nY?=
 =?us-ascii?Q?xeUcMMkzsF1q5BnRmMj2fEgZ/EnhplooInGp3r7+n2e+203bQ+qrA4Xi6n5T?=
 =?us-ascii?Q?Z9dYTxZDySPMlvx0tcJQXhBakEztknCWzliHIXByeKfjoPNDYZnIx0FxeSdg?=
 =?us-ascii?Q?m6uE6vj4Rss7dzZOGijmdhSHt4VXeFIhV0n5p7ya0lp3NSMVvGfyoGTF09Bl?=
 =?us-ascii?Q?y8M12SacDA+V0wbEeE0BiNUZdzLF2Jn6k2LRmvLrwnDek+gXhHoJafdijOCW?=
 =?us-ascii?Q?DRgc+fSU3i/uXIRM5LtSa0AohLy9ywWPWtB3uMyuYcLMuxC4u+bAMhN2OGTI?=
 =?us-ascii?Q?NmnftIFdnRbI7ys70go7JJ5DYfK1vsDMtl7OTsEnGqPjhpMD12ukmmLhuM90?=
 =?us-ascii?Q?QiLycj4J+0koalAxeBCgU4IYVwxmTmEPPRAknWxxBCcdUclrx/LAdzR+7DEV?=
 =?us-ascii?Q?cIbQ0J0h5xUJJYaLQdhM/C/pFw/06lptBDCcIDPKKIX+yRoJILwW9XQxWl9d?=
 =?us-ascii?Q?nQBIek15YMhe3i1v840sYkVD8mrIKCWria5259txoSZ/5E4GrHrKp+Mlntex?=
 =?us-ascii?Q?eEn6uP4LNF3RPUrlIGz3mh5qLs4EqB9bz61YE4evO9mylXktQKk6UKcrvMgk?=
 =?us-ascii?Q?PMRvfagwgBbdA839hf69Y6fk0JsQ/Kb4tctQcPIecNedAeM31ix9TQ9MR1zQ?=
 =?us-ascii?Q?bs0HxDd2T4RV/R/F6AATvUbu9aBhA5mllMsFip37Mnk90gvC8ph0k0squ7dz?=
 =?us-ascii?Q?VKilmCM1XMviJ90rvDKYh0vPDgvpgspvKNUcK1FnCCE7/cefjhUTFp04Abhf?=
 =?us-ascii?Q?0zdfWgYe1qUH/AxIhN/E64y/HoZmSCxiP+guHo2JsDLi1R+3+HHrlG+JuuNM?=
 =?us-ascii?Q?9Arc4/81BmNG2f0lYfahehu/ma3urBH5flpoUXMkSV91qjBCrd344YwqjBJE?=
 =?us-ascii?Q?l8uREnyQ94FcYfR8/NLHrLI=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e3d1c96-ae0e-4c2b-019a-08d9f856e58b
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Feb 2022 12:03:55.3336 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 542ZrHsHfq6vpk4pYFL0Mt8ceSpcI74vq4UFrv7jy8BHLGTdaEvb36pf6ZaVgyIHj9FOskiJdY+WQUNTzbt/mw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR10MB2470
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10268
 signatures=684655
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 bulkscore=0 spamscore=0
 mlxscore=0 adultscore=0 mlxlogscore=999 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2201110000
 definitions=main-2202250066
X-Proofpoint-GUID: qsV4ZYlWTMjHbTU3kyClEnvr_yVNx89s
X-Proofpoint-ORIG-GUID: qsV4ZYlWTMjHbTU3kyClEnvr_yVNx89s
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
X-List-Received-Date: Fri, 25 Feb 2022 12:04:09 -0000

On Fri, Feb 25, 2022 at 11:33:09AM +0100, Javier Martinez Canillas wrote:
> Hello Peter,
>
> Thanks a lot for your patch.
>
> On 2/24/22 22:55, Peter Jones wrote:
> > ChangeLog-2015 has been untouched for over 7 years now, and any
> > information in it is purely for historical purposes.  At the same time,
> > grepping for code winds up matching this file quite a bit, almost never
> > accomplishing anything other than cluttering up your grep results.  We
> > don't need this in the main repo, and "git show" will find it if you're
> > looking at the old history of commits on some file.
> >
> > This patch deletes it.
>
> Yes, let's *please* get rid of this ChangeLog. It doesn't add any
> value AFAICT and makes doing greps over the codebase much harder.
>
> > Signed-off-by: Peter Jones <pjones@redhat.com>
> > Reviewed-by: Daniel Axtens <dja@axtens.net>
> > Reviewed-by: Robbie Harwood <rharwood@redhat.com>
>
> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

I agree with above but it requires more than just ChangeLog-2015 file
removal. The file is referenced at least in Makefile.am. Additionally,
may we consider addition of a script which generates ChangeLog file
from the git log? I think we could steal it from here [1][2]. And if we
do that I think we could drop NEWS file too (it is referenced in README;
so, it should be dropped from there too).

Daniel

[1] https://sourceware.org/git/?p=glibc.git;a=commit;h=2e4e75727eb05eef4c10470d865bd42962d5fae7
[2] https://sourceware.org/git/?p=glibc.git;a=commit;h=f2144b7874b23be7c7eb184ec601633ec6fa8fac

