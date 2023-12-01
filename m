Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0817DC4167B
	for <grub-devel@archiver.kernel.org>; Fri,  1 Dec 2023 17:06:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r96y9-0007xn-6W; Fri, 01 Dec 2023 12:06:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r96y7-0007xd-Nw
 for grub-devel@gnu.org; Fri, 01 Dec 2023 12:06:23 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1r96y6-0002us-3k
 for grub-devel@gnu.org; Fri, 01 Dec 2023 12:06:23 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3B1GiB2v015449; Fri, 1 Dec 2023 17:06:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=Laf5/GU1fAjOyLKPdoctYJ/jkT3CoT17Vgb9ZRsyR3I=;
 b=WUbQtjYAqrOautkpQc7AgAv7ISH/MJOvUS5CwL/TUWqRl4LFvDz3P4MewEkehdw5rNSK
 WtCJkpD6o04lXhY1AMZR6gFXsbC+8aKv0E2i7zv9+e4spreNJnHxNI+t2FUUxewa38Jx
 f9rClrfIoKuN2DYGXD8MyFA4E1goUtLY/2ZqWKRabpvmeUWr8kkCe+nUQmjf7R1XWW3e
 0fZj1c+ALwYVr0teZ1kyAWaoXb0i2FSFy+LVo3tD9inFOysZMSUX6zRQngluofcyJMvC
 k2H0gN8072rtAscw6r0SgxH7YylubvTaV6MtgCYRqwt6//h55l1dFyCTX8Y+derRcpdR GA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3uqhq90cec-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 01 Dec 2023 17:06:13 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3B1FkQC5027254; Fri, 1 Dec 2023 17:06:13 GMT
Received: from nam02-dm3-obe.outbound.protection.outlook.com
 (mail-dm3nam02lp2040.outbound.protection.outlook.com [104.47.56.40])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3uk7cc3mfy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 01 Dec 2023 17:06:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=drSAqAC6GEq/pM6FXkNNDU/GPxL9apnoTqYxJtK9XbJTowQQJigxhO5T05WMB3ggXcLj5IAuFOTvNDUqX1zwcswEsewn2k+fZE3KnuTENhMeqBSz22frH/7RpScyLxA/Ewd0TkiAuP10uSFOepVU8vGlT+iDjuFzV9NpxUmuxq+E+mL1i8qnUD6JP3RCVIviwFv3tIQ86BZmWkyhjxA4b9ydfv3vaEM4aYpNCu1vY3aOwonxRnVUqAVLLtBlEmBjdVY6vdmgzp7G/i7BPgOQdrHFzljBHzriLdR5gMIKUe6WgYGpuohL0LIRfl1LEH0beV4G5ao8jvWMM5nMblTSgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Laf5/GU1fAjOyLKPdoctYJ/jkT3CoT17Vgb9ZRsyR3I=;
 b=oQeAbHacF0jXQz5AiU1V/lJFmRouUnJSlz6+9Qxp9QdDbv0brPM+3k67G4PIgip6ubkRy5oS9f7NTUrs3gHC44VxGnLL6CN0LLyeI1riQXny2pHYZOEmVy9Z3peYkfxWIOekMhcQJ5LL3r/XdmRX7/+EKdT8vzr5MWpr+cOtzNotWNfL9FXSiFgV3ydxNkiPX1ltMRxQ7K15OVAP8Vtu/VonGlJHCpwGYcUMIZdR+i2ZjXSqanftBpZIqQfg5R0jB4NfGALFewL0cUaGyspXTCRXUsoB1Ov0ZY6A8AXDdt9744TY7e4MZLReN1HDyqGP5npdwcTWCu58dXpUKUla1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Laf5/GU1fAjOyLKPdoctYJ/jkT3CoT17Vgb9ZRsyR3I=;
 b=dAMROgDiojNFduN33Kv/C07hmI/uRZgLrYhn8i6n3DMHonC7u5k9ciYdCNSXixWUAY/kv5UGcfP0Jp+4s7KLX0Mig4Cc/nEGz7sN9jkwu7oZhM7oR5wQmjonyVs8CYHSxMbp6zZnDhtJN7nOBf79AnXwDteGuMKNTA7gOrhUwyM=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by SA1PR10MB7854.namprd10.prod.outlook.com (2603:10b6:806:3a3::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7046.29; Fri, 1 Dec
 2023 17:06:10 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::ea30:cfc5:4d6f:8f0f%5]) with mapi id 15.20.7046.028; Fri, 1 Dec 2023
 17:06:10 +0000
Date: Fri, 1 Dec 2023 18:06:04 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: grub-devel@gnu.org, alec.r.brown@oracle.com, amakhalov@vmware.com,
 arvidjaar@gmail.com, chris.coulson@canonical.com,
 development@efficientek.com, dja@axtens.net, git@xen0n.name,
 jag.raman@oracle.com, jan.setjeeilers@oracle.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com, mbenatto@redhat.com,
 pfsmorigo@canonical.com, phcoder@gmail.com, pjones@redhat.com,
 ps@pks.im, ross.philipson@oracle.com
Subject: Re: GRUB Coverity x86_64/EFI and ARM64/EFI runs - 0 outstanding
 defects
Message-ID: <ZWoSfHBGKyJkzTtE@tomti.i.net-space.pl>
References: <ZWYcc6RJ8GbmngAb@tomti.i.net-space.pl> <m2wmu1zror.fsf@oracle.com>
Content-Disposition: inline
In-Reply-To: <m2wmu1zror.fsf@oracle.com>
X-ClientProxiedBy: WA2P291CA0038.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::8) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|SA1PR10MB7854:EE_
X-MS-Office365-Filtering-Correlation-Id: 436d6ce0-d38a-4e88-1880-08dbf28fd11b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 63TFMCeyUWO+UUzza9TgiTV3PTsOgLcvG7Lvw2roAsEcCOmp8CcBqZ7tAdqdhZw6bVy/l1QsS9NBm/uGcN5g8DcBnfgwB2qup/bq/yjFvwthMswXYEdRZhS14moQ2yB67OBlHEw0AA+dX5lTJBGcYBdHzjhz8x+tIoXLdYmtiWH5FmAgLP6tExuJJRk5Cdi9SKWvH9vOG5vVMCZ/L8ZNwzNiB5vthFaU58FL9fhOJN/PiALfllXg+l3MtAP4sdMCxHDbk8E4cbhsTmuIZ4pg4Ql9mkfJiuQQChIti8iZfRafsJ87K7KVlXfGJB+vRj4Tbh12e9vR99dPlOVKE7IHakjFOgJTql8tMybJlJ4ZmhrBMD7Mxblgrskow60ivAUwumj53XOuK3cnpk6VLauBz1upo5PqprNMXC1uVgF0CT/NcACmrlcjI4oEQxFnIPRf7C350OTd3FjA0jqXDXLduq1VWGynJfiLRzDc9RFdDnqiABaEAyzDj+hg9+13hnlSBNyaBmQ2Iz0qWutHDPi1oAUFeOrdB6TDWH6NxdO9zq/ngbZ9cMOTwC/ZyL1v74Ng
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(39860400002)(376002)(136003)(346002)(396003)(230922051799003)(186009)(64100799003)(451199024)(1800799012)(6636002)(66946007)(66556008)(66476007)(478600001)(6666004)(6486002)(6506007)(83380400001)(6862004)(8936002)(8676002)(4326008)(316002)(9686003)(26005)(6512007)(107886003)(7416002)(4744005)(5660300002)(41300700001)(2906002)(86362001)(44832011)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2h+flxkqtKLMdxwHnm7fgEX61P0VNHK6AQJTYMrR26OZBTSAiHConsFCPzrB?=
 =?us-ascii?Q?pKn16dw7FCTEk6nQsQKjN0KT52Cm3eP/xTBKC8WG6uXsPkGZh28SGy4Cmqmk?=
 =?us-ascii?Q?noPZ8+pJBogJJhdDIrUCREOYDspSOSB9UTLwPf8qYS7jUJSE1wGXzfjM7+rT?=
 =?us-ascii?Q?YW/5IiPI5v+iTS0sEaZVlbM0Lb1RGWhnf1eOzBSmFtLSXvr7shLI+5CYZT4W?=
 =?us-ascii?Q?bK1FaLJx3Tr/QpLYGQuyvGIdh9Lf6G6+Iu1h3oN4321WlQtmR46MF5Lquda8?=
 =?us-ascii?Q?8Le7tjEAJOGgvbWta+/7LIgEGfRzNnLLWVoT40KbrTNRur4HH1rg8IYtlFWK?=
 =?us-ascii?Q?zudfkHZDWUD5O+98SDLR0RqVv8Gxh2iEeD4YdB94OVEeknwo/tSie+taLQA1?=
 =?us-ascii?Q?dPSVvYuLlY8wKbJggS0+8hb7NeZLocg/k0jPWk5x/pyZNEGrKSq1duhu+7c5?=
 =?us-ascii?Q?KIs9L/X6041erTZWpP5gl89q+q0ELwXim73f7AxID0lyEtVVKx1Bs+P+tIEG?=
 =?us-ascii?Q?gdQcJfVoqOB8G7Vpn7qxwjSduAthRI3Rn44bIjRYT/k31e4kjNzRzaHz2rXm?=
 =?us-ascii?Q?DDLlfgnauu6JlOvVISTAJ7TWsDcLeO/xzDtHHWGpKKHSJZ2nFcZWkzE/sGAJ?=
 =?us-ascii?Q?SvExpieuHvijp1eUHn8qQqkd8Jo895LoQlKSgIFNBy5EM7EVbqSpSpM9Kvl6?=
 =?us-ascii?Q?Cx9MaatAfczNlYTM9lwdD70QUan5YEHORlDuoimkTXjLy2YI64fFDi3tCbWN?=
 =?us-ascii?Q?UkuE2q3iaWG176AC2/crkaCLqtFXF9NONGoFevQBoRcUDEN3CpGIO44DvNE8?=
 =?us-ascii?Q?jLBM+RDoIrd+CiKKqEr5MHeKUQHIadpcCzkwmiN0JGuNo4xailUSxzQYWqRM?=
 =?us-ascii?Q?/A5G448L47eu7groI/ntfusjtrWfMIGWmF5ygqhcFKBNphy5TzsxOZ3KDjZO?=
 =?us-ascii?Q?7+0khSwGZ52DG6OLAKuZDuV0Q6DZK5dFfsexkRe8Q8v711cXp1/I1WRfJ1Mq?=
 =?us-ascii?Q?mpC4bFTnBVdTh3c23nhULIsGtpH3Y1iYQNRWrjHVP4PNOgDoDK3CvNgMjsQk?=
 =?us-ascii?Q?8P2Hr/5OlC4foZeZM5ZfRGOJpT2Qv5uivafaN607Kk8b01++Zgg2bPCRSknl?=
 =?us-ascii?Q?d7U8ljSHtNdcs37qnKgeZWIJJaW/m7zuqARx1FTJ+o96LOJ1H0ppeQHTjyNR?=
 =?us-ascii?Q?Q0yOSzB9ra5s4eCQZ6hWV0skVfZy4X4FSU5dNdkMMHTTDSWpsEIB+AKj+Fjb?=
 =?us-ascii?Q?JWlNIY7b3DhQemeJhQWw2tzA4pF2A9KwxtylulmlBq4RAwyvEReSabqgs9Ll?=
 =?us-ascii?Q?fh2Z/AqYGABG4IB2XpW3rJOdA9R/7TXRwSRuGc2kXSWjUZSG58OiubUR5ji2?=
 =?us-ascii?Q?uHsMJrbjfMpcQPGTL4S0DvXzS8ijovtgWCH5DuRnRWIlsJvc6kCB3SvmtO06?=
 =?us-ascii?Q?xp2vIZ+N0Do4RQzzuSUA4RZdFytF/qnxyiviDM4Y7bZvQzwBDOa/05jWeyyV?=
 =?us-ascii?Q?znZlgZ31ozHtTbje30a1DAMGpcRB6ZDZMZw3+9hkrYl0LdsUoMwUWU+mXW/Q?=
 =?us-ascii?Q?r5cTZIENwm5Ch2Dag52QU0Ka7tLjE/5u5wmb02oP?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: =?us-ascii?Q?TfPud/ZCkKBG1TtoAqUUJrKy4Y2L5Xuzj2bzvcNsjM8ngStsEHAJtQL0qY8h?=
 =?us-ascii?Q?rxC886HpCrN2dldJynSq3Q9HgfZL31r0DmVFhU9C+9npX4Rg+/AcaWcxtH0I?=
 =?us-ascii?Q?YtLJ9v+Ay2KBqxBFUA/Ua5RD17Z6x2YeChjefV2xKkLetJAw+aJap/MHGMfm?=
 =?us-ascii?Q?6LfkZl1/xJgRf65EMdZz1eYktP3nvcylA7vHJ1Cj6Qj1yrps0wwG3PO5fWJ3?=
 =?us-ascii?Q?f37FJv4LnM9l4o2lHtP/DsQdWztPvDRPUlUl2G5bv525mw/OBFefsOLXrcvv?=
 =?us-ascii?Q?i/GpkEWJc3eaHud1dXzI9WOlsblIR0fssYrECEtz7FmMk0sgovy9S7qWChZ8?=
 =?us-ascii?Q?5s3mJiFGdy8l/CD3yPd5N4Mf2pnfYL77lpro78VGsGRHoj0AVK2tzX/uzpfq?=
 =?us-ascii?Q?PfhglT/ivf+pv7mNoOAYBPTRaRpi50SPDMNI5TQVPh0mEyDY7gp6+/T4KtNP?=
 =?us-ascii?Q?mcvgsfIF6fQHtkqjEiwhgX2KYiZI2w/qFMZrYBiuwNm0p3aU4Pt0pOTJl9F/?=
 =?us-ascii?Q?KbX76aksT+v+0iod/oxDWYeEC78MGdcGzgvcPJQtrOMJrrxnRX8RSC1rm+xj?=
 =?us-ascii?Q?fT77IETHquKEHVkjZeBw8iVZUbDddirS32hINf+lF4A446OoX7ceqcfi9Arv?=
 =?us-ascii?Q?qZ13Lbo4vRF2Hj+7q2ZpLlpZ8s+F3mBs1A200IhNr4l1gfzcPufFhR3idrxA?=
 =?us-ascii?Q?cB0ZBl0aOmoP+Ix99nedMUsEWZkA1ahoErDlyqUTEjw8SMzWm49h5vcEuJaw?=
 =?us-ascii?Q?iwWIJjy+vXvDnJ55zpwGOAw1GqCzG/kB0la/O+BTA/d98GVhVwDoLzTdjRcR?=
 =?us-ascii?Q?pczmTFXsVm/FXhX1YFHX8cedkHyNBf7b0hLjatLhLiL3cL28jgTVPXgtRjL4?=
 =?us-ascii?Q?HHLQRZ7odIfFI2ntaQ5bgherIByXFEz5pYQkao8+rE9DudOps+lZzDwZNc1f?=
 =?us-ascii?Q?mAn7gkuQqlDXqoLAaQJG82ZerwJU0mqig4ICk1D08Q0=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 436d6ce0-d38a-4e88-1880-08dbf28fd11b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2023 17:06:10.6856 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fmfq68JMX7d62MmyEIAOQZ1cBvlZZLAydJlgKZ7WTpeTZSduH3WnJFTz46VWzhyAuhK5QBrYUQeMctxWlXDI1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7854
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-01_15,2023-11-30_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 mlxlogscore=880
 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311060000
 definitions=main-2312010115
X-Proofpoint-GUID: nD7HGXKPPtkKe4_E6nhu3sA2BmLKWpXh
X-Proofpoint-ORIG-GUID: nD7HGXKPPtkKe4_E6nhu3sA2BmLKWpXh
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBOb3YgMjgsIDIwMjMgYXQgMDU6NTc6NDBQTSArMDAwMCwgRGFycmVuIEtlbm55IHdy
b3RlOgo+Cj4gSGkgRGFuaWVsLAo+Cj4gR3JlYXQgdG8ga25vdyB0aGUgdGFyZ2V0IHdhcyByZWFj
aGVkLgo+Cj4gVGhlIGxhc3Qgc2V0IG9mIGlzc3VlcyBzZWVtZWQgdG8gYmUgYSByZWFsIGNoYWxs
ZW5nZS4KPgo+IFlvdSBzZXQgYSBoaWdoIGJhciBhcyBhIG1haW50YWluZXIsIGVuY291cmFnaW5n
IGV2ZXJ5b25lIHRvd2FyZHMgYQo+IHJlc29sdXRpb24gYW5kIG1ha2luZyBHUlVCIGFsbCB0aGUg
YmV0dGVyIGZvciBpdC4KPgo+IFdlbGwgZG9uZSBhbGwhCgpUaGFuayB5b3UhCgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
