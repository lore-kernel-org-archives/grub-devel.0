Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 83BB9C35FFC
	for <grub-devel@archiver.kernel.org>; Sat, 22 Mar 2025 05:25:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvrLk-0000gH-Kv; Sat, 22 Mar 2025 01:24:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tvrLi-0000fw-1y
 for grub-devel@gnu.org; Sat, 22 Mar 2025 01:24:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tvrLe-0001el-76
 for grub-devel@gnu.org; Sat, 22 Mar 2025 01:24:44 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52M5C9Ej021207;
 Sat, 22 Mar 2025 05:24:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=uCcPWmWE5wx3md7kMAl6l450/s8l+xQJzTHpRMgWXbs=; b=
 dtwuayQhV4q7nuBO2SQhpOYvQmLhPPP3NlXMjTMyJK7JL5dSIYTwhmGlNS6QStvu
 XewPZYvh6AbMW7R/dWqE9iBx5wxT0QDxpjwngTE8RTYzTF1D57Ud4tTKX/3UNxhJ
 lN3+4DLkVXNJZYRgkvBorPcPuwjKpG6RZdzUGdt15Pb1No9yk8g7sSgY/S4tEvhW
 GGVW35MEhRuqqvtXLEc8KGaM68/PX2kaMqo+h6FGWmuOoO0K+GXD7fohRINeV6+V
 9a6eGjA5tQtbg5eMAQ+JMk3N5YO7MTR1vMMMR0rK6wkLRqel5TExIPoLShxBYeOj
 P7iVW9AVqicVTkz83JHs/A==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hnrs817d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 22 Mar 2025 05:24:28 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52M397Ww033970; Sat, 22 Mar 2025 05:24:27 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2040.outbound.protection.outlook.com [104.47.55.40])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45hknc3e83-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 22 Mar 2025 05:24:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ScZTmmL5gwYUBB7za/ffCl6/Jx2TuoWN5hcSXLkJopGgyDftqjppYDpXhMQXfDyMBySI1kO1TXn5e++ZzHIwohfqCsejfCSf0jbnN06lLD57Zz9YZEayw54Nh9THw1MhJ9AuZobXJY/QJOEpSLBQekcVr3/haTezbOG6BMd3hL96ZeKqDMMdxaO5qiPF0KN4FK+TcRB50PF+8UxNbpJdYolR799t705M75POFICj+rCXIePdF3P88MmuGmYJ9/DRTv14JxICvP73EU4JzfNHCNF1fmALnmbDaOFkApa7uldCPZeanglbHNiTdCPGc760OHcK74uMUIrS9ULK5nwtHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uCcPWmWE5wx3md7kMAl6l450/s8l+xQJzTHpRMgWXbs=;
 b=f0TkJxqq904P53nVRy2D6c4El+D4ByKhxlJcj87Ja+uZ2/W1l+huLFJFnFMrGsVymqgbkYQWZCXcvzW2FGbayfmJNqMZ4BLAZ37et5XRTy469WQ6aG0ryJ0J1uleiw0IHq4yBAii47Egd6jR8uUDah6ZHdL2r7w7IKmCkQw+W9J05Npm3UcT/EoGUiWimX/hctfPQGe/jd0fASPQxoxByVuGBsJ0d5XbjarZ8mxXuPYJMVHpXsB6iVQYx2lsHVFcQMD5va85ghirSNiH6aUUoAhzo93pVvHeoIvchVOplN7iyy57gFa4tYFRmV2zK8XVmiy9IGouVdXKqvBSOFOqTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uCcPWmWE5wx3md7kMAl6l450/s8l+xQJzTHpRMgWXbs=;
 b=F8fxZL/TBLxtSrNu0VCyKiwQJmVO7JbB6kpUO4j1rXi/51CZLTqADwcBc2/F7I8NsG64CSCpjbAqVwYLkCCyf6B5jNWERDOd+HR1Z4RcTwszhM3eRVZEyF5WGi/O28sYJpnhHlW1X4l/SP0hvevKMncHpVLs1Rzsk8l61eqn5Ao=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 CH3PR10MB6689.namprd10.prod.outlook.com (2603:10b6:610:153::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8534.36; Sat, 22 Mar
 2025 05:24:08 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%4]) with mapi id 15.20.8534.036; Sat, 22 Mar 2025
 05:24:08 +0000
Message-ID: <3705d1ee-7e8b-4629-9b48-12fb465bc985@oracle.com>
Date: Fri, 21 Mar 2025 22:24:06 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] Rust in GRUB
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Andrew Hamilton <adhamilt@gmail.com>
References: <CAEaD8JPf2yn4CHVz6gogKqr7sbS+rgoDT8AHQ2wkq7oLG-RU3A@mail.gmail.com>
 <CA+04=DZ0=uDrB1WjE35FevNGQeRfYJGzFznAb99jixvtGKUD-g@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CA+04=DZ0=uDrB1WjE35FevNGQeRfYJGzFznAb99jixvtGKUD-g@mail.gmail.com>
X-ClientProxiedBy: BYAPR02CA0013.namprd02.prod.outlook.com
 (2603:10b6:a02:ee::26) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|CH3PR10MB6689:EE_
X-MS-Office365-Filtering-Correlation-Id: a6c513ac-e42b-4d47-dcea-08dd6901c537
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0; ARA:13230040|366016|376014|1800799024|13003099007;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?QmYzdWZ4OUlRZktTR1ozdkFRUm5wa0k2M0VqZHdRRW1QVDBuSVdsVEluQlgw?=
 =?utf-8?B?dUZOdElkbFNnNzZ5eTl0aHRlVmdiNjZSR3ZEb1h4emttb0ZBWnZmL0FrTll4?=
 =?utf-8?B?RkpHeW9IYUxXYksvbm52Zk1TaXlKQTZ5bk9OaERxdktwcmE1YmljWTdmQXZZ?=
 =?utf-8?B?TXlIMTFaTkhUMVNwbElTdFRabThuNS9aMWc3YlNnaG8yaHZsOUNkTzczcW5s?=
 =?utf-8?B?a2NJcEJTd0kxa2lBMHRhY2YwVkRkKzYydUpoNzZOWSt4UjBzdkZaSUlXM0RR?=
 =?utf-8?B?cHJiOXQ3dG16eHg5MVVXc2xueWVkcVNVNmlVUGdmYld0WUxkTzMxKzVpMnBp?=
 =?utf-8?B?WnNFQXRZYU1ZbHBOTnZnWCszNlNZS1lqYXJ5dm5DZU13ODVHeGRCNGdGcGdN?=
 =?utf-8?B?TGdiUktrdzVBV0dXRlFNMGF4eFVXbDFvM2I0dlI2SzllZWtGVmFXVlB5NG0v?=
 =?utf-8?B?NmNyOW1XV0pKcmUzcXdmSjRKRDJQamlRcXMvMnR5cHYvZHZQRk1TemloK2U1?=
 =?utf-8?B?RTFPclZ5KzZ5cmVGajluNndVQnJWUXpKMkRNWlNKdXFIZCt0SGJ5RDlFdmNi?=
 =?utf-8?B?Q083c2VRQ3Q4RDZaWnM0ZjZ4c2hGbFBZL3UyR1c0L1c2b1kwSm1ZL0IzbzFv?=
 =?utf-8?B?SXM2cTJZMFZBU0trWVZET0xYZjRiWElLUllJbUJkR1lpYlRDZUVEbDFVWStT?=
 =?utf-8?B?S2dlK05yWG1hZmtzQzJ0K29GWmJKRjMwcmVFci9GSFpFNzFZTm1SR2YrR3NZ?=
 =?utf-8?B?NHYyR2Mrb0dxTkpNblRDVk5MRDV3VS9mYUEyd0NaWHkxdExqakt1MFZGMUlk?=
 =?utf-8?B?d2xEbWJHMWJqN243MTRXT2VmWmlPUUNncjkxYzJ6dUw0bFlKQmZuV2ZhWHg3?=
 =?utf-8?B?OFJWd0k5S1o4SmxYejBLRXNzM2taOUZyZXRYWk0wL1NaeGxwZW15L1RVNHFK?=
 =?utf-8?B?U2NQRFExbG5WZDdJVllYZ0NQZmtiT3ZubmxBNFBNYnZKcWkvbUJRTXk5eWlw?=
 =?utf-8?B?cE9YZUxJTG84a3BycldCZzY5bGRTRnd4Zkl6NTFxRXJBd3JzaGZSYjlNOWtD?=
 =?utf-8?B?VXpqbVJjcHRMblM5QlZWSnZiYjZvdEV2K2Iwano0SHJSSlo3MEw1V0JoYVU2?=
 =?utf-8?B?WUZQT2daekpiQjRaVXZ1SFhqL3l6SWUwY1FmelNVc0VkcWRVUnJudWdrUUov?=
 =?utf-8?B?emt4SmFUWjdLQ1pWUWRnZDMvY2pROXhicENPU01JYVZnSEg2SW1lQS9BbVRP?=
 =?utf-8?B?cVVIdVpTb2psSFRDS2tBYkF0ekxhdk4xMW1UQURBUzhEUVBGZVhhNytiQ2ZZ?=
 =?utf-8?B?enhtcFY3RCtFZkU1QnFKSktiRVdhNmlQVHdPOXZBZWs5a20ydXlOR3QvbURF?=
 =?utf-8?B?QjRMKzRkT1JlYTFNSC9BeGwxdFBaV3RicHBOak4xdldhaUN4ZjNjQndTUHVj?=
 =?utf-8?B?UFRUa0FWWXdUM3BPTklMd2dkYWVvWUFWWisvSWs5MVBQS2hYU1FsRjhES3BS?=
 =?utf-8?B?NTREenZ5Zm1Dd1RoY2w3RWRkb2JVNXRUeGYveFdqRk15UEhKNmpXYzJPU0JC?=
 =?utf-8?B?MExibVEzM0JMc25VMDd6RmJsdTU1aDlHMkRqYVBlWjNMUDd3dnVldisramcr?=
 =?utf-8?B?R2JJWTdSMjRuUEQzelMyWE5oZ0thZFV4LzQwck9RamZPMnZFdVNYYVVmRkVQ?=
 =?utf-8?B?anByYlhiZzY5ZUZRUlJsWVZNbzVGZHpMd1puOGVLd3UxUytpUVBIbUQ3bEpZ?=
 =?utf-8?B?Njg4WkNGcmNkeHp5NTAvejFvaFFSYStIaGpramJLaXdtZlRrcFRFL0xPQmQr?=
 =?utf-8?B?L2NDTWtLWlZtcXo5T1psYWdoTFlHdmFlbVBTMEdxbWJkSmF4ZTNXN2Yydy9N?=
 =?utf-8?B?bHpkYjRsSWo1a0JQZ1hSSFFNZ1JEWTdvVkJqZGNSZEQxWmc9PQ==?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(13003099007); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?enpBY0Y5RVdMazVOdEIvT01xc0Y3b1ltQklDNFB6dXhWdi9IbGdHQk9aMnRk?=
 =?utf-8?B?RTlYUjIwMDRNdVphVjYxMDNBNHVjVmsrYUM4YWFoSTNwa1h0VitnbnBkbVZa?=
 =?utf-8?B?anFNNlVHRDh2L3hManV6UWZSQlRQMStoL1kySWNXTHB2VVdScnI3NkdBYjB0?=
 =?utf-8?B?bW9XL1pzTTRUVlJXZXFJb254K0hCVjBUTkhnMlRQVThSTFROdjRuNzduYmhj?=
 =?utf-8?B?NTllZDBodGJjYTdvdjM3K3NINjl2bGNpUCt1S015MDYxcFVBWWlLODh5cXRv?=
 =?utf-8?B?OVpFNmEzMjhwVlpTL1FuRDZOb3RtNU5jbnQ3bTRHU3lNQldPMXdDdFd4SkMv?=
 =?utf-8?B?TjRQZW9zUmFjZDBLSG14MXNIRTV4RW1ua09vRlN4SXNlMEdtaXlEbWZ2Nmlk?=
 =?utf-8?B?bGkyRnExSnAxVFJtZkV4MDlOVk91ak91eFZlK1VJZU1EMWkrU1BqWHZhbGhV?=
 =?utf-8?B?amJ5SDh0ZlMyS0puVEJIQmh4eGhyckRBOCtnMjA2RktHRHMwMFFhUm5lNXNT?=
 =?utf-8?B?YmFOYVVXYVdXVC94QmdLRW9XUXZzS1lGaktDV0RLdy9LZlVZM2pjdmpwK1VD?=
 =?utf-8?B?TVhWcnNHRHh2cE5mTDNuUjNJMTNIQ00rUU5sYmY3aGRNZzY2bDBDb2diV3Zh?=
 =?utf-8?B?Wk4yVk1YR3hscTJBSmhZV3VaOG1LTW9zVnk2T0t3WXFieSt6Yy9XMEhuVkJC?=
 =?utf-8?B?dHVGWjVxK0NzTU9IZ05tWTN0ZGdlcWdSVkwyeldVd0tXTmU2Y1ZsTmNySXRm?=
 =?utf-8?B?b2xoaWhja0M0cnkvdmZyazJKSEMyK2pQTitCRVlsWlBKU0xWUHBWTUo2SnYv?=
 =?utf-8?B?SWIvdkNmZ2xzclhpSHdobFJUNUhOZFd0d2ZDanRJT01wWU1MM1Via3Z6bm1q?=
 =?utf-8?B?NCtjUnZPT1h3Smc1QkxrdGdIcFdVRTZsOENoeXR0dTRpb3RUbnBmbXpRcDls?=
 =?utf-8?B?VFFOOEcrVm5kOFRWSFI5N2ZLWUQ5YTJtZmNiRnJIc0xmVEx2Ukg5c25kWE1Q?=
 =?utf-8?B?R2o4eGNGZDdZWno5dTVvcXI1UTZiQUhwMFREK2JTaEJGS3I0eElMUk5Oa0JG?=
 =?utf-8?B?MTJMV1Z1ZkFSbDB4R2ZQMkIyV2VkbnIxTGZFRXBndlhRc1RUcSt4QThtZHZx?=
 =?utf-8?B?SzdNdzdENGlWdUxJZ2hKQWR5T1pTZTJsMkVZWTBKYVdoQnhXME16bUh4cERR?=
 =?utf-8?B?VnBEM1BlZ2pmZmJxSXNuUlBObm1RU0drSkMwUVU2RFlsS2tJU0FKaHdYSUVz?=
 =?utf-8?B?VEE1eFFZclRnOWpHZ21pTjRUQ0xIaGRndCt0LzBCUW1VbDhIdHlGemtpSS9k?=
 =?utf-8?B?Sk5NREVydzlzbTFuV0dzUitwYWFJb3hydmFid2hOdmc3amdpeUNTZEwxNUdQ?=
 =?utf-8?B?dXoyUWpRZUE1QjhMZmtaeVJ5Sll2NXJWUEhjMVJ1a2lBSnRhVnNrRm8xYzJh?=
 =?utf-8?B?dzkxazJNNERoUnZEZFlhUVpFZk92YlJMTkdHR2N1N2ZCZ05yMmpzNjlKZzY0?=
 =?utf-8?B?dXE1V0JZeW9hdkVSRUN3d0huUHdDazAxUDJsZ0JaYUhtS2RFdS9QSDZVeHlH?=
 =?utf-8?B?a3dOTFNQdVdEL1kyS1BLUlhDQlNOcjF6QjN6c29SemJNdmxBZHd4eGxyOFdM?=
 =?utf-8?B?QS9BZjRqSWdiWC80N3JuelFnYzNvWTV5dy9TMVVRbFFQQjFDUE8yZFNjVkNy?=
 =?utf-8?B?K0h3ZEltOTlCb0dva2YyMEYwa3NHWEI0WjZ4UmdUZ25ZWERlM21CT1E0amR1?=
 =?utf-8?B?dkNYU1FDMWJaNUFvWHlzR1U5WWZCWDRkVTFyVFkzNGp2eWpETHJvRldTS1hp?=
 =?utf-8?B?R1JuYklKdzBYWXB4S1BvQTNWdWlJRUJ3N0Y5T1ZrYThaTWVCcllXMDhnekZz?=
 =?utf-8?B?Szg5ejZjRzhQbEVMMU9UUWtIOS9GNjdxVVN5UkhTQTl5SzNpQTdrZVdSSElv?=
 =?utf-8?B?UXZpM252d0JSS21UMGxQdmpMblcrTFYzbWN5NXMvNFV5SUd3Z0I3S1Npd2FO?=
 =?utf-8?B?VFZEUXd6MXdUZ1E1dEgwUXJNRk01aFJUUmNuNWlVb2VPdlc1alZVYVo2M1pU?=
 =?utf-8?B?WjVsMXVMWWdYSmhuV21mZEdNbmp4VDdIUXNzV2ovdWkrNGYzS0oybGtpc0gy?=
 =?utf-8?B?VXNZMlVDNkdxN1hObE9KNUtNaHIvUEpUZFJ1ZHVPNTl4SzZhL0ZRcHpnS3pm?=
 =?utf-8?B?akE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: hVZxWN8LAXnEkhFxHxAxKPs7MdTHO76H60r8HtQzEYUHs0DW3qtX9kqvZUOvfaRoeis32M/fXPlUshS+S0wdjnurZcHYvSVOmfBvq6m5x4ugB5ixtFbhDdadA4FRRQPUndKV7O+U5BMYucDk8K1pmlpe65+Kbb2EWTstAKIgguRZtW2rVnj5qYU67RsOUBaLRMD5I50+0mXODKxPVj/YfNlUx3gz/g11LUDT+xpH/5V20GPspbOUeWVZUuuObvT/mih3YU5XnOgGeut9vHCk0QvmWkYTGCTKq/wXlSElxBY8n5Iy+wpL2HWjW/X9RcmaiBkiT0DnTX6/68DYle+QjOPn6uCsfr/1Hf8FoNMitk9v3fafUgNTiTasYLreAmG78IR4b3frXlrnsEEgLdq2UJSaWwoMZf5SAaMXPDcaowQ3G0zSlEKc/uIVzQk0zwDW6olCXRHz/IQzg6yhCoFdqH6gHMZggxUaj3+EnrK7DPgh16m5jSibSgD4P1c24XFu4GxqGJjZ2H2Lp+WkKDT+hcg3p8iGxz+jyniDGfxBGjN1EmzwjD3LBK0P2dUSPhU+03nmUUOW6kkPEBOQmPRFnSR8yn/6Ai4LIl6CUxYtp34=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6c513ac-e42b-4d47-dcea-08dd6901c537
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Mar 2025 05:24:08.3366 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l56/K35Phfjjrd82qpbJMaioXqtwrKwgGBlImYjpujC5e7cizPn1a9dZ09MOz622WTQqXcEr/vpok9YVTqZBK8cIHYohgUJW5W3bv4n0TUg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB6689
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1093,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-22_02,2025-03-21_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 suspectscore=0 bulkscore=0
 mlxscore=0 mlxlogscore=999 malwarescore=0 phishscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503220036
X-Proofpoint-GUID: Err7i8kayrAGTCS5qP3JNDvBSadhVo-p
X-Proofpoint-ORIG-GUID: Err7i8kayrAGTCS5qP3JNDvBSadhVo-p
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMy8yMS8yNSA1OjE5IFBNLCBBbmRyZXcgSGFtaWx0b24gd3JvdGU6Cj4gSGVsbG8sCj4gCj4g
UGVyc29uYWxseSwgSSByZWFsbHkgbGlrZSB0aGlzIGlkZWEuCgpJIHNlY29uZCB0aGF0LiBPbmUg
b2YgdGhlIGFyZWFzIEkgdGhpbmsgKEkgYW0gbm90IGEgUnVzdCBwcm9ncmFtbWVyKSAKUnVzdCBj
b3VsZCByZWFsbHkgaGVscCBHUlVCIGlzIGluIHRoZSBtYW55IGxhcmdlIGFuZCBpbXBvc2luZyBw
YXJzaW5nIApyb3V0aW5lcyBpbiBtb2R1bGVzLiBGcm9tIHdoYXQgSSBoYXZlIHJlYWQgYW5kIGhl
YXJkLCBSdXN0IGNvdWxkIGltcHJvdmUgCnRoZXNlIHJvdXRpbmVzLCBtYWtlIHRoZW0gc2FmZXIg
YW5kIGVhc2llciB0byByZWFkLgoKSnVzdCBteSAkMC4wMiB3b3J0aAoKUm9zcwoKPiAKPiBJJ20g
bm90IHlldCBhIFJ1c3QgcHJvZ3JhbW1lciBidXQgSSBhbSBoYXBweSB0byBsZWFybi4uLiBhbmQg
cGVyaGFwcwo+IHRoZXJlIGFyZSBvdGhlcnMgbGlrZSBtZSB0aGF0IHdvdWxkIHRha2UgdGhpcyBh
cyBhbiBvcHBvcnR1bml0eSB0bwo+IGxlYXJuIHdoaWxlIGRvaW5nIHNvbWV0aGluZyBsaWtlIHBv
cnRpbmcgYSBHcnViIG1vZHVsZSBmcm9tIEMgdG8gUnVzdAo+IGlmIHdlIGhhZCB0aGF0IGZyYW1l
d29yayBpbiBwbGFjZS4KPiAKPiBJdCBzZWVtcyBsaWtlIGEgbmljZSB3YXkgdG8gaG9wZWZ1bGx5
IGVsaW1pbmF0ZSBvciByZWR1Y2UgY2VydGFpbgo+IGtpbmRzIG9mIGJ1Z3MgYXMgd2VsbC4KPiAK
PiBJdCBtYXkgYWxzbyBiZSBhIG5pY2Ugb3Bwb3J0dW5pdHkgdG8gbWFrZSBzb21lIGNvbW1vbiBw
cm9jZXNzZXMgd2l0aAo+IHRoZSBSdXN0IGNvbW11bml0eSBsaWtlIHBlcmhhcHMgdXNpbmcgcnVz
dGZtdCBhcyB0aGUgY29kaW5nIHN0YW5kYXJkCj4gdG8gcmVkdWNlIGJ1cmRlbiBvbiBkZXZlbG9w
ZXJzIGFuZCBtYWludGFpbmVycyB0byBkZWFsIHdpdGggZm9ybWF0dGluZwo+IGFuZCBmb2N1cyBv
biBmdW5jdGlvbmFsaXR5Lgo+IAo+IEkgbGlrZSB0aGF0IHlvdSBoYXZlIGEgc21hbGwgZGVtbyBt
b2R1bGUgYXMgd2VsbCBpbiB3aGF0IHlvdSBkaWQsIGl0Cj4gc2hvd3MgYSBuaWNlIHN0YXJ0aW5n
IHBvaW50IGZvciBwZW9wbGUgd2FudGluZyB0byB0YWtlIG9uIGEgbW9kdWxlIGlmCj4gdGhpcyBn
YWlucyB0cmFjdGlvbiBsaWtlIEkgaG9wZSBpdCB3aWxsLgo+IAo+IFRoYW5rcyEKPiBBbmRyZXcK
PiAKPiBPbiBGcmksIE1hciAyMSwgMjAyNSBhdCAzOjUz4oCvUE0gVmxhZGltaXIgJ3BoY29kZXIn
IFNlcmJpbmVua28KPiA8cGhjb2RlckBnbWFpbC5jb20+IHdyb3RlOgo+Pgo+PiBIZWxsbywgSSB3
YXMgcGxheWluZyB3aXRoIGFkZGluZyBSdXN0IGVtYmVkZGVkIGluIEdSVUIuIEnigJl2ZSBwdXNo
ZWQgcmVzdWx0cyB0byAyIHJlcG9zOgo+PiBNb2R1bGUgZ29lcyB0byBodHRwczovL3VybGRlZmVu
c2UuY29tL3YzL19faHR0cHM6Ly9naXRodWIuY29tL3BoY29kZXIvZ3J1Yi1ydXN0LWhlbGxvL3Ry
ZWUvbWFzdGVyX187ISFBQ1dWNU45TTJSVjk5aFEhTnY1ZjI3cFZPMm9wRnR1Z3pxM3NiRDFoQ3VV
bTlUZ09YaUc3bGdHRWtUNXFzelVXd1VwQkh3eWlfQWhuZUFRN2pBM0EwaUFpYUd2YnBIbFFmTnF1
JAo+PiBDaGFuZ2VzIGluIEdSVUIgYXJlIGZvdW5kIGF0IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20v
djMvX19odHRwczovL2dpdGh1Yi5jb20vcGhjb2Rlci9HUlVCL3RyZWUvcnVzdF9fOyEhQUNXVjVO
OU0yUlY5OWhRIU52NWYyN3BWTzJvcEZ0dWd6cTNzYkQxaEN1VW05VGdPWGlHN2xnR0VrVDVxc3pV
V3dVcEJId3lpX0FobmVBUTdqQTNBMGlBaWFHdmJwRzVBcUQ1RyQKPj4gTm90ZXMgb24gaW1wbGVt
ZW50YXRpb246Cj4+IE9ubHkgaTM4Ni1wYyBpcyBpbXBsZW1lbnRlZCByaWdodCBub3cgYnV0IGl0
4oCZcyBub3QgYSB0ZWNobmljYWwgbGltaXQsIGp1c3Qgb3RoZXJzIGFyZSBub3QgaW1wbGVtZW50
ZWQgeWV0Lgo+PiBJIGNoYW5nZWQgR1JVQiB0byB1c2UgRVRfRFlOICguc28pIGJpbmFyaWVzIGFz
IG1vZHVsZXMgaW5zdGVhZCBvZiBFVF9SRUwgKC5vKS4KPj4gSSBkaXNhYmxlZCBtcmVncGFybT0z
LiAtWiByZWdwYXJtPTMgaW4gUnVzdCBnZW5lcmFsbHkgd29ya3MgYnV0IHRoZSBjYWxscyB0byBt
ZW1jcHkoKSBzdGlsbCB1c2VzIHJlZ3Bhcm09MCBjYWxsaW5nIGNvbnZlbnRpb24uIFBlcmhhcHMg
aXTigJlzIGEgYnVnIG9uIFJ1c3Qgc2lkZSwgcGVyaGFwcyB3ZSBuZWVkIGFuIGFkYXB0ZXIgb24g
b3VyIHNpZGUuCj4+IEl04oCZcyBjb21waWxlZCB3aXRoIHBhbmljPWFib3J0LiBVbndpbmRpbmcg
cGFuaWNzIHJlcXVpcmUgcnVzdF9laF9wZXJzb25hbGl0eSB0aGF0IGlzbuKAmXQgaW1wbGVtZW50
ZWQgeWV0Lgo+PiBzcmMvbGliLnJzIGlzIGFuIGV4YW1wbGUgb2YgaGVsbG8gd29ybGQgYW5kIGdy
dWJfbGliLnJzIGlzIGEgZ3J1Yi1ydXN0IGFkYXB0ZXIuIElkZWFsbHkgdGhleSBzaG91bGQgYmUg
aW4gc2VwYXJhdGUgY3JhdGVzCj4+IEV2ZXJ5IG1vZHVsZSBub3cgcHVsbHMgaW4gcnVzdCBydW50
aW1lLiBJZGsgaG93IHRvIHN3aXRjaCB0byBhIHNoYXJlZCBydW50aW1lCj4+IENvbnNpZGVyIGl0
IG1vcmUgYW4gZXhwZXJpbWVudCBhbmQgcmVxdWVzdCBmb3IgY29tbWVudHMgdGhhbiBhIHdvcmtp
bmcgcHJvZHVjdC4gSSB3b3VsZCBiZSBpbnRlcmVzdGVkIHRvIGhlYXIgYW55IGNvbW1lbnRzLiBF
c3BlY2lhbGx5IGl04oCZcyBpbnRlcmVzdGluZyB0byBoZWFyIGZyb20gUnVzdCBmb2xrcyBhcyB0
byBob3cgdG8gbWFrZSBpdCBtb3JlIGlkaW9tYXRpYyBSdXN0Lgo+Pgo+PiBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxpbmcg
bGlzdAo+PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9f
X2h0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWxfXzshIUFD
V1Y1TjlNMlJWOTloUSFOdjVmMjdwVk8yb3BGdHVnenEzc2JEMWhDdVVtOVRnT1hpRzdsZ0dFa1Q1
cXN6VVd3VXBCSHd5aV9BaG5lQVE3akEzQTBpQWlhR3ZicEdEdWhUWjgkCj4gCj4gX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMv
X19odHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsX187ISFB
Q1dWNU45TTJSVjk5aFEhTnY1ZjI3cFZPMm9wRnR1Z3pxM3NiRDFoQ3VVbTlUZ09YaUc3bGdHRWtU
NXFzelVXd1VwQkh3eWlfQWhuZUFRN2pBM0EwaUFpYUd2YnBHRHVoVFo4JAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
