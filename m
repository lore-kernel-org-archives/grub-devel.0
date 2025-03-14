Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A0FAC282EC
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 15:39:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tt77z-0008FB-5f; Fri, 14 Mar 2025 11:39:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tt77v-0008EW-Qf
 for grub-devel@gnu.org; Fri, 14 Mar 2025 11:39:12 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1tt77s-0000mG-VO
 for grub-devel@gnu.org; Fri, 14 Mar 2025 11:39:11 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52EBlrPH024498;
 Fri, 14 Mar 2025 15:39:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=corp-2023-11-20; bh=dXj0QzjEs4TyS2D6/s
 nLBXpX21scxcyMN8iD5tWL7eA=; b=ktnN8mU5tYO6S4EFjfdROrSB6DAR8BTLJY
 NtcFDgM6s7LdsVIWQetrrPQDJuf7herF/dCL7Qd1La0ppfgmjXCG1Bhk2DWM7Wwc
 nVVUFEBy8tgJvHW2Pxbe4RUkzHg45QaXLbYsBMZYRE/4FC7AkO2ZhH3T+7jR/aNJ
 CjJC8wqMLgOFzSOwCZSOENpofSYVRh8D5TLDAWjR6g2o3gg6yqRkE0e7ZFqbH6IW
 6iZmLttl1Gx0s1jsm4Oez//Ak1XZKfqB/tl0+Cyc+z7bG/TZeuamE8m5wjaW7r5e
 qpBPZDoQHb9VHLYAgF5ZGQzsVvkDg0OjyBAE0zz+C3fK/3f7gNiw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45au4her3s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Mar 2025 15:39:03 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52EEh4oE003794; Fri, 14 Mar 2025 15:39:02 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2048.outbound.protection.outlook.com [104.47.70.48])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45atn3mud5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 14 Mar 2025 15:39:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ew3nhwFxwK5oJzNL2aOngZ5uBft5L7FULWRvWbZT58yqNBV4qMGGOUc8HVU6d53HzF05dlkB82to6+1seawhQp2d5WVYTB+JSQg4hXdK8aZwRONk1DXnsKolrGnjnJ7We7GxRR6QhsuHUwN9jQIh2ZI9xCaNYABksyJ09Rgrsck9T6wqfVU9DjrcVHDPj76SAUtTDVgnRcLhaMvXmlkDoKFi1+0iHwxN0Rmmm7+EJGxxAcMs5pM8juXVvS9eTEuTwcqa27HwbDrPgwmgNhueRTyuNnycjrONu3y554N9CNTgp4Y86gKFIXNqJdTUiSHiZnusnUswgB63uhKSPoAGIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dXj0QzjEs4TyS2D6/snLBXpX21scxcyMN8iD5tWL7eA=;
 b=Jek/j+s3kojE5qx2AWIRdpJ5916KU7H+mHBRoI6NA7iVjkXjJiFty6ld5May19UjKprWQxv6dxYNK1GZxXkV3/MwBf2bjZ9greUNIjoYQSC+DGNsQZcf5PtUnhRleaZD7ezdtzRy/t33XHrgEILV44qXyMFrLW6U2FEaPRaw3QbKV35umC8BY5mC6LAn8pRxHWiy6453Hdhw6N8cN5eREYj9wXY6SpwyUVLm5xpoPifVcUBlfJE/fsjQzEKGBLvX7pZWNBy33nYaoqQ8RBlMpXwmMVw8xQPv5+PsHR6+tBhKj3Am1DZTllHJDZcG14QidqlL6lT5oYT5tBzxdrQmMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dXj0QzjEs4TyS2D6/snLBXpX21scxcyMN8iD5tWL7eA=;
 b=kzaOFnAKkZ+2UaxYwEYs/djM1iFpcT+ObvmdPCocrdr7yaosHZZCVjqtZp8IHyZo+rIICVw8nXap+p57Y5KT4VMLjSyxYIzCQXWAtdAw/+EkghabnyJRg/3vHYPiMN+KZ8IAG+sCdPMLHe8DpmoIYWNqIcfa4+Ajva/TxL5kq90=
Received: from CO1PR10MB4596.namprd10.prod.outlook.com (2603:10b6:303:6f::10)
 by DM6PR10MB4298.namprd10.prod.outlook.com (2603:10b6:5:21f::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8511.27; Fri, 14 Mar
 2025 15:38:59 +0000
Received: from CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e]) by CO1PR10MB4596.namprd10.prod.outlook.com
 ([fe80::a1c4:7c4:9166:282e%4]) with mapi id 15.20.8534.027; Fri, 14 Mar 2025
 15:38:59 +0000
Date: Fri, 14 Mar 2025 16:38:53 +0100
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v4] powerpc: increase MIN RMA size for CAS negotiation
Message-ID: <Z9RNjVFb5Flaf6Vm@tomti.i.net-space.pl>
References: <20250313141550.7664-1-avnish@linux.ibm.com>
Content-Disposition: inline
In-Reply-To: <20250313141550.7664-1-avnish@linux.ibm.com>
X-ClientProxiedBy: WA2P291CA0003.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::7) To CO1PR10MB4596.namprd10.prod.outlook.com
 (2603:10b6:303:6f::10)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR10MB4596:EE_|DM6PR10MB4298:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e23bd19-b2e5-45c8-c00b-08dd630e56e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7053199007;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?YwZ1VImMK2QfTI6JW04/M4Bk1Rc+25ggn4TFdis/z8sP1Wl5ObEEExxjq1AM?=
 =?us-ascii?Q?5fqNHtgQdvcTiYeVWhVPEvYuMMuxsGUdcGnEHZkQurGDHYe9j1RroRaf7TTJ?=
 =?us-ascii?Q?f+bl13arwzUtzCE3vL+ZRePKhrMY+k++AiYu/9vJ+1/Hzsfy2rNDG22j+mmU?=
 =?us-ascii?Q?hp7U0gZ8g5eTiCwlh7m3uycna1wh0XSO4PuWLMeRI4xd73iIMnow3rD37BLO?=
 =?us-ascii?Q?ZsZcPJDjV+iOCLz5tGonexord6+b74vfKtF/Vn8SpdObA2QfAo9EoN5tvAox?=
 =?us-ascii?Q?I0ogR4ABREzdxbvJ1dG4zqcp1V1gTlO3jliwYJShYXG51MOIL8MYN+LrKKW4?=
 =?us-ascii?Q?W62wqD+skk9WkrlD6GA/Q/m9xPilMaIZ0MIGie1FyILYwBCPh6deQDjwVgcY?=
 =?us-ascii?Q?Fcy5uY4DKQ3uRU/BToFzcgBU0Yj4+2vgWLg5zbTf6Hv5QMqtB3IWxDCGNZ58?=
 =?us-ascii?Q?pzesQNum9xChhdh5a1NZnmcbDUmAOvh712jobt/HawARRG2QsfrXJR56Af6C?=
 =?us-ascii?Q?AtknBJ92v8sp2cYYmk93auIVMa8R+PV0/2x3hQ8nFYWFQfvdT8qU0HBnWuF+?=
 =?us-ascii?Q?lwD2iObmVoG4CnM7dKcC37PgkRBedFgEXyb14HiXdvEyYQWAsr3UAZNz+jmP?=
 =?us-ascii?Q?ULdlSc8uu1aJ0iZorS2cg0aYoZbQMnpMWNg48VNcyMgM1P+ODx64mCy01OtW?=
 =?us-ascii?Q?Vk46al+GGP1IFvn8mcqR7UGJjOsqxqyhSxcIqrBkJJ6dLPMgP4RKSdHj5Xd8?=
 =?us-ascii?Q?Mit67n2KK8ZT9zAxv+A9+S9WebRaPw+9kbUwt4maEohAeLJHxHwFxxNU0K0U?=
 =?us-ascii?Q?Kc593H9xfoi+kksvncuXVHW6aFr1bOeiRNNu58v/MzDwB7NKAn/CWonYyBbi?=
 =?us-ascii?Q?0yAtHqYut17AEzNvG4l4fC1Ve3KuHC0IFoUeMN3fQiOG0wwwJBDZ11rHWUsb?=
 =?us-ascii?Q?xqA93HudeRLPH7okC1xJUwz8cDEhlL/gpqUXL/4inAV8nhXr6AIYNSfgOkb/?=
 =?us-ascii?Q?xl78X1lYSFv3D0Fc9f0XaScBOYVh0dNWtFAK9xhX6l1b2G0XHwH2VFGEFpv1?=
 =?us-ascii?Q?AXoysuC5bucyX2JT57uTNGPYHsoQtzwcqOskseZUrsEHW4Nhu4LktTKlGCyj?=
 =?us-ascii?Q?9RZlafI4n5KAyBc+BRDC5EPpzlpIe9t8pAfpTYyU2s8SPiZSiRjqNslSqzd8?=
 =?us-ascii?Q?V5yuh/WJpSm9V7eb1fON5arsNEvNdpc+Ij23dQDIbXjFDiWJbS8G7AnhP62M?=
 =?us-ascii?Q?kmGnELkzY2UtnAecAzZ/Zdf1Fpi0f8rHqNGe5NXASvZWOWQ0lDSP2ZwgP3zp?=
 =?us-ascii?Q?iBMoLj86IwFTHSAK93N8okrN2Ck5A3rlXzvZqOPaBFzp5nIdVt0Hezkpo9OH?=
 =?us-ascii?Q?NU7LAx/76GG+5BFzLPoa8BXkrMz4?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR10MB4596.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7053199007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gng+ICPi3xIYjRoIg/DY2+f199IAfzvMPf3qh83QmUHot+Em9r6MI8b7JdRq?=
 =?us-ascii?Q?FuENhxZhlHR4V6QXyJyaOU89fy2xDEBfFS7hnxA/GIsVS3aqp1XrsPnPQQZy?=
 =?us-ascii?Q?kzi2eSsmQEpH6ZvwnFhmguBP5p338Ee2UJQaBaRA2Q68AOgwj8tWTa5OOcoA?=
 =?us-ascii?Q?wjIF516BjWv5t16N4mAMxhg7U0OsZxDCTNZecwnk7o2HDZau6TXdGu5f8qpf?=
 =?us-ascii?Q?MN0PuhL9zcuY+Fwp/pATQPdtHMDHwgw/nRKGuVvwEN1PrhdEz5ae3kc8L9np?=
 =?us-ascii?Q?QJWYBohGBH/iL9oESKKMsXlul/JPXZps2pcSo0B++60T4D5idfBaPkdygrJn?=
 =?us-ascii?Q?B5FmWfXzDzLzGuhwm3aoSkr7zhR/HxBEfUfKkasKAzoufnmILl/ZxGd8ppg/?=
 =?us-ascii?Q?n8D26jr02XOsmrwxY/p4vfESBdk7qc49BufjwKU7fU4wTqiK1K3kHJ7vcW0W?=
 =?us-ascii?Q?EKifdF2PLULzc3O/CAXvtNRo2O0pDlBCGrEL8SHcmVMnqG6gIqNS8mYIJYut?=
 =?us-ascii?Q?trlhwRSc5rlpTAz7tQXBOJ89kNiha7lHO4KvemM/ia3iJOTIrintTD0CxpHh?=
 =?us-ascii?Q?t7n7NHfC5RWjXWKxQcUvOR3e42RrCYSOCrK+PBRn0MwckXC6KZ+KO7twv4ow?=
 =?us-ascii?Q?mKgYCpFO+0ajubT5MltGH6ySy6Br4yFMU3pClNHGNw+q6K/aeA7uz0wk0urD?=
 =?us-ascii?Q?rWWgt4MFVXvzIXdwpshUEaxcUJjGuv2FU+ECpD0O0y7jGqg7IjUgB4piSDE6?=
 =?us-ascii?Q?jJJvoncAMDNhpkvG7/MZioTKiuw8lzpXujBIBIl5b24yIKysE2F00ewUMnzo?=
 =?us-ascii?Q?96Yo176sohPffW5YsjjuZptG+SNe2fAdU60UvtVzInlYRo3NPJLoza83xd3P?=
 =?us-ascii?Q?FBgtS4vm/NmDrMxarMDWII5gXp6XgiefkSvPhxVDE7BoEk8nEMPvubWcomEo?=
 =?us-ascii?Q?pxL1w/J1PExJWq7hZgrCKx9HrnRWhYMJfyeJzI2BrD0/NLFACk+SjmeOBYDo?=
 =?us-ascii?Q?0zV3YVQEIBz1aP+EW1OGs9AQR17R7hb656c1L9DkJS9bFFrI47e2yEZ4qnel?=
 =?us-ascii?Q?hcksN1w7egWWsLcFHrTCbHbi2gwvuGWCSKKw1ivtbLW9+VxZJs0WsmHu+tJ4?=
 =?us-ascii?Q?nYloi2O1rvokan6ejk9uv5a4G86JZSCs+9B7ZKJ6bcmI1ifiOd0R+BMrDXOZ?=
 =?us-ascii?Q?H+Ia+wsqFge6QmrCSEVeJb8Tn/RjnniQmH3tkDDaZMwtkI/pNPUTaLY4jYuc?=
 =?us-ascii?Q?LmE3X/wTHhnFAzCBFchEDqhXLmX7QcA7JrlbZmrBdCX0BDANwe2sKyz00SPi?=
 =?us-ascii?Q?q6ASw+q8d9mGNNytAdJCgRNXSPcEMwNyYvkIaRvlmCj1BFS1oTtvadZslTOk?=
 =?us-ascii?Q?iw7SQyXmH3BT8uiUMNYuU2nnWSidgaOEa2d9cTQkPTWLgeuKPijK2Sf83dO6?=
 =?us-ascii?Q?1ZdiRTpBJSGJQuBiLjZoMO7Qcc98UcsUn+kwTCWIm12PwyYeZV7SjI2Bx0dN?=
 =?us-ascii?Q?Y/3rtSTwqc+AcUIrUlIZxFvzyZhQ+cKxyzgp9sfUMlgqpu1scjUoyyU6D7Fg?=
 =?us-ascii?Q?iulIbm3BuwormLIzT2d5TBWZVuKNhcrG42RLnEXQ?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Hl0hF8Utls0o64ANwu1UU9FW6wIVTNNAaq96A5BxjOaisGurfh85Xi9RzlrxKo5c5dDddZGJmqihENDH1COztaBT+OWN4XCKrXFQivysxaoe8dtX61Iqi1B0n01WJjJe3szd74a917irSqJSU8/L99n2qJjfH4c1ByN3npktxuBPcAkJrzeVEurbNTC6yCrNPRFzSdQbcQeOZKpFozqCZ0IF7R5cU8LHSDlWZAM5ofG9J/VzfBV8sGhkpLW9kNpOXxVRZ6P1OWJSYGbfj9NXHatwLrymo3f7qVu2b6q0JaMnuRLf+FuDo4gQ/CmFeREJwJ3ORZuuyerQ30ilyRGEohxk/g1aShz5poU7t15klxiGde5YyR5nm9iLkEMkwLic2Up3BA8Hxrpgk/aBzIkImusDHhnL61YHm4bK9wV5By90hPW3oNSSHHRP3BzMV2IdfLNTX/xUgHkaiOTZzE/jTAiudHAkwE5mYeVubxLqMtYAuml8f5MLljStHnV7hgj0X+VSijDNU50AczEIfIdFxzpU0N1NPIfzMXAJniT+FXiBJev35A3lp/DDzLBcv6ArWej1AS+/LtY4bx+7OeULUEMYY6BURQRS2jfZ1Ws1dd4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e23bd19-b2e5-45c8-c00b-08dd630e56e4
X-MS-Exchange-CrossTenant-AuthSource: CO1PR10MB4596.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Mar 2025 15:38:59.7228 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +5+ej8S95h9ioHsWSx3JQo1ptc7bXU/ckXPJT0wTdA2O8ZjwscTHNHXLHemdo/q+sl6lpJ//rKofJZflJ1Famw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4298
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-14_06,2025-03-14_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 mlxlogscore=999 bulkscore=0 malwarescore=0 adultscore=0 mlxscore=0
 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2502280000 definitions=main-2503140123
X-Proofpoint-GUID: 0Z0oiBAAp-gdcXhN32zaNgUiWvnMAB5Y
X-Proofpoint-ORIG-GUID: 0Z0oiBAAp-gdcXhN32zaNgUiWvnMAB5Y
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
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
 brking@linux.ibm.com, meghanaprakash@in.ibm.com, mamatha4@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDc6NDU6NTBQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQ2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxs
IHJlc3VsdAo+IGluIG1vcmUgbWVtb3J5IGF0IGJvb3QgdGltZSBmb3IgUG93ZXJQQy4gV2hlbiB2
VFBNLCBTZWN1cmUgQm9vdCBvcgo+IEZBRHVtcCBhcmUgZW5hYmxlZCBvbiBQb3dlclBDLCB0aGUg
NTEyIE1CIFJNQSBtZW1vcnkgaXMgbm90IHN1ZmZpY2llbnQgZm9yCj4gYm9vdGluZy4gV2l0aCB0
aGlzIDUxMiBNQiBSTUEsIEdSVUIyIHJ1bnMgb3V0IG9mIG1lbW9yeSBhbmQgZmFpbHMgdG8KPiBi
b290IHRoZSBtYWNoaW5lLiBTb21ldGltZXMgZXZlbiB1c2FnZSBvZiBDRFJPTSByZXF1aXJlcyBt
b3JlIG1lbW9yeQo+IGZvciBpbnN0YWxsYXRpb24gYW5kIGFsb25nIHdpdGggdGhlIG9wdGlvbnMg
bWVudGlvbmVkIGFib3ZlIGV4aGF1c3RzCj4gdGhlIGJvb3QgbWVtb3J5IHdoaWNoIHJlc3VsdHMg
aW4gYm9vdCBmYWlsdXJlcy4gSW5jcmVhc2luZyB0aGUgUk1BIHNpemUKPiB3aWxsIHJlc29sdmVz
IG11bHRpcGxlIG91dCBvZiBtZW1vcnkgaXNzdWVzIG9ic2VydmVkIGluIFBvd2VyUEMuCj4KPiBG
YWlsdXJlIGRldGFpbHMgKEdSVUIyIGRlYnVncyk6Cj4KPiAgIGtlcm4vaWVlZTEyNzUvaW5pdC5j
OjU1MDogbW0gcmVxdWVzdGVkIHJlZ2lvbiBvZiBzaXplIDg1MTMwMDAsIGZsYWdzIDEKPiAgIGtl
cm4vaWVlZTEyNzUvaW5pdC5jOjU2MzogQ2Fubm90IHNhdGlzZnkgYWxsb2NhdGlvbiBhbmQgcmV0
YWluIG1pbmltdW0gcnVudGltZSBzcGFjZQo+ICAga2Vybi9pZWVlMTI3NS9pbml0LmM6NTUwOiBt
bSByZXF1ZXN0ZWQgcmVnaW9uIG9mIHNpemUgODUxMzAwMCwgZmxhZ3MgMAo+ICAga2Vybi9pZWVl
MTI3NS9pbml0LmM6NTYzOiBDYW5ub3Qgc2F0aXNmeSBhbGxvY2F0aW9uIGFuZCByZXRhaW4gbWlu
aW11bSBydW50aW1lIHNwYWNlCj4gICBrZXJuL2ZpbGUuYzoyMTU6IENsb3NpbmcgYC9wcGMvcHBj
NjQvaW5pdHJkLmltZycgLi4uCj4gICBrZXJuL2Rpc2suYzoyOTc6IENsb3NpbmcgYGllZWUxMjc1
Ly92ZGV2aWNlL3Ytc2NzaUAzMDAwMDA2Ny9kaXNrQDgzMDAwMDAwMDAwMDAwMDAnLi4uCj4gICBr
ZXJuL2Rpc2suYzozMTE6IENsb3NpbmcgYGllZWUxMjc1Ly92ZGV2aWNlL3Ytc2NzaUAzMDAwMDA2
Ny9kaXNrQDgzMDAwMDAwMDAwMDAwMDAnIHN1Y2NlZWRlZC4KPiAgIGtlcm4vZmlsZS5jOjIyNTog
Q2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyBmYWlsZWQgd2l0aCAzLgo+ICAga2Vybi9m
aWxlLmM6MTQ4OiBPcGVuaW5nIGAvcHBjL3BwYzY0L2luaXRyZC5pbWcnIHN1Y2NlZWRlZC4KPiAg
IGVycm9yOiAuLi8uLi9ncnViLWNvcmUva2Vybi9tbS5jOjU1MjpvdXQgb2YgbWVtb3J5Lgo+Cj4g
U2lnbmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
