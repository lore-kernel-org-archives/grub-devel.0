Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E48BC04FFE
	for <grub-devel@archiver.kernel.org>; Wed,  8 May 2024 16:35:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s4kG3-0003gG-T4; Wed, 08 May 2024 12:35:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4kFx-0003fz-Gh
 for grub-devel@gnu.org; Wed, 08 May 2024 12:35:03 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1s4kFv-0002uI-Hv
 for grub-devel@gnu.org; Wed, 08 May 2024 12:35:01 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 448CPNSU004123; Wed, 8 May 2024 16:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2023-11-20;
 bh=SiktOTHWoJBYT0ZE3zjsQjj3NfO5bIYR7DAVGqtUP8Y=;
 b=EF5vv0MX9rTQUQ0FIndubxAUzx7iN6LZ0GjgtnbmMhh6BUXCBbqMafGvxRYLUjnDANaT
 OGFvkrrLTSsFqieZMHh/8JfY08TnZOiahvgXG9fBmCl+AyBgilBRJuALlkXFVKvCvUeG
 BeTz2ZPlDrx3wrQrj4t9/QKABGECX/DEiYlMEx0X3/5XCClrkGX6U6LhBi7L7Fut8bjz
 nW+OHswRVQ2UBgFoZ5B39T6j0cyiYpzd+vnopyeCsJ7whKL7ne2bPNZ/TfsaW2FUbPAe
 vjQWBI7BicxVpFCwvkB0wpAEYJC1FanKWcjBGYYzt1MG+MtQO2CzWAyAzNEkO23gKs90 bQ== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3xysfv285c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 May 2024 16:34:56 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 448FuBFn031018; Wed, 8 May 2024 16:34:55 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2169.outbound.protection.outlook.com [104.47.59.169])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3xysfm9s2q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 08 May 2024 16:34:55 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Gjq2NQK30no9ImHlm0y+27J0HiMzFz58YJ2bjrwFSElojkHUHN6eoc2QGkQ6E2FOv+TRFWPvd9kf4Rgn8dWUOgn77snTSwUJA4iwAx0A04HjlyPb2zhYuy4yuuhxBe++EHQlXHB76rqK2t7j2By29uKXJKH60lfIFMNUHn2MEBjS64kqsn9MkPj/UfoA6tcSkUvYLnJBViXHLWM2lAbP0NotcR7+uaqo2kZAox+7dXdUVb6Ha3HqjGgKuJQUo7Vzg6FSILFvC0b66LLlXR86pz2LeS4L20WB7I77UWqEFYYNlrRy6JRVI31JLv7tk2M/Up+ytnjPttN28JFG+ITfPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SiktOTHWoJBYT0ZE3zjsQjj3NfO5bIYR7DAVGqtUP8Y=;
 b=GqLFFtI5Vqplqd8AIk7sUJ9VeGxjbgyUWhNop8yvydWLTUlXW6GenNcKWWk/tRH53tDV8E8XhlMpHo7lQPOl22oRsMC8Far68Ez3jTqYJ2LBr3hKnRSkHeu6EAWsMl/rrAeV3b2C7bjTLn8mBc6Vvon5mhMvZTgZqugyekr+ph5O/frfQLzwQxZZMiU2M3Whfu1YHDfhPpGgfRowppMwGhbK7xYsSlIfYMQt4qs2DH1BNs30xClFexvYDRTkaf22COTyY9N4iWPeB0hP0ui06kGdPfRFVgIwzHm9SvVE1qfLef4N96ZbNjNmEVRPseIETIo1xbHBBFSdmLU6IMAN3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SiktOTHWoJBYT0ZE3zjsQjj3NfO5bIYR7DAVGqtUP8Y=;
 b=UIKvtHj/VzJKAnJc3pIXKvwALm4IpqKtpf1huE0X2vDDtq4wNit+NdUILtpLvfwzP7iBC6/8fNPxLbDg2MLlBFosJcZzcYGCx0RVKibhKlNXoEIEMigshNe7PZgEJEpUHe6ppE7wvuqc70fZzhmHcGW214MKWQqAa0yn+34cC7A=
Received: from LV8PR10MB7920.namprd10.prod.outlook.com (2603:10b6:408:1fd::10)
 by PH7PR10MB6226.namprd10.prod.outlook.com (2603:10b6:510:1f1::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7544.45; Wed, 8 May
 2024 16:34:53 +0000
Received: from LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1]) by LV8PR10MB7920.namprd10.prod.outlook.com
 ([fe80::46e1:5367:3b8f:f3f1%6]) with mapi id 15.20.7544.045; Wed, 8 May 2024
 16:34:52 +0000
Date: Wed, 8 May 2024 18:34:48 +0200
To: Zhou Jianfeng <jianfeng.zhou@intel.com>
Subject: Re: [PATCH] efi: mm: Fix incorrect free size
Message-ID: <ZjupqCyRBznanW45@tomti.i.net-space.pl>
References: <20240423010434.21811-1-jianfeng.zhou@intel.com>
Content-Disposition: inline
In-Reply-To: <20240423010434.21811-1-jianfeng.zhou@intel.com>
X-ClientProxiedBy: WA0P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::24) To LV8PR10MB7920.namprd10.prod.outlook.com
 (2603:10b6:408:1fd::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR10MB7920:EE_|PH7PR10MB6226:EE_
X-MS-Office365-Filtering-Correlation-Id: e7ecf308-0369-4994-b817-08dc6f7cc98b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230031|376005|1800799015|366007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?w1ALpwO9S3V5IhXE53T+82cqqDFaArq/KnVEu2rmK76yvbPrLIXr9NwfeQjc?=
 =?us-ascii?Q?ufApB/ArCLFez2kaIwM8zEnb8/x/f+iD9HTvo54tXLcxS7KtmBJsdTLktke3?=
 =?us-ascii?Q?druQLvnIrWxF4MD16DwHAQXlUg1fsZ81NQFmKyL05+Lquzet9E4ZvX9Ibe1O?=
 =?us-ascii?Q?+mWw14pnmiYPnNkiq/2AmN61GQje62Iv/fxbOHp2KfPHL+VBkbFkN+kxD/3F?=
 =?us-ascii?Q?mfj+CRIRzYYRgzhAl1P0LLWJB2k+BEqHR+sktQAq0KY61JcUCwcHLQNC+xPA?=
 =?us-ascii?Q?T1Dx3qCTJr5JPaJw1yq7VSAKaGpK9qf5eWO0I/XTsKSZhHwhgnLE67BBaw1R?=
 =?us-ascii?Q?1i9tXDTbKtrGvqP0pdS8VDC+03GqyEpF5mcN0ItNwelLaKpW2UCsT22vKYFd?=
 =?us-ascii?Q?/AyKA7Cjn1PGz2LmPi137eNj0JWToTqDi7D4wb5g78I07Hv1Orm1IoZZmyGc?=
 =?us-ascii?Q?XTW5sUWVU4jJz6LE1O/5r/JNIJm4cJwEbPu8tHmO8iTGRGlWZqHtfYpNyNSc?=
 =?us-ascii?Q?FRPASDLXV0yv0SPFfVj1UqBxeGEGB7M0kJbX9QrPiRE1ExK/9KIdU6CFINhp?=
 =?us-ascii?Q?3bnDdaEo6G/AWgI6kfxApmWS0lVWyQXUupsdv+zq0sJbapk8GMll8NDalAP7?=
 =?us-ascii?Q?cUcTPu11JAGT8WmK2P4NRZUWCqflD9kHXBWUtw9uRqX7Ll1mIDwjL9qAlubI?=
 =?us-ascii?Q?8hqwALVkLGix+dwGSXVQpIx0vPIPRSh1VR33PgPRSYfTf4GnijOmVvFY8MyC?=
 =?us-ascii?Q?VSOvJ2H6MRwRW6lLZDCmk62Q8NtyidIy7jexjwRDMf+7/6se2+JwpvZqHgUf?=
 =?us-ascii?Q?v0odky9VptxtHjE5Vk91/XKRCPjp6N/Ht/b19uXt4yRT0qsgh2AitKnK/Fw4?=
 =?us-ascii?Q?EMPvIdSW0yOLlGMBdoyMdUGy1CaPiEwSwh61Ls4YS2QSvHby5fOC6EYwEcFG?=
 =?us-ascii?Q?Hbcf+q+IWdVKQgWYpccVQNQpHi++tH3/BQZeSxNcgM3aQlnb/xBNR4MZitaA?=
 =?us-ascii?Q?84v5YeZzlXSeu8O/b0rAVOHQEgP0DO3DeiWezf/94K23GJxuxqmqU4VWeSQL?=
 =?us-ascii?Q?HhR4TXTgSwHWtaDXRGNvvhztA952yF5n2lb2mxt70N6I+CR9X8Nu3gsQPoPS?=
 =?us-ascii?Q?RI7XRyGxUKNOjZtBB2QF5KHMj16ZBaspLk1HdsDvbjyvtPAGTBZwWbCy/PAv?=
 =?us-ascii?Q?ju+UvI2Cjdp+0ztAZxofKKILZ7NNws8b03sQQ61AXtTKm44NhiAUt8lNa691?=
 =?us-ascii?Q?87HsPHDHwMvRKH0/anTilL9GiLOSgjDVk9My4xR8ng=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR10MB7920.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376005)(1800799015)(366007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+uHc5c82mpRJeVbznA0cCpS504ejHeRyOuj2XOItabZtL8MQhiparKS7JB+s?=
 =?us-ascii?Q?PPfnIBRLzzMpl0BhkDuPHqRKL0Oc7BHuXQxpE8C9XYSBDpowIpdicttkbr1n?=
 =?us-ascii?Q?fMjYN3OSpR8kIxkJN9OTds9YuqrlBD3DmMbnpy5ihgLYKvy19jvgie/7FjtC?=
 =?us-ascii?Q?4fYJc+JcxlnKx8yxLXl7m/lFVk0OiNlVRWTZuLlgnqLEl+My08qD+vJVriv/?=
 =?us-ascii?Q?nLqbgQ8lztlPRQTq7c27Pxp2txeB1aC+IfOqWLfmvKweYQ46GhrOHiVqQ1bZ?=
 =?us-ascii?Q?ZkAqG03cZyurn9fIe8pqEUketzm5yzz9Z2By7P5GsUOt2k9JNU5RFxJFFmnZ?=
 =?us-ascii?Q?bVSUxv1bAv8qJ9N07ParMORwv0OyTf39COfZgGjAXd4DwfC5Y36dJnIlF1XK?=
 =?us-ascii?Q?lUikAKYVzZOg+qZ06y6DAdDM17LdpLiYw+ToMBQkZOWjrCD4hrsi0X5aSRj5?=
 =?us-ascii?Q?dikfynxYFs4NuSoJIeA+snvkdQQHeda318nZdkNy2p2dYV/G306fGaZA4Eb7?=
 =?us-ascii?Q?i52O+1s6EoBjmBvfAXR7qs3YRzKtpzCHyM+nhH1Q1jU7/ssFfif08p9SzODZ?=
 =?us-ascii?Q?kqlPn1N44ZKRHzFhl2oZDA+QgE9JT79yNl23JZ9kaa86mKtJRpbyLYXIirdt?=
 =?us-ascii?Q?Am0YKS80URKPmTmT3/EBxZ38G+khAxshszl5mlo5S8GnJ7hNoR0pxXH22EKJ?=
 =?us-ascii?Q?RNdoWf5H1vohMr/RArbGSJUFxVdJ4G+O9wVn8rMXhM4rNUdx0mQ7dRf7gNmP?=
 =?us-ascii?Q?NV2aCa5ZSN3LI3VjhCPQPDkBC0rxZDH/dANWL4nVK3Yjuygyw/q/XjyaqnGq?=
 =?us-ascii?Q?qGbtq2hLAXdMvneXv3fwuTI3DIp4DOiTWkGpB5KP6FrrioxhpCFQbG3pPWOF?=
 =?us-ascii?Q?hpq/9mmDEk45TzFrkXnbslZDHZXkQLh6JJcVl4cr/uoIRjhK9COnuxuvVWNg?=
 =?us-ascii?Q?o7Qbkmb7DrkhdJHxjiDl4T7N8oBstMPvIi1efIHP4yk2t01XDjzZxs/J2l75?=
 =?us-ascii?Q?jePvHYHWXPaMzxqCool/jPJfGeIqhp7+50VmvMNdTQlVSX+YcKfOc0nwl0LF?=
 =?us-ascii?Q?1NQk7sfznNtJNTr4kIyz3SwrfsW3pjifWqZvANpBwc0+4VespN5UppaFDwHQ?=
 =?us-ascii?Q?LSu/ghhdttwMVflo+M2SFtZgMu8Qo5nMUzBU8Ihq9YAFf6fNDGqjaWLFVh1v?=
 =?us-ascii?Q?ttqEvruPM8iFuEbg03zkH+LEEdLV3JnaP0+2PtODB9PkUqBbeA4TTI1ha8c5?=
 =?us-ascii?Q?44os9RiCB3G21JgyCBhH1c0Id80vuqI7IQwQS6MQ+crYYKlMScE1TSXrLCju?=
 =?us-ascii?Q?JQO+XTuapCOX0LsCiBSCm85oBTmoScgfl0LovgR+IKivcelbufc0n7WBS1fy?=
 =?us-ascii?Q?3nGMAg24AfYwUEYk98Ayoj/SbFe0+7LJkcWg6LEHUxXv7bl1BkeDP08WGkxr?=
 =?us-ascii?Q?n51ajSdRBFoXbr9Q0YafjEwlK33L3feNGYomJDtfRTtoScX54mH0uwUyZKs1?=
 =?us-ascii?Q?1Ki9qYm17Bk3RbobXvvCeK1ZTkxOfQvr1pGkPc2EJJEFIpQJ3heA+VNb1K/s?=
 =?us-ascii?Q?mo3P8ou1F/sIFeVnP5ZOuWwK25e6tanaL9lecIYP?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5H0qVVz2j/BIYp0yAzxnsQ/EkePXqAw1Y6ZiOdJbV3Z/ZDK9ezMwVYqHoLV3+tIkie4U82i66qBbi8RocvU+r/EVY3qkQyY/mY3h53kUBMCj9oTUJ9vbPqaUfb3PPt1jkVDE3pu9YYV6IQvFZX508Xw0Dle7Dqy5OkS++zChyA4w9CeZq2jZba1Rz5Im/QYr1yWi2N1rtoTTQfDJUNrm5J8wzUXXWl5jsH7/NUlDU2nLliskpSrax6cGnQWy4yDHkSd+cK/iaVQ9Am90pkmawMMb7h7ZxIK+Hu9ekShdiPj4gpfdLKfvkLkMTnZ0VZA4F/8lEgAthbB98Ul8HcXjHGbbc6g36BillJ2RihItTWrylbO9uH53l6LEz325sS+lzK8+djJ4lltFF2NgigtZx+gPe/tASypUgZr/ZCvwVvPhGtSc7+80yobZgQUt2wUbZyobi2YMBOBnQH2JnMVOnynNEn4ZWjvgmGMa8rntI7pSR9Qqd4kJCPvsb8XS5PIoLKTTdTYITlOSgWq/2eUdgQP9QD/kSPICo7lQJRCf+3AiOfByhEWfOeGsjIIaYpSXfXnLegEH9w02CJjZ+LjQucuELna/du5hAAFxU/f1/2g=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7ecf308-0369-4994-b817-08dc6f7cc98b
X-MS-Exchange-CrossTenant-AuthSource: LV8PR10MB7920.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2024 16:34:52.8876 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Dvpr5t/CTK25cpWaDLWtDFCJSR4zVR4J6jlEpIFE/wOMlHJlzrOwGwt9u6YAGJjTwt51p0VgAFRoAdb8s8r0ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6226
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.650,FMLib:17.11.176.26
 definitions=2024-05-08_09,2024-05-08_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 suspectscore=0 spamscore=0 bulkscore=0 mlxlogscore=999 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2405010000 definitions=main-2405080120
X-Proofpoint-GUID: lHHyOw08BMPFH0829QzYu1LxzQrOOoO4
X-Proofpoint-ORIG-GUID: lHHyOw08BMPFH0829QzYu1LxzQrOOoO4
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
From: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

WW91ciBwYXRjaCBtYWtlcyBzZW5zIGJ1dCB0aGUgY29tbWl0IG1lc3NhZ2UgaXMgd3JvbmcuIElu
IGdlbmVyYWwgd2UKd2lsbCBiZSBsZWFraW5nIG1lbW9yeSBmb3Igc2hvcnQgdGltZS4gTm90IGJp
ZyBkZWFsIGhlcmUgYnV0IHdvcnRoCmZpeGluZy4gVGhlIG1lbW9yeSB3aWxsIG5vdCBiZSBmcmVl
ZCB0d2ljZSBhcyB5b3Ugc2F5IGluIHRoZSBjb21taXQKbWVzc2FnZS4gTWF5IEkgYXNrIHlvdSB0
byBmaXggdGhlIGNvbW1pdCBtZXNzYWdlPwoKT24gVHVlLCBBcHIgMjMsIDIwMjQgYXQgMDk6MDQ6
MzRBTSArMDgwMCwgWmhvdSBKaWFuZmVuZyB3cm90ZToKPiBGcm9tOiBaaG91IEppYW5GZW5nIDxq
aWFuZmVuZy56aG91QGludGVsLmNvbT4KPgo+IE1lbW9yeSBmcmVlZCBieSBmdW5jdGlvbiBncnVi
X2VmaV9mcmVlX3BhZ2VzKCkgd2l0aCB3cm9uZyBwYWdlcyB3aWxsCj4gbm90IGJlIHJlbW92ZWQg
ZnJvbSBsaXN0IGVmaV9hbGxvY2F0ZWRfbWVtb3J5IGJ5IGZ1bmN0aW9uCj4gZ3J1Yl9lZmlfZHJv
cF9hbGxvYygpLCBpdCB3aWxsIGJlIGZyZWVkIGFnYWluIGJ5IGZ1bmN0aW9uCgpBdCBsZWFzdCAi
YWdhaW4iIHNob3VsZCBiZSBkcm9wcGVkIGZyb20gaGVyZS4gVGhvdWdoIGluIGdlbmVyYWwgdGhp
cwpjb21taXQgbWVzc2FnZSBkb2VzIG5vdCBwYXJzZSB3ZWxsIGFuZCBzaG91bGQgYmUgcmVwaHJh
c2VkLgoKPiBncnViX2VmaV9tZW1vcnlfZmluaSgpIHdoaWNoIGlzIGNhbGxlZCBieSBmdW5jdGlv
bgo+IGdydWJfbWFjaGluZV9maW5pKCkvZ3J1Yl9leGl0KCkgd2hlbiBleGl0IGdydWIuCj4gRnJl
ZWluZyBtZW1vcnkgdHdpY2UgbWF5IGxlYWQgdG8gdW5wcmVkaWN0YWJsZSByZXN1bHQuCj4KPiBD
YzogZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20KPiBDYzogYWxleGFuZGVyLmJ1cm1hc2hldkBvcmFj
bGUuY29tCj4gQ2M6IHBoY29kZXJAZ21haWwuY29tCj4gU2lnbmVkLW9mZi1ieTogWmhvdSBKaWFu
RmVuZyA8amlhbmZlbmcuemhvdUBpbnRlbC5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2Vm
aS9tbS5jIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lZmkvbW0uYyBiL2dydWItY29y
ZS9rZXJuL2VmaS9tbS5jCj4gaW5kZXggNmE2ZmJhODkxLi40OWRhYTk3NmYgMTAwNjQ0Cj4gLS0t
IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL21tLmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9lZmkvbW0u
Ywo+IEBAIC02NDMsNyArNjQzLDcgQEAgZ3J1Yl9lZmlfbW1fYWRkX3JlZ2lvbnMgKGdydWJfc2l6
ZV90IHJlcXVpcmVkX2J5dGVzLCB1bnNpZ25lZCBpbnQgZmxhZ3MpCj4KPiAgICAvKiBSZWxlYXNl
IHRoZSBtZW1vcnkgbWFwcy4gICovCj4gICAgZ3J1Yl9lZmlfZnJlZV9wYWdlcyAoKGdydWJfYWRk
cl90KSBtZW1vcnlfbWFwLAo+IC0JCSAgICAgICAyICogQllURVNfVE9fUEFHRVMgKE1FTU9SWV9N
QVBfU0laRSkpOwo+ICsJCSAgICAgICAyICogQllURVNfVE9fUEFHRVMgKG1hcF9zaXplKSk7Cj4K
PiAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiAgfQoKRGFuaWVsCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
