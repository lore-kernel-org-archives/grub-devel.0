Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA770C021AF
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 18:04:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkRxC-000719-1O; Tue, 18 Feb 2025 13:04:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwy-0006FL-W8
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:06 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tkRwx-0005D3-7I
 for grub-devel@gnu.org; Tue, 18 Feb 2025 13:04:04 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51IGMZt6031371
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=JkTlp23PI0clGXOfSQ
 kGh3aASygj+I8AS2rEHpliGIo=; b=WLW2Ybt6AAA2MaSZlq7Ry/iGiwXam9pIoF
 b/BPod012sjB3EULxtc1xrb2Iugn9cvMP7BavjJttFH++/n+Nfs3n9Fhgb0ZeF7Z
 welDeKbaDvIuxhW7KpYcEA9dgF9dLydYhiBiQktu9KYcILYCKouQ5EMQXIXK93aw
 iS1UvExmAT6mx7X/UObIGEy4Hh3O0KIpSWDmrXtzbEU8M8VxYGHbYS2ZBUD3JPf3
 xG/ou+teQkWkuW462db0mkVsBjN+fsR359zGkeMtl0KpzEG9asTnn0AG0XANsC9F
 3v6kbndpShERPRbxlTEVM5pgbDViv2unIN4axwVS8yev2uym6eEQ==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 44tqxh6uqx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:51 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 51IH581j024916
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:51 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2044.outbound.protection.outlook.com [104.47.70.44])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 44thc9cmx1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 18:03:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iLMK4Zzdw4zDVXhG1hfzhw6KXulvio4C4EFxoXAeKNS8gX1TlCbkpxxx3rDsZZQZTvWtjBm6hv2K+Grq6GoRSbNb9VzJngDh1DW02rwd4BLjVOexnXtvvYFXWuQtKpGC3Wyn3GXsTLB55ed0hGT1OYPF/BkdGk3zG2SUWlagEiEo4KoWyrVZz1U25m49vtNLLCfS2UXCC3ajImZO0xd5Nek+/Jir2drtesTpqlp69rfNPODwa/NV58U8oP1Njdm2CFXGZIffQUS+UrG4NQA1GVMWKSHPkpA678E73kyEV1sYRr1pzbI6TKoA/VHGnWyI9VKHjL+6+53IunrG4E7xRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JkTlp23PI0clGXOfSQkGh3aASygj+I8AS2rEHpliGIo=;
 b=TDYXcgM/Phv6cujaizy8eFURGAhHo1cQaLFkDnvRTbW/QNzmF6+P9etMWcEKmXflD9vRSfVTRLyFPlT/W8LQAXaf5ZgRgaP9JkSwSsJoAhVUPVg69o8ZnHRwgZwCarDiiZzdPMcUZ4FZLgTdv1E2bErFLhOOreN8fb3pfmQ5jLK7M6LD7ddHrbeHyJdlA9eb2RNWhOoWVpSShJ1jvjF4MU4+yfHg+Z0PW53wCul9DjkFrGQ2bLLKY+ShHq6Cg1BJj0I4JNlJGh9mWMC83i5GnpD/9Dx4fWP6XntpGUC+X+L0zIy2mbpGFZJbN0ZZJOKGlIsAF0eaNgnfAqKDCj3t6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JkTlp23PI0clGXOfSQkGh3aASygj+I8AS2rEHpliGIo=;
 b=kxM8pzSsTpGJoidnHBzdSbKiChjhff7m+2eCy1uEEkwqA0sSZYwWWHqTRS4sT7fXHwyzjudJPuahPig0XKA+eUk9lYz5OLCY45qv4e7qPGb1DqMG4RiL0+4P7ci4VuNINIlU37ZxabEVh4NFg2ayxc+0fSd0YbVHJ1bVRraHtx8=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by SN7PR10MB6452.namprd10.prod.outlook.com (2603:10b6:806:2a3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8445.16; Tue, 18 Feb
 2025 18:03:48 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%5]) with mapi id 15.20.8445.019; Tue, 18 Feb 2025
 18:03:48 +0000
To: grub-devel@gnu.org
Subject: [SECURITY PATCH 44/73] commands/test: Stack overflow due to unlimited
 recursion depth
Date: Tue, 18 Feb 2025 19:00:50 +0100
Message-Id: <20250218180119.16617-44-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
X-ClientProxiedBy: WA0P291CA0004.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1::14) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|SN7PR10MB6452:EE_
X-MS-Office365-Filtering-Correlation-Id: 07f6a660-8c12-44f2-0efb-08dd50469815
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|1800799024;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?wkXKr2EfEvMqhPqxvlPmMYnjla2GKvxGCfUZWUQcbYi8uXECUQdZGo1KgZJR?=
 =?us-ascii?Q?LHg3/yTBJJrHwAGiWHCaWbqnitz+8RERttprWFV6AUWzHJtnvFMHD5dElr42?=
 =?us-ascii?Q?/XrxxEUP8PraCyfx2y/Vq5ZuSZTa00IvOdslnuidBR5iwgh3dFIbEuss0Mnm?=
 =?us-ascii?Q?9S71RJVc0FgWmYo4WaM/9jnXyEWZYVT98270cdFgfAwBsTS1j5IoIWj+/2qQ?=
 =?us-ascii?Q?1BVSYSLxizgizx44AMYZxUXmrIIliO3PLZdB229viSKDIQhS9Abu8ciEHnt3?=
 =?us-ascii?Q?ts1cVwRiN9+a3sFYexpqKibu3h1BDlSU+cuPsVYdLenEJrG3vw1iC3re4U87?=
 =?us-ascii?Q?QkJ0Ybt9FQy3QhNd3j3WIGoy215qtZE7pIvxCuHxGuuJFjxhZ98HTW1TWqty?=
 =?us-ascii?Q?bZ4mitGLTWZPh3dRpKGL5gBRpEJgpGOzvVBCb88UXylpCn53MuJiCGTDKTuT?=
 =?us-ascii?Q?HtO1RDVjDrQtaOPk5z7+ZHiDq7g38VIRyZ8K+hhfKxNXRldC0GhngWB7TuR+?=
 =?us-ascii?Q?aN34TyqdC82x4/Nmr9awy6VfFc6KkLLmdLoje9naIoQDK765KY4CLpw2GYgf?=
 =?us-ascii?Q?pBPFND/e3YVwf70mIS33A7V0xA048G0wn9LSagi3FXLc9fn17XGVko2QHLbn?=
 =?us-ascii?Q?zlyykdNkbs0HCyglEqYs94aXIGqgW4v5/7afFTHXpbfyTeJPWUOEhtu/ZA6g?=
 =?us-ascii?Q?UeDK5zxhb2RpKyViBiff42Xs7XT1rQcC8tFokUaAAJw+WiFEWN/Kl3YWxjQF?=
 =?us-ascii?Q?aOBzjkB2wh8kW9SqMFvrzZBOLWEvY2mR2X3XW+O+bwuxa/sPq9doLSYKnObY?=
 =?us-ascii?Q?zZMBrZpClrjaaiqIePNr4HslYLXQr5Xx6UQ6dcmcAqOJ/uieKgiMaINEr0vM?=
 =?us-ascii?Q?P19lSTfhcCnHBlJiBmNUaYqSYAh/n00TKEvtc5lKXiYVEy9HtspKMMhothw5?=
 =?us-ascii?Q?PaVJoP7IDG89t+TKJXnB7hSspHic1X7+WUxogXcFkonObErfmsU9GnbLKGJE?=
 =?us-ascii?Q?7LSRtfENY2pEY7PPgl1QwZfYJi1nq5i0eCWFxqkkc7/UhiBDF/K7EiHnd4vq?=
 =?us-ascii?Q?xYDvl/+5Er8RrVD5CaRdrTzMtUibpxJ3Y2jMx3FSkx4T+TO1uyRnXlQZk3Gc?=
 =?us-ascii?Q?iY+ly6u+g93eYUgbRNgYTMfjeEePh4VRhz/8+N3KhgTflg0pxHebmpLOeIBX?=
 =?us-ascii?Q?NOR/2PWdltTW9Vl4OZuxaIWUq4LzzPsP+R2cejbesXvhjZ1hoRqJtxw9xIc2?=
 =?us-ascii?Q?dTNDmFEmC4jwQ44nUgu26Szb6kbrEauwJ0zSLBihJgcdDM3KeJZ1N44efGDM?=
 =?us-ascii?Q?wC012cgRuTFNDCw4Ga6ntcvxMrHVAGJVsxJJh6fB49+xuUs21k2mVzfQaQfb?=
 =?us-ascii?Q?MiaJnLUt90Ti2lmsAVGRko7HPdkg?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GWyMKgZ6KeE2Vj+5O14Yb5TeD8Ls18favgrlcEOTeg2VGsp+baSCIaaInVcY?=
 =?us-ascii?Q?HSBTWLayqZ5tGp1OyqcnVWxI6Omc49HoOvwyKjCbtlDDVdusivg//GCKaxJt?=
 =?us-ascii?Q?Zsd9YOS6fDUiYYvfXmdoIusJY4ZJOE8y+Csu9dHL+1evgL/431GFVA5ybza0?=
 =?us-ascii?Q?Vc+I4M7KVzWG08XeMZT6pveMgOqR1O9+k81F+48/DZ9GWIB6AFFzPzHRn+yY?=
 =?us-ascii?Q?6QTFZ1Xf5HT7/8R7MsSm4NKL1o8NqCqsMNxLpNu2CuomaMIJRWWxc82eHDQd?=
 =?us-ascii?Q?08RumpiM6IZOY/rGjtQ1GURKM1yFcdKkOp7UpbIdT3UBf5d3Kmje8rGElCa9?=
 =?us-ascii?Q?DvCeTMAC7ktC7muYVaBn3Ez1siFekh/F+k+jwdCrhuEeIVfT6CCJB7MKTunR?=
 =?us-ascii?Q?5J3vSO1phiFdEF9GZcRtcka9n7hysoJb4W8huqfo/Ou/XFAhUL2LBYj+2o1p?=
 =?us-ascii?Q?fa6qRIFiRVe7atHUc80eJWqeDjUPfeFySr0GgJX189VTJ2hazy+Xh7Ggw/OT?=
 =?us-ascii?Q?NUc48qy/Z+3rqeFFM/yb3/PoIqQW7C0nKi68/N76hqWnmA6RLg7vMGK8yQuC?=
 =?us-ascii?Q?drTQ1iGKEgdjDItzsYUlSXYDwSt1FdajNfcRPkdm7lBgq6ZqhkJkGwMmTvD5?=
 =?us-ascii?Q?ZjSVaWZY8tO8DPNN7mISED6ErVARZuKPcedEabC+HIMV9420cWLKlBpboFA2?=
 =?us-ascii?Q?6kFwNlFvBNjytbl9V9axNaKot8HU4kOYaZCvc0oB32uTS6EJRYxqsx8yQoSa?=
 =?us-ascii?Q?tVza5Rq3/9nR3pf1WTFg9OUjF7NLnbztNA92202i3NbzooyGGC+iRiQXahAh?=
 =?us-ascii?Q?rixHjWx7L0ugPsfAwnV1tdBnNfGf768gkXIwCMoHarQXOkvFzPo/vweNT8/S?=
 =?us-ascii?Q?wRUue2imgVaxRIIijSkUwXIYlOC8Gs0ITn8516E0Y7J5tn+DXaW6lNLzkrgK?=
 =?us-ascii?Q?0VB86D+ID9oR2q24TWwDWNStucsSOB1IUgENVNz7x1HK7iKlZhxBQdB78du/?=
 =?us-ascii?Q?pLmMfN9QgkMhUd1eFw+aGQYR/Tbu+DaRXRl+tD1a+Y9HJHFM2ZxLWlvBM2tw?=
 =?us-ascii?Q?uHbTYg0TUoemqeS+uMzl6hWASYhloE96B20k5JfsZOr3gKj2acfbJ1gkkp3Q?=
 =?us-ascii?Q?VX6d8YDd0TJnKr77qaS/2qlP6ZPmOCabp+epWkG0epcFjxmuDqWs/jheLsEI?=
 =?us-ascii?Q?rtSwct4FNQNR4eW/TvPNdyDW501VJdQawfnYDcN50ly/WeIeKaF1Qowuxcce?=
 =?us-ascii?Q?dDhVrcEBA+QlrKG+Ni6dDzxbmDF36Z3KTVAgOYZzZJDBLb4y1t8zIxeqMztt?=
 =?us-ascii?Q?uOhnXqy+eUzLIWbWxXeuDHW6773rZHqS6iwTSrdOkRUf1UQbcir19gSbqV87?=
 =?us-ascii?Q?u8Uxb2kEfObne1/suWV2/luEjSTXsEROsNeobA3dR0lpl0WHYTMbjPA+vONz?=
 =?us-ascii?Q?ZVxsyosBL3H9lm9RkQWj7dcrT70EmWQdZgtZfboEbfMrJhIkYIkY3KdLNQwJ?=
 =?us-ascii?Q?sPDVszlg8JihMeycaVng4Yxv3MTQGaM6txrad1vT2HVRfvTbDnqJswKATofP?=
 =?us-ascii?Q?/dKNhhhCWzfHizujMk8EHfJYaa1a5WpxLtCAgjrwJLzM8idvY0Yg0QBsjC3h?=
 =?us-ascii?Q?+Q=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: ImRUWpMykiP2261/qg687HT6o32pQ9uY5HJk+pVbsSx8JI2fIJfWX5PRqMHzYHdo9Qv6BwMkMBepmAyoptnZZs15YeWvWGmtN26WYCfpCikqbcoWD87dEYJo0Fc6V7qRTzm4kJ3X07QEeO6pAPwb4rVvAwd4Gy9GBZtF2DhC6YNcp0rt5vtHuq0uoCuZy0iGFP4q9rMe1dIMVvfHO5OZ4/zNndPuG+CvrK3BJcNZFNxObjbaPPrymW/C8gLC8lwYHm4eD5vnIk4dS4dDAPzY5dRQV230hotZshho0WeiGEvSm8sd+kkCrvVjogIvcRcVXQeqUIkT3HCEC3o6TBFQvya0Y6He+kORazobWlM+Ggdd0kXea2Uy492vzY5nKn16ffDHsfoLUnYBRhc1IgRLDnfPADCkDOrHRQ6Z1tLePB8Ymh2YsEtQaE4+QVElQLWPki1Kybrp5Bm0UvSs96QBo9B7hbqZyiAvfm8B1RBf7WQFe+lESAa55Sish3L4OyrJDtRu7we5M7Y/phSB30fvmCIih6bdM2JjcC9yT5Y9eKtXcYvOIIDlWI77VZyqQrGn7fNYnkwJYvhrhIZ4Yx+OITWZK1Egsi/um2YpLlwwLro=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07f6a660-8c12-44f2-0efb-08dd50469815
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Feb 2025 18:03:48.6664 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fB4uFdYNKYMI2Nejg2Ii7UHjREX/Di96+Z/CqNJzTFdby91xMlIUXYDZx+SxFaiN4PHTjqiqPDs4ROZf2ztQIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR10MB6452
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-18_08,2025-02-18_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 adultscore=0 spamscore=0
 mlxlogscore=999 phishscore=0 bulkscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2501170000
 definitions=main-2502180127
X-Proofpoint-ORIG-GUID: o2a-KKqB_1gycO_5ia4VLpcenqi_MWSN
X-Proofpoint-GUID: o2a-KKqB_1gycO_5ia4VLpcenqi_MWSN
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogTGlkb25nIENoZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+CgpUaGUgdGVzdF9wYXJz
ZSgpIGV2YWx1YXRlcyB0ZXN0IGV4cHJlc3Npb24gcmVjdXJzaXZlbHkuIER1ZSB0byBsYWNrIG9m
CnJlY3Vyc2lvbiBkZXB0aCBjaGVjayBhIHNwZWNpYWxseSBjcmFmdGVkIGV4cHJlc3Npb24gbWF5
IGNhdXNlIGEgc3RhY2sKb3ZlcmZsb3cuIFRoZSByZWN1cnNpb24gaXMgb25seSB0cmlnZ2VyZWQg
YnkgdGhlIHBhcmVudGhlc2VzIHVzYWdlIGFuZAppdCBjYW4gYmUgdW5saW1pdGVkLiBIb3dldmVy
LCBzZW5zaWJsZSBleHByZXNzaW9ucyBhcmUgdW5saWtlbHkgdG8KY29udGFpbiBtb3JlIHRoYW4g
YSBmZXcgcGFyZW50aGVzZXMuIFNvLCB0aGlzIHBhdGNoIGxpbWl0cyB0aGUgcmVjdXJzaW9uCmRl
cHRoIHRvIDEwMCwgd2hpY2ggc2hvdWxkIGJlIHN1ZmZpY2llbnQuCgpSZXBvcnRlZC1ieTogTmls
cyBMYW5naXVzIDxuaWxzQGxhbmdpdXMuZGU+ClNpZ25lZC1vZmYtYnk6IExpZG9uZyBDaGVuIDxs
aWRvbmcuY2hlbkBvcmFjbGUuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwu
a2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvdGVzdC5jIHwgMjEgKysr
KysrKysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgMyBk
ZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvdGVzdC5jIGIvZ3J1
Yi1jb3JlL2NvbW1hbmRzL3Rlc3QuYwppbmRleCA2MmQzZmIzOTguLmI1ODVjM2Q3MCAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3Rlc3QuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMv
dGVzdC5jCkBAIC0yOSw2ICsyOSw5IEBACiAKIEdSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2MysiKTsK
IAorLyogU2V0IGEgbGltaXQgb24gcmVjdXJzaW9uIHRvIGF2b2lkIHN0YWNrIG92ZXJmbG93LiAq
LworI2RlZmluZSBNQVhfVEVTVF9SRUNVUlNJT05fREVQVEgJMTAwCisKIC8qIEEgc2ltcGxlIGlt
cGxlbWVudGF0aW9uIGZvciBzaWduZWQgbnVtYmVycy4gKi8KIHN0YXRpYyBpbnQKIGdydWJfc3Ry
dG9zbCAoY2hhciAqYXJnLCBjb25zdCBjaGFyICoqIGNvbnN0IGVuZCwgaW50IGJhc2UpCkBAIC0x
NTAsNyArMTUzLDcgQEAgZ2V0X2ZpbGVpbmZvIChjaGFyICpwYXRoLCBzdHJ1Y3QgdGVzdF9wYXJz
ZV9jdHggKmN0eCkKIAogLyogUGFyc2UgYSB0ZXN0IGV4cHJlc3Npb24gc3RhcnRpbmcgZnJvbSAq
YXJnbi4gKi8KIHN0YXRpYyBpbnQKLXRlc3RfcGFyc2UgKGNoYXIgKiphcmdzLCBpbnQgKmFyZ24s
IGludCBhcmdjKQordGVzdF9wYXJzZSAoY2hhciAqKmFyZ3MsIGludCAqYXJnbiwgaW50IGFyZ2Ms
IGludCAqZGVwdGgpCiB7CiAgIHN0cnVjdCB0ZXN0X3BhcnNlX2N0eCBjdHggPSB7CiAgICAgLmFu
ZCA9IDEsCkBAIC0zODcsMTMgKzM5MCwyNCBAQCB0ZXN0X3BhcnNlIChjaGFyICoqYXJncywgaW50
ICphcmduLCBpbnQgYXJnYykKICAgICAgIGlmIChncnViX3N0cmNtcCAoYXJnc1sqYXJnbl0sICIp
IikgPT0gMCkKIAl7CiAJICAoKmFyZ24pKys7CisJICBpZiAoKmRlcHRoID4gMCkKKwkgICAgKCpk
ZXB0aCktLTsKKwogCSAgcmV0dXJuIGN0eC5vciB8fCBjdHguYW5kOwogCX0KICAgICAgIC8qIFJl
Y3Vyc2l2ZWx5IGludm9rZSBpZiBwYXJlbnRoZXNpcy4gKi8KICAgICAgIGlmIChncnViX3N0cmNt
cCAoYXJnc1sqYXJnbl0sICIoIikgPT0gMCkKIAl7CiAJICAoKmFyZ24pKys7Ci0JICB1cGRhdGVf
dmFsICh0ZXN0X3BhcnNlIChhcmdzLCBhcmduLCBhcmdjKSwgJmN0eCk7CisKKwkgIGlmICgrKygq
ZGVwdGgpID4gTUFYX1RFU1RfUkVDVVJTSU9OX0RFUFRIKQorCSAgICB7CisJICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCBOXygibWF4IHJlY3Vyc2lvbiBkZXB0aCBleGNl
ZWRlZCIpKTsKKwkgICAgICBkZXB0aC0tOworCSAgICAgIHJldHVybiBjdHgub3IgfHwgY3R4LmFu
ZDsKKwkgICAgfQorCisJICB1cGRhdGVfdmFsICh0ZXN0X3BhcnNlIChhcmdzLCBhcmduLCBhcmdj
LCBkZXB0aCksICZjdHgpOwogCSAgY29udGludWU7CiAJfQogCkBAIC00MjgsMTEgKzQ0MiwxMiBA
QCBncnViX2NtZF90ZXN0IChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNl
ZCkpLAogCSAgICAgICBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCiB7CiAgIGludCBhcmduID0gMDsK
KyAgaW50IGRlcHRoID0gMDsKIAogICBpZiAoYXJnYyA+PSAxICYmIGdydWJfc3RyY21wIChhcmdz
W2FyZ2MgLSAxXSwgIl0iKSA9PSAwKQogICAgIGFyZ2MtLTsKIAotICByZXR1cm4gdGVzdF9wYXJz
ZSAoYXJncywgJmFyZ24sIGFyZ2MpID8gR1JVQl9FUlJfTk9ORQorICByZXR1cm4gdGVzdF9wYXJz
ZSAoYXJncywgJmFyZ24sIGFyZ2MsICZkZXB0aCkgPyBHUlVCX0VSUl9OT05FCiAgICAgOiBncnVi
X2Vycm9yIChHUlVCX0VSUl9URVNUX0ZBSUxVUkUsIE5fKCJmYWxzZSIpKTsKIH0KIAotLSAKMi4x
MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
