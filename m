Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B938C369AB
	for <grub-devel@archiver.kernel.org>; Fri, 18 Apr 2025 20:14:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u5s5o-0008Nw-Ki; Fri, 18 Apr 2025 16:13:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u5s5n-0008NR-2p
 for grub-devel@gnu.org; Fri, 18 Apr 2025 16:13:43 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1u5s5k-00048K-On
 for grub-devel@gnu.org; Fri, 18 Apr 2025 16:13:42 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 53IJfrW2017170;
 Fri, 18 Apr 2025 20:13:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=2zXYiE2P9S62Av9of4WqjWgGCo3N6r73SiJj8JWgis4=; b=
 hWP4sodkLEb68V0I+tWlZXPRr+dIpcfNog5D4e4v5/bZopCW5Hse8WQ9Q89LOTTg
 xet2hIhoPpQiup6tbt4W0A+o4HrNo3gBxD0WZ3uksRZMfWd+W7Q7ZkRZdk5vvf5Y
 wNOxX8/8SO1gj3STlA6E1ft79pdol5unA+O5X8OtdPVyf7nBpfv3XG/sPIt2jw4v
 aYbT5ZGVfnFQScgjUsvrJPYAdp0rt6/jZcYLXg9RqzfxlU6Yu7nbyT2+6mawPFmJ
 pfEhZMjZS291BGhmXowd8tgCfU+8/sz81/H7DPdQtlM0TDcU7UCTvzI1gpkzFktI
 lWw+ATOOCiP+tym2B3jAOQ==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4616uf90k2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Apr 2025 20:13:21 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 53IIPraP031216; Fri, 18 Apr 2025 20:13:20 GMT
Received: from cy4pr05cu001.outbound.protection.outlook.com
 (mail-westcentralusazlp17010007.outbound.protection.outlook.com [40.93.6.7])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 460dbfhw49-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Apr 2025 20:13:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wzf4iR+gJN2ynld3cp0x+hJhyR99E3c2EvXzYB8DnV0vz5c5UM4Uh9XofOBxtDbSSfUplCMOgnebAKWDVDDiKH4fdsBUURVJgX4I5EiQVrebqdc4n5jCxIPke3htVs6OiomSeXyfUTroEAD9rsvDsgKa0Yw4JPBZf5BQXU7HFwo3QSpr/Gac1BLTnF4pTZuwPIF8k2C7FDTMzymIulurwiV6BDl3wExQpNQnxhTsTfKFMaLH7zx4ka3IjAppHZTWOnf3JxbHBOb2jtWxcwQjvE9ZWN/4AAnjQcQe8tIpKOhhbtjkDF/O4tTXtFO4lcSdRGPBk7AUpZ2dPHeCggouXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BYqU9jI2qk3peFBblWW58wLtXDzFEsvA2WX1I+JwMNU=;
 b=kuWirK9qkvymPgP8icBvDLFNPcPQqkiDEAZj1XDrp5qKam18ph22KufzNuMXSZmIWdyDdnLZH2TscFly+L5jhyBOva/0DMgXBoIhX28TNw8uZvDvDxCk6/lDOz7mhBnj8q84+pCw9cwbmwQSjyT3atEZEO43ywRKyawmXRMd5mlDvkfLT2oozSF1yV60SEJFNR01QF/goC1OdFXp2kE59ianH6hZ1RPYR867nY/+XwUU1lkGIW/ajM4YnpTe84UTcK1OjQP16/1YI9taTfXXwSHYmNeNstUXkdw6DUh3mpASVrzD/sJlG0tBcWuVHOfs72VTUcLACwJkjpvJ9qqnnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BYqU9jI2qk3peFBblWW58wLtXDzFEsvA2WX1I+JwMNU=;
 b=qyG2kNezmqVV5jksDqRiyv4n/rkUjP9XuorMLQWkKbaBm4iROM3sJwfnUXEO8K1DAqPta1SHsZggupryHs+GMXXRkMHg0ZPn6fZQUCk00QpncwVA7EOMx0Hhrs582PTdCzCsL0LhivPif1aDKIhVLa49KGEZ0UZ43yUziYvkKu0=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SJ5PPF842B33876.namprd10.prod.outlook.com
 (2603:10b6:a0f:fc02::7b1) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8632.33; Fri, 18 Apr
 2025 20:13:03 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8655.022; Fri, 18 Apr 2025
 20:13:02 +0000
Date: Fri, 18 Apr 2025 22:12:55 +0200
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v3 1/3] blsuki: Add blscfg command to parse Boot Loader
 Specification snippets
Message-ID: <aAKyR1Honnh5BBG4@tomti.i.net-space.pl>
References: <20250412035311.3067657-1-alec.r.brown@oracle.com>
 <20250412035311.3067657-2-alec.r.brown@oracle.com>
 <aAJ8QIHareAvxDoS@tomti.i.net-space.pl>
 <CAEaD8JP+JWw1dczQHFjTAK4GFDt3g7+cSLzNSKLR4pPa_vqCOA@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CAEaD8JP+JWw1dczQHFjTAK4GFDt3g7+cSLzNSKLR4pPa_vqCOA@mail.gmail.com>
X-ClientProxiedBy: FRYP281CA0003.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::13)
 To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SJ5PPF842B33876:EE_
X-MS-Office365-Filtering-Correlation-Id: 2727da73-e4a0-436d-d6ee-08dd7eb56c47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?iso-8859-1?Q?kJb9nsO1LvWYXpsZrMIDLnTUGWLvszn/3n5zGMYMwJYQaA1sLRGXTcqqAr?=
 =?iso-8859-1?Q?/sygvBqaf29wbDuFMjxFmQNrfxxjgL6yGfasujw+ypU6B58pTKpFsGwmhZ?=
 =?iso-8859-1?Q?KmBl3y/2MJgox1qIloVqdjY7qvjwuWrmvQ1rAC0N7/0gzI5h2qvHkSQqyh?=
 =?iso-8859-1?Q?UH4L8V1ZkXgmjZwjVVWllAitYCV8xzJXk3vPgS/9KJGQfIvVBaruB951R6?=
 =?iso-8859-1?Q?MWYLpI/XYVuglJA2Ywt6lE+aES832TZPjRrQGfLEN/1pHUCJ88LvauaCqH?=
 =?iso-8859-1?Q?ish6z7i0RyzPBZSXTiQqZiJvUOXQ954iL8BDNAbfWY0YIUSFZ90YAr0HXY?=
 =?iso-8859-1?Q?orGOJKP8DseRBbdrfrnHRhnXWrmCN5PjMThF3a3UdCU8/4axS53Mbz02oD?=
 =?iso-8859-1?Q?f91BRiId7Ayc7LYBG3LCyl7769n7ZmcQjq+dQ/pmgj1YagU9b5THdb4Gsj?=
 =?iso-8859-1?Q?MA0OntbfJ4aPGQ8IdRcwgFi5ZnSOL7Qogl9B5jpQCI/vrCeZsTLXY7frW7?=
 =?iso-8859-1?Q?AStCiae+HejwjeLO8Lg1h5svKV+M0vB5xI9tP65OHEdzweVo/qVJVGDjbG?=
 =?iso-8859-1?Q?ph6wp2Vb3uGU2DS9lltq2vQgsP3iuszSw1hYa1nkJ1PWiabj0ZTI4B/mEk?=
 =?iso-8859-1?Q?5ciHaH1dCvbz/672ur0Es8qdxBxdM60rp1RZteCgcANQrTGxretSLqdVhc?=
 =?iso-8859-1?Q?dCsrGABANRQ1ZWVV9B3LQKXek+YMibjm/ZnPfVkxOcTjkbA1KHdhoYnKjO?=
 =?iso-8859-1?Q?rgyxu9/M3Dw9SEgg31H30dNGBFdyCM9e1iyr7Bp0ChVqPZ6XuWeeWz1cvm?=
 =?iso-8859-1?Q?l6aaeO1PK81CkJKiQtva60C/n4iMxgo4XK2NT4CnbSFAa174DV0Ca9nr8U?=
 =?iso-8859-1?Q?8/9LFWbGFor3pa3QEUrlMQnACV5gRsG4Kdy/hzo08nch03ZjnAE0EXu2ot?=
 =?iso-8859-1?Q?sdcpUhstF/RstRftj5e4elaGSbu37iDlU0rDCKfPqrlGp5L1McC1bai5u/?=
 =?iso-8859-1?Q?ZrDjvnn2+jelpU78XnXcV5ztkn+p4+ptP43wXwB9sD8Pm2OACW3F0jwm2V?=
 =?iso-8859-1?Q?5Qzh7QBVQ9VSxOnkn8RLDPkYGygEEu0QgeguGksTX4efYwEdYMIvaNRfsC?=
 =?iso-8859-1?Q?tvI0Zzg1zqtT0ZVuWlveDpKsQlfQW8AqBqGK4VXthUbY5UOjHC0Yr+l59m?=
 =?iso-8859-1?Q?402jyAS+6b9smDAfRE1sOG/Y201FR27Q0OHKAfGNiiR+yJNhLqL06NAPuh?=
 =?iso-8859-1?Q?4nbvHSfpiausNEmCJOb1eEzP/txiLeKqCmJduVLGo6u7dNatq0Iy2iBZng?=
 =?iso-8859-1?Q?vQaLw7+hKonju4lYGFTzyTNMDstYwwG4HkhA9fhLcZeekQuU1KqWJ8BE23?=
 =?iso-8859-1?Q?ZpG5hbvTRHOHkGZveKRLLEhFvQmYJprw21de1Th2EPKedqq+0Vl8TenPov?=
 =?iso-8859-1?Q?/aem8dikFVXksc8lBS4Sn9myeKjyRk8Hol0QjjH4AKiaW2xsEJiMrslmYc?=
 =?iso-8859-1?Q?0=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?P3qSba9wnWwBuN2/3WiP02i4+7etO4aDV1x1G+0z4uWjOHKdoZ4AJ7BZaA?=
 =?iso-8859-1?Q?F8xUcDQ/1dYlqMpG0UxBEbNtCjkG9ZdHVZ0/7OgqKvin9LHnE600pi9Mgi?=
 =?iso-8859-1?Q?gTE5biJ5uReL6nU+JD12nXTt7besuQAVfXLP57Gj7MpICH/DcCvbUrv2WJ?=
 =?iso-8859-1?Q?7GluuID22q/GCDJFehlOgsg1EQu01mwfJWt8c5OCpzOrJYmC2NOlOVkOpP?=
 =?iso-8859-1?Q?uNPG7hvsD16N05n6yjJ1IYFemLPHiBUrGhEJCnx6f86aH7jmQ3pem26S72?=
 =?iso-8859-1?Q?evegDvoGjJ9DH3u+2R080sOM+6pCIx1RZhEc3TR5wSw3ea+zyKybITih9W?=
 =?iso-8859-1?Q?RbZASZ3yPU6a2l8o1m5HWRjiF3bZi+ZUn+2bIakSa2cI/ozjcpSfgp/XdR?=
 =?iso-8859-1?Q?ONIfrl7EOlBxp8k/P340Gj5KggTHxKHYdkeJaHIcWU2Mu202c5V28Le7B6?=
 =?iso-8859-1?Q?G3CTmnzE7aKi/Hlg6L0w5YaNJJQfQJWlSeHviiw7udmQ7x3JbBTQdvkBQm?=
 =?iso-8859-1?Q?Ft5bSXI4Ehbgg+ozBitojCXC4Xk8NV53Xipv7rhjEHEw6QHsuG7uy9qZo6?=
 =?iso-8859-1?Q?ZRN5Z8Lj8MKn//ZyvTcf/4nVJLZnmx6S9S0DinwIjvfBZINGGlcmmRz6pP?=
 =?iso-8859-1?Q?Q/+s/ls9+sRX6EMRujw+TKnjsQyCe4Nuojy3SaWIsV7bB+wDZxp2S6DWAz?=
 =?iso-8859-1?Q?l3JiJABaXc0CZFacpDlR2AidqpRhsFoAf/YneApRZ6x5SW5WJzgXSyYA8y?=
 =?iso-8859-1?Q?xhee8DItRzYb1L07pGCMODIWT9ygTpVJwMifXJGlDiS7M27lL/oFKwSM8o?=
 =?iso-8859-1?Q?17j3qK33Gn2MhHV5fp4ahd5ozvk7fc/H1s7srd7h7o1P2s8k31QDtby4jq?=
 =?iso-8859-1?Q?1EdYYpmTIvAp9u0laEE7Nq0QFWKh0YYyYMKHR/blIHwVqLQ6MXTEMlVfes?=
 =?iso-8859-1?Q?9qBP9nB+MNVaZqYIOLUH263l924yuAKt4oQEnn55RqEzGV1auNiCzz9OLh?=
 =?iso-8859-1?Q?qPWbRiXwxOiRcmGi2sg6w6RTtBwreqn9tulKk18RP8fvNan5A7HWwSzAnK?=
 =?iso-8859-1?Q?z1sCuAENrNDRlzOK4MNF93ytQSOx6dT9T3QQDzBwGA7HfgSSV5G17J0kfH?=
 =?iso-8859-1?Q?uvuIzM5MEvX1pmc8VNuIm6Mbq0soLD+5B9H9dW7nNANjMef0/9foe3YMtH?=
 =?iso-8859-1?Q?bkStaad+dNZ0v8KGtPAYo3sGnSmy7QjtsnB51eZgHM2WPvBIQ3QaSQb2c0?=
 =?iso-8859-1?Q?9AJWFbYEahqpxIJBkWhtVr8lw9ZrkbX5PrEj+fyiLaikSiw9JxyBYVaWOH?=
 =?iso-8859-1?Q?ay+RcPoUG2eHUKYrulue4Wf/oX5tfkiGwJ9UK0nXG+VRpITVdkel4/vbWg?=
 =?iso-8859-1?Q?ML0S4ChheImhwxFr8B7jWzJk+WIdiiJXvB5owusS7hCEKtvZjFwsYXKrmp?=
 =?iso-8859-1?Q?aJDOJwJMkcdHLdYORHItoIJpqOI06GFww6w1IzA94z4wWG2gUSk018EvTe?=
 =?iso-8859-1?Q?DYkRfYTwN90BU5lttOKWNStdnWTSMG3ZgXWV8tLQx22T61mFIvxrxViRGF?=
 =?iso-8859-1?Q?vV/8jbrshJkugROlwVnNeiHu95wV51k67R0YCSux1k+TLJ819YBAlMq0Ox?=
 =?iso-8859-1?Q?Ne4bF+YlXa3QEmdmqsoqU63wwSBzw9v6qU?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: jAzhrkICwFwOSkVmk0WY/g34ET/MsHhH5T3Z+LtroP+iq1Cu7SRN55VuRMWnjkpIMw0x/vo1ARbCjT/pCpJTYfbxvdjGgbu5gGKK6VQ5aeKbM6BtMOkD+JIJZIPkrLvpBm0vG2iIlSyZc0fiWIQqQD73anS4B2UlNfvTMIqeTZCwYqBZ8/y3OHrP/Uurpql9NjfPzHRSW3yMZqPevmfL/el7MgJahDR43DlW9chhzfhMCDxwznesSXZdcwQGhkcgziwsapCvSuwGZWz6YGlSw3SakbDkXwsi+vDgGGuuIHdLbobNHozwFDx3ksd0PtRpGgoNU/8hVW0G6Bm54ltzwo/qmba8AZyvosDtCGL2YHz10O/V3oqjXEdBFhvMmXzxIxWiptaMp83zpDVPzgpldJal9p667HLGMLBdPz5iHgf15tz19KyzQjvD1zugTlrX/WrYtOEYEbCDheYu2VP1wyrzeepK4+SLehUflt+03MzD8u1+oYmqs/1ERxn5QK6LFXzPTMeb/Wo+h2DXyMqouSkYmkXwZoDoIZ7/CAEwsZ+4uWQpWFJKOtduePyA4b68rjvaWou//WlKSkmsIT4twCvmJrDGBOY8Ph0JfeoGfq8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2727da73-e4a0-436d-d6ee-08dd7eb56c47
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Apr 2025 20:13:02.9016 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LEGdobmqmqDcs/9gD7igcV12jepk4b6vjgWohCayL8Q7LQz770NCUTASvRrghwNUKvgyqS6rq5uTAvruJGTfIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF842B33876
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-04-18_07,2025-04-17_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 phishscore=0
 mlxscore=0 mlxlogscore=999 bulkscore=0 malwarescore=0 suspectscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2504180153
X-Proofpoint-GUID: 0UMDk9HOLQz2X8o9iQu-MhzES_-cFCgS
X-Proofpoint-ORIG-GUID: 0UMDk9HOLQz2X8o9iQu-MhzES_-cFCgS
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.268,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
 Alec Brown <alec.r.brown@oracle.com>,
 The development of GRUB 2 <grub-devel@gnu.org>, christopher.obbard@linaro.org,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBBcHIgMTgsIDIwMjUgYXQgMDc6NTQ6MDFQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gICAgICA+ICttb2R1bGUgPSB7Cj4gICAgICA+ICvCoCBu
YW1lID0gYmxzdWtpOwo+ICAgICAgPiArwqAgY29tbW9uID0gY29tbWFuZHMvYmxzdWtpLmM7Cj4g
ICAgICA+ICvCoCBjb21tb24gPSBsaWIvdmVyY21wLmM7Cj4KPiAgICAgIFByb2JhYmx5IHRoaXMg
c2hvdWxkIGJlIGEgcGFydCBvZiB0aGUga2VybmVsLgo+Cj4gICAgICA+ICvCoCBlbmFibGUgPSBw
b3dlcnBjX2llZWUxMjc1Owo+Cj4gICAgICA/Pz8gUmVhbGx5PyBQb3dlclBDPyBJRUVFIDEyNzU/
IEkgdGhpbmsgc29tZXRoaW5nIGlzIG9mZiBoZXJlLi4uCj4KPiBCTFMgaXMgc3BlY2lmaWVkIGZv
ciBpZWVlMTI3NSBleHBsaWNpdGx5LiBBbmQgdGhlIHNwZWMgYWN0dWFsbHkgd29ya3MgZm9yIGFs
bAo+IHBsYXRmb3Jtcy4gV2Ugc2hvdWxkIHdlYnNpdGUgb3Igb24gYWxsIHRoZSBwbGF0Zm9ybXMu
IEFzIGZvciBVS0ksIGl0J3MKPiBjb21wYXRpYmxlIHdpdGggRUZJIHRocm91Z2ggY2hhaW5sb2Fk
ZXIgYW5kIHBvdGVudGlhbGx5IGNvbXBhdGlibGUgd2l0aCBvdGhlcnMKPiB0aHJvdWdoIGltYWdl
IHBhcnNpbmcuCgpVZ2guLi4gU29ycnksIEkgbWVzc2VkIGl0IHVwIHdpdGggVUtJLiBSaWdodCwg
QkxTIGlzIG1vcmUgZ2VuZXJpYy4KCklmIHdlIGFyZSB0YWxraW5nIGFib3V0IFVLSSwgSSB0aGlu
ayB3ZSBzaG91bGQgZm9jdXMgb24gbWFraW5nIGl0IHdvcmsKb24gVUVGSSBmaXJzdC4gV2hlbiBp
dCBpcyBtZXJnZWQgd2UgY2FuIGNvbnNpZGVyIG1ha2luZyBjb2RlIG1vcmUgZ2VuZXJpYy4KCkRh
bmllbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
