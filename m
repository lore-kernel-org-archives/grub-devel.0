Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 497DAC36008
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 16:15:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txTPf-0002AK-E1; Wed, 26 Mar 2025 12:15:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txTPd-0002A0-Nq
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:15:29 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1txTPb-0002fK-0S
 for grub-devel@gnu.org; Wed, 26 Mar 2025 12:15:29 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52QEg4xq000905;
 Wed, 26 Mar 2025 16:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=GFrxdBzzTvd8eicut4
 QiwKFaEv+I8EMAtZM+zDARJAo=; b=meCaAaHsjSVfupggETteQjbVXzZ0jaOmek
 mpZq7JFVcnGMO8rofK4lhbEkSsQm363ijv4F/e0MdI9WdC4nhXn3An62lsVlObXd
 0VOIrbL2YqiD6mLG3ixE0dcOatqdnMHw6ZGo2GMbPqQFn01rCdtLYts+or0+Kc7K
 zpyhbMxS1tFuBb6elnMAQvV4LCRtHiTw7JmU2D9gctkHvfcvLUxeKhRzDsVJxwNy
 1Gd+psQu1B4meMI//caFExJ5tGW3UPYixO4Kaf4IEdyI2C9XsLxi29WW6C7hBMon
 8nLWAaiH6wSuR5e68HfsOqxvCuBbvkeXcQh/a7CJjtoP00i1HKPw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hn5m9x95-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 16:14:45 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52QFORD5008191; Wed, 26 Mar 2025 16:14:43 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj6vudxv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 26 Mar 2025 16:14:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HcqzzjLB6QlaOHp32rCK4uEg8P0vsRGX/Rn5/ytW3SP3Du662mU6C35n1LpVyjrKfIbgu5lpGcr9NqSxmS5cVY4kHrVv8jkmjqOgMGNX5cV92c6lixM2MPxoNKLzcZw2v5NMvq0hx6ZEs19nvyjgii7/UbEH9H0HCIiJeJQb+NqInEbu4xqE+mF600zoqCEmKji9TXPVQTpQVQn2rH8ydyfKCczCnWZ9wtXMOLucmVkT6C73VxwS8R2fKnLPIih4YxvazC+wnG7bqAXHSYP12cZ/ct+ot003t1RPxDxqNNcbQck7cIsWwNGo6I9EvW2AaJvnaghUrN5HasraOpxf5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GFrxdBzzTvd8eicut4QiwKFaEv+I8EMAtZM+zDARJAo=;
 b=bBo50veNPfaK0lREzATJyrYRMMPFIh6kgF8uCpGoX+mnS8W9lHSfgk5Eeg8uDIjXcqQDsaYW0yE7w6CwUfgweYpkWXtyKKrr1+V2630GUhW84NTbJIkHbKI/2lotGqc7reSgiV9eVPkMPfvy+7fWdm2ppJdvGAgOvcDyPtlBRB/sXsC4qjcxLlvGPIrvLaRQ91xnDD73JDDV50bOdUz+FGjTYfjKSHCkQlHGXhgsMBiWvB9EHjJnKxc4ylYWrkhN0/XQZuzWF17guoNWMF/yD2yvx16OVkhE+Ow+gQsk0jMMB1fLPJKNT6DkNyIuKh4lnhohm4yU5j+AhOUjK2elKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GFrxdBzzTvd8eicut4QiwKFaEv+I8EMAtZM+zDARJAo=;
 b=R6VTZWFHvi+AGhVE3YVx2UrC8DSEmjR991ysf2tofL5r4RYBbXpe+yneBqgkPWckIdBsXcLbRK4XSAdO9in89gFAepLbrxBOZRVsEPZWTqVN6cotBdupt2+iT/bJak8C6fvIzBS1VkIPoUbgQ9w/6fZjEIXB4Mh+d0STjRguBZY=
Received: from SJ0PR10MB4607.namprd10.prod.outlook.com (2603:10b6:a03:2dc::16)
 by SJ5PPF831D4660D.namprd10.prod.outlook.com
 (2603:10b6:a0f:fc02::7af) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.43; Wed, 26 Mar
 2025 16:14:41 +0000
Received: from SJ0PR10MB4607.namprd10.prod.outlook.com
 ([fe80::5292:e8fc:8ded:6a4b]) by SJ0PR10MB4607.namprd10.prod.outlook.com
 ([fe80::5292:e8fc:8ded:6a4b%3]) with mapi id 15.20.8534.043; Wed, 26 Mar 2025
 16:14:41 +0000
Date: Wed, 26 Mar 2025 17:14:34 +0100
To: Gary Lin <glin@suse.com>
Subject: Re: [PATCH v4 07/12] util/grub-protect: Support NV index mode
Message-ID: <Z+Qn6sug2hYh3gIH@tomti.i.net-space.pl>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-8-glin@suse.com>
Content-Disposition: inline
In-Reply-To: <20250321075908.10523-8-glin@suse.com>
X-ClientProxiedBy: FR4P281CA0012.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c8::20) To SJ0PR10MB4607.namprd10.prod.outlook.com
 (2603:10b6:a03:2dc::16)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR10MB4607:EE_|SJ5PPF831D4660D:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e9bca1e-601b-47b6-2f64-08dd6c81503e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?XAcf6ewykodZLv+r+dxihPNIiGya5KaIfFIwOg555jntPRP2dLhZB2PLIZO7?=
 =?us-ascii?Q?RTZQOLdSLYx9FYx4mT+wwr1cNjOkOHsDRbty+rwYA+DmvvxGSlUmesyla9iy?=
 =?us-ascii?Q?bus3pNLp9oOKMeLso+n4KfOF5G3vuy4PxJ5Kdng49aRVsGRs6cPVE8kGRpGx?=
 =?us-ascii?Q?BUc97P+wSDkM+OQqOLdvKOAGmss3fIV8wO7YTeIuWtC9tecPOQHBowPC5VMI?=
 =?us-ascii?Q?33rDXKwG8HgN+0UkxLztzCveUzDSuL6KaBO3bdmrNzn3+JKkMWdFRs38CUDm?=
 =?us-ascii?Q?Io+U6c2n8oyP7eR9FbrvUAOZVpWsIKJcbguVlQegUhC61sIu7+QripBjUZpc?=
 =?us-ascii?Q?s+spX5y2TICgujx9pNxJRqV5LxllnVb25nWzt+MZGHZyFkkpWMb4r2pMx87v?=
 =?us-ascii?Q?28qwhGoyuw1sPn1zB6e7/ggOK6mAEx3fuIawu90B896khKLr21mtThTURNcF?=
 =?us-ascii?Q?X2zLPo1+KVAZH+3hyinw//qPo7Pj/BUYonhrCjV6DfpFKweJ6sbRWKLgAcjj?=
 =?us-ascii?Q?ngx2YOG2TmwcLFhM/UqwTvrNSyr4goDqqW4VcM3aYCa4ypPUyuQzIqoSvyxx?=
 =?us-ascii?Q?OkSEunPFeLNE6tQ3ILl5guE6WHI4Rop0MrplcSFFc1+n8pQ3tjOP6K7OXQTz?=
 =?us-ascii?Q?FACGZX42KM7YAH2EuXKM+voJyBbs57aq7Wyt2rP3pibtUvcwLidhO8Ea5Eut?=
 =?us-ascii?Q?muCvO5XDSnO0np5aSc8urT5+nCHdEdqtvpZuFekr+dH6ZPD0YKOOYI8Q6xlj?=
 =?us-ascii?Q?ftZQRGNbs9gMG5NirOQW+unCeFFeeKsWhzWgwuDBFdXr7d7Lw0hvQ6PfahRT?=
 =?us-ascii?Q?j4DrW8fgQGKBhKamIs+2iXr07ByUr1HAElQ3W6H46qam1MuqbVfW8AIltd2o?=
 =?us-ascii?Q?E5DC/a2rcqUeSSwGeZVR2GQGKoqCv1+0kN+fFWGUsesRmppVQoyS3DLZrUgG?=
 =?us-ascii?Q?65KNr+juy+KmOOI4vmLKW5YBJQkqhPsmqYH1tjoD+0Vz0IuShh2TuavGnJen?=
 =?us-ascii?Q?PWj8vzHkv3ipB489eE8uSgdhyC1BlindLilFUsR39W6OxXmNIFjdWXMp4Aa7?=
 =?us-ascii?Q?Zy2dIMU64nQGd1IFq2xhrHfdQKD6gBnAL7Cmyzmm201F5/Gnk/jrc6b4k4ce?=
 =?us-ascii?Q?PwxfVHOhKsub1TqMHNbD+RVartdeUcBq0a+UmhhhS6DhFWHtYSv6PziHtRER?=
 =?us-ascii?Q?anxYp0KaKRd+E0EvmsbMjnfd3v1dCsDJIKz/onnC7dz+8TWPNC7kWAB/XzqD?=
 =?us-ascii?Q?1+8JHWF+LbCp//MV5/Zae49cHQGUnticWQR0ZzB/LBdiWxzVK6gDczd1U6+L?=
 =?us-ascii?Q?xRr2g3/eFTcjpGfw69dZyRqUVEANl3CkQFDgr/OAgjMKmv8fGIwHYsmJuFN8?=
 =?us-ascii?Q?V9eog8hv9pkY50YRbv4+bFPjaKacTU3O1gA5fIAu5CuojNqQl3JTECbSPdI/?=
 =?us-ascii?Q?HtvR/+HNv6o=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR10MB4607.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9H8fHc00TJYIfH3OQ4zz1ln+i/jSOx1ibdH4azw5wb1wLxYZcPs3VPgO31wS?=
 =?us-ascii?Q?86RxizRhST7qrkUQ2W/mNgZ1K7qS8zSh/h+zsv9BmMX50oIv8UBBf6Vw0Fua?=
 =?us-ascii?Q?7jl36U1U3Qdx33NETDUS8DmKqsQoxTDKx/xLb73J+80IX1ZbnMYOF9aZGEIn?=
 =?us-ascii?Q?MHxOFpW1AHuOSyBpzOXvAbw88fD/HaVKCrWALHpgWQdqZRUohJXLRCgwM5AS?=
 =?us-ascii?Q?EGIZFiblPAlbo0MJvpkDtGLNe4O+Lvc2cPr7EbH1gTB8bjN96nlyPEdPiygN?=
 =?us-ascii?Q?iKrpAJoWuJXdGHFWqInVx1g18Bluo9JBttZ0Kz/KBpcti6BktdSYfXlaOP4q?=
 =?us-ascii?Q?gClzQKEWtAh4wA2VO2tYoziad1QV93sPKRSIab4CGmMt10NYT1GDR9W2Nr9e?=
 =?us-ascii?Q?nFcjNOvo5J4R0bHo4TiYxyrKUfW7kIBAHmQMJBAGqNfbVN3ZGDXOGR0sW5xC?=
 =?us-ascii?Q?J6wSeJe6MPuvcYvULwaNism11NRc4UK9UjEw19xDLxykzqTthFYokuf0S4Ft?=
 =?us-ascii?Q?Tp2/6SY1aO2fhmJxm87BnxFsqAyKpvhMPb2J4JKhMgSLgehBWs1aAAWh2/U8?=
 =?us-ascii?Q?9WgQ0MQFCnDLAcmy5ht/FEje+rfX1izpME4arh/uxQiAp4UHxjqpun2uzsrc?=
 =?us-ascii?Q?JZVMQXAyQMh+Pi30jdGoqkd19AVN+RNVCWZhMJ/1AdZh13SLh/P5JK8+1sQO?=
 =?us-ascii?Q?6QPGY1QDCnzX7EGrT5O2gjItR+1PSDFHpH4D3P7vsgnFr3O794Z7vbK4iGtE?=
 =?us-ascii?Q?jRoy6n4sW4Eo2srLiOok+olzHhvz0fOxWvR2cF9nVjoYlNwpb5Th92x8EKIU?=
 =?us-ascii?Q?Jph0YJNP49Srkovidya9s2O9V9py7jK9/pQNbgI4tTllqsR3V5KIaLjEu8yc?=
 =?us-ascii?Q?arDO+kTDKJkJAGCJ7vfTRGGkKI+gaKgP4IBlx3QUKGFUldM0rEsPn5iQcKsQ?=
 =?us-ascii?Q?PJoT5XFulxabEqiyuKp3lo2q1MtqcE8uaB0r5ACgnOaNvTr3mF7LMo5Js6K6?=
 =?us-ascii?Q?KZOjS+7TChVJ/iZNbKs8eRBWSKcAHN5rZG++jMP+Xk6aJyYVgHa/B8YpC5c+?=
 =?us-ascii?Q?Cqsw3yyU9tLrF5ZXXXhaxew7utL1bthcco/mAxcBlW1JlC4IXXaRVd1Ax2+P?=
 =?us-ascii?Q?md/IEDD2eaUP9BapVNUkZD3zlgg3BTBxuUbzd6Gj01ubIGznIPfU9lXzXIAM?=
 =?us-ascii?Q?5okxGaoEOTkO/+zLn+8A877Vq2Y8UXAfH7n8IzdUAUBumRM6vqIWBMywJjq1?=
 =?us-ascii?Q?VjkGgPp1NBFOTS71Ej0pgueSBTRjjcs964pUTlVUFBszhLW5DQTExQczdEnE?=
 =?us-ascii?Q?GFW/jFzG0tIXKsXR5XkkMPTv835YAcfnmPI3JLqvaLlRYtWOK/O/P/OaD1aH?=
 =?us-ascii?Q?RFzdnHZYb43oHpng3XPTHIFXR+3szj79hSvpY/Z/NB+93KLcFZsxPi+p1RLn?=
 =?us-ascii?Q?zBHNGB4PObia6/2Aj4jXdcFBKh4r2xoXuKVa8Io2P4GFVkyRalTE5C9EcqhP?=
 =?us-ascii?Q?hUUWZk8o6EGlJAoNkrAE4nZHJNpmeUW7UVrHmKj0nTzkrZ4AFJneadoHUbR8?=
 =?us-ascii?Q?Ybi0kMOIsHb4DdZw5ZaK0X1Vj6fOH+hS/ioOW8yr?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: uMS9lCJC13KJZBnHYxCxCk2J/mtL1zfn/Q6+BTDI46dXsmauiEEQbYscRJyNvogz7CnYA5d/4t1iGPncdaQZSG8Vh0sKXIKP+XELgzX0ztUdIz7il8zsumY8UopQdGsC1TIN0pgPlNt2kLktDvTGZxZpXIXPhB6zJjHbln5I1LgI3Ify0jp764CubKu8MlcK1O700taqBMt4u/VppZjmbjuTT2R8ES6tkvVs5/nBd/VKqFacwSUBR3ATD0rGSkJv4/+pMYGcpPyxJXz0gx7hnH3yDCTW3O4V3zHehqStxmJFAl4EMO8eMa6b8MUs7Jcn3DGnXWWcNp4pDTLFJWZOfnh+kVGcPVF8AZaUmQWOwMxd35J12FOhyeTSdJrpCkulaBwVvkmeiQviUBOcWUnD4HtAONruKJm5w6x9q3Sa+qHVFrTOIRMsp0dbEr2Udq0rahx1opsrlrif98iCygJq9PzETFpXBP5wSzOnjXx6wG7/mEYyuHO1WlByM9h3ELi56PbjzFApRG/gDXLD6UZTHAAfu5P4nx7RpKMWJBvmzgtX6XblNeWUdTm6rIQOrteK8Yci119ssXBdk1MXpwDDs6yCKj8Ouzbj+RttUtzpXPw=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e9bca1e-601b-47b6-2f64-08dd6c81503e
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR10MB4607.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Mar 2025 16:14:41.2132 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NeZu/IweqZLOy2MpIauPrjeJBvNaURcYBSAaN/jCzWFZVAco7ZywewXHDdps9Nm5gVb5UkODxs0XWMzKHxiBTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF831D4660D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-26_08,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 mlxlogscore=999 adultscore=0
 phishscore=0 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503260099
X-Proofpoint-GUID: U_cnh1qudpGylEfIjw_5bhIhMC_x9aCy
X-Proofpoint-ORIG-GUID: U_cnh1qudpGylEfIjw_5bhIhMC_x9aCy
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com, Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBNYXIgMjEsIDIwMjUgYXQgMDM6NTk6MDNQTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gVGhpcyBjb21taXQgaW1wbGVtZW50cyB0aGUgbWlzc2luZyBOViBpbmRleCBtb2RlIHN1cHBv
cnQgaW4KPiAnZ3J1Yi1wcm90ZWN0Jy4gTlYgaW5kZXggbW9kZSBzdG9yZXMgdGhlIHNlYWxlZCBr
ZXkgaW4gdGhlIFRQTQo+IG5vbi12b2xhdGlsZSBtZW1vcnkgKE5WUkFNKSBpbnN0ZWFkIG9mIGEg
ZmlsZS4gVGhlcmUgYXJlIHR3byBzdXBwb3J0ZWQKPiB0eXBlcyBvZiBUUE0gaGFuZGxlcy4KPgo+
IDEuIFBlcnNpc3RlbnQgaGFuZGxlICgweDgxMDAwMDAwfjB4ODFGRkZGRkYpCj4gICAgT25seSB0
aGUgcmF3IGZvcm1hdCBpcyBzdXBwb3J0ZWQgZHVlIHRvIHRoZSBsaW1pdGF0aW9uIG9mIHBlcnNp
c3RlbnQKPiAgICBoYW5kbGVzLiBUaGlzICdncnViLXByb3RlY3QnIGNvbW1hbmQgc2VhbHMgdGhl
IGtleSBpbnRvIHRoZQo+ICAgIHBlcnNpc3RlbnQgaGFuZGxlIDB4ODEwMDAwMDAuCj4KPiAgICMg
Z3J1Yi1wcm90ZWN0IFwKPiAgICAgICAtLXByb3RlY3Rvcj10cG0yIFwKPiAgICAgICAtLWFjdGlv
bj1hZGQgXAo+ICAgICAgIC0tdHBtMi1iYW5rPXNoYTI1NiBcCj4gICAgICAgLS10cG0yLXBjcnM9
NywxMSBcCj4gICAgICAgLS10cG0yLWtleWZpbGU9bHVrcy1rZXkgXAo+ICAgICAgIC0tdHBtMi1u
dmluZGV4PTB4ODEwMDAwMDAKPgo+IDIuIE5WIGluZGV4IGhhbmRsZSAoMHgxMDAwMDAwfjB4MUZG
RkZGRikKPiAgICBCb3RoIFRQTSAyLjAgS2V5IEZpbGUgZm9ybWF0IGFuZCB0aGUgcmF3IGZvcm1h
dCBhcmUgc3VwcG9ydGVkIGJ5IE5WCj4gICAgaW5kZXggaGFuZGxlcy4gSGVyZSBpcyB0aGUgJ2dy
dWItcHJvdGVjdCcgY29tbWFuZCB0byBzZWFsIHRoZSBrZXkgaW4KPiAgICBUUE0gMi4wIEtleSBG
aWxlIGZvcm1hdCBpbnRvIHRoZSBOViBpbmRleCBoYW5kbGUgMHgxMDAwMDAwLgo+Cj4gICAjIGdy
dWItcHJvdGVjdCBcCj4gICAgICAgLS1wcm90ZWN0b3I9dHBtMiBcCj4gICAgICAgLS1hY3Rpb249
YWRkIFwKPiAgICAgICAtLXRwbTJrZXkgXAo+ICAgICAgIC0tdHBtMi1iYW5rPXNoYTI1NiBcCj4g
ICAgICAgLS10cG0yLXBjcnM9NywxMSBcCj4gICAgICAgLS10cG0yLWtleWZpbGU9bHVrcy1rZXkg
XAo+ICAgICAgIC0tdHBtMi1udmluZGV4PTB4MTAwMDAwMAo+Cj4gQmVzaWRlcyB0aGUgJ2FkZCcg
YWN0aW9uLCB0aGUgY29ycmVzcG9uZGluZyAncmVtb3ZlJyBhY3Rpb24gaXMgYWxzbwo+IGludHJv
ZHVjZWQuIFRvIHJlbW92ZSB0aGUgZGF0YSBmcm9tIGEgcGVyc2lzdGVudCBvciBOViBpbmRleCBo
YW5kbGUsCj4ganVzdCB1c2UgJy0tdHBtMi1udmluZGV4PUhBTkRMRScgY29tYmluaW5nIHdpdGgg
Jy0tdHBtMi1ldmljdCcuIFRoaXMKPiBzYW1wbGUgY29tbWFuZCByZW1vdmVzIHRoZSBkYXRhIGZy
b20gdGhlIE5WIGluZGV4IGhhbmRsZSAweDEwMDAwMDAuCj4KPiAgICMgZ3J1Yi1wcm90ZWN0IFwK
PiAgICAgICAtLXByb3RlY3Rvcj10cG0yIFwKPiAgICAgICAtLWFjdGlvbj1yZW1vdmUgXAo+ICAg
ICAgIC0tdHBtMi1ldmljdCBcCj4gICAgICAgLS10cG0yLW52aW5kZXg9MHgxMDAwMDAwCj4KPiBB
bHNvIHNldCBhbmQgY2hlY2sgdGhlIGJvb2xlYW4gdmFyaWFibGVzIHdpdGggdHJ1ZS9mYWxzZSBp
bnN0ZWFkIG9mIDEvMC4KPgo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29t
Pgo+IFJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+CgpS
ZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCkRhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
