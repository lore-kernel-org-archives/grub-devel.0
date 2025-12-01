Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88771D116F3
	for <grub-devel@archiver.kernel.org>; Mon,  1 Dec 2025 22:45:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQCeJ-00039k-Es; Mon, 01 Dec 2025 17:45:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vQCeF-00039O-S6
 for grub-devel@gnu.org; Mon, 01 Dec 2025 17:45:36 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vQCeE-0004eQ-6I
 for grub-devel@gnu.org; Mon, 01 Dec 2025 17:45:35 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 5B1MNPR43019305; Mon, 1 Dec 2025 22:45:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2025-04-25; bh=8nqVs4Dh3ujwhu5A9xxg6D7gWH/By2cqeSEwAvDxT6c=; b=
 WcBLLCqM5c393ixPwYIL9hXXab/JFXVhET3F1I+5YPUP8pk/nD3c65otpFDZdDC1
 xnw7dIMFuPnVc26E/VWoyM1+NFj6RpbPRWackgaQ1YYNc4inbNU5N3aOvIU1QTSm
 k+zc3okbVeRF4l77e2Ot8bm2rh/bxGNaW4m+HLWo9y+rezpZT9LPMKDljiq5JVD4
 bciC8SwC83ms4i0a9Svyk87G1pP4PW0rx4uzw51iTaU6zSf6r4wjoVD+rxCe07KI
 jFbCT2yMJw3J2B5uPCmwd1ZV5BzhPUY6+LrEsf66d+YTkZ/FW1JYgBV40xzW9aKN
 HNTuPuKl9S6rMYRkGGzHjg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4as845skta-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 01 Dec 2025 22:45:30 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5B1KRjUk012102; Mon, 1 Dec 2025 22:45:29 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11010023.outbound.protection.outlook.com [52.101.201.23])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4aqq9jmewq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 01 Dec 2025 22:45:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ym56HP/leA1d6iJEFfWoQCgkV5HSE+379BgaGzEm6I4/gy+aqDcumdiwsYpDrAsAxoL4WJATGZS030FjP2y6rlZcqOXvIWN4iJlkjc5ls4FnC+8zArSfRFwEctQAJEM3T83Vc62HhYK0iCajFe+H6vLk2d4pXTvCs1VnZK4AFCW/1PZV7Lvfh71P3pKqZ0BR3V19NlYeeMVb0Il7aTpcw3t4tQ7t9xFcyC5cAun0+KwbJ503SRh2hYPzT0AoxHBGVdzqqwwjkkX3n5/Q9iF34IY5Qs/32ywxHGq0c9SAQxyaKldl9Br4NgJsBQIVduEM60+ntAyQbShsOXKUPkDdmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nqVs4Dh3ujwhu5A9xxg6D7gWH/By2cqeSEwAvDxT6c=;
 b=REjgDqglMK3rvMIMIEmWRACAWNUhmryyFNLNJcM+2FxgBizCQto0IUVRUOuWWyt+aYTCM8g7mSKX5wchXUTLg4F8C/wQGRUvM8ADf28aAnqYkbGYAdivaUYsMwv/anuZ7oPygfRv9AU8Azjig85H6Mb8QinQ5bwJsg8yCN41k97dt3y9N+H8W83MzI5Q6csnr5Dc4J77sS5JXHAVmMAX/FCudKyNA8elUWmV2vOPk7UHukNZFhoujbnb4DtKiputdsckOqx+ZwbcryBwkHvq+mWIX3+ZJd9vyZN0B2lmP9IpBAyXZL2PPOEp5Ls3NSFo1/li0tNLyAGWo7VA0O+M0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nqVs4Dh3ujwhu5A9xxg6D7gWH/By2cqeSEwAvDxT6c=;
 b=bdPapTiLY5qtX+F+qi+EgeAYKx/CNlw0zTLdy5hNWYB346DXQUyuX+1EEtaDnwzskZ9d9KiS3ibVS4VYlxaP6pPaNwUwgFeq5b7QrIo2+pZ+LyWd+CCVr0NJcx9Am5ah2qodf5gv6O8XOphw/UQJzxzag7/iY5Sd3eGwQJLvtgI=
Received: from CH3PR10MB6834.namprd10.prod.outlook.com (2603:10b6:610:14a::11)
 by BLAPR10MB4977.namprd10.prod.outlook.com (2603:10b6:208:306::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9366.17; Mon, 1 Dec
 2025 22:45:27 +0000
Received: from CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672]) by CH3PR10MB6834.namprd10.prod.outlook.com
 ([fe80::197b:c026:f421:9672%7]) with mapi id 15.20.9366.012; Mon, 1 Dec 2025
 22:45:27 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] normal/menu_entry: Add grub_calloc failure check
Thread-Topic: [PATCH] normal/menu_entry: Add grub_calloc failure check
Thread-Index: AQHcYxQvRlOuXHd3hESzfMxfpu1ytg==
Date: Mon, 1 Dec 2025 22:45:26 +0000
Message-ID: <CH3PR10MB68348CCBF4E068F5FEE758AABCDBA@CH3PR10MB6834.namprd10.prod.outlook.com>
References: <20251201151431.31860-1-sridharm@linux.ibm.com>
In-Reply-To: <20251201151431.31860-1-sridharm@linux.ibm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ActionId=4392fea3-e4f3-4f2a-a21d-4744fe761e2b;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_ContentBits=0;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Enabled=true;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Method=Privileged;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_Name=Public;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SetDate=2025-12-01T22:42:24Z;
 MSIP_Label_3c76ce46-357f-46de-88d6-77b9bbb83c46_SiteId=4e2c6054-71cb-48f1-bd6c-3a9705aca71b;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6834:EE_|BLAPR10MB4977:EE_
x-ms-office365-filtering-correlation-id: 3a3fd72e-748f-436c-3758-08de312b526f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0; ARA:13230040|366016|1800799024|376014|38070700021;
x-microsoft-antispam-message-info: =?utf-8?B?SW5BZjAvMWFWVVlsUi9RWFdzUUlLd3ZjcmNCRVRheFFudk5HZ040aGxhSXlu?=
 =?utf-8?B?eWRTbjJyWlZDV1hEakRsSFJ0cEFyRmVDelp2SEUvTi9QZjAzeWNvbjh6NSsx?=
 =?utf-8?B?Rm5DTHI0TTgvTnFhQ01KWC8wTGtIYnBhYlo2ZVFMcmdZYkFwM2tiY1NXR2dI?=
 =?utf-8?B?QUFtYzZncTBWdUdnUFp0VW9mNmd1cWNJYkxHNHdVTHEzU0hMeXlMQ3VobE1u?=
 =?utf-8?B?dUk5bVFrSWNaREk1bjFwbEhnblpJYVU2T2hQSStRTTJhVEJjMExQM2lzTUVy?=
 =?utf-8?B?WW1DNTRHMGNOS0JjakpXcXRSZzVZaEw2UmdKaHpMaHhIVTg0c1phdWZHOEtl?=
 =?utf-8?B?bWRPcVJhQUlWK2hQS1Qyc2xQTlNQaElWUks4Tkk2ZU5QMFFjaFIrVnl1eEFv?=
 =?utf-8?B?YW1icjlSSlZWTUVWZmJmM0xlVUJZdDFKeXBMZUZGUDV2ajlHV29MNHQyUi9a?=
 =?utf-8?B?b0VSS1hPNkRsbkI3aTY2NGFKK2t2eWMvQXlMUUwzbG1jM2Q3bCtCekc4cWNC?=
 =?utf-8?B?NkUyMnQrTzNwc3JZVk4yUE5IUCtyK1FqMHZYc3B0RVR3QmNCY1lIM2hMUlVa?=
 =?utf-8?B?TnIyNnFxS016WHpZR0lXTzBQb3dsTjVGeU13b0M2NFF5ZDhUay9uNU4zbUFH?=
 =?utf-8?B?dDBnUFM5ZnhDODVjOGM0MHlxc0t6b1hXWEFUWWJ3ZGNZcXBmc3M4R3pyeGdT?=
 =?utf-8?B?czdhZU5sYkp0YmNmYTE3MkdxY1RqaHhENU9DMjRQNFdxT0tJQnFXUTRxUVNy?=
 =?utf-8?B?M1F4bDR3d3BlVkw2UHBYbGF4R3gyQmpvSjVreDBta05NU1JmRzFWNWdmZW5T?=
 =?utf-8?B?WXBLT3JuUGVSUFJIM0cxWnRzVWxENUVxVXlCaEVFc2FKYXZxdTBmT0tGQUIx?=
 =?utf-8?B?b0xsZG9GT1dyZlQ2R3NLZkJRNXRuSWpIS0pwREJuTVRMWmdFcU9XcEl6TGty?=
 =?utf-8?B?MjV5REluUEJocHR1TDNWNDBNVzVUQ0VjRkNSSHpSQ2NvN1hBODhKaVpycVY0?=
 =?utf-8?B?KzJUS3ZoeTNXYzdBVzVkVkZtdmdkRlk3ek4zNkxkWVBxejRmaS93TzlKZ0w3?=
 =?utf-8?B?T0NoeXBaMll2bWpjWlZsZExjOERaRG5UNlNIZWN6VDVlRVA2RUNNU3l4RndZ?=
 =?utf-8?B?OGg1cElXRGNYL3pUaXBvenlwdU56RGw3WWtkUXdTZTZZbzhMYjM5aUlhUGZ1?=
 =?utf-8?B?TXhmKzJuRmJDenBzZFk2TitDL1pqVFFCMjB0U0hQKzFLVjlXN0oyMWdZVGdE?=
 =?utf-8?B?RTVxTmkwa2FDcDZZcXlCaGZpS3E3V1drVUcySExvT2U3M3k0YXB3ZmlmY1g3?=
 =?utf-8?B?VkdobEdKWUQ5RFhPcXE5QmQybFFIb3UzZlc0ZWJTRFRxY3FjcFVLb1pJTnlD?=
 =?utf-8?B?SnByV3B5MXR3VEhpNXdyUy9yL09LVUNZR0l0MUtlL3lrM3B0UGMvSmVhL0VF?=
 =?utf-8?B?Ync5anRia3VySisyeGE4RHpNV3Z2QXZLalhTTlYyNU43Ukh1a1c0UjEwRllX?=
 =?utf-8?B?RWYva3d4Y0pzRmFQdG9iZHFIQjRCWVZaVUYvZnV1MG9KRUlVdlZKeWJpblNy?=
 =?utf-8?B?YWhmQnhwN0t6NHVXdjFDZjBoK0xIcFMrUFdCVU92OS84M3BrWDcwcE5XM2tm?=
 =?utf-8?B?NHRhWjdJWUpnREtvcXdhRGFvcmZGZm9tbW9MbDhqbXdqazJpWjhxaTBhNXl2?=
 =?utf-8?B?dkxkNU5rZVdxRUJVYUVNZVhHMmIxUnlYeXJKRDN6blVaYXRVckw1TGZnZWlO?=
 =?utf-8?B?L3dHMGNMWk1WT1dhMGo4a3kzcGhvQlRKS0pvS2NiYnFya2NzZVhGTlhLTjBh?=
 =?utf-8?B?OGY4U0ZuandnSnNpTW1FUE12bGZMRTNTWVNyWTYxWVpQNXovUE5rcFN1N3NZ?=
 =?utf-8?B?c3U3aXFPeWJmOHk5UzNYZnl4VGtHaVBhd2I2a3ZQV3JPeStnNllUdU5mS2dG?=
 =?utf-8?B?ZGdJQnVWR2JYUnNNRTF0aWoyTzd2eWhDa0k0bzJjWmNBOGRKNGhLTXh0Vkp3?=
 =?utf-8?B?L3NxeHJtS2Z2RHJzeEpyUjBNSTNHTDdNdlpGZ0ZFZkhiUnJub0V5emtBY1hI?=
 =?utf-8?Q?mht5BE?=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6834.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(38070700021); DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cCt2RW51bFdIK1Bsd1dLeHdsOU13emx3VGl5cW0va0tWcXd3NE1ZL1kvcVg1?=
 =?utf-8?B?V3Vhd2k2Y0hnZ0MralZmZGtGMHUrQ2I5emcya3J2blJsQ2tVTnlsSEdPWFlV?=
 =?utf-8?B?MzBHaFRLWXBoendBMXNvaGxZRHR5VExjdFFiQlJXdXkwYzE3b1FKZ1kzZThJ?=
 =?utf-8?B?UmEvZ09YYkRXZ1NjeS9LM2Q4U1pRTXlPQlVpczBUMDk3eE9tQ01XbUxmMHJl?=
 =?utf-8?B?MmwvNndqUDI2WWU2VmkyL2FKR2E5eEg4eTlNUThUYXFDM3BvQ0hPVmxwV2w4?=
 =?utf-8?B?KzNMSkxPdk5OZjVLQ0hYNC82Um5vcjNaVG5ocm5rNFBWVFpuMjZWUFlpaWE2?=
 =?utf-8?B?ci8rN2NWMGJsS2xYaXoyMXA4Yk5kMG1ZZVNoUTZqeHU1bTFMekFWQ2Z1R1lB?=
 =?utf-8?B?WkVyYmtmOThkY09HZ0hlcVRTRUZPZ2NvMDRNaFFuSnQwdmlnYVpFc1pXaW9n?=
 =?utf-8?B?QlN1VHRockVWbyt2ME1SODd1dFR4Tk5SdTJMTW9TOGk4VVk4SjM4VGxtUVRZ?=
 =?utf-8?B?akRUTXFQQkZRZi9BTFA3ZTFWU2xUS2JFU0REdzV1U0FWb0RmZ0gzK3YxNjN3?=
 =?utf-8?B?Q2Q3NWo1dEx2QVNzWXFzZ3I4ZSt6WUVIQ0FxS01FeUNaaXJaL1BtanZlYnhM?=
 =?utf-8?B?RzdLeVN2M0dEK0FtbkozV1pJaGtqZEs1Y0RkQnEvcDJsNHNtYk03QW1paUxI?=
 =?utf-8?B?ZW1RMWNjVjk4WFh0aHVpdnpvd1dLRG9kSGdvUis0bnA3WFY3UE9QQnhPNkJa?=
 =?utf-8?B?RGJWWE82WnliNUR6ekwycFlFc09tMk1jaWxVYlJDRHQ5N2MzZnJtNTNhYmJi?=
 =?utf-8?B?SlhBZ0VMNXJGbG9FdHo5MlVQTDZjN2wrWTB4S3dRSWFRQ3Z0U2NhSXA4OHA4?=
 =?utf-8?B?eDEwU0psL3ZMWE1oVmQzeVBmZ1h1TVBQSlBZRVZtT3Q5alZoY0dEZ1A5Y3E4?=
 =?utf-8?B?ZGh3b045Sm5wSUMvdHYzK28wYmhVVGNPbHp0WUxvRlJEazFPUVFjUDJDTGt3?=
 =?utf-8?B?UkkwMzZaT3YxMDNlRndVYVdWZGhxSkFxWU9uLzBZWlI3dEljZHdTMW1hdUp6?=
 =?utf-8?B?VFA5SEYyRk51Zk1wcWhNaTYvOWIxaTJhRGo3cllSOUc1QVBwZ3Vnckx0R2JG?=
 =?utf-8?B?c25Mb0pCbzUvQTJaL0F3S0RzQ1RSR1F5VnJMeTNESzJTNXVwblNPQ1hNRy9V?=
 =?utf-8?B?NVl6eWFERUFMZGR3STQ4TVJuWkNQbkJGaXByRkhLSFM4eU9PMkIrbnZpWlVY?=
 =?utf-8?B?NlJMWVptcVNUSVl0R3dsNVI5UGlTckNrcXVEa3pJelVjdlkydXRwL2JRMjJj?=
 =?utf-8?B?YWNXaFBoN1c5SWxRRlpaTTFnbkJmaHllWGJkUmxTU3ZXeUt3UGdSN2Z1TVZj?=
 =?utf-8?B?SVJWT294alM2RDcxdmlkZ1U2a1pKSkZTQ1BROSs0Vy9Na1dYZkVubGM3dENZ?=
 =?utf-8?B?b1V0NGRDRUVWcDc3SExLR3VOWS8xODI0VFJkUXBxcHFWb3lMUXBrUVhUTmNt?=
 =?utf-8?B?ZTg4bVU4OFBpajgvWWxzWFJSN1dVb0hlRG1tNGxkRy9ldFdNNE5jZEhXMXJa?=
 =?utf-8?B?bU1QMFdMT2tOMFM3UmE5bEV3S2tSNGJKV2txQk0zOS96WHlOaXdjbXFmKys4?=
 =?utf-8?B?V2dYVGJaTnJGdStGQTFnQ0IvUldydFZVUy9URG9CeUlhWDlOREhPK2psOGQ1?=
 =?utf-8?B?UTcvWUIrNWJYbTgwUG0zR3BWZVl3NGZrbFVmUXFDenBqM3A4T25DZkF2a0Mr?=
 =?utf-8?B?b1U2MUZkekNCRjBJQ2E2d3A4V1VEUWFEUlNUN2RINDBpTGkydkZJTkkwV2Ny?=
 =?utf-8?B?c2xnR1FHZGNlNGlsc1RKS3E1YVpKYVJVbSttSGdWZUdCZE9kOHI1YTM0S2tO?=
 =?utf-8?B?NWtJbU5naU04L0FzWXNERysrS1hzTlFwNWk0VXZUYmJnbjR5a1lLZmwyZitT?=
 =?utf-8?B?NDdDbXVYZGc0TjZSakZ0bm5GUHhKQXhVMFNTQ3Z2dDdtbHJhYU9lblVZRnYw?=
 =?utf-8?B?a2Y0NjQwUjJCUDJQUmFUZzN1T0wvTkFZOGdkZ2x2ZDBHZjFDR3d6TGRkb1Fa?=
 =?utf-8?B?U05YQjZDOEx4dmdRTlBZUis1blVTRGxVRHR4QU15Tm9pSnVOL0wxaUZCMHpw?=
 =?utf-8?Q?xTH02l9TckSGqlvUMC80ht+zv?=
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: NndtL86x9Qd0d4LNvS406VysFlw6zqZDe/6MUe8dxJ3Z6SYHpCeXOdDDEEvIBjJGv2FSDmKBGVKCVaFz6MJ3nsCXXNXv0q77YeJmysMt3k9de0PYXlWfe9A/925Us/pXsY7ko7pG56xoL3XdoGEZM8vet4/0eHVki/8b/AI7KCM5L5w9pdU6zzkm84yl+xabdrAwO7SULMSM/UcwYUYmNot9+5bNFSOWzdoxj1hkKwAwvQtD6r7tQnnAjkUetjj+0ciR+4bcEUcwx9AYYrHdmIZbim0V/FPPxJWru+Iug6LhesNvmJRE2fJenW2zi1fcRYYnYq27jPncaRe3hpcM/OphX3psgi3QQEV6gOdOgoilgxbozxLvYpffWmg9Jc26E+XDNi4BL/XrnBELEU2Whb6VTSU0z0dnnv5isQ5flFZkv3Ap7xSFE2C+ojYJqpqHRX5cEmzOcPjfI4jHegatqXed+adjVH9Iviqz6trNlISe8Pxx83JsOvj5PTef7RrWqWW66iJWwaBLe5xFt60UNAph8DKeqeyxQit0Y2V3E3EnbO2BiYzzox9gfB0BV0cs0eV0nKGrTyZHPqvYcvBg8Qav1ykmLoXLVHCTJ6BFico=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6834.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a3fd72e-748f-436c-3758-08de312b526f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2025 22:45:26.9117 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n5G082EBwYI71W9N0eWaoeErPNi6z7+DKEzIyf8wBIe/UgosyzFiBB+Hu+OVSD+LGGL6Lo503FJD/m3gzFW4Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4977
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 phishscore=0
 adultscore=0 suspectscore=0 mlxlogscore=746 spamscore=0 bulkscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2510240000 definitions=main-2512010183
X-Proofpoint-ORIG-GUID: 8aL9S3D4mmkDKm_QzgpOxP_rRuQ5qMOW
X-Proofpoint-GUID: 8aL9S3D4mmkDKm_QzgpOxP_rRuQ5qMOW
X-Authority-Analysis: v=2.4 cv=W8w1lBWk c=1 sm=1 tr=0 ts=692e1a8b b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=GoEa3M9JfhUA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=VnNF1IyMAAAA:8 a=CZH672ue3kmc4SCdEWAA:9
 a=QEXdDO2ut3YA:10 cc=ntf awl=host:12099
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMjAxMDE4MyBTYWx0ZWRfX8NzGpSp3LD9q
 u1X22nnGCwrII5BAS8CMa0EgAoJ4jxidGKYRGbVzXipTkr83UFHbv9zWwAEVlE1NhkwCqHZo8go
 3DFR4ZspQk5TRSs0gP+ZVSfeNJh7I9K84uuwvyGjLic14WsyGnDhFo5wcNJVmLo0pucxP3tGeAT
 40mBK5UupqhJhbIzXFAJR7K9vLVz1A3p6GYPIEQOz/677rQfGZftkt2nTLEbJ21Lt0yZShgfELs
 KKmFOyTExh5lr+0v9vohackGeWulb9mlTwZw/Zp8UvwNUHm1iN85U/4uiJCiwWHJEl13Z8Dbue1
 9ZlFBv3b6Fa35n3lUFqxHOS+NU6ZMQq++3qAcm4pf7s/9h5vQDQapljt1n05HE975UkL8lOR3gr
 3cHxlelUK1UnP9R0ekrl1XYyF7z39YGccvmSbZBgUCAWOAj8vBU=
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 "phcoder@gmail.com" <phcoder@gmail.com>,
 "sudhakar@linux.ibm.com" <sudhakar@linux.ibm.com>,
 "stefanb@linux.ibm.com" <stefanb@linux.ibm.com>,
 "nayna@linux.ibm.com" <nayna@linux.ibm.com>,
 "sridharm@linux.ibm.com" <sridharm@linux.ibm.com>,
 "ssrish@linux.ibm.com" <ssrish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBEZWMgMSwgMjAyNSBhdCAxMDoxNSBBTSwgU3JpZGhhciBNYXJrb25kYSA8c3JpZGhh
cm1AbGludXguaWJtLmNvbT4gd3JvdGU6DQo+IEFkZCBhIE5VTEwgY2hlY2sgdG8gcHJldmVudCBm
YWlsdXJlIGZyb20gZ3J1Yl9jYWxsb2MgaW4gdXBkYXRlX3NjcmVlbi4NCj4gVGhpcyBzdG9wcyBw
b3NzaWJsZSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgYW5kIGF2b2lkcyB1bmV4cGVjdGVkIGJl
aGF2aW9yLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogU3JpZGhhciBNYXJrb25kYSA8c3JpZGhhcm1A
bGludXguaWJtLmNvbT4NCj4gLS0tDQo+ICBncnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYyB8
IDYgKysrKystDQo+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9tZW51X2VudHJ5LmMgYi9n
cnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYw0KPiBpbmRleCA4YjBkMTdlM2YuLmRmYmEyMGNi
OSAxMDA2NDQNCj4gLS0tIGEvZ3J1Yi1jb3JlL25vcm1hbC9tZW51X2VudHJ5LmMNCj4gKysrIGIv
Z3J1Yi1jb3JlL25vcm1hbC9tZW51X2VudHJ5LmMNCj4gQEAgLTI5Niw3ICsyOTYsMTEgQEAgdXBk
YXRlX3NjcmVlbiAoc3RydWN0IHNjcmVlbiAqc2NyZWVuLCBzdHJ1Y3QgcGVyX3Rlcm1fc2NyZWVu
ICp0ZXJtX3NjcmVlbiwNCj4gIAkgIHBvcyA9IGxpbmVwLT5wb3MgKyAodGVybV9zY3JlZW4gLSBz
Y3JlZW4tPnRlcm1zKTsNCj4gDQo+ICAJICBpZiAoISpwb3MpDQo+IC0JICAgICpwb3MgPSBncnVi
X2NhbGxvYyAobGluZXAtPmxlbiArIDEsIHNpemVvZiAoKipwb3MpKTsNCj4gKwkgICAgew0KPiAr
CSAgICAgICpwb3MgPSBncnViX2NhbGxvYyAobGluZXAtPmxlbiArIDEsIHNpemVvZiAoKipwb3Mp
KTsNCj4gKwkgICAgICBpZiAoISpwb3MpDQoNCnMvaWYgKCEqcG9zKS9pZiAoKnBvcyAhPSBOVUxM
KS8NCg0KSSdkIGFsc28gcmVjb21tZW5kIGNoYW5naW5nIGl0IGFib3ZlIGFzIHdlbGwuIEV2ZXJ5
dGhpbmcgZWxzZSBpbiB0aGUgcGF0Y2ggTEdUTSENCg0KQWxlYyBCcm93bg0KDQo+ICsJCXJldHVy
bjsNCj4gKwkgICAgfQ0KPiANCj4gIAkgIGlmIChpID09IHJlZ2lvbl9zdGFydCB8fCBsaW5lcCA9
PSBzY3JlZW4tPmxpbmVzICsgc2NyZWVuLT5saW5lDQo+ICAJICAgICAgfHwgKGkgPiByZWdpb25f
c3RhcnQgJiYgbW9kZSA9PSBBTExfTElORVMpKQ0KPiAtLQ0KPiAyLjQ3LjMNCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
