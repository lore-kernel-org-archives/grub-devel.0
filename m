Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA7E6CA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 17:09:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqagw-0000ha-1C; Mon, 25 Aug 2025 13:09:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqagt-0000h8-08
 for grub-devel@gnu.org; Mon, 25 Aug 2025 13:09:07 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1uqagi-0004fG-DV
 for grub-devel@gnu.org; Mon, 25 Aug 2025 13:09:06 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57PGvFeb005182;
 Mon, 25 Aug 2025 17:08:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2025-04-25; bh=XqXMY8CcrAO0+5hNCU
 +avc6Lwwds5oD/mTlbdnSbWHs=; b=JOFNQsXOs5vYnTKCS+aw/NMZvsyOS5Weba
 ubgj/VqyQeJvxrUc91t0aKl5z/zcw/eWOf4QEo3xzcMEwPElTmo9u0eK+SUvzEbC
 A6JnnPaHokbjpxfwLN2qAfb9p+lZSOJ/sStU2Uc4Su8iXplbLOASSEi0MsvXe+mQ
 t4KQk7YdCT3MGxzJ71jyWBnGhP5QjbNvF+HN5gRX2cAwlBYtZ+0Woas0hV3+8hdC
 QLAIntz/VyNl1nuKZnjNm2RTwslapEnBD9vzSIfAcd+kGHGgtjNksNP2jfgq0uyR
 ih2mBGhXvz4vSeaNEDdZNn1L8ZDWy681Kb+BbUneFxAulPsYmeqg==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 48q42t2m66-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 17:08:45 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 57PGkQIC026730; Mon, 25 Aug 2025 17:08:44 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10on2088.outbound.protection.outlook.com [40.107.93.88])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 48q438e1aa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Aug 2025 17:08:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CQWh/+SumAS1WF+nfB1sJdx6NHlk2P2VTErqKpsgEsKsDTH97yrONB0+qkiDBT7qwKK5X2WIGnmbdQBsBpCMJ0gkdvwOkqhZGpUOtwYCTtptma7Xhalacbqyj8a+qokVaptz/rER9sKv35lHltQrbyVb24ws/SBOz3PSxDxi02I4htuuEkQHB0KKfI2XHgSSE6QQQZwCTo4ibTgWr3OUK8XMQ8YZWY50Wh2M7n5HO9hF1CVmfdW2rlvgDzbqf4YWzw/Y/ZuXTAjevdq8LcjgePKfhievMA/pnFmvFjvjOPNIwjd0/RxfbEofMfgvOSKq+oagkT2OqazD0YalintW3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XqXMY8CcrAO0+5hNCU+avc6Lwwds5oD/mTlbdnSbWHs=;
 b=wqFN+zIosmW2j3RegwQYlyDmfwAgU9cBXMjfgMihQP8DzoP4I66DH7pyyQKizFCAC3eRREnLhcnPh+L3i9pmtYKgGrDldWLtus0jHNZQ859SsJzzLY/BkgabRBrZB6Da9H22vo63JS0+Gtm+MGOo9si1XwK84ezYBpPSpg0arI3m4HJO28cP/Yf2bZppMjV/LbtBS6pRvBnPgBmo5kV3tG4Y+2BwxjlQO1dKmvBtt3QmbtAq0OTsoJ7aoYlLaXlbDKuHbG4EL0TkLGLXHqKpTBYhEiXU3FaaC6jmDq0iJFx/WZ525vJLheEni1PCizJT0iNi4p+K4Lu9eWz0xkK9eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XqXMY8CcrAO0+5hNCU+avc6Lwwds5oD/mTlbdnSbWHs=;
 b=dFlkBjhqw/4c9rxuYdMjpHDIowjzRX1S2Rx/RXgt2ofNo79xTgygr8eVb1Bd9oSR5+CgErGryF5luhtHwLCMQrO/3n36pxleVszLfzEi7shMx91BI9UEdp1a/JdcQcS4e7IXbupQ6jHkYsbZiBRjIcE47dCG6d7aZf1hm3jQ14s=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by SA2PR10MB4585.namprd10.prod.outlook.com (2603:10b6:806:11c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9052.20; Mon, 25 Aug
 2025 17:08:33 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%4]) with mapi id 15.20.9031.023; Mon, 25 Aug 2025
 17:08:33 +0000
Date: Mon, 25 Aug 2025 19:08:27 +0200
To: Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v3 1/2] datetime: Support dates outside of 1901..2038 range
Message-ID: <aKyYi8LHJJV/S4s5@tomti.i.net-space.pl>
References: <20250418145400.55884-1-adhamilt@gmail.com>
 <20250418145400.55884-2-adhamilt@gmail.com>
Content-Disposition: inline
In-Reply-To: <20250418145400.55884-2-adhamilt@gmail.com>
X-ClientProxiedBy: WA2P291CA0007.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::10) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|SA2PR10MB4585:EE_
X-MS-Office365-Filtering-Correlation-Id: 340c445f-10a9-4f27-0428-08dde3fa0566
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?EMF6G+ObW2p+1F9/77kLnpXlR8RotpsjaQx+EgW9M6sRimcr/8pUjDVZpssa?=
 =?us-ascii?Q?DscP1776kusx6QHnAj9JZc/QoonsLe0Bad8yK7DgOGCU6XYUV/lnobzzwkMv?=
 =?us-ascii?Q?8R/EyLeif+iX1AwY93s4/jtw8eabfXHfsQ9SnbP1FY8k3LJgsGoMtoVnU4bF?=
 =?us-ascii?Q?c/MrzyGWrScn3zdN/1ArezubWf0AtcChBBdagsdFe8pKSua0P/2X2lpjnrXo?=
 =?us-ascii?Q?PD+1bUzgwc3ZJeqe9p6TyFOb0MKLDhBdzQS2uGFrNRP1T4C9wgn8jlDAyzUR?=
 =?us-ascii?Q?6I5dA2yJtP4gsJ1MXevvMV84CtjAoxhrra9Rh9Op8LzalWxTQFfLXMkYKyd0?=
 =?us-ascii?Q?H+7jQjeP6CtF+BsvFjpoqso6p9LofJYiz9N9xmehA4ABXIlnJWk6UfDXPZLs?=
 =?us-ascii?Q?MxD/Avd6Pc4ykYDGLV0cLbDKPBeaGgv/1VB11iTpRT9IKkoAUZFckS8RqqAC?=
 =?us-ascii?Q?yQidx7gHJT21FbPEwvikdL4mFAGaOrh26n9RTKm4kgDxJJt3BEEmSiSZLYle?=
 =?us-ascii?Q?cIGwKXLfrabJvGZ0tKqJSrvIQ1Xx5I8Yo++otyWQn/qY39wOuJWU+wRgnvDK?=
 =?us-ascii?Q?9e12Y6yLwq5A9zRYf9244AqvCkLj5ELd88Ribuao45a1OEPqBbHtRU7hj6Qz?=
 =?us-ascii?Q?hI9igT8NIXWwrePvXWP983WbtccTYThhvl2Sh33kPl96EgQTBODROxXnmdhF?=
 =?us-ascii?Q?helq7u98vaQo4V1wS0dxYyK3Vbe7MhqbFnjaZttWvFwa8ilUEmyTcvTTsBb1?=
 =?us-ascii?Q?zg+ihj4tnsDQuVM6QVCRnpP8bSX3u75oytai10rpXAaXHr+o0XCCZW+nK8ba?=
 =?us-ascii?Q?mRoeqbAcQSqLCRnhMDXEqJ3u+0+Ggpk+gILisR2NSeRIwyZSuA4/NIlugXXA?=
 =?us-ascii?Q?zEdLEFrWdXvlZ7I8kwyNfJX1siSnmnuteSILIUtV701XwbDd7DJA6QAtHCii?=
 =?us-ascii?Q?0yQS7NT5x537sm1CGugUpQ+MNp/+1Tb7T4kFk+7D12nwxmNBMUxyrBNZeMBy?=
 =?us-ascii?Q?dHhFSLY5l5Vl6YeF67jAjQ1AZgtE2asXDD38RjJGCoqkIpoVQzVfMSlhgbjL?=
 =?us-ascii?Q?8RCK3Dns9h/oeh/piD5LjFv6hZ7zAAGdd33+r1lItZ/dtfIImJP715zREW/j?=
 =?us-ascii?Q?DyGux6Q99DEsfPf/+5laDua7Ii254CPwO7D00zmr2VPAbLXUIBHCl1hPROb3?=
 =?us-ascii?Q?AXIBqoEpnZCVLcqhU4QFo9/D+FoxStR0JfQON6+5A6erWT/lbpGFcyVLlJEh?=
 =?us-ascii?Q?iNY1E2pV7alVYFppaz+eFQU+NMUufcweVHTVnrQLqWVwePkR1JBEU4y9xhjQ?=
 =?us-ascii?Q?FQlOHwVu6xQvJQCst2TsVfne/1gt0C/q5F6QmUXg103mjv93xSTRb4RAd3+e?=
 =?us-ascii?Q?EEz+3ajiUkyE+Xl7sWg2k1p19pwzH9cRyU2v+f1C9WeizMu+UY1/a0B5fwIT?=
 =?us-ascii?Q?KXDnphO9+yo=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+lw+gtcDwyE7Tp7GUy9RraQbfgLHezOp2zCNPRxJwobv5MbIMBeKST6Wpq1+?=
 =?us-ascii?Q?iX2nS3uOUWbx7lwnTGgFh6O5KJns3HRnFJlloLEsF1mw4r7iUZ3VZcRafJRk?=
 =?us-ascii?Q?FMMcPS+NmNXeYymeQMmCq4X4xWU/cTjT5bQR/PsBqq7txrRaq+P5IVWNYJYL?=
 =?us-ascii?Q?OrcntbAGPXEs0nRpPYjCdWrKnTrzvCXVysW8kR8jeY83oa7wmAsEQ86ix3Tm?=
 =?us-ascii?Q?Pp/NYnoc+G+YjkPjLAuCi1JhhgcNm9sFhB6fSS0EH7BujPoy4XJ4vAAM5wOj?=
 =?us-ascii?Q?woUETgins4HInt6KbKB0mE4s+8Yn6+PoU/1vvXBcIIK4j/gIq5xRLlLIR3xy?=
 =?us-ascii?Q?qxPTZkR87nNG5QfkEX/EMAsqIQrsIErC4+VGTgf4sEoJvzoVhNwnWM+B6f7T?=
 =?us-ascii?Q?+3XFapWHOzG5JFYlmafbOyHT5VfypGoST4xdmibadis0hkq0vsswRAMbYCnb?=
 =?us-ascii?Q?pVZW+17mhpri/SIuiz7pJUuzXQpaKqQl0EvvD2QjWG573GChLu8qFZWMIQtG?=
 =?us-ascii?Q?t94r/qcHNxBXxKamUafQSkG5bdZy7JZMoDUmYS+f8noOBUcCpV0pQUNSfFhy?=
 =?us-ascii?Q?VfOpYVZkOE8oTt5jVCJLBVjx0kGH0zGswXbEli+C1hjO5R7qeW4eKXS4usEJ?=
 =?us-ascii?Q?H6qU65sewHbCDP3EM1gVFOhic0O9k9CK6nwilChUsRDdaTUv3wwQsScrbHS0?=
 =?us-ascii?Q?95MhSbUooUsFQtPdaXUX0cTfYXeCKKfUkNUCwmdx/J9zFSjlt05ufuSRD8oc?=
 =?us-ascii?Q?KzP4l/VHA23MyeeQyhjZHO24HJM+b2P8U5sKRoigULNn2Dzme9HOZs39GRKh?=
 =?us-ascii?Q?Y/VzKjVak3dwr5ocXHDq7YWIiCkB1+p1PYMEmOD3Ps81exMkyPuDgA5sUdIW?=
 =?us-ascii?Q?WWcS77g8szp+XKTfeBTr8lyp0DXQ09YbJRP69oc1pE2oH4zSywkA0KHLTkt4?=
 =?us-ascii?Q?jyA+qKFvdmP/e7h5f+NZQWijDLlcWEWwPYp7o/KyVfwAYQ9Cdds9unDO8BCR?=
 =?us-ascii?Q?NlO3CqGgTwP8mtHBWRACnismqJH7HwXSUuMhAejoLwKCOJKq4G/eAc210OfT?=
 =?us-ascii?Q?NZnfHHJiLmN4eujkd/kk4vxRRr/P55AHm1zE7IISqUzE5RhwGGa5HopbFzaL?=
 =?us-ascii?Q?VmI+GXnER7oi/a5cQQHxcjd6hte44oFjClW27Za66fKI53kTYgJHXBy0mobY?=
 =?us-ascii?Q?Z9hcJDwtjHw7bg9f8GllqZxsfynPk5QmY1Cl+Uin5h3LCRG50kQMfx41SrhF?=
 =?us-ascii?Q?PFX1o5NCxyPaB1oYfohGiqczflcbDFGXE6/ioZxc1jO7+AsWFYBoRqK037iW?=
 =?us-ascii?Q?Hn9BFpBARJHTdq+8lMEnJwfSWkE9XxcylobI4BHPqqu4NjOwtVZyIRJ2jDHy?=
 =?us-ascii?Q?R85+5p/+vv+ozYR5l2kqM66hxlxCCwbDDiwIiRK26JVCEBdGOYxDa3oQx6h2?=
 =?us-ascii?Q?yphboMbEwWm5RSXA/OAB/Itznm0y2qftHA+4E/7ew7OebHMQxG0x9rHswMyI?=
 =?us-ascii?Q?LJd+W4eu/Cahgtd9YF9dbFcf2o8YTqJ2v8yGoUXr2P+8JZVwOFpkSI8iVJep?=
 =?us-ascii?Q?IlNB0C/26PSRA53oAezIaoefDKdPkmgSKd2APOAw?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: pwdr3wLldfBGeYxFvfmhmRjOkN8hRCxYgNND7htnBCZDy5/0VyTZVhMP2iVTzeJru0FZRoh+cyhzamHDYDoC/XZU6lAR7gvHy5RJ+ZDNFTCXWdMt3nSNNQB3+kig2vDftgvKkwb64j1shp6wDRoybaR0K0wB0ET2neuhLEQMaxzOeP/CB4mLVX1XHivSP0YDA/b7JDllcqYNeTUilYuK6zZk3X4I0p71/tXhbDTYSXJn+ALfvNmKjj+h5ZS0zUXsMWg8FAiOb8IoBlo4G2aA709qFqP2Y7HRvQpqhKD7adkvmEBT3rYpuwjnSti4mGa+jMMq6BThNjTRzKSVEqEoSQ9SNz7Joxni4F/2xJBcqhuedCsBbmBxixSlLRaBY9OAokU2bOQ+lR4aRLKvlPzZOBWGg/0Xr5fOXEB5VTO2HnQq2dOf+mlJZcjkIqSYrN55QSSkyv0zZKrG1x93MGPnU09+6ip/Q0aOmZoAxSqtciY669s18Xr6mdxLO9IPq6oL7Ye9SuNvqw4UOjAh0nk9ZlrEs11M2B4FOOZomV4w9T2sQxSujtpZQVJAIg+npo6pXThc9i/QHHvvt4X9sorTE+5bew3SuEJl/hC2rhLVRhg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 340c445f-10a9-4f27-0428-08dde3fa0566
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Aug 2025 17:08:32.9796 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7of9rY1qMIBFowLnzg/Yd/rK5Uphd2bo/CYTRRnvUXZMnQBZBInnYJ7a9SkO5bmgh9QvdRecmMbPvjhIA41AAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4585
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-25_08,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 malwarescore=0
 adultscore=0 phishscore=0 suspectscore=0 mlxlogscore=999 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2508110000
 definitions=main-2508250155
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODIzMDAxMyBTYWx0ZWRfX403Sr9tiiLym
 qmqFQHXgblnN3f5qUQHxonIUa//0rlUYOHwMMeot3/bTd6fpsTB3xRh+x47G9XGdVPHjPjMjUYt
 FZuffUNMHwVD5wlol8ivzQZq4DnqRLVzRtzzfwbnBAQN1Zi0CB4WhwlgCb6AJOvhk/l5rl9o3Cg
 m90YUMv84ugT2HBVXXXXz5ljKyr2OS6gfJeqScQb/bg/wAljCG+YMO4QObwgEAyLUX7qJ/WLQ7H
 L/DELwqO8einmD2WRUuHM7acVQ1FW4a9KwN3Lp1qK15JjzQBEF9gmA8pEWcUhtzEFn4IIuaHy4E
 vL6jhIQRJTfcVz4py4yRzZwAAoM4ss+T2kNxIwa5e/o59AOmkAPkCgXVfzTVddzNPJzzimrjbI7
 qkAi+nBS
X-Proofpoint-ORIG-GUID: tohCfexvsNmOhvBJAVGvXG4PBPZ8E-dD
X-Authority-Analysis: v=2.4 cv=RqfFLDmK c=1 sm=1 tr=0 ts=68ac989d cx=c_pps
 a=OOZaFjgC48PWsiFpTAqLcw==:117 a=OOZaFjgC48PWsiFpTAqLcw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=wKuvFiaSGQ0qltdbU6+NXLB8nM8=:19
 a=Ol13hO9ccFRV9qXi2t6ftBPywas=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=2OwXVqhp2XgA:10 a=GoEa3M9JfhUA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=rdpO0La5meAKZ2fGOhoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: tohCfexvsNmOhvBJAVGvXG4PBPZ8E-dD
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 masayuki.moriyama@miraclelinux.com, andrea.biardi@viavisolutions.com,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTgsIDIwMjUgYXQgMDk6NTM6NTlBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+IFN1cHBvcnQgZGF0ZXMgb3V0c2lkZSBvZiAxOTAxLi4yMDM4Lgo+Cj4gRml4ZXM6
IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82Mzg5NAo+IEZpeGVzOiBodHRwczovL3Nh
dmFubmFoLmdudS5vcmcvYnVncy8/NjYzMDEKPgo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNl
cmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1p
bHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvbGliL2RhdGV0aW1l
LmMgfCA0OCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tCj4gIGluY2x1
ZGUvZ3J1Yi9kYXRldGltZS5oICB8IDE1ICsrKysrKy0tLS0tLS0KPiAgMiBmaWxlcyBjaGFuZ2Vk
LCA0NiBpbnNlcnRpb25zKCspLCAxNyBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvbGliL2RhdGV0aW1lLmMgYi9ncnViLWNvcmUvbGliL2RhdGV0aW1lLmMKPiBpbmRleCA4
ZjA5MjJmYjAuLjRlNjhlYWJjNiAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL2RhdGV0aW1l
LmMKPiArKysgYi9ncnViLWNvcmUvbGliL2RhdGV0aW1lLmMKPiBAQCAtNjQsNiArNjQsMTAgQEAg
Z3J1Yl9nZXRfd2Vla2RheV9uYW1lIChzdHJ1Y3QgZ3J1Yl9kYXRldGltZSAqZGF0ZXRpbWUpCj4g
ICNkZWZpbmUgU0VDUEVSREFZICgyNCpTRUNQRVJIT1VSKQo+ICAjZGVmaW5lIERBWVNQRVJZRUFS
IDM2NQo+ICAjZGVmaW5lIERBWVNQRVI0WUVBUlMgKDQqREFZU1BFUllFQVIrMSkKPiArLyogMjQg
bGVhcCB5ZWFycyBpbiAxMDAgeWVhcnMgKi8KPiArI2RlZmluZSBEQVlTUEVSMTAwWUVBUlMgKDEw
MCpEQVlTUEVSWUVBUisyNCkKPiArLyogOTcgbGVhcCB5ZWFycyBpbiA0MDAgeWVhcnMgKi8KPiAr
I2RlZmluZSBEQVlTUEVSNDAwWUVBUlMgKDQwMCpEQVlTUEVSWUVBUis5NykKPgo+Cj4gIHZvaWQK
PiBAQCAtNzYsNyArODAsNyBAQCBncnViX3VuaXh0aW1lMmRhdGV0aW1lIChncnViX2ludDY0X3Qg
bml4LCBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSAqZGF0ZXRpbWUpCj4gICAgLyogQ29udmVuaWVuY2U6
IGxldCdzIGhhdmUgMyBjb25zZWN1dGl2ZSBub24tYmlzc2V4dGlsZSB5ZWFycwo+ICAgICAgIGF0
IHRoZSBiZWdpbm5pbmcgb2YgdGhlIGNvdW50aW5nIGRhdGUuIFNvIGNvdW50IGZyb20gMTkwMS4g
Ki8KPiAgICBpbnQgZGF5c19lcG9jaDsKPiAtICAvKiBOdW1iZXIgb2YgZGF5cyBzaW5jZSAxc3Qg
SmFudWFyLCAxOTAxLiAgKi8KPiArICAvKiBOdW1iZXIgb2YgZGF5cyBzaW5jZSAxc3QgSmFudWFy
eSwgMSAocHJvbGVwdGljKS4gICovCj4gICAgdW5zaWduZWQgZGF5czsKPiAgICAvKiBTZWNvbmRz
IGludG8gY3VycmVudCBkYXkuICAqLwo+ICAgIHVuc2lnbmVkIHNlY3NfaW5fZGF5Owo+IEBAIC05
MiwxMiArOTYsMzkgQEAgZ3J1Yl91bml4dGltZTJkYXRldGltZSAoZ3J1Yl9pbnQ2NF90IG5peCwg
c3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0aW1lKQo+ICAgICAgZGF5c19lcG9jaCA9IGdydWJf
ZGl2bW9kNjQgKG5peCwgU0VDUEVSREFZLCBOVUxMKTsKPgo+ICAgIHNlY3NfaW5fZGF5ID0gbml4
IC0gZGF5c19lcG9jaCAqIFNFQ1BFUkRBWTsKPiAtICBkYXlzID0gZGF5c19lcG9jaCArIDY5ICog
REFZU1BFUllFQVIgKyAxNzsKPiArICAvKiAxOTcwIGlzIFVuaXggRXBvY2guIEFkanVzdCB0byBh
IHllYXIgMSBlcG9jaDoKPiArICAgICBMZWFwIHllYXIgbG9naWM6Cj4gKyAgICAgIC0gWWVhcnMg
ZXZlbmx5IGRpdmlzaWJsZSBieSA0MDAgYXJlIGxlYXAgeWVhcnMKPiArICAgICAgLSBPdGhlcndp
c2UsIGlmIGRpdmlzaWJsZSBieSAxMDAgYXJlIG5vdCBsZWFwIHllYXJzCj4gKyAgICAgIC0gT3Ro
ZXJ3aXNlLCBpZiBkaXZpc2libGUgYnkgNCBhcmUgbGVhcCB5ZWFycwo+ICsgICAgIFRoZXJlIGFy
ZSBmb3VyIDQwMC15ZWFyIHBlcmlvZHMgKDE2MDAgeWVhcnMgd29ydGggb2YgZGF5cyB3aXRoIGxl
YXAgZGF5cykKPiArICAgICBUaGVyZSBhcmUgdGhyZWUgMTAwLXllYXIgcGVyaW9kcyB3b3J0aCBv
ZiBsZWFwIGRheXMgKDMqMjQpCj4gKyAgICAgVGhlcmUgYXJlIDM2OSB5ZWFycyBpbiBhZGRpdGlv
biB0byB0aGUgZm91ciA0MDAgeWVhciBwZXJpb2RzCj4gKyAgICAgVGhlcmUgYXJlIDE3IGxlYXAg
ZGF5cyBpbiA2OSB5ZWFycyAoYmV5b25kIHRoZSB0aHJlZSAxMDAgeWVhciBwZXJpb2RzKSAqLwoK
TWF5IEkgYXNrIHlvdSB0byBzdGljayB0byBjb21tZW50cyBjb2Rpbmcgc3R5bGUgWzFdPwoKPiAr
ICBkYXlzID0gZGF5c19lcG9jaCArIDM2OSAqIERBWVNQRVJZRUFSICsgMTcgKyAyNCAqIDMgKyA0
ICogREFZU1BFUjQwMFlFQVJTOwo+Cj4gLSAgZGF0ZXRpbWUtPnllYXIgPSAxOTAxICsgNCAqIChk
YXlzIC8gREFZU1BFUjRZRUFSUyk7Cj4gKyAgZGF0ZXRpbWUtPnllYXIgPSAxICsgNDAwICogKGRh
eXMgLyBEQVlTUEVSNDAwWUVBUlMpOwo+ICsgIGRheXMgJT0gREFZU1BFUjQwMFlFQVJTOwo+ICsK
PiArICAvKiBPbiAzMXN0IERlY2VtYmVyIG9mIGJpc3NleHRpbGUgKGxlYXApIHllYXJzIDM2NSBk
YXlzIGZyb20gdGhlIGJlZ2lubmluZwo+ICsgICAgIG9mIHRoZSB5ZWFyIGVsYXBzZWQgYnV0IHll
YXIgaXNuJ3QgZmluaXNoZWQgeWV0IC0gZXZlcnkgNDAwIHllYXJzCj4gKyAgICAgMzk2IGlzIDQg
eWVhcnMgbGVzcyB0aGFuIDQwMCB5ZWFyIGxlYXAgY3ljbGUKPiArICAgICA5NiBpcyAxIGRheSBs
ZXNzIHRoYW4gbnVtYmVyIG9mIGxlYXAgZGF5cyBpbiA0MDAgeWVhcnMgKi8KCkRpdHRvLi4uIEhl
cmUgYW5kIGJlbG93IHBsZWFzZS4uLgoKPiArICBpZiAoZGF5cyAvIERBWVNQRVIxMDBZRUFSUyA9
PSA0KQo+ICsgICAgewo+ICsgICAgICBkYXRldGltZS0+eWVhciArPSAzOTY7Cj4gKyAgICAgIGRh
eXMgLT0gMzk2KkRBWVNQRVJZRUFSICsgOTY7Cj4gKyAgICB9Cj4gKyAgZWxzZQo+ICsgICAgewo+
ICsgICAgICBkYXRldGltZS0+eWVhciArPSAxMDAgKiAoZGF5cyAvIERBWVNQRVIxMDBZRUFSUyk7
Cj4gKyAgICAgIGRheXMgJT0gREFZU1BFUjEwMFlFQVJTOwo+ICsgICAgfQo+ICsKPiArICBkYXRl
dGltZS0+eWVhciArPSA0ICogKGRheXMgLyBEQVlTUEVSNFlFQVJTKTsKPiAgICBkYXlzICU9IERB
WVNQRVI0WUVBUlM7Cj4gLSAgLyogT24gMzFzdCBEZWNlbWJlciBvZiBiaXNzZXh0aWxlIHllYXJz
IDM2NSBkYXlzIGZyb20gdGhlIGJlZ2lubmluZwo+IC0gICAgIG9mIHRoZSB5ZWFyIGVsYXBzZWQg
YnV0IHllYXIgaXNuJ3QgZmluaXNoZWQgeWV0ICovCj4gKyAgLyogT24gMzFzdCBEZWNlbWJlciBv
ZiBiaXNzZXh0aWxlIChsZWFwKSB5ZWFycyAzNjUgZGF5cyBmcm9tIHRoZSBiZWdpbm5pbmcKPiAr
ICAgICBvZiB0aGUgeWVhciBlbGFwc2VkIGJ1dCB5ZWFyIGlzbid0IGZpbmlzaGVkIHlldCAtIGV2
ZXJ5IDQgeWVhcnMgKi8KPiAgICBpZiAoZGF5cyAvIERBWVNQRVJZRUFSID09IDQpCj4gICAgICB7
Cj4gICAgICAgIGRhdGV0aW1lLT55ZWFyICs9IDM7Cj4gQEAgLTEwOCwxMSArMTM5LDEwIEBAIGdy
dWJfdW5peHRpbWUyZGF0ZXRpbWUgKGdydWJfaW50NjRfdCBuaXgsIHN0cnVjdCBncnViX2RhdGV0
aW1lICpkYXRldGltZSkKPiAgICAgICAgZGF0ZXRpbWUtPnllYXIgKz0gZGF5cyAvIERBWVNQRVJZ
RUFSOwo+ICAgICAgICBkYXlzICU9IERBWVNQRVJZRUFSOwo+ICAgICAgfQo+ICsgIGludCBpc2Jp
c2V4dGlsZSA9IGRhdGV0aW1lLT55ZWFyICUgNCA9PSAwICYmIChkYXRldGltZS0+eWVhciAlIDEw
MCAhPSAwIHx8IGRhdGV0aW1lLT55ZWFyICUgNDAwID09IDApOwoKUGxlYXNlIGRvIG5vdCBkZWZp
bmUgdmFyaWFibGVzIGluIHJhbmRvbSBwbGFjZXMuIEkgcHJlZmVyIGlmIGl0IGlzIGRvbmUKYXQg
dGhlIGJlZ2lubmluZyBvZiB0aGUgZnVuY3Rpb24gb3IgYmxvY2suCgpBbmQgSSB0aGluayB0aGlz
IHNob3VsZCBiZSBhIGJvb2wgc2V0IHdpdGggdGVybmFyeSBvcGVyYXRvci4uLgoKLi4uIGFuZCBz
L2lzYmlzZXh0aWxlL2lzX2Jpc2V4dGlsZS8KCj4gICAgZm9yIChpID0gMDsgaSA8IDEyCj4gLQkg
JiYgZGF5cyA+PSAoaT09MSAmJiBkYXRldGltZS0+eWVhciAlIDQgPT0gMAo+IC0JCSAgICAgID8g
MjkgOiBtb250aHNbaV0pOyBpKyspCj4gLSAgICBkYXlzIC09IChpPT0xICYmIGRhdGV0aW1lLT55
ZWFyICUgNCA9PSAwCj4gLQkJCSAgICA/IDI5IDogbW9udGhzW2ldKTsKPiArICAgICAgICAmJiBk
YXlzID49IChpPT0xICYmIGlzYmlzZXh0aWxlID8gMjkgOiBtb250aHNbaV0pOyBpKyspCj4gKyAg
ICBkYXlzIC09IChpPT0xICYmIGlzYmlzZXh0aWxlID8gMjkgOiBtb250aHNbaV0pOwoKSWYgeW91
IHRvdWNoIHRoZSBjb2RlIHRoZW4gcGxlYXNlIGZpeCBpdHMgY29kaW5nIHN0eWxlLCBlLmcuOgoK
ICBkYXlzIC09IChpID09IDEgJiYgaXNfYmlzZXh0aWxlID09IHRydWUpID8gMjkgOiBtb250aHNb
aV0KCk9uIHRoZSBvY2Nhc2lvbiBpdCBzZWVtcyBtb3JlIHJlYWRhYmxlLi4uCgo+ICAgIGRhdGV0
aW1lLT5tb250aCA9IGkgKyAxOwo+ICAgIGRhdGV0aW1lLT5kYXkgPSAxICsgZGF5czsKPiAgICBk
YXRldGltZS0+aG91ciA9IChzZWNzX2luX2RheSAvIFNFQ1BFUkhPVVIpOwo+IGRpZmYgLS1naXQg
YS9pbmNsdWRlL2dydWIvZGF0ZXRpbWUuaCBiL2luY2x1ZGUvZ3J1Yi9kYXRldGltZS5oCj4gaW5k
ZXggYmNlYzYzNmYwLi45Mjg5YjBkMDAgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2RhdGV0
aW1lLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZGF0ZXRpbWUuaAo+IEBAIC01NCw3ICs1NCw3IEBA
IHZvaWQgZ3J1Yl91bml4dGltZTJkYXRldGltZSAoZ3J1Yl9pbnQ2NF90IG5peCwKPiAgc3RhdGlj
IGlubGluZSBpbnQKPiAgZ3J1Yl9kYXRldGltZTJ1bml4dGltZSAoY29uc3Qgc3RydWN0IGdydWJf
ZGF0ZXRpbWUgKmRhdGV0aW1lLCBncnViX2ludDY0X3QgKm5peCkKPiAgewo+IC0gIGdydWJfaW50
MzJfdCByZXQ7Cj4gKyAgZ3J1Yl9pbnQ2NF90IHJldDsKPiAgICBpbnQgeTQsIGF5Owo+ICAgIGNv
bnN0IGdydWJfdWludDE2X3QgbW9udGhzc3VtWzEyXQo+ICAgICAgPSB7IDAsCj4gQEAgLTc1LDE1
ICs3NSwxMSBAQCBncnViX2RhdGV0aW1lMnVuaXh0aW1lIChjb25zdCBzdHJ1Y3QgZ3J1Yl9kYXRl
dGltZSAqZGF0ZXRpbWUsIGdydWJfaW50NjRfdCAqbml4KQo+ICAgIGNvbnN0IGludCBTRUNQRVJI
T1VSID0gNjAgKiBTRUNQRVJNSU47Cj4gICAgY29uc3QgaW50IFNFQ1BFUkRBWSA9IDI0ICogU0VD
UEVSSE9VUjsKPiAgICBjb25zdCBpbnQgU0VDUEVSWUVBUiA9IDM2NSAqIFNFQ1BFUkRBWTsKPiAt
ICBjb25zdCBpbnQgU0VDUEVSNFlFQVJTID0gNCAqIFNFQ1BFUllFQVIgKyBTRUNQRVJEQVk7Cj4g
KyAgY29uc3QgZ3J1Yl9pbnQ2NF90IFNFQ1BFUjRZRUFSUyA9IDQgKiBTRUNQRVJZRUFSICsgU0VD
UEVSREFZOwo+Cj4gLSAgaWYgKGRhdGV0aW1lLT55ZWFyID4gMjAzOCB8fCBkYXRldGltZS0+eWVh
ciA8IDE5MDEpCj4gLSAgICByZXR1cm4gMDsKPiAgICBpZiAoZGF0ZXRpbWUtPm1vbnRoID4gMTIg
fHwgZGF0ZXRpbWUtPm1vbnRoIDwgMSkKPiAgICAgIHJldHVybiAwOwo+Cj4gLSAgLyogSW4gdGhl
IHBlcmlvZCBvZiB2YWxpZGl0eSBvZiB1bml4dGltZSBhbGwgeWVhcnMgZGl2aXNpYmxlIGJ5IDQK
PiAtICAgICBhcmUgYmlzc2V4dGlsZSovCj4gICAgLyogQ29udmVuaWVuY2U6IGxldCdzIGhhdmUg
MyBjb25zZWN1dGl2ZSBub24tYmlzc2V4dGlsZSB5ZWFycwo+ICAgICAgIGF0IHRoZSBiZWdpbm5p
bmcgb2YgdGhlIGVwb2NoLiBTbyBjb3VudCBmcm9tIDE5NzMgaW5zdGVhZCBvZiAxOTcwICovCj4g
ICAgcmV0ID0gMyAqIFNFQ1BFUllFQVIgKyBTRUNQRVJEQVk7Cj4gQEAgLTk0LDEzICs5MCwxNiBA
QCBncnViX2RhdGV0aW1lMnVuaXh0aW1lIChjb25zdCBzdHJ1Y3QgZ3J1Yl9kYXRldGltZSAqZGF0
ZXRpbWUsIGdydWJfaW50NjRfdCAqbml4KQo+ICAgIHJldCArPSB5NCAqIFNFQ1BFUjRZRUFSUzsK
PiAgICByZXQgKz0gYXkgKiBTRUNQRVJZRUFSOwo+Cj4gKyAgcmV0IC09ICgoZGF0ZXRpbWUtPnll
YXIgLSAxKSAvIDEwMCAtIChkYXRldGltZS0+eWVhciAtIDEpIC8gNDAwIC0gMTUpICogU0VDUEVS
REFZOwoKV2hhdCBkb2VzIHRoaXMgbGluZSBkbz8gQW5kIHdoZXJlIDE1IGNvbWVzIGZyb20/CgpE
YW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
