Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0qUo-0002Mg-8u
	for mharc-grub-devel@gnu.org; Thu, 01 Dec 2022 15:49:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0qUm-0002MG-Oe
 for grub-devel@gnu.org; Thu, 01 Dec 2022 15:49:24 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1p0qUg-00008T-RN
 for grub-devel@gnu.org; Thu, 01 Dec 2022 15:49:24 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2B1KS7Z4018728; Thu, 1 Dec 2022 20:49:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=wpSeGEKBG6XXsw4+XcNIYHXsTvHxuFypEKkh3JM/BrM=;
 b=xxVD65FLvti/NjUWt1K92K3/rxTNmgazOMFw3q/SnfWSAJ4/sowgK9K2yekwjqKkh5sg
 HOnEYGxuBKT6RNSG7zRY9f7QRiVzQystQIBLD3OvuCtNx3W/5fCNwEEm+mckkUGKAh/f
 36UGApDBcKJB+pZti0/m1wtaC2RfebY6pyLtvDJ0/wM60o+Bd8ViK9XDOL1dvfiREd3u
 ffmpmI4NFaQgWSYDNvwN1qzIPiOgIWqWM86poxEkevoqNpJ7nL5Nd11NYng0RprvWm4Z
 XV+WMVXge0pNj5GS1QjZIB9xPOPtywIUCaidEGbTT9dHfne5pDdj6ZqkD9yrYcqmSd7N zw== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3m739ng1bm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 20:49:01 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2B1I5HHu008870; Thu, 1 Dec 2022 19:18:19 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2172.outbound.protection.outlook.com [104.47.59.172])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3m398hvqxj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 01 Dec 2022 19:18:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=nkxoP2gKcvJq3qWlLFZNf5uBWU87d7ppw5iwFw9AedLrJFHv4G3EXaQ2lKVtJRBufYLFx6aEuKqnCdWkMSv/tBgVTel7WV9K+SGS33TOOhhOe70ip5FeJ5I6t+rt8ps64akAC8EDL5V6iJHE1IJbdE/UrlWGf9ScWpyANgQPjt0159spU3XcFaXw2lmkBtNUql22oop4d+ReGz5ddzihM456ztYcZqMq4vmqoovweTcbvSCSQARj3IbEHWvF7B6F3NnzDcobWRWQOeaXXGOQNXyberT3UHOrghqedeq7reTbeph4NAbZsmwXmeApDsezCe8RBi0VuPS69LIpmmrdNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wpSeGEKBG6XXsw4+XcNIYHXsTvHxuFypEKkh3JM/BrM=;
 b=FMcloXuHH0PvDhI2VwBljUZqr9caxH0BrMYhvsCQCHLf6E2Goej7RP7PFdW3407YPHzss4qKQSnC0IwvmAdskBGYx+zBCUCA2wkTrJLLWPN2WBRBUHj3SPktxU2rzUkciwQRoQrk6NfCg9ga5wCYLVU2CsRam0+qFWtHwPz9nlaHEvWqocAOFgphHmPOds0vMoP++LpViDs/5Lf0QD3agsWIiKRYtihfhVkDIvn3y3GcQJbgkbpnCOrGqQ5GmbdKixlnQXWcrW72flG8h07kpqRCWBKeopMOqnYLNtrrC81eZ/2zsNWsg9+dzPkYnj8CV3D3Z132mHY/7xCKZOs3vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wpSeGEKBG6XXsw4+XcNIYHXsTvHxuFypEKkh3JM/BrM=;
 b=i4DgoOOQ1gT8uhN7f+zR4MXAd1sWcFAEBbaJkDnlFMwSLbd3mAlOpiZhstHlafulMcX+9Ao/Y30D/MeS+nQo74POB2wo6BA3KoLzKEZzz9RIeLWIB1YVIWDZch/Wk+apk/qnoMRweQTsybEtBhEHWeGLHfA0OE5dlgSW915cQxU=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by CH0PR10MB5356.namprd10.prod.outlook.com (2603:10b6:610:c3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5857.23; Thu, 1 Dec
 2022 19:18:17 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::8781:9b5f:7205:b8b7%9]) with mapi id 15.20.5880.008; Thu, 1 Dec 2022
 19:18:17 +0000
Date: Thu, 1 Dec 2022 20:18:12 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "t.feng" <fengtao40@huawei.com>
Cc: grub-devel@gnu.org, yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH V2 3/4] bash-completion:fix shellcheck SC2155-Warning
Message-ID: <Y4j99AjlqEw7ss/a@tomti.i.net-space.pl>
References: <20221130083100.772865-1-fengtao40@huawei.com>
 <20221130083100.772865-4-fengtao40@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221130083100.772865-4-fengtao40@huawei.com>
X-ClientProxiedBy: BEXP281CA0016.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10::26)
 To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|CH0PR10MB5356:EE_
X-MS-Office365-Filtering-Correlation-Id: 588f9063-5454-4b64-1a0a-08dad3d0cd18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 0P1/4gQGs2mPSV7w5i1P6rGa6DblPLVJJDqy7j2sqasHtPbyLuVb5ZArOs6J/oAqpNrEielGyAHzoaJEwN+VuCvX0xJOFY9ZYaEzD+FgkAUHALyGqTJGePbGq9zsynpRwos6fEwgifbNxRcA+jYIXD6RniBZFTaICRC6tdrbBc++J0JsAel51Z43Z0Ldd/a45f+gfCz9U2I0iOHsTjkUBkMj2ED7ewa3mfIlxCHWD97zyCbN8NwjCX7TXGOSm4HWLS5E2w2N3xKJFA/gq8Yx2wxbUze98CGFlI8jxMCjVPG0Gj6dbnF+V8BolFy45Watwse6uOGR4505Ipnh0zui69KFrahtA2+8CWV/MeGCyPlof9LPL7zURxlm65F+d6eH185sSlQQoNplpmmtojdt4vR3hzNbCXs8acZp3BtaPup3fCuEwNCFUDKSQ0Ecb6VIBNdjn827/bjanu8sqmq63NSalVlaOjQstTHmsFD2J7nne/kryAVqCU/xq7aMkKaFlzTbQZFmATN11612BQ2rr9f2WHMt62Rb2w3y0XcKrK9d2BEJOTDamluSbsjsCeOWBzzp00mQqaMU0Je63btQafZqnwICl/ZclNA7F12tihOvMaZ7WHHUAQkyGQh9bm7h+njWDphGLVoKwnL2xaj2LWClQgNskzvOPIsJ4J8BHHk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(39860400002)(396003)(346002)(136003)(376002)(366004)(451199015)(2906002)(478600001)(316002)(6486002)(26005)(6666004)(83380400001)(38100700002)(6512007)(6506007)(9686003)(186003)(66946007)(86362001)(44832011)(4744005)(5660300002)(8676002)(6916009)(8936002)(41300700001)(4326008)(66556008)(66476007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?uNx5h9qJcaS/4fHNPex1xmnrAlIRX5YunZXj14dcURG989b3pCq1TY6aMUA/?=
 =?us-ascii?Q?RYA2GoP1RJkiEjqNQfBlEKuGqDxXTxEfUEiV6Ru/9LhQu0i+m02aZLy+9OK4?=
 =?us-ascii?Q?df9jipglL5KBgqFQGFsb0ePLqdDRP9ltqCTJlmVgrV9c7gPsy7MN0cYazT4U?=
 =?us-ascii?Q?Red4RpRHjJt0aar6OX4Kjfn/f38vA/n3rG+1/fYu28cza1/RJxyuYtDQfuED?=
 =?us-ascii?Q?pqJJE+L2onLJAl7sGu3fbOxLrQCRotyF9gSlORAey6iDwt5mDIGTEkNv9wCm?=
 =?us-ascii?Q?G2UaGmTBvbGrQCVHdBg+wiQXFqmC4oZP/x9VdLDjkuPR9lz49BO1htfER8yr?=
 =?us-ascii?Q?6MVopKKZcqeTPzzNbj/2hcYkGTpI5go8nV3RmEVlTNshFdeP//GYKB1brACn?=
 =?us-ascii?Q?GUZS5V1hB6A+lZR9XxxliLVvJJgyhFxO7fSeeWvd5Deu+MNP5Rhm9VNjJB+L?=
 =?us-ascii?Q?NAPDizbRdaK47+4QLnkLzceIE/c/P6sS0oX1EiAFEkjicZlVBjIPjQXnUJef?=
 =?us-ascii?Q?1XUluwEnWZ68Ome0Hc6Ela1rJJxcv0JDXncUMUT0qRS2NRHiWWnLmo8d6R3t?=
 =?us-ascii?Q?VP7ZKioczgYHw+VN1etK8071mv9nl3J8cV4+R6749PZruBkNQtHV7wL+BfbC?=
 =?us-ascii?Q?r/u2dqWeGomV3JdNEB0PlCDrJDxGjiFDnYKIj5pzQTb5SlTot+EYadEsWfDc?=
 =?us-ascii?Q?vos84C/U/AJSM6FeQr+3WfXa5yrAagaYLnKHmRAuLEcs1748uLkf8I6YT97F?=
 =?us-ascii?Q?kKEdfpB0Y3ECVi+HoVu9SCmSl4a3zbW3aL0tWFcI6wQZ+RJEymxQj7NGhq2z?=
 =?us-ascii?Q?5YZBh3AowoKJIIbQ2voff8tcQhy3ySCw5BII2t2BbQmsrJHciHvW+VmV9Q3e?=
 =?us-ascii?Q?Iu1W+PaQG76zTN8bmU8YTZYfIyb+2rT2Ro/03rQBaqT6jmQiI3mktiBykQyR?=
 =?us-ascii?Q?Jhl1/OV9osXiggdtC3wigX3rjNYnNYIbVHzoqwSHz0bHnoaJnBJNTRurqqgj?=
 =?us-ascii?Q?mLm801mQHnD1LW0y64VV0TE4gu+Lm/1yQkqOsFZtsPHp5JmZxddF2EgXYnlR?=
 =?us-ascii?Q?0ZjnieDssflwTPtLcA+KjVWUThcd4awpNAJnUXPp8YwXQpjasXgt3AWoWlLp?=
 =?us-ascii?Q?iNYq+D3YVldY7J2V72D3GGU87ueTrNYqmSPKXB6um9rgeSWOpzklhGt/6HPg?=
 =?us-ascii?Q?BSBXnc7bthOMuKUon+Fv7AaOimbBtFTo2iwbL5/90vaR6TmMKpXp3eneDxgd?=
 =?us-ascii?Q?qNe8aarRpjHqoanrhoOPrfQo98bfSpmk553xCmeUZ80lCBCIJOGYMfVFVfh9?=
 =?us-ascii?Q?QZde++gnOVMdUEHhRKdLA/K8Q06vnvQT6ff9sWvp7ootvbdg0BDC57+FKmk0?=
 =?us-ascii?Q?pHepxTGck3wPfFJK3wMJtMhe9tXCedXtwXvRSloxo6G9/Gg0jR7iuErRmj42?=
 =?us-ascii?Q?nhIgO65H9YAOrwjvFoLLchOge527UTzbki/RSdHAkm4qgrLi4VVLz+yC3SKt?=
 =?us-ascii?Q?awy9NHPS0aSPKGQyJDDt/NdJygND/JjJsCVGGOlimIq9Nn9nbAYc3UHyAzGi?=
 =?us-ascii?Q?VBkTHvbjJGkIlpxBPMFABb2MlZ/leqoLAIfU189o?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: +75xd1GTHW7ox1ZTKkmdjVgvhAWd9RWj+vixDuEdQNCetz7HL6H4PF7EwAUbn8Z5wex0GVO/SGx4Jd+9m1TSv8FvDDlipbIDh8eTDRoxmfMStrUW4uiOnWT78Vhky+OVcgeyNTG8wrthLDVX/V4SliCwn47Zchy1cW0GonuADknM5KDqx/KFhILVkpHRhX7a2oDZ0/J1tq21erTjzLq3O8hEJ3QX7z1EriShJLqzDPtggiZP2QB4ezh8X8wkYhnzY/n8DDXnNb6xz7WatL/Crhp0jCdkDHV0xSVLxSpF+X/He0RZkNfaSOZ7iJwsF1g7bnmt+1nzFEGYif5okNw/W2aXWvaULTqQRFYRvMQwx1tInPGG7Sq66f8Tc5GGYuVvvRVa1lSbIpNKiNr1hxFtsO/1Sc1hKhJ53V1Hp86R9bgqULQDEPjN94341aYoRQ/ycaKyKdFm9m7ghpC7bfGuJhyq6BXlWHRKwz6I52HouRQ9/mSzbQYNVkSko/OudendwQlb/bUSts77I7ZapdwSJYGkFlvhBQPhI2SYiwna3KrDj4V4Prz8yuaRQj0iKoNH9NWvAvapn4oumYTveOGOnd61ZY0gDK2etw4td1sitUiES0Eqtes5OPtMPODKVMs7NFzcaxdV02B8jb76ywl8DZ4FUCijhjMhCOzofjN0nOGT88bP0TeMqL1iKsWg4rTYhDBZPA4GNZ+PfNir0Br55bKrLNKArGpi5AAir0qG0zkysWalmnooX5DZsr2MxVzRO1BoExcl2MYnmg68bGrpUnItqJMobat4hFlVcYjiR6sEKucruR9s4MDliy84xcveo8xbEryD7WCbG8rR7BVFBA==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 588f9063-5454-4b64-1a0a-08dad3d0cd18
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2022 19:18:17.5007 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OisHGRgrmC8Zwb3/ziXk9M7aA24bGR2SY9OMPEpbQ21yMTeNGL3aLx6nLXUPAka93jO0dDHu2MNnoxdWNq2eYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5356
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-01_14,2022-12-01_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0 phishscore=0
 mlxlogscore=943 mlxscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2210170000
 definitions=main-2212010148
X-Proofpoint-GUID: KZBKjxFm10QpVhnPBgpv_eqfPhL-h7oH
X-Proofpoint-ORIG-GUID: KZBKjxFm10QpVhnPBgpv_eqfPhL-h7oH
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 01 Dec 2022 20:49:24 -0000

On Wed, Nov 30, 2022 at 04:30:59PM +0800, t.feng wrote:
> In grub-completion.bash.in line 115:
>     local config_file=$(__grub_dir)/grub.cfg
>           ^---------^ SC2155 (warning)
>
> In grub-completion.bash.in line 126:
>     local grub_dir=$(__grub_dir)
>           ^------^ SC2155 (warning)

Please add at least one sentence of description to the commit message
why this patch is needed. Otherwise almost everybody has to take a look
at the link below what the warning means. Though link may stay as is...

> ref:https://github.com/koalaman/shellcheck/wiki/SC2155

Please drop "ref:" or replace it with "More: ". Same applies to the
other patches.

> Signed-off-by: "t.feng" <fengtao40@huawei.com>

Daniel

