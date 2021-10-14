Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mb5bI-0002aI-Ug
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 14:37:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34978)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mb5bH-0002Xv-GC
 for grub-devel@gnu.org; Thu, 14 Oct 2021 14:37:07 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:11896)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mb5bD-0003P2-9K
 for grub-devel@gnu.org; Thu, 14 Oct 2021 14:37:07 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19EITQJ7007407; 
 Thu, 14 Oct 2021 18:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=0O6su5iNnpqk/vNwRUyJ2lySMN0kz/lnx1mPG7V+Ei4=;
 b=eHrAGbnwoyQ/HlMd/6mXMv5Wre9bn58SQ1LBqaCZbJPeI9ghd29blj+/tH87SUsJQ0/P
 e9Byvxozo2VGx3REGVzjFxb3mRkpALWkdKFgU8jc7VWE1sZgFWK3IWVQhQo8KN8h36BX
 jkmsPRNsHA4YX6FFwfXX6CWL/7Mof8dDLGBKioURHvrspAOpR7ikq//BqHfVRs/VKaua
 VrarwMrKaOQLFpXCRK8M5YCpFO1ddn5B94qdDUPE1uyek3eZAcX1KUlqCmJ8YuCw5sxs
 FvdEyz9+Nc9jRrUITd+GwpOnZawBv6p2fWOEb3cnCNu+6viVly+qIByrFVrJlEYtkTze rA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bpfsymmd9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Oct 2021 18:37:00 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19EIYXkJ075334;
 Thu, 14 Oct 2021 18:37:00 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2106.outbound.protection.outlook.com [104.47.58.106])
 by aserp3030.oracle.com with ESMTP id 3bkyxvrc50-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 14 Oct 2021 18:36:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=XsllKRsg/g33kxugF7uWxPRW2TOmfu7dufmNFzqIeFsH64fMqLVn+13RZD5MGHw1IdfBYv9xRHQofGV3Kg5bz+69uJOFxq1gx010XipXM6grhY1UmCXE7V0+iiqhWEfRrIv0jXxaa44mgMdygz/FLBAYL046bK//mM6pImIVzm1BTncf4iyPgtxUClrz6aj7UADYnrHe/D7Iyqc+o5CLrcfsjVKQV4RcP49Ai/8WLNVhUCjgnRO0jSBFaloutMWNZUBr0L9oCJ1p4Wu+6/nkRtJh9PuCiNN3WREZwlzjpSvpb4i0JEjAHbUSRQJ1RlY5+74AUmeCxOfb7Zx4On4tiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0O6su5iNnpqk/vNwRUyJ2lySMN0kz/lnx1mPG7V+Ei4=;
 b=e8YCAGBZ7g3ZxwREpoFgi8JkJerpVPXB9E+5qIE+NHgKwXupQzFp0V9IDSJaQR9qvyerTWaKE4Q/9jeKvwTdZuK3s2a/krvztkJwZ1G37hemxGlbb+nzRzk8PFwH8tItvIw1RW97jbG2q0USeCp5/NwIPoMURvfVzpelGSmHlgDMcFTmWHrBO5swSnqf2lbrVsVfbRhzZhyAGBIEDMyxj8QxmBXFKgOI6BKNouO2kBRN+PpdAMoK5iMagOtf4gXp1VGv/UJADx8+aiXeyGBu82Msw6KvWjFwFwZ/5ryD9mOwFL5nh3G3A9gb8qIumJluqfkwZfvQkfBqjjpexn3iJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0O6su5iNnpqk/vNwRUyJ2lySMN0kz/lnx1mPG7V+Ei4=;
 b=qbFCrznwMIilamwqkvBim6TaKBl74Nh6Ur0LUEJHK2TPZsIi6fvk6DbDPcaFYi6mnkOc5cbz8fJ66JMiTG0VX5+Nkp7ydvRaHwKnD5ret8B6Qq8sNeYGLJ1EzKbRMyJ+I57lmKLlhKKmyniwnLzSBf7pinM2+BeM4jX8c4fYzL4=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR10MB1982.namprd10.prod.outlook.com (2603:10b6:300:10a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.25; Thu, 14 Oct
 2021 18:36:58 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4608.017; Thu, 14 Oct 2021
 18:36:58 +0000
Date: Thu, 14 Oct 2021 20:36:50 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] More test fixes
Message-ID: <20211014183650.ie7r2y2qykhtj333@tomti.i.net-space.pl>
References: <20211007210732.160226-1-development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211007210732.160226-1-development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM6P195CA0057.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:209:87::34) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6P195CA0057.EURP195.PROD.OUTLOOK.COM (2603:10a6:209:87::34) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4608.14 via Frontend Transport; Thu, 14 Oct 2021 18:36:56 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 47a46d79-4431-4ce3-0b52-08d98f419aa4
X-MS-TrafficTypeDiagnostic: MWHPR10MB1982:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <MWHPR10MB198246DA112B72EB7DC59D40E3B89@MWHPR10MB1982.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: KcQRfOjos0iJFTLXC+XPtSOGoT5jmoNUbLvqY04LfrNOalFnXEgbPVbkmUwZ5ptKgqo8Br/umPMzNeLycK0qvYsTwaPzQFNc+n4KAZwP6SRau5TlFeThAe87EByud3EZ5X17e/SQZ0185w36WqaoCgxwZszI+XIO304deGG1FUnGQRzW2xb7EEirNCpQAhGAai0d6lcYYbBs3qzeehoZfOGDDUteYme+k1Pf6aepH4wMKrUsFWXAtDhvQSq9ts9q0AolJ6+VdQAuQKdWK8vAuRY9zQgOGF+nhDoojWeFUm6TIoPQLYb3PXbiFKfObZXhHqA1vjzG0CjxmhLu6WU0VG8vPu3chZMvnN9Aqmy138USX4kF/J5xae5kHtVMO7uF052OfHwLI3Sw4x0kZ6ZCqsOcQf9IlpiyppVCVFUTMif8rg/e+v644rRUmIvGBzMLF5SJ3Sjm9Fu51Gv4YGTlDER724ipk7n0e/CmnrV3/UxRFuPtEnYYRrhA2SW0UVVLC8tc1f++m7CcXQZCBtom0vmYSloqNZQssCb6C5NhCubc4Tw+NEUrBrw1lOjzVMT9qSHOSSqG+oF6lj0Bl4DcilEr3amAs598rHHuY+axLQaykwqGQGvmlA8wvZuV/s4ik88V5vCSQuPZQAe8Sevw3ob2K34T5Ee4S5AuivfvrjukJ9cn4WR4vglcyml0OsCfyqqzbkbboL9kNkUwQNHYVw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(186003)(4744005)(86362001)(26005)(1076003)(316002)(55016002)(38350700002)(66946007)(508600001)(8676002)(38100700002)(8936002)(52116002)(9686003)(6916009)(44832011)(2906002)(66556008)(7696005)(6506007)(5660300002)(956004)(66476007)(6666004)(4326008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LfhyuOQimuYSXypLW/LOVvIBPx+tbE1sEG8Dz3l57Hi81sbNlOa9UwEKbcvI?=
 =?us-ascii?Q?rG2iZP/yg3mDM6mykifavG+zbTlbk545E6+ux0kKNsey/OXYntq3oEMC2Z/j?=
 =?us-ascii?Q?seGuu/X2I66lIrWSZLvHX9WngWiNToTug5wz2WAHa7/ugNxtswiH5i6Mdl6e?=
 =?us-ascii?Q?zptUVNG71Gk0PoaryOZzxhcNlwzWzEwQOWDa3SWFT8ejU2NwRj9k9CuBuzP7?=
 =?us-ascii?Q?ce3yhKi8W+yzXUUUylCI/EhjBlO3JSf0S9/bMDzteNG3pq4tdz7mzOVD+Tl6?=
 =?us-ascii?Q?8BsmS2cCVOy9PI9/hHEfhfOZeVrvXlQqCVOyMwPCGmSr8Zx5H63nlm9rolHp?=
 =?us-ascii?Q?h0elM3P5x0wf6ym7qDG+s4bC3kH1arWGE50E21DrzVIU9MvxToc0186obixy?=
 =?us-ascii?Q?6nGWSwqgsSfGdZ+2DTORT6y0tt7ZlY1nBTq/1GogNcXOeptAWoMq+wr74GmN?=
 =?us-ascii?Q?7pxrVnMNO2UBnAFYzGcsRiye/ayx9aLqt4CM6j6HBVmbkSfHLigfnpaol1iC?=
 =?us-ascii?Q?Gnu4SPJ2nzMBMUSwRQ3Fkkc6GrVkqYTF7euiO+ThVGqi66ikvKVchJE+1Nwt?=
 =?us-ascii?Q?SKzthcGHgoFAfaUkEBiIKxk9RH4MD+RVjzuqMspnQSq4BDPi3MV5XrRHMa6T?=
 =?us-ascii?Q?bezfSGDpULJhXFbLc9HFMSsWZ83rXHg4X7Y/sA2sN+oxXPQ1NT5k29dawR0R?=
 =?us-ascii?Q?4Jo1059iicguCoZGUGfsVc7xY8N2s7gJ3gFma4xWipu5X+Kyi/Sz58uCNe/3?=
 =?us-ascii?Q?kwr/e1oZFM51XmKvxMfoux6BRJtXf3LGh8FVUunZCSGpowc6wd/ELVnHSWLl?=
 =?us-ascii?Q?oTG3qN91WBSHZG0FKgoArSd1egEMSmMoJJUFFLYUwqeDDXfRr7nEIVeYJ/bL?=
 =?us-ascii?Q?xK+Ylkoyv3bvQ5lxDuRlvsUS7Oni54rhl5e2mqWnP7MLafVGBKdS4Zn2K+U7?=
 =?us-ascii?Q?JqABRv3IU4EgTaPg84DKyzYUZiU0Z5uas1IpTSzo3zkYR2lcVKZYDV/FE0lB?=
 =?us-ascii?Q?fUbkgYj8ChJyYOX1QJsNEZv5Ganzq76HADAJZllDehISSX1r4VeeSHipkP+B?=
 =?us-ascii?Q?QFgfeLRaW635pATTmp5EnpLjsHVo7kPsTlmTLcQXzg81b+CQpYR00kxEEiQb?=
 =?us-ascii?Q?RRD7HcZvZIa90PgzKoLHzJ64Yi4BDBgYC8O+urbTGl0wt6rIRmG+jqInVm+/?=
 =?us-ascii?Q?rmEcAd9MPM2tlsuTLjqPfb2viZkdFZIWbjZ5yQgiJkprXoIG0o5dcpY5erjj?=
 =?us-ascii?Q?19u9M+PoX1NWw5zOYOnbyVr4xoVKPOFdKdSddUyR6W3o3cRqepCSXDXfB0KN?=
 =?us-ascii?Q?wY8XazDNA8Bx7PYk54FhZNFo?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47a46d79-4431-4ce3-0b52-08d98f419aa4
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Oct 2021 18:36:58.2292 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pd8KkkpOmKZl61s3h0QyIBgvUG1DDAoIjkDYG7foX1SEcpC6gnlJ4zdLAtCPlL2wpOcllniAAy3+r+H+dkQ/PA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1982
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10137
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 adultscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2109230001
 definitions=main-2110140104
X-Proofpoint-ORIG-GUID: HqtWKwSLT87e57eFV3TZPXv49KCn_Yo3
X-Proofpoint-GUID: HqtWKwSLT87e57eFV3TZPXv49KCn_Yo3
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_BL=0.001,
 RCVD_IN_MSPIKE_L3=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 14 Oct 2021 18:37:07 -0000

Hey,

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

I have pushed, I suppose, all your test patches except PowerPC one and
two mentioned above. Those two does not apply on top of the other test
patches. May I ask you to rebase them on latest master?

Daniel

