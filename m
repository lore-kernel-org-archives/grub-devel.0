Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71891C02183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Jan 2025 14:46:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tYR8Y-0005yx-Ix; Thu, 16 Jan 2025 09:46:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tYR85-0005v3-Sh
 for grub-devel@gnu.org; Thu, 16 Jan 2025 09:45:55 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1tYR7x-0004yt-9e
 for grub-devel@gnu.org; Thu, 16 Jan 2025 09:45:52 -0500
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 50GBN2ua027577;
 Thu, 16 Jan 2025 14:45:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 corp-2023-11-20; bh=65EoVnz5SXzhsbzwULeq+3f8QsTUV43AK0blRI9lz6E=; b=
 WVtkvlb8DvI0IfexMqnxXsadlgz4jKosKP6ybTp1rEqh5nGigQ3Q0syBy+mEBcH9
 r8XPkC7lChL1kd0lZFBL6D9zZGtU2+Fa8Yq00S1XVmUs0BtUkU+7U94eb+qvjvy+
 BjDN+o1lwBTVuscalo0ey6580V1doJ2jgtHjfUty2wc8A6h5vylzOqYQleU0TSdl
 jFtTFveg485XKc9uAWhMQxDRZY07oIDnccyCB1pvTy8A/B8Le96spoDyVOrXTXuF
 P0epUzg8n2GEzbv9diLXYF8edP0iqXsgE4TLxVW8nNuO8TR8a1EqpBYSsFtlI6Xe
 FZ++0PJTTI4/vlujYm5Q1w==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 446wtp8psm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 16 Jan 2025 14:45:35 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 50GE14iG020423; Thu, 16 Jan 2025 14:45:33 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2168.outbound.protection.outlook.com [104.47.56.168])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 443f3h7sa8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 16 Jan 2025 14:45:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YhdqAUSgDjUXba8FJddj0539ug5t+41KD9V57/so3id8tPhCtxHC6JCu66Y/hvpD6jExQ9dDOMkE2XojOYKyhiTb/h0nT5NcR27Rs2xE5/nviHu0InhrearioOBf8Qk2MgRvmfo8de8fSwRQOZeOEAMM4natB788w3auklBZCbc+7fM0QJIGnbAtH5kJ9JRUuTB/+lVBnU1cAgefXKBMRTqD9I4jXinC81jldUwW7X97Eh5o1ymdxO5x9fDRbidwc6rk2CYJZUT5lsUg2hre5YfLZZNQPSziUKtpfAKXX7XYyLAi0IiUV0WCRcw6yoHv6KwknwQvo0YS7LXqkhatlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=65EoVnz5SXzhsbzwULeq+3f8QsTUV43AK0blRI9lz6E=;
 b=Sal43ZIS4A+Y9o75iDd6jiqDQoadIodLYjBiCml/AwqKIKe2jz01CiHHSNPlsrgeXz49/ybSFiPobURJUfSQCr4+w10jKQU+hfeuf8BKHHAd7lGiMiMWXAD1Zmxit4be0MrjeB8EjR+5ZTJpXQ3BkI1mAxSfQcA1n8PYKx7Zv5DEKsAR+P+NesK+qRdez88Blb4db/uUvZHm156tat4DXkX059rUdBLfaNqJLg5UAOGwKp85AU+PGJ2Fn0xAU/OQkj6hZ44Pqw6e8ZF3xfE4LDCXGgE3KgmRakLCn/SVz7aZzZnVes2r6q6g8YgKDJ5XXM2D3EGKq8gmz5nOKABM5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=65EoVnz5SXzhsbzwULeq+3f8QsTUV43AK0blRI9lz6E=;
 b=ByMghWy4pKHhQdgJEAvIoteR1Q8FDTazaJzPm7MqB9gkiDaeI4Pfm+BNWRv98aiKJEdoxTnKWb4uJgN45txkefEgeopv73rcq5StTAMEF02iQP30fK3R7nN/DExnX3xHPMI+PbVIBskQOFiQV+YsJBsxJkjhqKNqePlo7yNgggs=
Received: from DS0PR10MB7224.namprd10.prod.outlook.com (2603:10b6:8:f5::14) by
 BL3PR10MB6066.namprd10.prod.outlook.com (2603:10b6:208:3b5::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8356.13; Thu, 16 Jan
 2025 14:45:31 +0000
Received: from DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8]) by DS0PR10MB7224.namprd10.prod.outlook.com
 ([fe80::c57:383f:cfb2:47f8%6]) with mapi id 15.20.8356.010; Thu, 16 Jan 2025
 14:45:31 +0000
Message-ID: <293ce7b9-29ba-4054-9d7e-0c9da9a6d340@oracle.com>
Date: Thu, 16 Jan 2025 06:45:29 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] gdb: typo hueristic
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20250116122514.211833-1-heinrich.schuchardt@canonical.com>
Content-Language: en-US
In-Reply-To: <20250116122514.211833-1-heinrich.schuchardt@canonical.com>
X-ClientProxiedBy: BYAPR03CA0018.namprd03.prod.outlook.com
 (2603:10b6:a02:a8::31) To DS0PR10MB7224.namprd10.prod.outlook.com
 (2603:10b6:8:f5::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR10MB7224:EE_|BL3PR10MB6066:EE_
X-MS-Office365-Filtering-Correlation-Id: 373fb23b-5205-4bdb-0a82-08dd363c6cc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?OTBtTUdpeVA4S1ZHOXM0Um9PMUZreUl5eHk4anh1VnhPbE1TU3FCS2RuUXdU?=
 =?utf-8?B?d01LTGYrekJUdlV1R2YzUnBuQ3lEc0RyMk42SUcwKzRoV1FzODU1QXo0NDlV?=
 =?utf-8?B?eDRaQjd2a1lKQlBOWnk1V3FnZG96Z1ZuNHJsL25MdjdnUTJLSW5kZDVnZlIv?=
 =?utf-8?B?N3QzdWJ2dFpmUmlNQ3Y0alZYOUFObHVBRkRlbVByUmw2R3o2ZVRyeWhjRkVC?=
 =?utf-8?B?MVcrSzcxaXF1M1NmajV4cGl5WXhieXFocW9maWRrT1RvTjZRRUl1QldUajJv?=
 =?utf-8?B?RG1qb2ZyTFlsM3NrSTNoQmRnRUs3ZlJML2pKUW5rYXpGM3ZSWGJTcFJtOThj?=
 =?utf-8?B?OGVNOWk1Z0lJejEzaldVS2hQYTBxU3JSVDUyaXpPVng1VVlwTjhoNnFlMjJi?=
 =?utf-8?B?NU5UUzN2a2F3cGtOWGNQd0RYRUZtVUhqWG9VRTdmYnhRYlpNWm9tZmVUclh6?=
 =?utf-8?B?RGcrdHRwZWdzY25Cdno3NFRIMC95ckJBa0RWWEF1WXpGcHVOcFBkall5aWx4?=
 =?utf-8?B?WitsNGpnUXR3MmJmNCt0THkxaStnbTVoeC9JUTJwVlFMNGJ2dll1bmFxbnZU?=
 =?utf-8?B?L0RXOHpXN0k3N3VEazdobTNWRGhUMVAwNkU2RW5TTlE2bGF5S0JhREdBY3ZZ?=
 =?utf-8?B?bkZEUktzRkt5eTJGaXM0YXRjTGdLMkt3SkhxOTBMaGhRaWYrN2lNRXpWS2Mr?=
 =?utf-8?B?YlY0N1hyY3NaZ1dzSDFDYkJPT0tQYzNmaE5od0FxczBBZWhBbGZIUEdnNmt5?=
 =?utf-8?B?ZW5ZV1hhQlpVSjlscU1FSXFvNzFrMFFNSG1CeUptSHo4ZXlVbEg3bFRjRm9B?=
 =?utf-8?B?dm5adkRFVis3V1RNdnZlbHVBbHhhTVp5NGZCSUg4bWNQejdZWVhLb2xFdHV3?=
 =?utf-8?B?elJ5Vmpzc0dQQjNrZ1NUQnk4SUUyb2RLaE1QVng5OGdROFBzQ21uZmxqUURP?=
 =?utf-8?B?Z1lENWhJV3N4clRiUllVeXFvYy9vR2RiYzRLM3ZCOGRpTVdHbDEyL2YrbGx1?=
 =?utf-8?B?YUtQUlZKY0R3QlhXc0IvUWJFUXVveHoxbDB5ZXI2bjBzV1F0U2g1RFViMXh2?=
 =?utf-8?B?OXZ4T2Y3bGxVODcwSXF0NHpMb0xFNnlpZjNYZm9SN0MvWEhxa2FsbXBZV0pQ?=
 =?utf-8?B?NHArcy9QSnMvTmNreXdaSi9mN1ZTUnhickhpaEVHM1UwdkROZE9pcTVPamIy?=
 =?utf-8?B?Q29UakF1TzNsK1hLalF2QlBVYkdFL2tldnNSRTRVNjU2M1kxZmN4bXB0L0Mw?=
 =?utf-8?B?YmRnUGRyRDZLWHY5OFAwWTI0VkxLa1pkZTdhYWEvb0x1UVRlOWRkTkRvRUtT?=
 =?utf-8?B?MUJVVmFPd25zbUt2dGFxVnNtQlRaR3dEVDZ4VWVhYXlGMnBFcGNQN1FlUjBO?=
 =?utf-8?B?YmdhN2VjYjBFd1RHMVU0bUNkVWZpVUQvbW9MYy9wclJaejlpc1MrQmcrYWhl?=
 =?utf-8?B?eHNTZk5iUkwxYU1kVHJwVFhBN3ZwcWlwNmc3T2Jyd1gzd2JGcWFVMEoycVVj?=
 =?utf-8?B?UzMwMlJZQXlOeWpQcktYMEswaFdSNUlTMjYyWWZqZGlEbW5pelRIMFN6OVZu?=
 =?utf-8?B?MTFWaDZneWo3cWhOZGg1TE03NXBWT0ZtUm01Tk05dWtSWXF0R3dHRWlHMk54?=
 =?utf-8?B?WGN1UytmZm1LREFneWJ2d2VhbERYMzhjWTBKYlp5VFRIZVlLdVpHWnpjODBa?=
 =?utf-8?B?WkNJbkQyZ1NFYTNNdGFIc2FuejgzbE1QQmdIUHBEZlpFdXp5N05ZNllMUnpE?=
 =?utf-8?B?TGhOVEFKUzZzZW5YdzE2S3VnWmxlNCtoajVzYjllcGIwN2d0V1ZZL3FaNGRZ?=
 =?utf-8?B?bVlOeGlLZ1ptWU5nZkcydXUyKzFpd0QrM051Yi81U0p6VWd5RFRSV0R5OElj?=
 =?utf-8?Q?mos3SA6ti/mo6?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR10MB7224.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUVTc2c0Q1czbElSZVFNQmozV3ZvenJHWTA5akJQeWdta0ZIWVdVLzdvQ3Js?=
 =?utf-8?B?WlNnR2dCSTB1cTMweFNOWUJqTUNyRXVpTE40TTNadVZBRzB4amN6WEY5NHhL?=
 =?utf-8?B?eGl6eS8zNUNId3R0TkFianJhOVNXSUUwTWZrZmhIY1lyN3kvVDROMnByZTNk?=
 =?utf-8?B?aWREWm85N1hqSkJERndmclNJNWJaMzZ1b2Q0b1hpZFR1VEsrT0tUejZLQ3gr?=
 =?utf-8?B?VXl5Z0M1Mmx5Q3B2aE00WWgzM0dWZ3h5YnFsQmRTbWg2YStYOXhhVm9GRVpF?=
 =?utf-8?B?VThhZDBwQTIydGZoWktkWmhHaFdIYnF0OGREem9jem1SUElzRUlHNWxhMC9v?=
 =?utf-8?B?S1FsVXFQZFlPNVk1eEtHQXlLOEdoVHFKbDB0SGlUZE5QRXBmOUtZZ1FIVUZz?=
 =?utf-8?B?TVU2SEh3UEtDL1JHWVNMbzhveVRxWnJxZmVINU92a05FcGN2azh2WmxvY2JE?=
 =?utf-8?B?bWg3dms4T0w0TlBKQUl3UUpIeFFuV0o2Y21VcXJmNVpOVzd0dkx6Wmw1eEg0?=
 =?utf-8?B?QldMWUhNaytMMDgydGpCQjBVaEV0U1BGczV6RVZRTlN6T2ZnZDBOUWV3c2Vo?=
 =?utf-8?B?aU41VThNQjBKTHBxajNyeEw5Q1VQR2hDSGh6aXNZYjl5aVZXbXN3VVZYSWNR?=
 =?utf-8?B?NlNhU25UVjdSU1hhSlIycVVnUExFek04b1dVd3FGRnhsaGdRQzNibE5OT05j?=
 =?utf-8?B?Z0E1NDFORlkvRjVDYWJGTHo1cTJ2SUFtaHIwMi94bUxpYW4vRnBkcXVGekth?=
 =?utf-8?B?TGMzbk1Kb0g0cG5ySjZDOFgreWpOQ0hCWEYxY3BBL1VOY0w1cG41ZWdnT3Fk?=
 =?utf-8?B?QXg5cldEdEh0ZWd0YkZxazR4SEE2ODlwdDQybUJRNTAreWgwYTliMFRDYWtC?=
 =?utf-8?B?QVVEelZyY2cxOG1seWpxUnpyRzNJWWhvTW9OL1RhOEo0Wk9FN1N3Wm9mbmo4?=
 =?utf-8?B?WFJCV0ZzZlp5aHRZaENteWIzQzNYZ1FsNjlocjNtVm1LQUgxUzRVVUVYUGNv?=
 =?utf-8?B?ZERvNnVvTE85VUFnS01ENzdwK3Jmb00zcGt2QmQ2Sm9jRDZ5emFqSVB1cVh2?=
 =?utf-8?B?Mjl6dWh0VVFxU0pzR1ZoaEoxNkczR21SNS95eTZHUVl4bW5rVkFJbTJQQ0sr?=
 =?utf-8?B?c2ZZTEtsekdZUkttSWhNZkxTc3lTVXkraTcxQXRDR1hEazlva3Btd1A0K3pN?=
 =?utf-8?B?VUtZdGdIQjFCRGY3UXluL3JvWDRLK2dCdHc2UGdjS1BqUE9BekRoa2JiSjFx?=
 =?utf-8?B?dEhYbWxjcDdha3prTUxzdDJlZVFpZkNJV1FMZFpHcUo3MDJGbTRUeUE5MW5m?=
 =?utf-8?B?RGZHb2FqTkc4WlVGVkoybmdLbFJIQXJPdXQ1emFLa0NjYWFwcmVPb0RoVXBl?=
 =?utf-8?B?RSt2Z3ovWjc0TjRBUXpFcEhTMGcyckhDWnMrMzRGelgyYVJLcEZmNGhpSzdK?=
 =?utf-8?B?clBRQ05XdmFRNTJPamxCcVdlS3MwT0x0MDR1c2tZd2RHTjhCNmQ0MzB5UkRW?=
 =?utf-8?B?UHBJdXhZbzcxcUhIQkFZekRkbnIvRkFoajMxM25QVWU4cTNUWTYzTXpHb0xB?=
 =?utf-8?B?NzdlQXRpOHZicDhvWEJ2WWZPUHdxa2hUdG1DZ0kyNFpxaE9LSjhQMTdnLzB5?=
 =?utf-8?B?QUYvTXJ5Smw2eGpIQ2ppSFBJT0FFTUptSFhCazNxKzNaNXNxZTNBZHltMi9p?=
 =?utf-8?B?N09CbFl1RTVyZWt3QUtNZGloZGRNVHVNQ1dQa08wckswSTVHcHBENytUZkY1?=
 =?utf-8?B?Rzl0WGM2WXZTRU5DeHVWY01QZkM0VlRoVjhjUXdXV3JSczR3K2t3M2hUeWFC?=
 =?utf-8?B?MUFvNkRCLzNUT0EzT282VTlDTHU0aDBVMjNOOWUxQmx5TERENDNvOEo3S1Ra?=
 =?utf-8?B?eERJMVQzT0JrRFhmT2E1UjBKVmpSUTlxbGlhSzh3RUJhbFBlZVE3RlhPYUdl?=
 =?utf-8?B?ZnFPVHJFZXg4VGVVTHBhOHRpeHBmQ05Ld3crVUFzZHRPb2x5NTdXSytZc3NI?=
 =?utf-8?B?K2RFNWtrdER2Z2k1dnlWMUtjMjNEb2FKekFRVlMvVjI2QUZhUXhydHV3K2xD?=
 =?utf-8?B?cEJmSkNsSzJBNXA5RG1ZelpDVVBVMkdnWWVIRXk2bXdOcXdJOVRYZGlIZ2Vk?=
 =?utf-8?B?UzdHejMzaGt2SzF4VncxYXNWYXNPY1dUOHBCR2U5aWVYakNlY2FOQ2RtYjB6?=
 =?utf-8?B?ZVE9PQ==?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: Zj8zLCFbCXNSkMBxWaBPrLbkriUtNYKk1ZvLKzOFV8DCpZkOpjs15lgVlx3KS/Z4AakOJycjGTkS55gz60bIAe2GVnCHHAXnxMO+REkBXS2UBM5EuU26oSMgc6Nv76i+BJlPnxyKVNZ2KFSjFe+p1Dph4FRBbREHRd0Fg9M/HmaPGK6uRZhaB/s4F2vGPOOvYEbRUC/i3sadBAINs/UAUL+17Dfw9jXfcjf3K0pzTOtTNObaqIwdqURwmc20DsPBumbBEmq5P0ZpMSDaNNPgAibpB1c0G08X066SCDnbcsVdlqsaCw8QUMUorQeFMzxBbtiyv3xgg6G9MMmTbdsizs/h1sQiLracQ0ZLyTgOjTWdSKhfZqABGXrE8Szz0igQFPP5ndK+Qu1WpgBNqe51dHSFs0eWQNC5MsFVcxgb5SFX5pyQ3PyvURIBW1PdFUSqVkMsVd6fE5SsQ2cIVxoyLjJ6IPyKC1m/BFGpHCemcUz7JX8+ixADK1qBTK2Ig95ifNuU1kJL+vCqVVplfVjJxF5qBsV4DcdA6voabB3BGUfy5dtszadlVs0x9Dgfq5en/wosJ6k7jfHOoTsxiVNyi54C+EAS3OjiNF4DMS1YkeY=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 373fb23b-5205-4bdb-0a82-08dd363c6cc8
X-MS-Exchange-CrossTenant-AuthSource: DS0PR10MB7224.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Jan 2025 14:45:31.0226 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4FOl5U5MKnzNFHRmcSS8+CjaG4CT66lxeAouXLGuAkBzXFVry3IXk+cexkERpef1PuJ407P2j+JcHjNaPQ9YqcBzd1dVfyGuiZaE9/Vb6QQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6066
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-01-16_06,2025-01-16_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 adultscore=0 spamscore=0
 suspectscore=0 phishscore=0 malwarescore=0 mlxscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2411120000
 definitions=main-2501160111
X-Proofpoint-ORIG-GUID: F-Fjue2MIV9KhtxnheboHGg9ZcZ-nFfU
X-Proofpoint-GUID: F-Fjue2MIV9KhtxnheboHGg9ZcZ-nFfU
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-1.797,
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
From: Ross Philipson via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ross.philipson@oracle.com
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMS8xNi8yNSA0OjI1IEFNLCBIZWlucmljaCBTY2h1Y2hhcmR0IHdyb3RlOgo+ICVzL2h1ZXJp
c3RpYy9oZXVyaXN0aWMvCj4gCj4gU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNoYXJkdCA8
aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL2dk
Yl9oZWxwZXIucHkuaW4gfCAyICstCj4gICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2dkYl9oZWxwZXIucHku
aW4gYi9ncnViLWNvcmUvZ2RiX2hlbHBlci5weS5pbgo+IGluZGV4IDVlZDllYWIwZi4uYTJjYWI0
MTZhIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9nZGJfaGVscGVyLnB5LmluCj4gKysrIGIvZ3J1
Yi1jb3JlL2dkYl9oZWxwZXIucHkuaW4KPiBAQCAtMTAsNyArMTAsNyBAQCBnZGIucHJvbXB0X2hv
b2sgPSBwcm9tcHRfaG9vawo+ICAgCj4gICBjbGFzcyBJc0dydWJMb2FkZWQgKGdkYi5GdW5jdGlv
bik6Cj4gICAgICIiIlJldHVybiAxIGlmIEdSVUIgaGFzIGJlZW4gbG9hZGVkIGluIG1lbW9yeSwg
b3RoZXJ3aXNlIDAuCj4gLVRoZSBodWVyaXN0aWMgdXNlZCBpcyBjaGVja2luZyBpZiB0aGUgZmly
c3QgNCBieXRlcyBvZiB0aGUgbWVtb3J5IHBvaW50ZWQKPiArVGhlIGhldXJpc3RpYyB1c2VkIGlz
IGNoZWNraW5nIGlmIHRoZSBmaXJzdCA0IGJ5dGVzIG9mIHRoZSBtZW1vcnkgcG9pbnRlZAo+ICAg
dG8gYnkgdGhlIF9zdGFydCBzeW1ib2wgYXJlIG5vdCAwLiBUaGlzIGlzIHRydWUgZm9yIFFFTVUg
b24gdGhlIGZpcnN0IHJ1bgo+ICAgb2YgR1JVQi4gVGhpcyBtYXkgbm90IGJlIHRydWUgb24gcGh5
c2ljYWwgaGFyZHdhcmUsIHdoZXJlIG1lbW9yeSBpcyBub3QKPiAgIG5lY2Vzc2FyaWx5IGNsZWFy
ZWQgb24gc29mdCByZXNldC4gVGhpcyBtYXkgbm90IGFsc28gYmUgdHJ1ZSBpbiBRRU1VIG9uCgpH
b29kIGNhdGNoCgpSZXZpZXdlZC1ieTogUm9zcyBQaGlsaXBzb24gPHJvc3MucGhpbGlwc29uQG9y
YWNsZS5jb20+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
