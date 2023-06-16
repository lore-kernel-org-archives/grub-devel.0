Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qAAAj-000424-Fo
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2023 10:11:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qAAAh-00041m-VX
 for grub-devel@gnu.org; Fri, 16 Jun 2023 10:11:27 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1qAAAe-0007zI-Cy
 for grub-devel@gnu.org; Fri, 16 Jun 2023 10:11:26 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 35GCi5Ql026551; Fri, 16 Jun 2023 14:11:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2023-03-30;
 bh=jOim7onGYMYIk1XPQvc4yWyntpnognyUELJ92GkgQuQ=;
 b=f63vS5FmdFiaLvjXKObiHDm1/2xxhCSbaF0D9YeTR0Nx4HOJjvNEsVBgeBXrJj4FmpH8
 gbM28YJ5jEORbkoUOQK7iYgsbYyH43KheiayWq/8MS07szoS4qH5wBkRpLC8zETnZghJ
 UjWXj+652CRxHNOG/okw4m16dmQMMqR6Cem92qPU12Rv3oV5AN3SBxpZWqY9xxlu44Fx
 li3ipXdCY8cCslv2qr/c95aitRujBrhU3INdQLE6aTqT8C4lYazTVhtTTpHulbVz+9/z
 V2z2AQNFQtRaDTD0cPV4NblB9b+VIFas2MJlNPVg+ac5+XDQNm4Rfu0hKNCFUoJa8DGi UA== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3r4fy3mapm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 16 Jun 2023 14:11:11 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 35GCSNQv012508; Fri, 16 Jun 2023 14:11:10 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2169.outbound.protection.outlook.com [104.47.56.169])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3r4fmejkgg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 16 Jun 2023 14:11:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=oQP3qeM6ZkcmOfOMIHBR9Z+H/yt7LIeGYQBe+XSkz8esaJmG4krFlOC79qgGI2XHxhZurBuYfT9qXTsCbsUJ3rzLwZixeBdHnjmKaY7N5C+clc29DpUZsymY86LhlQTopzz0vwc1NdxDRbt9bcoyhqmd3xs+A2sVKpP5FvwZyRMuAJnyHfbgSgu63eGo9RlQ61KK8zpg9UStaKX9fL+2wc2awIKljN4GeIkF5oHjxVcM0AN1tHbL1tS+ZYUHcvsMqbjvMO/7KHU7ocZMRUmwFl7e665+snGJ6SHV+SMqtW3sGIm/aSaJbyZg/UyW41HnuP1ATRWRRkK1oGLLm3JECg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OBpVD8lXrQcDY0Ktw9FaZqX7KHjmPH0XFigeaB9VzY4=;
 b=kZ6h3ozDI00fjlBKlDi4JUFNjAOu9YOYZYdTz017LKSM3QMMFRBf1Vzyx/gqIMhKb/EzEFTdSAg740WESltdF4/vcVyeKO6ezYI64otYgzha2Szqc9DUIDd1ERrKckyAOhd7I0eLilCe9J9mT/ZNRcFwpVxcCyaxUTYD72Sx/0WGFcxsxDhRUR0VerwEpiRjZ/8igNRuC+URusHcCwSGjWooumfPem+mI/80gR80ac4ykz8RqFKLVIke6xCVeTtpNL69N5vpZcRxByVXQcp0tdgq0OrOWQiMxK5CDQ614A0cV/RzMAoN2Nb/mx4Hxqdb1sef+oQCPcsan+v2j5g/pQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OBpVD8lXrQcDY0Ktw9FaZqX7KHjmPH0XFigeaB9VzY4=;
 b=w8dq0S3JKZDkqAwEHX6T3P8A8grWfi+vy+iUwDeHpw81XPrDziH/QBvmiAYKUl6F5676UK3Qudn0C0d+IHzvHXnFoZM/ygQMRx2kIaHwAT08DEru7X7+FtIsQnejpJdhSGxaMjcpBeZjvpP5mcrqx1vzfXYVvvBJUB9S60XSQIo=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by MW4PR10MB6348.namprd10.prod.outlook.com (2603:10b6:303:1ea::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6477.37; Fri, 16 Jun
 2023 14:11:08 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::86ed:de25:a973:cae6%2]) with mapi id 15.20.6500.030; Fri, 16 Jun 2023
 14:11:08 +0000
Date: Fri, 16 Jun 2023 16:11:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Christian Hesse <list@eworm.de>
Cc: Robin Candau <antiz@archlinux.org>, Ard Biesheuvel <ardb@kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v4 3/5] efi: Drop all uses of efi_call_XX wrappers
Message-ID: <ZIxtdflMB8aivz0I@tomti.i.net-space.pl>
References: <20230612191953.740546c8@leda.eworm.net>
 <ZIdslzoT4Ke6N/67@tomti.i.net-space.pl>
 <706ea8ac-16c3-4985-b6dd-f8c3326b712f@archlinux.org>
 <ZInZnxU6+hoIXKzC@tomti.i.net-space.pl>
 <ZIsondJJsDD10q4I@tomti.i.net-space.pl>
 <20230615233640.3b707d76@leda.eworm.net>
 <e242772d-4e8b-3885-e74c-d7aebb5ee7ef@archlinux.org>
 <ZIw6+OlOsLww+Ivw@tomti.i.net-space.pl>
 <a80c10ba-9d4f-ec85-6ddb-6f0c52c6b6b5@archlinux.org>
 <20230616142451.61938270@leda.eworm.net>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230616142451.61938270@leda.eworm.net>
X-ClientProxiedBy: BE1P281CA0180.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:66::12) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|MW4PR10MB6348:EE_
X-MS-Office365-Filtering-Correlation-Id: c6873fc0-1ee3-4052-9fc6-08db6e73879e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 9uyKiRvJ1HW/JImt6gNH8ObVUXSvkhx1LPq0dCbBcHTIhFM00/zt4iREACGkNd3DEeScVETHWrtcbsVoLlJ8Sl/d62510yfTer+3ZUJIZ8IRYownxw5TPdFSUVpWZUEVKM5h8hI1gTiDbBHs/QkHBC3ReOB7fyzYdb9zw3n1zNtTR3RUE1J9KONBfAJT0aPRA726/naV+VuELrSc6SbFqXGamiQDralwxEdgter7mNaJdJ1uIJ6lnVaSPc0GcSlPU6gK775mrL007tHaTV3FqLnPLMp1SnDwQ2aoLFkHOJOfg4tYNB9lc9Jd7UJEMhXzs9wy3cyXc2cLfaWrfzeTNvhpVvETZBTe8EOveHci3MZn4vspJxbhtFnWHtCWb8PTHQEiZEEPJOqybY/ySNhe3nTma5xMsJ/jQK9Thx+QGiKD/KXGHOxXehuppokz97UqQoLZSaK7A6nmRIat8KEMZShLQO+FNnhqpoi0oVt65Znnbam8LBoKFD3LH8Hay9KZxdYFTLJUdXNLyEJQa4BeK2Q5Ow3pbd42rk5ZIAK1PPiucpEivh1hlYKZCGmV5sAf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(396003)(39860400002)(376002)(366004)(346002)(136003)(451199021)(26005)(8936002)(9686003)(6486002)(8676002)(6512007)(41300700001)(478600001)(66556008)(4326008)(66946007)(38100700002)(86362001)(66476007)(6916009)(54906003)(316002)(6666004)(6506007)(66574015)(44832011)(5660300002)(186003)(4744005)(2906002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?5lpouqDuIEdleA8kkbLtOa4drFlRv1yhuy8p8eK3Mf9sjGxAO9MMIUZ7Cx?=
 =?iso-8859-1?Q?6XP+oM9mmnXjaD1jPQXmffag3w60lpVoGyIFPlazb3eVgGB6uL+5FF5doC?=
 =?iso-8859-1?Q?0b+o34WlLM+lGmeAUCa7xJRjzlArXVqJxj14f/RrviSvVbLQ44xEQUkZqx?=
 =?iso-8859-1?Q?esQ4Fw3nZCOb7Bb+E7e/8pesvIY7H/GfPKM00V8Ey81teLV6T1oWSEuTz3?=
 =?iso-8859-1?Q?2QxSiVM5OgHi301M1cqKqNzZfBBDpFQKus7ns0q+yAPZROmtPiglvBgdN6?=
 =?iso-8859-1?Q?u/4051ioBY+wHcFr8HFY69Z1S3AARH85+jvYCj9zbqclOXwohMsJNDXdRH?=
 =?iso-8859-1?Q?SUnaaIm/S4cS1wiDBpNs2XF55bCU4GHOQ1OPhCp3aGna7YV3ekZZqc7oSa?=
 =?iso-8859-1?Q?6Oz4cG5kTB0PMoh3Re4x669u9fIT1s0HqyBPYVmJ04GLFaI2YUZcTDKZbX?=
 =?iso-8859-1?Q?x+WLPGFPq00Mc+UVxcIGAHJYCJCTlZapbNmL6jSgU8oH0D6n6Vlg4nrTQ9?=
 =?iso-8859-1?Q?zjaLJQi9WyRK0aMvPa5mHDuanjST522wGTh7OrzdKSqc/6FxiKjNExpArB?=
 =?iso-8859-1?Q?e/ba7/HEyhntHC9s0b2uYI++waArFjh5NIvcid00Qvy8AhP9MQiu5kkhOr?=
 =?iso-8859-1?Q?3re5UtuNDwF/KqtjqiHwCAfoZc9y/IPgmTh4zNuoTXbLfSFkfI+RNSwPoT?=
 =?iso-8859-1?Q?XHBwnYQB8uDWSHwIuCQylLTomuAX3vJwpYQivAEytkWu5ILABrRzZGEDXm?=
 =?iso-8859-1?Q?FVzq8ajGzjeq55I1eUaZQLeF8L8/EOuqYBu9gb6IgMQn4zxDFrALSM3Kxt?=
 =?iso-8859-1?Q?9zatQmZdCTivUv66sZZETwjaPIBVHZ0JZnjCWSyTr2AYREI2Hdn2bmvjDS?=
 =?iso-8859-1?Q?Dv7EWS7MxkG8Hql9xpXylbV7LffFMwUrDEmjFS60Jje+8FsOoakTqxwxec?=
 =?iso-8859-1?Q?kTTegJRMOlQnU1DEypx4DfVTFahnO8T5U42Df6BHNQRsc8JquekapzK7Ve?=
 =?iso-8859-1?Q?hokDcEdZJESNxmOmzOzqnxE/XSYPDVIhANoFdgmLjFtzZIgPeibJExqWYl?=
 =?iso-8859-1?Q?hB5EyR9GWbmwXyWwf7opNUmPQyKuM4fFg3AShwpfU5xOdulrCvldkzvazN?=
 =?iso-8859-1?Q?dsA1ND3UHNgxkKeViwWG8IIafkLjAOl/W8XrdjVzrz+rJU+RbioLqnImuQ?=
 =?iso-8859-1?Q?qUWha8B3rsm0gQL1SzjIC0gGPhk3P4WJSq3/SGC176NZJgoc1ncJTs8rJ+?=
 =?iso-8859-1?Q?9dOtr2MqPmy4NAalWefotzqEe6FPBNbeXPavVoR8nF+oZrUMw+ltgDKxZv?=
 =?iso-8859-1?Q?jaGAAyXSjrWMXCi7wfYhx5drzF0fi6FY+o995F/GI1QykDxqe5RJrq1gcs?=
 =?iso-8859-1?Q?3Bkl0tmqNFWV15xnGBF3jRk2mpMEDSwHM9q3RLY48dgLqIy7JSSYcKpOF5?=
 =?iso-8859-1?Q?trRGZJ1ktkbNt3LRBHFnonuKncjsy4Xb4f0EDhkH9UtmShC50KKHb/t845?=
 =?iso-8859-1?Q?U6sn3L/aikn/kB0lu1KIEoiwWoS5osSFJ/tmqHHA8kaGwredqOVCHVlaj8?=
 =?iso-8859-1?Q?qOwgl6YLmXv91NOilTfC26tTXc/vqMrGug6a2NlcI+sieDebp5KRkkbKBn?=
 =?iso-8859-1?Q?eF26LCVD4AzTJxXAzhmrAPG/tJGRApOVxF?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: B/ydX0S0rG6AVDzcd4X5xieIh/urY7hisZlaFiC6rsdnESOJ1peJNsama5Xm12pAPDsy4QNPsgqR5r64r1p5Whgx8uRk82Drw7T0O9sFltyZs+b+yl4niJkPBHvzgZsvCh7OlxhIH/Tb+GqgxtrUjViwh3zYJ8Og0BywBjFUvWDw66GTHZ1zDHgz2VE3FA1Ap6PtLBLyhzqb3s6raNnmc88l8qf4aHnI6kgvDDJJkOq7f/UYowEdsdGyJpDJR04UAYQm5vxpRUdcRruVahEDDoaKsxTXb+EWBEAI6O5Q43SDiW0NY5iZ0/AdoZxzSsqW1/fo/67skuHQ3xdB68dGQYHmzd7cH4Re9pjvDkNcUmRzQ3uOPWbB+AhPnLtwckZoSZn6Xqa+lGylB2Uiqr3h9zaVFoTcCF45IDxzNWH7VG82T77Xjst9JUGiz+HPYrUZeI2RVFIOrQdR1gOFCQatnLcwAaC/ssPzzZOXTlzX9cn9kgNaR2QRFLfhpUJnYzYXmSnlEJzYCRowqEHPm62MPLIPz7jiDd1DK9/s8Am5fkC/1830iMtuiq76e8Uwehbq/HUVGZHgJVzkz/3dYgWTI8KqWW25RlSxiNasZ/Xou2Kr+ylsJU32J2gR7/CU3ulLWlCxD0+g+1UgHn2s23Tt5X9B0Z01aof5GyMkUNPSgmCMrqcZUOWsvNucfWAymR9Oa7lrO4eGydXq+ahI6BOBqTefm6w6nTSrNKFTigQwSI4FUswn95jjKBHoEEuNkZDw+3K1MMpN0Moh7LIOaJtep9e5+ERN+NSacz8ytIxR0ioXQcP9eGVg8UIsshN9zUIzIgbSWP/+O1qVbgakjL8fdT7w4MeWCtApQiYTdHQn9obx7GmW70q08ewgq/2HqEa7
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6873fc0-1ee3-4052-9fc6-08db6e73879e
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Jun 2023 14:11:08.0178 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TlujuN2ICi6dUsAjSRbd9N+JrdaetlNVTbuzbblsIbqQAaT3V+csWewhtzBw9QnFKg1myyABJzMXxpsfmZUfxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6348
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.591,FMLib:17.11.176.26
 definitions=2023-06-16_09,2023-06-16_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 phishscore=0
 malwarescore=0 mlxscore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2305260000 definitions=main-2306160127
X-Proofpoint-GUID: IsacMOpyH5-ORuZqhftZjwhgWsrfoYWq
X-Proofpoint-ORIG-GUID: IsacMOpyH5-ORuZqhftZjwhgWsrfoYWq
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Fri, 16 Jun 2023 14:11:28 -0000

On Fri, Jun 16, 2023 at 02:24:51PM +0200, Christian Hesse wrote:
> Robin Candau <antiz@archlinux.org> on Fri, 2023/06/16 12:48:
> > Le 16/06/2023 à 12:35, Daniel Kiper a écrit :
> > > On Fri, Jun 16, 2023 at 09:15:19AM +0200, Robin Candau wrote:
> > >> Le 15/06/2023 à 23:36, Christian Hesse a écrit :
> > >>> Daniel Kiper <daniel.kiper@oracle.com> on Thu, 2023/06/15 17:05:
> > >>>>> It looks I was able to reproduce this problem. I will be checking what
> > >>>>> is going on in following days...
> > >>>> Here [1] is the fix. Please test...
> > >>> Works for me, thanks!
> > >> Works for me as well, thanks!
> > > Cool! Thanks for doing tests!
> > >
> > > Christian, Robin, may I add Tested-by tag on your behalf to the patch?
> >
> > Fine by me ;)
>
> Sure, same for me! :)

Great! Thanks a lot!

Daniel

