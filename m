Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6ABDCF9C5F
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 20:15:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srk2U-0006lm-9J; Fri, 20 Sep 2024 16:15:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srk2K-0006lA-0w
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:15:31 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1srk2G-0002g1-0G
 for grub-devel@gnu.org; Fri, 20 Sep 2024 16:15:26 -0400
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48KItZbE031869;
 Fri, 20 Sep 2024 20:15:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 message-id:date:subject:to:cc:references:from:in-reply-to
 :content-type:content-transfer-encoding:mime-version; s=
 corp-2023-11-20; bh=TWmEyK6bGOOPT+++n4TBTiwbzHiamMY6YuSi+J8FATA=; b=
 YISM9oG6nlKm3+5EkVboygHVKuH2Y8t/L+dOdPqm8+v0ZH1FkRy8bG7XN7ec8TJ4
 Nd4SGsjYVmrL8CqdiLEQoODipc43YDGn/WyPRTofUKw59jZqCDu38ds+a1fgQqVT
 135FyehOs/og7SgRLPgcffFdMqi6PMVtuca0LZUDZ7JhREBKLj1gdRDPpzAnpTw8
 r/VKqw+CTREdz5zbdMvlsURBNS7VxqN9fkuS5mcdCXL+fbbEhguWt+Vuk40Gznpj
 RRj+ueU9XTdMCAUVzx9RdVjJ9dvtNo2+T6dzovYMXaYgO/7t6xb4Y6d8y04RNE8J
 F78/PZ4PnDepK0E8vhHm6Q==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 41n3n3qpw9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:15:11 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 48KImdtu008137; Fri, 20 Sep 2024 20:15:07 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam04lp2176.outbound.protection.outlook.com [104.47.73.176])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 41nyfgms87-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2024 20:15:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Orz9A1gVvaiIhcdJo07NyQccgULrMYUsQ7Mly8bnFOTtPi5gD6gOrlSmxwm2vmKU+CM5V6Evf3wk/tmZzhvsoF7uQch7DHy5XPDGHe8dS7bx3xYfPsjudicrUtkqkTe8MEO2m/mKeLX7FzShlKU5254izhEkbFjd6nZIA6+L6qr66ajMl13MB+lPq2t9WLIvk0CSzXVXFZKRQC9w7R2Ou6J69MoEuX5h8nKWkcoO5SDDX5rDWatGd2uMWBK83FspH1iJiw6cWody4HQabztgKrATL7XrZLgPZJFblBNxObA9Vk+eCmwK+bPAl+x1+h6zbuEn7/JDAXl4oUHY/EWd+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TWmEyK6bGOOPT+++n4TBTiwbzHiamMY6YuSi+J8FATA=;
 b=cONIzXLHFGFUkJ/mqmRVufsCmmahuvPJNiNp/GBWZzJ1PO80zZzMBJCuZRkX4EndNXjaFFJRINKTNzVemQMT1iyAuuUMut5Sh2fugCjE4Rl7pNyTrpkwIg7xE7lDs89xPiI6OmDRStLf37qT73Tix65BXZXryAMHRy05Pp5k6GBi6e9HgCR9sjvsQTPfUzvjrSCi81wn78Yl6WS7fNqude3prUDptp71aHcK2rTLsD88x4pA80mTxw8QAKHrGqUVFOA3rkm22fFcftBo/yRY5gbGUQfIFhDHArHCayHQalxfohWi3lS/3POpTpIo+VkHp9Y931yTBSbhdVA+XMNWxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TWmEyK6bGOOPT+++n4TBTiwbzHiamMY6YuSi+J8FATA=;
 b=JXGvTOUJOFguR1E/6vLGMDqY80KDF/YdztjCvQD28LEVv2pGeFEmcpMfAlpal8XfmMNLFlKH6YDghPZKzo2nHDZpPcEeFIYmlghGpGDFdW4tdUiy1Oxj8GS/xjS1E4o6+4sheF4U/dv+Melb+joXxwtcbXLk9d5aF/i8LMB4sMU=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 SA1PR10MB7682.namprd10.prod.outlook.com (2603:10b6:806:375::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8005.9; Fri, 20 Sep
 2024 20:15:04 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%7]) with mapi id 15.20.7982.012; Fri, 20 Sep 2024
 20:15:04 +0000
Message-ID: <9a84f7c2-3677-43f8-ae6b-515b8aabab66@oracle.com>
Date: Fri, 20 Sep 2024 13:15:00 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/8] i386/msr: Merge rdmsr.h and wrmsr.h into msr.h
To: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>, grub-devel@gnu.org
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
 <8dcbf5025cfc6330451b268aba0108058542587a.1726782837.git.sergii.dmytruk@3mdeb.com>
Content-Language: en-US
In-Reply-To: <8dcbf5025cfc6330451b268aba0108058542587a.1726782837.git.sergii.dmytruk@3mdeb.com>
X-ClientProxiedBy: BL1PR13CA0030.namprd13.prod.outlook.com
 (2603:10b6:208:256::35) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|SA1PR10MB7682:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a120c8c-e88f-422a-c129-08dcd9b0ea0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VXU2dnhHNnlhYjVGNTZBQXhZdU1TRFJFTmNxLzdDMUNFc092NllBUDM2a1dX?=
 =?utf-8?B?cFRkMzBqbnJiTWZveE9FY3cvVWVwNmY2TGVyMm8zS1g0aURXcVViTjZONk9J?=
 =?utf-8?B?aEV4aUVkaFltYkhsYThSeDNoaEQxaGxPd2c0ZmU0bk1WOHZiSUpmMXMyd3Vy?=
 =?utf-8?B?bzVYYnpTdURnSjdyWS9XaXRHR0tkR0VhQnd5UlJNeklVWENBTzZNQzd1NGlE?=
 =?utf-8?B?SlBuNko2bHVqeDBWN3VDeUo1MmNpcVZkLzh4VmJMSjdJNHVsdWdwM2ZjOVd5?=
 =?utf-8?B?N2Mycm91NjNQeFFYS1BlY1ZoSEhURHR5R2ZxYkRWbFFTVXI1d1lNL0FwUHJt?=
 =?utf-8?B?RVRoYXA1UnUxSTVqTzJNWlRIbjZoTjFBYUg5azczVTJ2WXJHUU9JSVdiRHBn?=
 =?utf-8?B?WnRLL3MycjRIT05Nbm8zZVRnYlVxM0xsbmlxQnJtTkVnVVNPZG83a0FOYlFE?=
 =?utf-8?B?RzNoUTdFU25kbVdyWXh5aG1yRk5qcU9uUTZiM3hBS1B5RXhtdWN0TDhJU2FK?=
 =?utf-8?B?MGR6YzFjU0RMd0hjQ2xIUHR2T1p1S3BXOTNYS1pkUmdWSGYvTHVDamY0dEJJ?=
 =?utf-8?B?c0R4Tk5KYUw3bG1HZ2ZwU2xGRkI3M1RicGlPdUduT25GbzR1WkZkQVFaM1Rv?=
 =?utf-8?B?cGhmK3IydWh1b2lidGNuMDl2bStjeWg0cHZHamZXYkZPYjVMaE5nU1VZUmMr?=
 =?utf-8?B?ZkVGSHNkL1lUekE3RG5OeDllem5HQXBjNDFIaHUzRGpLcGxCS1NOQmhobyti?=
 =?utf-8?B?VEVKbGxHd0RkOUtSMlVFc2hyRU9aNTNOOXV2ekxweHpWb1Y1aHNUeWxiOGZ5?=
 =?utf-8?B?YmJtRTF2VVR4UzE4d04zWE96ZjV2cVBjSURPMHFWVVBweFNtV1o2aCtXUWFB?=
 =?utf-8?B?Z01CbGVBYlAyMzE0V05hZnJJdnFvZWl4S1Z2TFlGRVNBYk9reHZ2RHI2enVZ?=
 =?utf-8?B?Tm9xQ2ZadTB6Wm5rSVU2S29hL0cvUWtGTGFBZ0x0ditJdkNCMUlUV3loS09o?=
 =?utf-8?B?Z08rc3doVlRLTFVjUVFpK3lQZHlqRkJ0MHRiTk9MWUFpRmkzTnpQYnpOT09w?=
 =?utf-8?B?MUQrb1JxU2VKeUdqdWw5ZzdRMFFHb3AwNzdmZFFDdUxlV3h1czJhY040UXBY?=
 =?utf-8?B?dEsyL3EvQWVxS3htWlpQd0YraU5NTCtSTmluNTFXVXY2LzRvU0ZuRTlLZWx4?=
 =?utf-8?B?cDZMMEhHWFYwUkRCVkNhNGRNMmlaUmVIcWtSbWVPbHVPVGlRTmJTMWFBODJU?=
 =?utf-8?B?Z3FtZzFadXQ3MG1WRzBvc1dVU0FsdWhOTGxNQVNua2tzSGx1ZTdkRnFxRmxC?=
 =?utf-8?B?UTFkS1pMeWlUWUtYS3NkZjdaYzVZU3NUTFd5cjJsTVBlTkVDWHFGR2VmOW8w?=
 =?utf-8?B?M0RKbGZPREFRUDYyMFBZQUQ3VmtWenFGTFM4QmdpTVZERkNERGhPd0RRRWpx?=
 =?utf-8?B?TU02WXlWalBIZ1U2VFA4b1lLejkxckFNTi8xNXhmSStoWFZjVUJiUmsxbEhS?=
 =?utf-8?B?ZmRhdWFaTy9Dd1dlVVdmT3BJd1FaMnE4Vjl6anZtS053RmFacC9saWhBb3dp?=
 =?utf-8?B?RWtVZ2tBS2RENFBGRVluVFlUOTFLcWMvRC8yekRCb3VIcWxnY2Y5NkxyUUVs?=
 =?utf-8?B?MlhFL2hKK1ptaXc3aDZUeHVMTnlYQWJRdW9wTUhTM29VK2J3RG9ER0FXbmFh?=
 =?utf-8?B?RHZ2OEtxWjM1d2UzUzB0WlBPSjVwRzNQL2haaFluU0tOWWMvRWcwNWNSajFk?=
 =?utf-8?B?a285bFdNZ2IzczZySWt4bVNBT1R1YUxoTTFEc1F2MVNoekFsQmdZZWNJS1RE?=
 =?utf-8?Q?JuqP2DelOxC7Qz9PY4cDxbIpa4wbYPmqx3dcg=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M2FyOExNVFdwcDZIZlJSVWxSME9nciszNFRsT1BudG9FMkxZR3l3SWlKQVpL?=
 =?utf-8?B?KzQxcG52cSs1enNoOGZkSjhHQk85N21UWkU5MTdHSG5mZHkwaStkU3V5Nmcw?=
 =?utf-8?B?WGtpNWlIMC9uQWtlalFoYm12NFEvQk9rSkYwaFhpQy9Oa29NRGdlZEhnZ1FH?=
 =?utf-8?B?eVNLUDdkSUwvUVpZbU5SRm54dHdmZ0wvaWpsWEI2WnpXSEY5bDV6YXM3akVN?=
 =?utf-8?B?R0FIYVVLQ2lUL3NLWTh3d0pnMEMvcS93dHp4eDZ5NkFFKzJkZ0FLZkptdkt0?=
 =?utf-8?B?K1QrVlYrN3c2WDNySnFvZmpEUEorTFJlOVptQmtnZGwrNWNabjh2Mnh3QURa?=
 =?utf-8?B?TDRYUmxVMjZpWEFCN2poeU1JZmFLOWE3Q2N2czUvenVaYlprWUNEOGFSR1ZM?=
 =?utf-8?B?MDlFVXkvVVhFbFFqVU5qU0xialpzOGI3cWZwY1hqdXBCblhWMHRORTZOQzNU?=
 =?utf-8?B?dFRtUTNlQTNJMWowRmk5c2JuUThBbkcrQ3FuWDU2MExkNGFNVU5id3hodnAr?=
 =?utf-8?B?RzRtY3RzNTJDNjZ1TU1CMloxa1AxekZ6Znl2Y3IvTE1WeS9ySHVOeUFjZE83?=
 =?utf-8?B?QXdSTTV4dk85T0FZK3NMVTVtZ1lGRyt4RDBxdkpOR2VtUy9OQzNDL1g5eWtY?=
 =?utf-8?B?VUU4NmxNeERaQUpVZThVb3psOFlFMTkxNUk5NzFKcWVJeEZBVENnZUFHa0x5?=
 =?utf-8?B?K2FpNjR4alBUbi9MTEJpZGtzekx1dTEwSEV1QmdvMlhadnpIZk9zQ3JPNVZw?=
 =?utf-8?B?NFRiZURwa2JJNy9ac292NzU3VkU1dng5dVJjR2Z0ZXlCbERMOUd1SGVRSzJU?=
 =?utf-8?B?aXJnbm9FanBjTzV6TzlmSk5CNzFvWnMvSnEzYWZaZGhpTGEwTUFDK1RHTjVP?=
 =?utf-8?B?d1l6WTNwRHB5YkR6UEdOQlVncldoUHpSWUFhYWtsa1d6TTBQOHlVM2tKZXB6?=
 =?utf-8?B?VnNnWFRKK25iM1FORW0wbTNKM2xIdjZnVXA2OFlRb1lHVWU2aEZkUEhxTmpO?=
 =?utf-8?B?ZzZveDArMnBRb2NETWQwZ21aMThxMzVXN3orRHorUHhlVmVQYTR5R05yaVp0?=
 =?utf-8?B?VkxHTmIwZk4zVnFDU3IzZzZCeFZ5OHJhMXdzdUgvN0ppZWZ2enlwSWY4N0Ro?=
 =?utf-8?B?Y1RUcm8rYU5iaW9tOE1MR0FjbHdYQllQK21VN3RQdkc4OVRyb2dnRkJkTkVT?=
 =?utf-8?B?eXJHdVd2WGFNa3FsTVR0QzFERS81LzdSTC9LdTRiZEZxemdhSWtsd1Ntb2xZ?=
 =?utf-8?B?YktRamJXbDNibmhodDhNVGg2clJyRnhjTklPc1RzR2tHMWFOa3FRdDNoN0FG?=
 =?utf-8?B?TWg4OWV0MzVVdmt1dEpPeFBGdUV6ckZoY2M3N2F0MkdFK0JrcFBXTUdzbmVL?=
 =?utf-8?B?MDdscTZWMS81MURHL0FnYkNwbXFha29Qbk5wMDk3ZXhFRkdoTERrK29mR0hy?=
 =?utf-8?B?MlM0K0wwYkQ3K2ZXS0psY2pXSDIrUFlaTlY1dlRQZ2pQOHdoK1pROC9YRk1s?=
 =?utf-8?B?U05HNFF3UzhLcHpyQVg3UUVLRmNZYWxmeU9yc21UekFpTzhIQ0l2MitJNm1m?=
 =?utf-8?B?ak1KWDRPb3kyUS9NeHZMY3QyUXVQS2pidDJtOThkQ2dad0oxcTJrZzdJdXJX?=
 =?utf-8?B?dDVxdEQ5c2ZlemhPYUxlZ2tTK3ZHeFFJYjhpR05tTVVMTWJ6dGk4TGZSYXlq?=
 =?utf-8?B?U1BWdlB5NkQrU2VEVDUyZnVybGVOQ0FIQnV2RWhuU3N3ZFZqZmpjUko1Mzhp?=
 =?utf-8?B?N1V5eG5rZ0cvUHJjZXpKWFRzWVhtU0pKSVowVDhzencxbmNUQXV3WlpVY2Vu?=
 =?utf-8?B?N1UyVzdMeHNCaXFIU3RPQThhTUNCc3ViUnMyYU13Y1k3b2lzZE8yWENraDhS?=
 =?utf-8?B?dTVpVTFFYVFhVW5MbHBtSnQzK0IzUXVmWmtJKzlJc2pRdlBpNWw2dGt5eUZU?=
 =?utf-8?B?c3pnL1Q4UEJFLzZmbVJaZXM1Z21tcklneVBYbkRrVHdBbU5jcVIxdVFEcmE3?=
 =?utf-8?B?ci9QeGN6Vzh5VXVBQTROQ0Q3aDhybWxRdnRzdUsvckpVcnB1My9aSDhiQ1VW?=
 =?utf-8?B?MmY4c2JDakFmUVNIdjFhTDZabHhqZ3hwVEdQQUFPcTY3UnhHR1RnRXE5U092?=
 =?utf-8?B?OVVsS3pXdzlqVzFwdkxSR2FzZjF5blJla3VxUElNZ05JdmNUOGErZmZ6ejRu?=
 =?utf-8?B?UEE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: XDzeYdmoURnHUw/bwCuoaQrqgyJxUZQcm8s6CHSFCtOVtATFpLW0crRYJ8dL0ToWD6QDrqEtmrf0xB7h9Ger/pqlNlAJzQ/UNlwhoZxhTzj7EtqblrXEAdUW8WGRP97TaeazHyAQS5trPktzHD935cb3Xr4DijsYIqXN+3B3IOHVahcg+3gQccF1O3Ala64eCo3Q+184N7qt9E8Dpu0hYEBqCaAI2BGGFe2Qa54VFTLRdwgrFjPSEYhHYvvJMqlv7zcgwxj2ZQM4JIKKX5t+n17bZp8Il+l0IujL4EAT8jMNN2C2B9OKWnq7uR5MKDZgfofL0BdRiOfptV1HaK5q4bkAOZsYcaQqeIa3edYVPiWHERS7Ty7Km7nDC1kf1tfXVTGVTx5gC5StkftVKxSDtSOhNaVnx3a78ovAePEDcqTZVT0LzmuTEzIMq28Yel/dDLqxu9UZ9ybF9i8HPydr9R+FnmdR8GaAUlZAjk7bEkLo5tCCsX4Cf5nVfdCPt+8+H+pbqRHGKY4ZP6uGmAYA9OuUdYFLDjcDm/tfE4MyrhQdmZbLrIDPEa6mrJMBt6on1c4rx+f6KOq/rYI8JXttFmGVSjBkX6MbjI3t3cQIqps=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a120c8c-e88f-422a-c129-08dcd9b0ea0d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Sep 2024 20:15:04.5469 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /dWCgU8VPIdgQ4SWybk7O1woGc++ikGcPiLYFntykdFLu0BCDfD9Sf5T5h6Id0BZNtrwe+Rn3OmkM/IgEbhgmqM52jjqkoQIPK9meXQx3Dc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7682
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-20_09,2024-09-19_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999
 malwarescore=0 suspectscore=0 mlxscore=0 phishscore=0 bulkscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2408220000 definitions=main-2409200146
X-Proofpoint-GUID: _Lkspeqisyw87GmwHw2bds6mvi4_oEv0
X-Proofpoint-ORIG-GUID: _Lkspeqisyw87GmwHw2bds6mvi4_oEv0
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Cc: ross.philipson@oracle.com, trenchboot-devel@googlegroups.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gOS8xOS8yNCAzOjAyIFBNLCBTZXJnaWkgRG15dHJ1ayB3cm90ZToKPiBGcm9tOiBEYW5pZWwg
S2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IEl0IGRvZXMgbm90IG1ha2Ugc2Vu
c2UgdG8gaGF2ZSBzZXBhcmF0ZSBoZWFkZXJzIGZvciBpbmRpdmlkdWFsIHN0YXRpYwo+IGZ1bmN0
aW9ucy4gQWRkaXRpb25hbGx5LCB3ZSBoYXZlIHRvIGFkZCBzb21lIGNvbnN0YW50cyB3aXRoIE1T
Ugo+IGFkZHJlc3NlcyBpbiBzdWJzZXF1ZW50IHBhdGNoZXMuIFNvLCBtYWtlIG9uZSBjb21tb24g
cGxhY2UgdG8gc3RvcmUKPiB0aGVtLgo+IAo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4gU2lnbmVkLW9mZi1ieTogU2VyZ2lpIERteXRydWsg
PHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4KClJldmlld2VkLWJ5OiBSb3NzIFBoaWxpcHNvbiA8
cm9zcy5waGlsaXBzb25Ab3JhY2xlLmNvbT4KCj4gLS0tCj4gICBncnViLWNvcmUvY29tbWFuZHMv
aTM4Ni9yZG1zci5jICAgICAgfCAgMiArLQo+ICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jt
c3IuYyAgICAgIHwgIDIgKy0KPiAgIGluY2x1ZGUvZ3J1Yi9pMzg2L3t3cm1zci5oID0+IG1zci5o
fSB8IDE2ICsrKysrKysrKy0tLQo+ICAgaW5jbHVkZS9ncnViL2kzODYvcmRtc3IuaCAgICAgICAg
ICAgIHwgMzcgLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+ICAgNCBmaWxlcyBjaGFuZ2Vk
LCAxNSBpbnNlcnRpb25zKCspLCA0MiBkZWxldGlvbnMoLSkKPiAgIHJlbmFtZSBpbmNsdWRlL2dy
dWIvaTM4Ni97d3Jtc3IuaCA9PiBtc3IuaH0gKDc4JSkKPiAgIGRlbGV0ZSBtb2RlIDEwMDY0NCBp
bmNsdWRlL2dydWIvaTM4Ni9yZG1zci5oCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9pMzg2L3JkbXNyLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1zci5jCj4gaW5k
ZXggNDZjNDM0NmRhLi5mYTQ2MjJmOWUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2kzODYvcmRtc3IuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3JkbXNyLmMKPiBA
QCAtMjYsNyArMjYsNyBAQAo+ICAgI2luY2x1ZGUgPGdydWIvZXh0Y21kLmg+Cj4gICAjaW5jbHVk
ZSA8Z3J1Yi9pMThuLmg+Cj4gICAjaW5jbHVkZSA8Z3J1Yi9pMzg2L2NwdWlkLmg+Cj4gLSNpbmNs
dWRlIDxncnViL2kzODYvcmRtc3IuaD4KPiArI2luY2x1ZGUgPGdydWIvaTM4Ni9tc3IuaD4KPiAg
IAo+ICAgR1JVQl9NT0RfTElDRU5TRSgiR1BMdjMrIik7Cj4gICAKPiBkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYyBiL2dydWItY29yZS9jb21tYW5kcy9pMzg2L3dy
bXNyLmMKPiBpbmRleCAxYjE0M2I4ODguLjhmMzUyZjIwNSAxMDA2NDQKPiAtLS0gYS9ncnViLWNv
cmUvY29tbWFuZHMvaTM4Ni93cm1zci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYv
d3Jtc3IuYwo+IEBAIC0yNyw3ICsyNyw3IEBACj4gICAjaW5jbHVkZSA8Z3J1Yi9sb2NrZG93bi5o
Pgo+ICAgI2luY2x1ZGUgPGdydWIvaTE4bi5oPgo+ICAgI2luY2x1ZGUgPGdydWIvaTM4Ni9jcHVp
ZC5oPgo+IC0jaW5jbHVkZSA8Z3J1Yi9pMzg2L3dybXNyLmg+Cj4gKyNpbmNsdWRlIDxncnViL2kz
ODYvbXNyLmg+Cj4gICAKPiAgIEdSVUJfTU9EX0xJQ0VOU0UoIkdQTHYzKyIpOwo+ICAgCj4gZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3dybXNyLmggYi9pbmNsdWRlL2dydWIvaTM4Ni9t
c3IuaAo+IHNpbWlsYXJpdHkgaW5kZXggNzglCj4gcmVuYW1lIGZyb20gaW5jbHVkZS9ncnViL2kz
ODYvd3Jtc3IuaAo+IHJlbmFtZSB0byBpbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAo+IGluZGV4IGRl
YTYwYWVkMS4uN2I1MmI1ZDYxIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3dybXNy
LmgKPiArKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaAo+IEBAIC0xNiwxNCArMTYsMjQgQEAK
PiAgICAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cHM6Ly91cmxkZWZlbnNl
LmNvbS92My9fX2h0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy9fXzshIUFDV1Y1TjlNMlJWOTlo
USFQaE9ZYy14ODR1ZlhxbVhRcjJ2ZnBSYlo0VmxxWmt6WS1MRU9uRnpvSjRHcTFQRk5HdC1HaDNY
OWdrMDdFUzJWek1vUG1wekF4V3RYMTlJUVF2Slp0X2NMNE1YZyQgPi4KPiAgICAqLwo+ICAgCj4g
LSNpZm5kZWYgR1JVQl9XUk1TUl9ICj4gLSNkZWZpbmUgR1JVQl9XUk1TUl9IIDEKPiArI2lmbmRl
ZiBHUlVCX0kzODZfTVNSX0gKPiArI2RlZmluZSBHUlVCX0kzODZfTVNSX0ggMQo+ICAgCj4gICAv
Kgo+ICAgICogVE9ETzogQWRkIGEgZ2VuZXJhbCBwcm90ZWN0aW9uIGV4Y2VwdGlvbiBoYW5kbGVy
Lgo+ICAgICogICAgICAgQWNjZXNzaW5nIGEgcmVzZXJ2ZWQgb3IgdW5pbXBsZW1lbnRlZCBNU1Ig
YWRkcmVzcyByZXN1bHRzIGluIGEgR1AjLgo+ICAgICovCj4gICAKPiArc3RhdGljIGlubGluZSBn
cnViX3VpbnQ2NF90Cj4gK2dydWJfbXNyX3JlYWQgKGdydWJfdWludDMyX3QgbXNyX2lkKQo+ICt7
Cj4gKyAgZ3J1Yl91aW50MzJfdCBsb3csIGhpZ2g7Cj4gKwo+ICsgIGFzbSB2b2xhdGlsZSAoInJk
bXNyIiA6ICI9YSIgKGxvdyksICI9ZCIgKGhpZ2gpIDogImMiIChtc3JfaWQpKTsKPiArCj4gKyAg
cmV0dXJuICgoZ3J1Yl91aW50NjRfdCkgaGlnaCA8PCAzMikgfCBsb3c7Cj4gK30KPiArCj4gICBz
dGF0aWMgaW5saW5lIHZvaWQKPiAgIGdydWJfbXNyX3dyaXRlKGdydWJfdWludDMyX3QgbXNyX2lk
LCBncnViX3VpbnQ2NF90IG1zcl92YWx1ZSkKPiAgIHsKPiBAQCAtMzIsNCArNDIsNCBAQCBncnVi
X21zcl93cml0ZShncnViX3VpbnQzMl90IG1zcl9pZCwgZ3J1Yl91aW50NjRfdCBtc3JfdmFsdWUp
Cj4gICAgIGFzbSB2b2xhdGlsZSAoIndybXNyIiA6IDogImMiIChtc3JfaWQpLCAiYSIgKGxvdyks
ICJkIiAoaGlnaCkpOwo+ICAgfQo+ICAgCj4gLSNlbmRpZiAvKiBHUlVCX1dSTVNSX0ggKi8KPiAr
I2VuZGlmIC8qIEdSVUJfSTM4Nl9NU1JfSCAqLwo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIv
aTM4Ni9yZG1zci5oIGIvaW5jbHVkZS9ncnViL2kzODYvcmRtc3IuaAo+IGRlbGV0ZWQgZmlsZSBt
b2RlIDEwMDY0NAo+IGluZGV4IGMwYTBjNzE3YS4uMDAwMDAwMDAwCj4gLS0tIGEvaW5jbHVkZS9n
cnViL2kzODYvcmRtc3IuaAo+ICsrKyAvZGV2L251bGwKPiBAQCAtMSwzNyArMCwwIEBACj4gLS8q
Cj4gLSAqICBHUlVCICAtLSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCj4gLSAqICBDb3B5cmln
aHQgKEMpIDIwMTkgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+IC0gKgo+IC0gKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5Cj4gLSAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBM
aWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+IC0gKiAgdGhlIEZyZWUgU29mdHdhcmUgRm91bmRhdGlv
biwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKPiAtICogIChhdCB5b3VyIG9w
dGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4gLSAqCj4gLSAqICBHUlVCIGlzIGRpc3RyaWJ1dGVk
IGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCj4gLSAqICBidXQgV0lUSE9VVCBB
TlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgo+IC0gKiAg
TUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2Vl
IHRoZQo+IC0gKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUgZGV0YWlscy4K
PiAtICoKPiAtICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBH
ZW5lcmFsIFB1YmxpYyBMaWNlbnNlCj4gLSAqICBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNl
ZSA8aHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNl
cy9fXzshIUFDV1Y1TjlNMlJWOTloUSFQaE9ZYy14ODR1ZlhxbVhRcjJ2ZnBSYlo0VmxxWmt6WS1M
RU9uRnpvSjRHcTFQRk5HdC1HaDNYOWdrMDdFUzJWek1vUG1wekF4V3RYMTlJUVF2Slp0X2NMNE1Y
ZyQgPi4KPiAtICovCj4gLQo+IC0jaWZuZGVmIEdSVUJfUkRNU1JfSAo+IC0jZGVmaW5lIEdSVUJf
UkRNU1JfSCAxCj4gLQo+IC0vKgo+IC0gKiBUT0RPOiBBZGQgYSBnZW5lcmFsIHByb3RlY3Rpb24g
ZXhjZXB0aW9uIGhhbmRsZXIuCj4gLSAqICAgICAgIEFjY2Vzc2luZyBhIHJlc2VydmVkIG9yIHVu
aW1wbGVtZW50ZWQgTVNSIGFkZHJlc3MgcmVzdWx0cyBpbiBhIEdQIy4KPiAtICovCj4gLQo+IC1z
dGF0aWMgaW5saW5lIGdydWJfdWludDY0X3QKPiAtZ3J1Yl9tc3JfcmVhZCAoZ3J1Yl91aW50MzJf
dCBtc3JfaWQpCj4gLXsKPiAtICBncnViX3VpbnQzMl90IGxvdywgaGlnaDsKPiAtCj4gLSAgYXNt
IHZvbGF0aWxlICgicmRtc3IiIDogIj1hIiAobG93KSwgIj1kIiAoaGlnaCkgOiAiYyIgKG1zcl9p
ZCkpOwo+IC0KPiAtICByZXR1cm4gKChncnViX3VpbnQ2NF90KWhpZ2ggPDwgMzIpIHwgbG93Owo+
IC19Cj4gLQo+IC0jZW5kaWYgLyogR1JVQl9SRE1TUl9IICovCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
