Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7134CEE345
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 18:01:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLQ0P-00030N-Cr; Tue, 18 Nov 2025 13:00:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vLQ0M-0002zu-Le
 for grub-devel@gnu.org; Tue, 18 Nov 2025 13:00:38 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1vLQ0K-0005CB-9e
 for grub-devel@gnu.org; Tue, 18 Nov 2025 13:00:38 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AIHNOnF002531;
 Tue, 18 Nov 2025 18:00:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:message-id:mime-version:subject:to; s=
 corp-2025-04-25; bh=ZJGYC6qZjlt/7h4p1Oeko6wPMmcInml2waabOy6MrAI=; b=
 pm6oOdYWBXbMmwVDToXNFLb2BzOBgJ6beh/4MB1fS82/ZwYc2fJJOG26u9lGuM1H
 Tx9gVbW3WMqV7Z+0ir1QoY05NcVPphKeY7SewpSe0AwjJ1SgYeXECwBbUYEl+iRv
 HgLYez7Y3y6mYPqzATw0Am5IE86qxSyAUWL8p9kY27qMzitTO7ifqhV4o8Ga0O8m
 UQF6jhITwGXFE5A2W47PTxOJbx97wZZKYVpOfhIOY2ykmHi/JynaMZ6IZGg8Y8Sy
 KhmbLNWWDCjf8EFNK2ta3kTDRkyYpPOHbwwxuIAc6EMBXg1UZ7ZScwKBaRKfMCsX
 sYLl1jLPrcIBwe1nQ1Z+Zw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aejbpwcsu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 18:00:31 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AIGp6to002638; Tue, 18 Nov 2025 18:00:31 GMT
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11010064.outbound.protection.outlook.com
 [40.93.198.64])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefy9g49s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 18 Nov 2025 18:00:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NQCuxrAfq6XaHqFRzxKDDjLG9sJM5V1FBqTPlIQbfgiiCJQoF8y3+whaOH8k+EKqPT2ZUKG29f2ZT04CPdEkaCl4ojEX/PC9GxfHursncceoEgGc2+29nCM1Fv/WRkWfG6n7cQeuWYiPlKYhwVOHRCX0ycHm+IsOUvBVKHy1lofmwUJ0y12O1JCpFDzJ4nyPaI5fXFLFj5z5+TqXExVSyAqXf1t7DzSnRYESMnByRX0NR58/y3AQFz9UIi8Dbi4fQ1aIYvc4L0B7GeADB5A/QFMNKsWoTogu0EwDzgansx8ObWvQVR7GIB+LNF4+nCFEM35ktPCZHhwZm+Um4ol4cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZJGYC6qZjlt/7h4p1Oeko6wPMmcInml2waabOy6MrAI=;
 b=Th7Psr8g767pkk2+hmyW+vklmzSfm9Q5+j79iVePmbpWFTDUOTmRGAHAPvZxLID+rG2ihIVJ/H1jIbqW5EjEjn6Y8LO/WNkpfYOB8US81zyscO0qqpJ9WwOpjMSAOjDyqI0u9c6RmcyhKtsmSr2P2A3jLNOv0ldmekHlMvFW02fLm8c2XE51JoDS7kNYlLMs3ic/5iKpRkGZYmJXNyqUFVdMU0gfndyepFjdpFkkGc8KuFGXHfIvZRn7OAHfovfLi7VeOY0ML4WZZRIyB0ctcHyx33z4ToqPbcMUfY583y0gJ8djH+Qz+wsUTW2qPPINWLo+3hhxeN7tZlNU/GA3pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZJGYC6qZjlt/7h4p1Oeko6wPMmcInml2waabOy6MrAI=;
 b=OX6pncYv/ssP2rq4kon+FdnkY/TCMeMWfZtkgeHUSyWuL6b6adwEdtaYyEnJpTaWMhU9lMcmADZsEtiv1fc3v1SILbozfO+EXekL75LckT/NI0pAJ+TdP1wwLCxUvI3YR2a6W7WLA+2dtnRYkfe7VWbCmImBpAPjEBDa1xdgQNs=
Received: from DM6PR10MB4124.namprd10.prod.outlook.com (2603:10b6:5:218::18)
 by BLAPR10MB4963.namprd10.prod.outlook.com (2603:10b6:208:326::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9320.21; Tue, 18 Nov
 2025 18:00:27 +0000
Received: from DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b]) by DM6PR10MB4124.namprd10.prod.outlook.com
 ([fe80::b254:4bfb:b53:233b%5]) with mapi id 15.20.9343.009; Tue, 18 Nov 2025
 18:00:26 +0000
To: grub-devel@gnu.org, oss-security@lists.openwall.com
Subject: [SECURITY PATCH 0/8] GRUB2 vulnerabilities - 2025/11/18
Date: Tue, 18 Nov 2025 19:00:13 +0100
Message-Id: <20251118180021.2890-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-ClientProxiedBy: BE1P281CA0342.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7d::21) To DM6PR10MB4124.namprd10.prod.outlook.com
 (2603:10b6:5:218::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR10MB4124:EE_|BLAPR10MB4963:EE_
X-MS-Office365-Filtering-Correlation-Id: 54dff12f-75d0-448d-4b05-08de26cc59fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?91Y8Zx7ncoQVKwQnQqGbX7Sm1+cmiecPdfmcUfX7lExtXGU8inRYYpPHWEPu?=
 =?us-ascii?Q?JYMlOYq+S2B+dxDZb16Y6qhSPaZeVHP7ntSZJhdbNl7fB8twuJl49bhNILxb?=
 =?us-ascii?Q?2lQO0FZ9Qr/3c8SPtI/QWOxontmMHbr4xEYbaqeCOGW8SA0JIahdRv5sEn0x?=
 =?us-ascii?Q?vErPvARqm0HkhTfXTRT5t8FGjZydQXMTH0J7HYujLyZV3OM+9YOxsKQrSMcb?=
 =?us-ascii?Q?AYRqrlhNEHETIo+YAZmt987gTtGllLWabeu5paRfXM1NA10aQJzKF9YQxUeM?=
 =?us-ascii?Q?hR7vCjZ6oS9JDatg97GTFgHqL7vD+gfBPm/pTRIlhjrxA/Puc3SDNoPL87cH?=
 =?us-ascii?Q?sM09aUcVYP/65KrIZNpVip5wgeu+jm/dfot9qZG/Q/TN0N0b1jkaACez2pM6?=
 =?us-ascii?Q?DObMrnAQ2rY7WVpJjMsKtvqSEJg+03wCX/NIowDFJwGpCkGW9vLFHVB5RSFo?=
 =?us-ascii?Q?MbK2g1h/u3dhXc4Ewqt/sqnBthrEKtdOCjZrZ88h3+qIQqt/W4PTfqJPrM5J?=
 =?us-ascii?Q?qMScVE05b25DjkAf1x4l1o/KVFj+C43oRuul32gA+PKIM6FW7K/45/PWGC5N?=
 =?us-ascii?Q?FBLuBa0dx9nvcz5hf0/CC1SeUa/6DNmO505qIxjGaQfZcvbKQs5s88qkwLmz?=
 =?us-ascii?Q?MxCLxa7wnrpESqbzY7TjBuDiKzQEi7MP9Kct2DoiRf174wRnGcBOoy1VQfgz?=
 =?us-ascii?Q?zMLnw8AS5aqyQPoRZdT3R29iLRxMkqECzZsUOkKxybtRbeIK2QC/X42Q4kf6?=
 =?us-ascii?Q?DCzVVJEF79WbttvMxgXfG9VCWdaCSlUWEIxU1ey5fGG3bit4BhgOKAEh5pIS?=
 =?us-ascii?Q?toGbPTDMV45tGAtq9vODakUkux8LkzbMiKNjDyF2Ba6+zd8ZsKSKIm7yCjQD?=
 =?us-ascii?Q?ilPuWVpwwMb7GupS4xSw7b7Hnc5zBvEdibmmrDFqy20uA0ORwDmvd6JmtJyv?=
 =?us-ascii?Q?a9Y28jQPK5Cyf6whH9d4biRlQSq+1SNsI/+jxJAirHv/YL8raJyOWyZC2iSQ?=
 =?us-ascii?Q?kD6hCSBEDYUzK05K3VAVTM83C+xuTEOM0idl8g6L+IyLoCKp/9wGYaWjnsHt?=
 =?us-ascii?Q?wqI/47xE6sabEQ1JnlkR1F09iiYvIRwi3uUQyODYihUAjuqRdQ3cFmiWiKrc?=
 =?us-ascii?Q?d2CWizWY3StSShgloGzWlhX5ZkZ/pZvJvmSoiSEgnYu03dTi0i57T3OkBgti?=
 =?us-ascii?Q?tpnWO0jfeAyzv0mHhrHNy7UNo+m5qPxeqXEpA2wDjq7jgEDLrcxACQQM+z8m?=
 =?us-ascii?Q?6y1Uk+ZlQfLIQe2Ou7/K4tPxq2nirqOYcayu2dnWfELzvqrW1ks+QagAUrkm?=
 =?us-ascii?Q?bFkgKM9Ypy0GDLqJTeLu8XiMqVqL91TMQQ9L8GbxR4rTrns/WXgjfhHU9MSe?=
 =?us-ascii?Q?EJnnnnQaVxthhJVTeYBoSZo11YEsOF26iaIdzBsodyAcanujnjMR/VR0HC1B?=
 =?us-ascii?Q?FBwfUcmMF77UNOU7HpXcS7pkifhutDo2Q27R+ew0WVjfIWu4Uavegw=3D=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB4124.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fvWw6p/kS9BAa/gElZF/zVuwJ/wOVGVxX6p4DbBa0YJhN5uSDIL9ef9V1b18?=
 =?us-ascii?Q?wOpwXOBdamZcOeuPC/rjUsct4teCGdkwfYzy+W/3A2Xtqxhx7Ypo7vVe3bPO?=
 =?us-ascii?Q?pJyBDr0kG4MgKTlPRYVykHP45eWkM2t0OwRLPXUMFYDSUpy27zR4XGRn1S76?=
 =?us-ascii?Q?KfDIw22eY2LPNdKbDkEDKp2N8Tamq42pDpttZgBNoarniFNZF+OnfAJr8f29?=
 =?us-ascii?Q?r69uUt/T/FVwECSI+BwOcP2sq88ELM8YMdlCbm667d7S4MvzCQ1k4y5/YCMg?=
 =?us-ascii?Q?3/hLrqgXpQklmMUNKxdZlDMu5s9HH1a9OJzPvrIswLvLQiT7YF2li6uaJHDb?=
 =?us-ascii?Q?VXiT4h+fxndsnQ1oeIAOg8Ykh3xj2cpQF2WpRJaNBeJpUbLk6dfwPeqB/hBy?=
 =?us-ascii?Q?/pmb1RaO6gkJIMfew/vUlB6gCYuAcLXx+M4HuoT2ucapQ277pBIX2x/8i/Bh?=
 =?us-ascii?Q?pLVqHcUy+snWEp1D+gtu8GZ2cbCi8VdDj5FTAg/KqOFTbUSieixh3P/2i6Dl?=
 =?us-ascii?Q?fvZYxuCr4YvU4TEgixOTxEdlqGMGmqpAbziqXO5DTi7HcUI92LFjQMOzbgrH?=
 =?us-ascii?Q?F1MHcpexV8CH0rmgLRdR2xjHiRCYUn3mmhYZO1d187I24aQSR4cAJL2M0/Qr?=
 =?us-ascii?Q?jdcB2zannbrXNiDqkPvHrlcZQh9hIlJtVMiJ9PSlyvj2mGf7jm8ajNYVnaX0?=
 =?us-ascii?Q?2kOXi0StH2SFaw/X6Pz0wzrafy4c+8o+fq8Bsw2BihFmSw5X15QJN19NUkWs?=
 =?us-ascii?Q?Ewta3DjbpKVoCR5tZbTsXYxpxacXbxiMl26Ir2425rgVnFCqApCTD5H7mdAB?=
 =?us-ascii?Q?93Colr9hm7Q2O8Q6yTkzl2+aUWIcYz6jM5/1yDYktrcYvAiz0Fa7tqwI7lrX?=
 =?us-ascii?Q?OwLtZ2OVY7lyL1HX5vzNkpfPgTNngNHNUO8qQUJ1oESk85bkGhLwJ61aG3sz?=
 =?us-ascii?Q?QV2ZHUIkBOFXZwcdDjdf9L+73YCz1VSxmo4dRQFhcOpUx2cpTaDh2wsdB+eo?=
 =?us-ascii?Q?KATB/lMuaweyfmKzMYx4LGPa7pqj9zuF9B3s9nxecx46SOzlWNHDtP41HkcG?=
 =?us-ascii?Q?B8jmGDs0TA05g2JhREpuXMqvyBkGA9PXUc1fzKAZ+3FhY+IzUZNaQzPgw24H?=
 =?us-ascii?Q?ER1frjYjxjNvZN4eraDYGHTX6seeHhcsxgdg3I2ZAkWmqr651mDNZyaGk9tw?=
 =?us-ascii?Q?lNHqjpRb3fSQ/bMhamMl60OnK3ZXnQOhUagEmLOyoGLNq8nytbg0nhoRTw/w?=
 =?us-ascii?Q?0uJCusPjQiYA0MDgmgksJ0tcK1dFrCPTweuW7LjCaWpbBZwkc3ieNJ6gSYrG?=
 =?us-ascii?Q?h5WcYNGcCY8mWvhk8zkApT1Jwe4R27S35y0RjKc5KSGJn9pci8uvPCEZC8WR?=
 =?us-ascii?Q?Cn7cMbaXD/XiZ9+5SZYYCeRiPCEahV2vRM0cj5fpEBihARwX1MG28HvTFFQK?=
 =?us-ascii?Q?jwsw5+nvpAqNvXrEyXrJUbjzV0f45vudj+Eus4gDQadQzPu/AFrlMq8dOtNv?=
 =?us-ascii?Q?wH9Kmi5X12ATxAjx+dq0Xig8QAeqrTerVFv+mOwOEsmojOym+d7AmRRApc+Z?=
 =?us-ascii?Q?eVWVmDDWRnl1l3kx2DLCIx0QepCfQJPIlw2Oj9hP?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Wlq5VhdiRphsQ6b4RJcYOom/9GEGr1BEf2tbwjvddAVS9X22Ia2qan1kd+ISmw6RDnUQ3tyhPhjXRxRkbMNVgAuqtxj71O9hvyVNm1o9H2D+cOLpL1Xk/bzlwvegO6NETn1UGpdoDkOrVnUCfSSwARW3xJ6jfxMxpzkZWWAfqPDCQa6e9utn4642g3bb1wfCER7ApAsHA6in0wJtyk+ogfczLzlIltpNrdBk3tgbqMy+mD2t1GHewOUk6mY5B9MMQehUSukCDmQkaNfovECQkG/KKepavu1XTxgokwUjJTLeOsGJnF3R68+gdGuqCa29RHf/GOTfm32/mdxhNnazDop2E/DDcLkKq3E8CyvLE2sTSPia90mvA1wgtnU4axQEJZG1QxOo54P1d2mPN1i/d9m7uArp2FcaZXM7SOh4DqrDRiY2BruKxOQEA/XD+Wp8UqL0l6Li/V0x4JbYiGFXvC8+atGnW0HLOADwAU9R/khd03efxwKlJKMEUmuNPFDBEaktoVHCs0xbkQsY38zZfpl9h67NhiqdyNFbmq6bxWyjtXJ4MI14TYlXu1pct40NaDo/kTE7oGnH+X1xJje/2xJARtdXux8Pd3b2O8dWqoA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54dff12f-75d0-448d-4b05-08de26cc59fd
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB4124.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Nov 2025 18:00:26.0310 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CitF2ymJGibonBAXl6i4dS3zSPB+hiVnd7uzfTUeZM1GDKCBpREOXo6HdvJfR45NOgftm9IwAv/RvbMG5Qwjjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4963
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-18_02,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 phishscore=0
 malwarescore=0 suspectscore=0 bulkscore=0 spamscore=0 mlxlogscore=999
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510240000 definitions=main-2511180145
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfX5TNsyIlFq+mE
 FSf4Sg6WYHKckxpHT0RxhAeTky6V5khE2atQH1QMLIHPsW5oRrG3+tNJQZRkneyu0P5X041thOa
 k7ED0EzlrVKzDZCE2XzzhlA49s/vED+NdW4XGFdQQl+ybmoc7Apirn9F8xHUe73VAwyNmNPtDXS
 6ClU4nK0nVo7iLIwFwmPVAY9RsAMJTSRst9fT8lMq1Sj8TGksmzX4PCmUYYdUBdSix2FgryXWP0
 L5zXTPv47gEQo3TLOqkqFcSHRLLlNR39vuHv6dIZchAIPrB0wWTHtUx5xVq4owaKGWxoKA70udj
 uqA10D7wEWf/h+lC4IiApVI8Qu1Td55tKkmvxt588awhviWaDMLpyieZTt2gXhYcOes54Sul/2Q
 LTTaIeTAbJwMYf3j1ibpdKi7w1MT2w==
X-Proofpoint-ORIG-GUID: Lh6a7-ys9OqO_eRmUN2xOQsnqHE6ZFyb
X-Proofpoint-GUID: Lh6a7-ys9OqO_eRmUN2xOQsnqHE6ZFyb
X-Authority-Analysis: v=2.4 cv=a+o9NESF c=1 sm=1 tr=0 ts=691cb43f b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117
 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=6UeiqGixMTsA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=gR1thqXsAAAA:20
 a=mDV3o1hIAAAA:8 a=xWRDalHOd-tHIVyZa5UA:9 a=bA3UWDv6hWIuX7UZL3qL:22
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, alec.r.brown@oracle.com,
 glin@suse.com, mbenatto@redhat.com, mchang@suse.com, meissner@suse.com,
 tf@miray.de, volticks@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgYWxsLAoKVGhpcyBwYXRjaCBzZXQgY29udGFpbnMgYSBidW5kbGUgb2YgZml4ZXMgZm9yIHZh
cmlvdXMgc2VjdXJpdHkgZmxhd3MKZGlzY292ZXJlZCwgYXMgcGFydCBvZiBhIHByby1hY3RpdmUg
aGFyZGVuaW5nIGVmZm9ydCwgaW4gdGhlIEdSVUIyIGNvZGUKcmVjZW50bHkuIFRoZSBtb3N0IHNl
dmVyZSBvbmUsIGkuZS4gcG90ZW50aWFsbHkgZXhwbG9pdGFibGUsIGhhcyBDVkUKYXNzaWduZWQg
YW5kIGlzIGxpc3RlZCBhdCB0aGUgZW5kIG9mIHRoaXMgZW1haWwuCgpEZXRhaWxzIG9mIGV4YWN0
bHkgd2hhdCBuZWVkcyB1cGRhdGluZyB3aWxsIGJlIHByb3ZpZGVkIGJ5IHRoZSByZXNwZWN0aXZl
CmRpc3Ryb3MgYW5kIHZlbmRvcnMgd2hlbiB1cGRhdGVzIGJlY29tZSBhdmFpbGFibGUuCgpGdWxs
IG1pdGlnYXRpb24gYWdhaW5zdCBDVkUgd2lsbCByZXF1aXJlIHVwZGF0ZWQgc2hpbSB3aXRoIGxh
dGVzdCBTQkFUCihTZWN1cmUgQm9vdCBBZHZhbmNlZCBUYXJnZXRpbmcpIFsxXSBkYXRhIHByb3Zp
ZGVkIGJ5IGRpc3Ryb3MgYW5kIHZlbmRvcnMuClRoaXMgdGltZSBVRUZJIHJldm9jYXRpb24gbGlz
dCAoZGJ4KSB3aWxsIG5vdCBiZSB1c2VkIGFuZCByZXZvY2F0aW9uIG9mIGJyb2tlbgphcnRpZmFj
dHMgd2lsbCBiZSBkb25lIHdpdGggU0JBVCBvbmx5LiBGb3IgaW5mb3JtYXRpb24gb24gaG93IHRv
IGFwcGx5IHRoZQpsYXRlc3QgU0JBVCByZXZvY2F0aW9ucywgcGxlYXNlIHNlZSBtb2t1dGlsKDEp
LiBWZW5kb3Igc2hpbXMgbWF5IGV4cGxpY2l0bHkKcGVybWl0IGtub3duIG9sZGVyIGJvb3QgYXJ0
aWZhY3RzIHRvIGJvb3QuCgpVcGRhdGVkIEdSVUIyLCBzaGltIGFuZCBvdGhlciBib290IGFydGlm
YWN0cyBmcm9tIGFsbCB0aGUgYWZmZWN0ZWQgdmVuZG9ycyB3aWxsCmJlIG1hZGUgYXZhaWxhYmxl
IHdoZW4gdGhlIGVtYmFyZ28gbGlmdHMgb3Igc29tZSB0aW1lIHRoZXJlYWZ0ZXIuCgpJIGFtIHBv
c3RpbmcgYWxsIHRoZSBHUlVCMiB1cHN0cmVhbSBwYXRjaGVzIHdoaWNoIGZpeCBhbGwgc2VjdXJp
dHkgYnVncyBmb3VuZAphbmQgcmVwb3J0ZWQgdXAgdW50aWwgbm93LiBBZmZlY3RlZCBMaW51eCBk
aXN0cm9zIGNhcnJ5IG9yIHdpbGwgY2Fycnkgc29vbiBvbmUKZm9ybSBvciBhbm90aGVyIG9mIHRo
ZXNlIHBhdGNoZXMuIE5vdyBhbGwgdGhlIEdSVUIyIHVwc3RyZWFtIHBhdGNoZXMgYXJlIGluCnRo
ZSBHUlVCMiBnaXQgcmVwb3NpdG9yeSBbMl0gdG9vLgoKSSB3b3VsZCBsaWtlIHRvIHRoYW5rIEFs
ZWMgQnJvd24sIEphbWllIGFuZCBUaG9tYXMgRnJhdWVuZG9yZmVyIGZvciByZXNwb25zaWJsZQpk
aXNjbG9zdXJlIGFuZCBwcmVwYXJhdGlvbiBvZiBwYXRjaGVzIG5lZWRlZCB0byBmaXgga25vd24g
aXNzdWVzLiBNYXJjbyBCZW5hdHRvCmhhcyBiZWVuIGhlbHBpbmcgd2l0aCBhc3NpZ25pbmcgQ1ZF
cyBhbmQgc2NvcmVzIGZvciB0aGUgaXNzdWVzLiBUaGFuayB5b3UhCgpEYW5pZWwKClsxXSBodHRw
czovL2dpdGh1Yi5jb20vcmhib290L3NoaW0vYmxvYi9tYWluL1NCQVQubWQKICAgIGh0dHBzOi8v
Z2l0aHViLmNvbS9yaGJvb3Qvc2hpbS9ibG9iL21haW4vRGVsaXZlcmluZ19TYmF0X1Jldm9jYXRp
b25zLm1kCgpbMl0gaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9naXR3ZWIvP3A9Z3J1Yi5n
aXQKICAgIGh0dHBzOi8vZ2l0LnNhdmFubmFoLmdudS5vcmcvZ2l0L2dydWIuZ2l0CgoqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqCgpDVkUtMjAyNS01NDc3MDogTWlzc2luZyB1bnJlZ2lzdGVyIGNhbGwg
Zm9yIG5ldF9zZXRfdmxhbiBjb21tYW5kIG1heSBsZWFkIHRvIHVzZS1hZnRlci1mcmVlCkNWU1M6
My4xL0FWOkwvQUM6SC9QUjpOL1VJOk4vUzpVL0M6TC9JOkwvQTpMIC0gNC45CgpUaGUgbmV0X3Nl
dF92bGFuIGNvbW1hbmQgaXMgcmVnaXN0ZXJlZCBpbiB0aGUgbmV0IG1vZHVsZSBkdXJpbmcgbG9h
ZC4gSG93ZXZlciwKdGhlIGNvbW1hbmQgaXMgbm90IHVucmVnaXN0ZXJlZCBhdCB0aGUgbW9kdWxl
IHVubG9hZC4gU28sIHRoaXMgbWF5IGxlYWQgdG8KdXNlLWFmdGVyLWZyZWUgaXNzdWUgd2hlbiB0
aGUgbmV0X3NldF92bGFuIGNvbW1hbmQgaXMgaW52b2tlZCBhZnRlciB0aGUKbmV0IG1vZHVsZSB1
bmxvYWQuCgpSZXBvcnRlZC1ieTogVGhvbWFzIEZyYXVlbmRvcmZlcgoKKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKgoKQ1ZFLTIwMjUtNTQ3NzE6IGdydWJfZmlsZV9jbG9zZSgpIGRvZXMgbm90IHByb3Bl
cmx5IGNvbnRyb2xzIHRoZSBmcyByZWZjb3VudApDVlNTOjMuMS9BVjpML0FDOkgvUFI6Ti9VSTpO
L1M6VS9DOkwvSTpML0E6TCAtIDQuOQoKV2hlbiBjbG9zaW5nIGEgZmlsZSB0aGUgZ3J1Yl9maWxl
X2Nsb3NlKCkgbWlzc2VzIHRvIGRlcmVmZXJlbmNlIHRoZSBmaWxlc3lzdGVtCnN0cnVjdHVyZSBs
ZWFkaW5nIHRvIHBvc3NpYmxlIGludmFsaWQgcmVmZXJlbmNlIHRvIHRoZSBmaWxlLT5mcy0+bW9k
IHBvaW50ZXIuCkl0IG1heSBsZWFkIHRvIGEgdXNlLWFmdGVyLWZyZWUgdnVsbmVyYWJpbGl0eS4K
ClJlcG9ydGVkLWJ5OiBUaG9tYXMgRnJhdWVuZG9yZmVyCgoqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
CgpDVkUtMjAyNS02MTY2MTogT3V0LW9mLWJvdW5kcyB3cml0ZSBpbiBncnViX3VzYl9nZXRfc3Ry
aW5nKCkgZnVuY3Rpb24KQ1ZTUzozLjEvQVY6UC9BQzpIL1BSOk4vVUk6Ti9TOlUvQzpOL0k6TC9B
OkggLSA0LjgKCldoZW4gcmVhZGluZyBzdHJpbmdzIGZyb20gYSBVU0IgZGV2aWNlIGluIGdydWJf
dXNiX2dldF9zdHJpbmcoKSBmdW5jdGlvbiB0aGUKaW5pdGlhbCBsZW5ndGggaXMgdGFrZW4gZnJv
bSBmaXJzdCBtZXNzYWdlIHJlYWQuIFRoZW4gdGhpcyB2YWx1ZSBpcyB1c2VkIHRvCmFsbG9jYXRl
IG1lbW9yeSBmb3IgVVRGLTggZGVzdGluYXRpb24gc3RyaW5nLiBIb3dldmVyLCBkdXJpbmcgY29u
dmVyc2lvbiB0aGUKbGVuZ3RoIHZhbHVlIGlzIHRha2VuIGZyb20gdGhlIHNlY29uZCBVU0IgZGV2
aWNlIHJlYWQuIFRoaXMgY2FuIGJlIGRhbmdlcm91cwppZiBtYWxpY2lvdXMgVVNCIGRldmljZXMg
YXJlIGNvbm5lY3RlZCBiZWNhdXNlIHRoZXkgbWF5IGV4cG9zZSBzbWFsbGVyIGluaXRpYWwKbGVu
Z3RoIHZhbHVlLCB1c2VkIGZvciBtZW1vcnkgYWxsb2NhdGlvbiwgYW5kIHN1YnNlcXVlbnQgcmVh
ZCBtYXkgcHJvdmlkZQpsYXJnZXIgbGVuZ3RoLCB1c2VkIGR1cmluZyBjb252ZXJzaW9uLiBTdWNo
IGJlaGF2aW9yIG1heSBsZWFkIHRvIGhlYXAgb3ZlcmZsb3cKZHVyaW5nIFVURi0xNiB0byBVVEYt
OCBjb252ZXJzaW9uLgoKUmVwb3J0ZWQtYnk6IEphbWllCgoqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
CgpDVkUtMjAyNS02MTY2MjogTWlzc2luZyB1bnJlZ2lzdGVyIGNhbGwgZm9yIGdldHRleHQgY29t
bWFuZCBtYXkgbGVhZCB0byB1c2UtYWZ0ZXItZnJlZQpDVlNTOjMuMS9BVjpML0FDOkgvUFI6Ti9V
STpOL1M6VS9DOkwvSTpML0E6TCAtIDQuOQoKVGhlIGdldHRleHQgY29tbWFuZCBpcyByZWdpc3Rl
cmVkIGluIHRoZSBnZXR0ZXh0IG1vZHVsZSBkdXJpbmcgbG9hZC4gSG93ZXZlciwKdGhlIGNvbW1h
bmQgaXMgbm90IHVucmVnaXN0ZXJlZCBhdCB0aGUgbW9kdWxlIHVubG9hZC4gU28sIHRoaXMgbWF5
IGxlYWQgdG8KdXNlLWFmdGVyLWZyZWUgaXNzdWUgd2hlbiB0aGUgZ2V0dGV4dCBjb21tYW5kIGlz
IGludm9rZWQgYWZ0ZXIgdGhlIGdldHRleHQKbW9kdWxlIHVubG9hZC4KClJlcG9ydGVkLWJ5OiBB
bGVjIEJyb3duCgoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqCgpDVkUtMjAyNS02MTY2MzogTWlzc2lu
ZyB1bnJlZ2lzdGVyIGNhbGwgZm9yIG5vcm1hbCBjb21tYW5kcyBtYXkgbGVhZCB0byB1c2UtYWZ0
ZXItZnJlZQpDVlNTOjMuMS9BVjpML0FDOkgvUFI6Ti9VSTpOL1M6VS9DOkwvSTpML0E6TCAtIDQu
OQoKVGhlIG5vcm1hbCBjb21tYW5kIGlzIHJlZ2lzdGVyZWQgaW4gdGhlIG5vcm1hbCBtb2R1bGUg
ZHVyaW5nIGxvYWQuIEhvd2V2ZXIsIHRoZQpjb21tYW5kIGlzIG5vdCB1bnJlZ2lzdGVyZWQgYXQg
dGhlIG1vZHVsZSB1bmxvYWQuIFNvLCB0aGlzIG1heSBsZWFkIHRvIHVzZS1hZnRlci1mcmVlCmlz
c3VlIHdoZW4gdGhlIG5vcm1hbCBjb21tYW5kIGlzIGludm9rZWQgYWZ0ZXIgdGhlIG5vcm1hbCBt
b2R1bGUgdW5sb2FkLgoKUmVwb3J0ZWQtYnk6IEFsZWMgQnJvd24KCioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioKCkNWRS0yMDI1LTYxNjY0OiBNaXNzaW5nIHVucmVnaXN0ZXIgY2FsbCBmb3Igbm9ybWFs
X2V4aXQgY29tbWFuZCBtYXkgbGVhZCB0byB1c2UtYWZ0ZXItZnJlZQpDVlNTOjMuMS9BVjpML0FD
OkgvUFI6Ti9VSTpOL1M6VS9DOkwvSTpML0E6TCAtIDQuOQoKVGhlIG5vcm1hbF9leGl0IGNvbW1h
bmQgaXMgcmVnaXN0ZXJlZCBpbiB0aGUgbm9ybWFsIG1vZHVsZSBkdXJpbmcgbG9hZC4gSG93ZXZl
ciwKdGhlIGNvbW1hbmQgaXMgbm90IHVucmVnaXN0ZXJlZCBhdCB0aGUgbW9kdWxlIHVubG9hZC4g
U28sIHRoaXMgbWF5IGxlYWQgdG8gdXNlLWFmdGVyLWZyZWUKaXNzdWUgd2hlbiB0aGUgbm9ybWFs
X2V4aXQgY29tbWFuZCBpcyBpbnZva2VkIGFmdGVyIHRoZSBub3JtYWwgbW9kdWxlIHVubG9hZC4K
ClJlcG9ydGVkLWJ5OiBBbGVjIEJyb3duCgoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqCgoqKiogU2Vj
dXJpdHkgcmVjb21tZW5kYXRpb24gKioqCgpXZSBoYXZlIG9ic2VydmVkIHRoZSBzYW1lIG1pc3Np
bmcgdW5yZWdpc3RlciBiZWhhdmlvciBmb3IgdGhlIGZ1bmN0aW9uYWxfdGVzdAphbmQgYWxsX2Z1
bmN0aW9uYWxfdGVzdCBjb21tYW5kcy4gSG93ZXZlciwgYm90aCBjb21tYW5kcyBhcmUgcGFydCBv
ZiB0aGUgR1JVQidzCnRlc3QgbGlicmFyeSBhbmQgc2hvdWxkIG5vdCBiZSBpbmNsdWRlZCBpbiBH
UlVCIGltYWdlcyB0YXJnZXRpbmcgcHJvZHVjdGlvbgplbnZpcm9ubWVudHMuIEdpdmVuIHRoZSBz
dGF0ZW1lbnQgYWJvdmUgd2Ugb3B0ZWQgdG8gbm90IGFzc2lnbiBDVkVzIGZvciBzdWNoCmNhc2Vz
IGFuZCBpbnN0ZWFkIHN0cm9uZ2x5IHJlY29tbWVuZCB0aGF0IEdSVUIncyB1c2VycyB0byBub3Qg
aW5jbHVkZSBib3RoCmZ1bmN0aW9ubF90ZXN0IGFuZCBhbGxfZnVuY3Rpb25hbF90ZXN0IGNvbW1h
bmRzIGluIHRoZSBwcm9kdWN0aW9uIEdSVUIgaW1hZ2VzLgoKKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KgoKIGdydWItY29yZS9jb21tYW5kcy90ZXN0LmMgICAgICAgICAgICAgfCAgMiArLQogZ3J1Yi1j
b3JlL2NvbW1hbmRzL3VzYnRlc3QuYyAgICAgICAgICB8ICA0ICsrLS0KIGdydWItY29yZS9nZXR0
ZXh0L2dldHRleHQuYyAgICAgICAgICAgfCAxOSArKysrKysrKysrKystLS0tLS0tCiBncnViLWNv
cmUva2Vybi9maWxlLmMgICAgICAgICAgICAgICAgIHwgIDYgKysrLS0tCiBncnViLWNvcmUvbmV0
L25ldC5jICAgICAgICAgICAgICAgICAgIHwgIDEgKwogZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMg
ICAgICAgICAgICAgICB8IDEyICsrKysrKystLS0tLQogZ3J1Yi1jb3JlL3Rlc3RzL2xpYi9mdW5j
dGlvbmFsX3Rlc3QuYyB8ICA3ICsrKystLS0KIDcgZmlsZXMgY2hhbmdlZCwgMzAgaW5zZXJ0aW9u
cygrKSwgMjEgZGVsZXRpb25zKC0pCgpBbGVjIEJyb3duICgzKToKICAgICAgZ2V0dGV4dC9nZXR0
ZXh0OiBVbnJlZ2lzdGVyIGdldHRleHQgY29tbWFuZCBvbiBtb2R1bGUgdW5sb2FkCiAgICAgIG5v
cm1hbC9tYWluOiBVbnJlZ2lzdGVyIGNvbW1hbmRzIG9uIG1vZHVsZSB1bmxvYWQKICAgICAgdGVz
dHMvbGliL2Z1bmN0aW9uYWxfdGVzdDogVW5yZWdpc3RlciBjb21tYW5kcyBvbiBtb2R1bGUgdW5s
b2FkCgpKYW1pZSAoMik6CiAgICAgIGNvbW1hbmRzL3VzYnRlc3Q6IFVzZSBjb3JyZWN0IHN0cmlu
ZyBsZW5ndGggZmllbGQKICAgICAgY29tbWFuZHMvdXNidGVzdDogRW5zdXJlIHN0cmluZyBsZW5n
dGggaXMgc3VmZmljaWVudCBpbiB1c2Igc3RyaW5nIHByb2Nlc3NpbmcKClRob21hcyBGcmF1ZW5k
b3JmZXIgfCBNaXJheSBTb2Z0d2FyZSAoMyk6CiAgICAgIGNvbW1hbmRzL3Rlc3Q6IEZpeCBlcnJv
ciBpbiByZWN1cnNpb24gZGVwdGggY2FsY3VsYXRpb24KICAgICAga2Vybi9maWxlOiBDYWxsIGdy
dWJfZGxfdW5yZWYoKSBhZnRlciBmcy0+ZnNfY2xvc2UoKQogICAgICBuZXQvbmV0OiBVbnJlZ2lz
dGVyIG5ldF9zZXRfdmxhbiBjb21tYW5kIG9uIHVubG9hZAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
