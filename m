Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4421BCDB465
	for <grub-devel@archiver.kernel.org>; Thu, 12 Oct 2023 00:30:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqjan-0003WT-Ca; Wed, 11 Oct 2023 20:30:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qqjai-0003WC-VI
 for grub-devel@gnu.org; Wed, 11 Oct 2023 20:30:17 -0400
Received: from mgamail.intel.com ([134.134.136.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qqjae-00067e-Mn
 for grub-devel@gnu.org; Wed, 11 Oct 2023 20:30:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1697070612; x=1728606612;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jDU3nakiQhk3xoEVLXO0pJePXLYc0dEe2jTV2FaT3H8=;
 b=A5mVWhYzcLrfMvSUqrIQW9AZ333is2yNVhUdfBCDSm1iKMNawQNdkLfS
 9HYl/G8/7WLqTpd8Q4us5lozSdLeR0Lqmyr4NVk/ssiaZrJs3Ktc+M0Ql
 hnwxkekcSEsxdhvfSHI338ddfJAxY8GRVMCXoUGigm7cVIo8kNOiTEdNV
 vGXOOcHJfBvNt9O4BUjgIcMWXOP4gLOmlBUx/imsmQOXiS1H6j65eq9a4
 5P0dKcHFM1Qdewh8uAuELxhM9o7olaJLebDsjoise6+DHCLMYIz3R/4wo
 Tjnvw3jc3V1G+KPjGSv4GtcMc5oD75ifRdfU7pN1RdIlVyScdhgfwK1bx A==;
X-IronPort-AV: E=McAfee;i="6600,9927,10860"; a="387642565"
X-IronPort-AV: E=Sophos;i="6.03,217,1694761200"; d="scan'208";a="387642565"
Received: from fmsmga008.fm.intel.com ([10.253.24.58])
 by orsmga102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Oct 2023 17:30:08 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=McAfee;i="6600,9927,10860"; a="819928797"
X-IronPort-AV: E=Sophos;i="6.03,217,1694761200"; d="scan'208";a="819928797"
Received: from orsmsx603.amr.corp.intel.com ([10.22.229.16])
 by fmsmga008.fm.intel.com with ESMTP/TLS/AES256-GCM-SHA384;
 11 Oct 2023 17:30:07 -0700
Received: from orsmsx610.amr.corp.intel.com (10.22.229.23) by
 ORSMSX603.amr.corp.intel.com (10.22.229.16) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Wed, 11 Oct 2023 17:30:07 -0700
Received: from ORSEDG602.ED.cps.intel.com (10.7.248.7) by
 orsmsx610.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32 via Frontend Transport; Wed, 11 Oct 2023 17:30:07 -0700
Received: from NAM04-MW2-obe.outbound.protection.outlook.com (104.47.73.168)
 by edgegateway.intel.com (134.134.137.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.32; Wed, 11 Oct 2023 17:30:04 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aUisH0sR18ViSYRCeyBHuL1k42mH9wV4Kxqkxw/IFQary+Ydqpg25rj7QodL+AYvvJIC39S1B2A46uBS37YsxCD8BBeMqnsvI1YUBpfeti4UhB6pZVmcWXRJK0xvoaxX6jniuAVtbXGZp4CWZgVnqFyhY2e7n8tHVz4U2bBLdunGON0iUWMr/jSE3/tlfsHGkg4z493nTAAefxp9tgYzDM98zPOGHv5CP0xTgJAWNSnUBzBDVhK8p9MUrByWthLKwS8A08UNS4RFHo8xNJ/wGEwvCWdR/PKj9pPuu+xCZhLJowxcrkhOREArCzjrT9OLKsBQ5mTeitOM8AGNDA5LdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Asd8p6tHm+Mowocpnzt2qkAVJFBALoer+G1G++cKjg4=;
 b=nIlM/nV1/6f2KWjApYS0OXj8BgWl8KZdLFSqyEW5dd3YfQ9SpJIvEmY+/h9E7veQ00v/F6PzWaoKGthP8aWQ3PMYGNoaARmWUHlmMEg7mFf9vh5KzKG+KtCsX7V5yHYisXoaf+8heLUFcb2bQ73+CHiCF4usJaQsYDeXFVWgDUSPV0D52z6SQU9FEpqjL5vrTUigByBvOznz4t5XMmapdv7PN9KD1ax0hK3uozIgNLYITp+qz56Oc9UzH8LAJOcOlHasr2NcLuwHIjii+AprJ9V/VQA8hKEZRBGDhpH1pthKepe1JkTPF+CGY0sJ48c4c2FyMm9JTVDmxr48P4o2sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4511.namprd11.prod.outlook.com (2603:10b6:208:189::18)
 by SA0PR11MB4750.namprd11.prod.outlook.com (2603:10b6:806:9d::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6863.45; Thu, 12 Oct
 2023 00:30:03 +0000
Received: from MN2PR11MB4511.namprd11.prod.outlook.com
 ([fe80::b88e:70d1:efe3:2716]) by MN2PR11MB4511.namprd11.prod.outlook.com
 ([fe80::b88e:70d1:efe3:2716%4]) with mapi id 15.20.6863.032; Thu, 12 Oct 2023
 00:30:02 +0000
Message-ID: <55d68176-bbf4-4310-e718-6127c3de497e@intel.com>
Date: Thu, 12 Oct 2023 08:29:53 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Firefox/102.0 Thunderbird/102.15.1
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
 <CAEaD8JNJUBounwvMohdy7Fda6q=vgP6cBu2wAiTX1y6SDPBVZw@mail.gmail.com>
 <91b9bb2e-61b1-9529-f6ce-95f40d9d45b1@intel.com>
 <5b80a41e-9ff9-9ce2-c050-4410c66b9171@intel.com>
 <CAEaD8JNqMkhPkwLb+xf1c=2fsoixTuTcoWH-d75DcU+NqvGJHw@mail.gmail.com>
Content-Language: en-US
From: "Wu, Fei" <fei2.wu@intel.com>
In-Reply-To: <CAEaD8JNqMkhPkwLb+xf1c=2fsoixTuTcoWH-d75DcU+NqvGJHw@mail.gmail.com>
X-ClientProxiedBy: KL1PR01CA0129.apcprd01.prod.exchangelabs.com
 (2603:1096:820:4::21) To BY5PR11MB4500.namprd11.prod.outlook.com
 (2603:10b6:a03:1c3::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4511:EE_|SA0PR11MB4750:EE_
X-MS-Office365-Filtering-Correlation-Id: c6760eca-1ffa-47df-1ab9-08dbcaba5dad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: xEZ72QTIFnsbK9CM/sA4/lnFf1hpVBHv4+uLisT8P5AgDlFj2M5xRKU+MSk9vzSH75tUHpKkLYS6/GxBBzw5/SFbX8Q2D83w4jiBEm6K3t07YQ64Tqx7O9Vgi9u0IBmIxMQB0XdOcy7ril4w0/kef7mukq2Jchv82cSFg/98V8ilauM+bGCUdsTGpnsUY8IyHV1fWx71adzjaTSrD3GADZeMX4aONp9wt4/7FXhPV5PGBWp1cjfW8uOG/AeQfxv4AWYvS2c9yCL83xmXNubQz/P/kHzdCE539+bYebanzLXO4ndRIXwlFM/Qyy6H9Lgn8AnMZxEn/aqhYc2UjeLu6MVYZ2ucafu5yk9rs09e5VUnBQZlJtBlmQuokVOTqX/W4kIfbAeYJFNp4q0s+7anAI3cpm/Y9NpM//1mTz3NdUqQkUmLJkZM/a2/0rDlc/g9nN0ZemmOFMWHTRk2cO7xgdwuPyUdTFsdIen5QbcBbBuuO1qGVA6iCnkwDyra2BN3stSFmX20fW7n8/2JaNYvhiwDYje2DgfjAFs88O7+YQ2AmBenhIj+b6bKkdz/mBC5X1rPN5XSGbhtoXPYZW9QbYQPWO7S1EviYT5c5k3YAPCaHssyIxc5h1XCE2KSghM/NQbokAOSqu56b5Kxr1x1TRU6fUpRnVzqC/i85jSsIP+r1bdNl0/mdy/RkserB1ZP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4511.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(136003)(366004)(346002)(376002)(396003)(39860400002)(230922051799003)(186009)(1800799009)(451199024)(64100799003)(2906002)(8676002)(8936002)(5660300002)(83380400001)(41300700001)(316002)(6916009)(66476007)(66946007)(66556008)(4326008)(478600001)(31686004)(6486002)(966005)(6666004)(6506007)(6512007)(2616005)(26005)(66574015)(53546011)(36756003)(82960400001)(38100700002)(86362001)(31696002)(45980500001)(43740500002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WnBkcGdtV2FhVnhLZDhqN1dvRUM3d3V5MWpCRVJkV1diU09remFIcEU4WEhP?=
 =?utf-8?B?eGpGMGxvQXBCaTNXMkdjaUJJY1l6Z2hhaW04QWszeWFTY1kwU01FOTZmdndK?=
 =?utf-8?B?QmQ2TitReVFVMlNMWFBuUVNFSms4NE1kenh2RWZXTi9GRnVXQTQzVzY5V0Vr?=
 =?utf-8?B?SUFnUnl1bXlqd2RLTElXRTVFYTlZdjNBaE5tdG1KdWxRUkdtVUxtU2RabVJF?=
 =?utf-8?B?NmoxUnVLdHNvQmNCY1hNUUlzQVVBb3BVQVUrRFNtb1Y0NnN4VnpXaFVKcDVx?=
 =?utf-8?B?c2RVK2RtYlFkcW5pRGpMVGl3bFRoQ2Q2WU1wbFlYVWtuSUNFYTdZMnc4ZDEz?=
 =?utf-8?B?djN4NGp1WWpEM0dHVWpaQ2pQd1VUdEtrQzUrZkxYVUx2bUhUanY1Ny9wNDZW?=
 =?utf-8?B?bzd3SVBtcHV6K2EzS2t5aFNFbzc3SU5EV29zMmN4K2s2cVlua2dBYk1jT1Vk?=
 =?utf-8?B?SnNJYlFhMllDN212bm5ldDBwT2hiVnh3eUU4bFMra2pOM1dUMDFJU2I5TEdR?=
 =?utf-8?B?UG1zMUxyYjJTbWhvNGYzcXVVMWUxWlp5K0JtVGQ2aWdrcHBRU1EzWGNzQ1l5?=
 =?utf-8?B?Zys5VGV4VWoyRTVjdWRuV3N6RGkvQThXQkZOTXRNeDhRT1VnTXlHRFdBUWds?=
 =?utf-8?B?S0pGUXY3Y0Vlb0FiK3hBM2RXYnNsb21SRnhZbCtRMks4VC9IRURldnRqc0lK?=
 =?utf-8?B?TkpLcERVcXVwcFJ3dkpYb1BlRU5ORktPcGNJNStpVkl5Yi9oVWtiVWFMRGw4?=
 =?utf-8?B?Zy9laU1SNXlqWUZoTC9aTzI3dm9wcTNEUWQyQ3BzNVJUejNveFNTRk1HaWNW?=
 =?utf-8?B?MWVJY1B0MGJUQ2FWSG5TSWxPaVFuRnNOenJLc1R0dXRpTWRQRVNYeHovclBm?=
 =?utf-8?B?KzR0Q1F2bjFENmErSXVoQWhiY0hVemZ5NHd6WEFvYWdwVWFoK2d5VldjdzZN?=
 =?utf-8?B?aWNxZzhjN0FiazB1ejlveitoVkJURnlMSVlIaG9XN0tNWkY2QmIxYnBKV3h1?=
 =?utf-8?B?YmYxMitpSjFnVUZLR2dwcmZlZ1dsejZVNUhRT2lXMFAwTFp0N2s4dDhtUnph?=
 =?utf-8?B?WTZ4V2ZOaVJnZkFPWGY1bDFzMFp2QW1qcUN0eFNoZ3c4UGJJY0VVMHJoYk1l?=
 =?utf-8?B?eTgrYWQrSEZXaVZVc0RtN2g3NW8vZ1dLQ21SSUhBR3FFODhlNkI4U0lIekV5?=
 =?utf-8?B?YnM0NXRab2ttN0J0Q3djSTVnZys1YkRyenVwNGU5Zm1WVmxkN2EybWVzeE9B?=
 =?utf-8?B?NTVjVmEvcXNSME9FOEszV2VNaTI5d3F4Sk5tWUt5TTVrVnZSSE1VbVdaT093?=
 =?utf-8?B?dmRrNHJjbjcwOEJGU2hNSXdLcGU0NUU0ZDlLQzRHdGFrYWtOS1hxMVZRT1M1?=
 =?utf-8?B?Vjh5QlZ5YWNxck5icVJvQWpwaDJWY0F0bDhqbEJrdUJST3RxWXN1MDVuOFB5?=
 =?utf-8?B?S1NmWTgwT3ZySFZaRGxjczRXT3ZTbmRreTZnNWN3VkgzRkhVR29LNi96aFBq?=
 =?utf-8?B?NHF6UFAwMTJXSVhRWUN2cGFwSjI1dmJQZEZsUnZGSFl0ZWpNWEhUWk1TdWpT?=
 =?utf-8?B?SjVoMHVRcCtXM2dCWGhjdVhOQ3VnMVh6MFZ2d3dBcnNFVk11ZkhPempLRDdr?=
 =?utf-8?B?WHNBdXdxbzdNN3lCRDVmVjduV2tzSTh3a3IrTStnL2EwNzgwZndVb05OVWFC?=
 =?utf-8?B?ODB2b2Rkc25xTDR0bitzc2pnQkJScHIxdHJpcTdXM041REZyaXp1eFRJRUdT?=
 =?utf-8?B?RURLZ0gwSFR3ZDB2c1BUN1gzT1BVaThldU9sTGtTY0tNTzl0MXEzbHdIQUFh?=
 =?utf-8?B?NFhkV3c4ZEtldjFGRy9qOFcwN2E5K2FNSUMrZkJhNnIxNmhZVlBsMllWdm92?=
 =?utf-8?B?eENBaWwwZlBZK2xRY3F5WFc4dXd2UEdKWnRRTVBmN3E2WXkwc2RSZ2lDY3po?=
 =?utf-8?B?aHg4VzlYUjExTjM1cWRUVi9QemtQb201dEI4aElKcThCYkkweklQZUFzS0Ux?=
 =?utf-8?B?UVVWTVA3U2U2bitENkZOS0J4OStXMmZCRTFEb01tUHU4R3NnRlhjQWhGRFNQ?=
 =?utf-8?B?SkFTV1E2Z2ZMWVM0UE1vbGROYi93VEM3cFpGeWRjUnRGYnFJVDhJVS82bWRs?=
 =?utf-8?Q?d/JFYZ9JOmcFEYsYEP5vlSC5n?=
X-MS-Exchange-CrossTenant-Network-Message-Id: c6760eca-1ffa-47df-1ab9-08dbcaba5dad
X-MS-Exchange-CrossTenant-AuthSource: BY5PR11MB4500.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Oct 2023 00:30:01.9362 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: diFirxq1dzfEIoKoweKf8tMGku3+NMtUP71b1IHTX+suHJIA876ra5IQN+TTktxwSmfVc8FDWc6+XsNSULlwwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4750
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=134.134.136.24; envelope-from=fei2.wu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -76
X-Spam_score: -7.7
X-Spam_bar: -------
X-Spam_report: (-7.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-3.339, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTAvMTEvMjAyMyA5OjUwIFBNLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90
ZToKPiAKPiAKPiBMZSBtZXIuIDExIG9jdC4gMjAyMywgMTI6MjAsIFd1LCBGZWkgPGZlaTIud3VA
aW50ZWwuY29tCj4gPG1haWx0bzpmZWkyLnd1QGludGVsLmNvbT4+IGEgw6ljcml0wqA6Cj4gCj4g
ICAgIE9uIDEwLzkvMjAyMyAxMToxNCBBTSwgV3UsIEZlaSB3cm90ZToKPiAgICAgPiBPbiA5LzI3
LzIwMjMgMTE6MjMgUE0sIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+ICAg
ICA+PiBUaGF0IGlzIG5vdCB0aGUgY29ycmVjdCBzb2x1dGlvbi4gQ29ycmVjdCBzb2x1dGlvbiBp
cyB0byB1c2UKPiAgICAgdHJhbXBvbGluZQo+ICAgICA+PiBmYWNpbGl0eSBsaWtlIGUuZy4gcHBj
IGRvZXMuIENhbiB5b3UgcG9zdCB0aGUgZnVsbCByZXByb2R1Y3Rpb24KPiAgICAgPj4gaW5zdHJ1
Y3Rpb25zPwo+ICAgICA+Pgo+ICAgICBIaSBWbGFkaW1pciwKPiAKPiAgICAgQ291bGQgeW91IHBs
ZWFzZSBleHBsYWluIGEgbGl0dGxlIG1vcmUgYWJvdXQgd2h5IHRoaXMgaXMgbm90IGdvb2QsIGFu
ZAo+ICAgICBob3cgZG9lcyB0aGUgdHJhbXBvbGluZSBhZGRyZXNzIHRoYXQ/IElJVUMsIHg4Nl82
NCBzZXRzCj4gICAgIEdSVUJfRUZJX01BWF9VU0FCTEVfQUREUkVTUyB0byAweGZmZmZmZmZmIGZv
ciB0aGUgc2FtZSByZWFzb24uCj4gCj4geDg2XzY0IHJlYXNvbiBpcyBkaWZmZXJlbnQuIEl0J3Mg
YmVjYXVzZSBzb21lIEVGSSBpbXBsZW1lbnRhdGlvbnMgZG9uJ3QKPiBtYXAgUkFNIGFib3ZlIDRH
aUIgY29udHJhcnkgdG8gdGhlIHNwZWMuwqAKPiBUcmFtcG9saW5lcyBhcmUgc21hbGwgcGllY2Ug
b2YgY29kZSB0aGF0IGlzIGluc2VydGVkIGJ5IGxpbmtlciB0bwo+IHByb3ZpZGUgYWJzb2x1dGUg
anVtcC4gVHJhbXBvbGluZXMgYXJlIGFsd2F5cyBhbGxvY2F0ZWQgdG9nZXRoZXIgd2l0aAo+IHRo
ZSBtb2R1bGUgYW5kIHNvIHRoZXkgYXJlIHJlYWNoYWJsZSBieSByZWxhdGl2ZSBqdW1wLiBCYXNp
Y2FsbHkgd2hhdAo+IHRoZXkgZG8gdGhlbiBpczoKPiBwdHI9JnN5bWJvbDsKPiByZXR1cm4gKCpw
dHIpICguLi4pOwo+IE9uIG1vc3QgcGxhdGZvcm1zIHRoYXQgdHJhbnNsYXRlcyB0byBhIGxvYWQr
cmVnaXN0ZXIganVtcC4gTGV0IG1lIHNlZSBpZgo+IEkgY2FuIGRvIGl0IHF1aWNrbHkuIFdpbGwg
eW91IGJlIGFibGUgdG8gdGVzdD8KPiAKVGhhbmsgeW91IFZsYWRpbWlyLiBTdXJlLCBJIGNhbiB0
ZXN0IGl0LCBsZXQgbWUga25vdyB3aGVuIHlvdXIgY29kZSBpcwpyZWFkeS4KCkJlc3QgUmVnYXJk
cywKRmVpLgoKPiAKPiAgICAgVGhhbmtzLAo+ICAgICBGZWkuCj4gCj4gICAgID4gMS4gcHJlcGFy
ZSB0aGUgaG9zdCBmb3IgcGNpZSBwYXNzdGhyb3VnaCwgZS5nLiBvbiB1YnVudHUsIHB1dAo+ICAg
ICBzb21ldGhpbmcKPiAgICAgPiBsaWtlIHRoZSBmb2xsb3dpbmcgdG8ga2VybmVsIGNtZCwgdGhl
IHBjaSBpZHMgYXJlIHRoZSBwY2kgZGV2aWNlcyB0bwo+ICAgICA+IHBhc3N0aHJvdWdoOgo+ICAg
ICA+wqAgwqAgwqAgwqBpbnRlbF9pb21tdT1vbiBpb21tdT1wdCB2ZmlvLXBjaS5pZHM9MTBkZTow
ZjAyLDEwZGU6MGUwOAo+ICAgICA+Cj4gICAgID4gMi4gYXBwbHkgdGhlIHBhdGNoIG1lbnRpb25l
ZCBiZWxvdyB0byBxZW11IGNvbW1pdCBjY2I4NmYwNzlhOWU0Cj4gICAgID4gMy4gcnVuIHFlbXUg
YXMgZm9sbG93czoKPiAgICAgPgo+ICAgICA+IHFlbXUtc3lzdGVtLXJpc2N2NjQKPiAgICAgPsKg
IC1ub2dyYXBoaWMgXAo+ICAgICA+wqAgLU0gdmlydCxwZmxhc2gwPXBmbGFzaDAscGZsYXNoMT1w
Zmxhc2gxLGFjcGk9b2ZmIFwKPiAgICAgPsKgIC1tIDNHIC1zbXAgMiBcCj4gICAgID7CoCAtYmxv
Y2tkZXYKPiAgICAgPgo+ICAgICBub2RlLW5hbWU9cGZsYXNoMCxkcml2ZXI9ZmlsZSxyZWFkLW9u
bHk9b24sZmlsZW5hbWU9UklTQ1ZfVklSVF9DT0RFLmZkIFwKPiAgICAgPsKgIC1ibG9ja2RldiBu
b2RlLW5hbWU9cGZsYXNoMSxkcml2ZXI9ZmlsZSxmaWxlbmFtZT1SSVNDVl9WSVJUX1ZBUlMuZmQg
XAo+ICAgICA+wqAgLWRldmljZSB2ZmlvLXBjaSxob3N0PTAxOjAwLjAgLWRldmljZSB2ZmlvLXBj
aSxob3N0PTAxOjAwLjEgXAo+ICAgICA+wqAgLWRldmljZSB2aXJ0aW8tYmxrLWRldmljZSxkcml2
ZT1oZDAgXAo+ICAgICA+wqAgLWRyaXZlIGZpbGU9ZmF0OnJ3Oi9ob21lL3d1ZmVpL3NyYy9mYXQs
aWQ9aGQwCj4gICAgID4KPiAgICAgPiA0LiBidWlsZCBhbmQgcHV0IGdydWIuZWZpIHRvIHRoZSBk
aXJlY3RvcnkgJ2ZhdCcKPiAgICAgPiA1LiBvbiB1ZWZpIHNoZWxsLCBydW4gZ3J1Yi5lZmkKPiAg
ICAgPgo+ICAgICA+IFRoYW5rcywKPiAgICAgPiBGZWkuCj4gICAgID4KPiAgICAgPj4gTGUgbHVu
LiAyNSBzZXB0LiAyMDIzLCAxMDo1MywgV3UsIEZlaSA8ZmVpMi53dUBpbnRlbC5jb20KPiAgICAg
PG1haWx0bzpmZWkyLnd1QGludGVsLmNvbT4KPiAgICAgPj4gPG1haWx0bzpmZWkyLnd1QGludGVs
LmNvbSA8bWFpbHRvOmZlaTIud3VAaW50ZWwuY29tPj4+IGEgw6ljcml0wqA6Cj4gICAgID4+Cj4g
ICAgID4+wqAgwqAgwqBIaSBBbGwsCj4gICAgID4+Cj4gICAgID4+wqAgwqAgwqBJJ20gZW5hYmxp
bmcgUENJZSBwYXNzdGhyb3VnaCBvbiBxZW11IHJpc2N2LCB0aGUgcGh5c2ljYWwgbWVtb3J5Cj4g
ICAgID4+wqAgwqAgwqByYW5nZSBiZXR3ZWVuIDNHQiBhbmQgNEdCIGlzIHJlc2VydmVkLiBUaGVy
ZWZvcmUgaWYgZ3Vlc3QgaGFzCj4gICAgIDRHQiByYW0sCj4gICAgID4+wqAgwqAgwqB0d28gcmFu
Z2VzIGFyZSBjcmVhdGVkIGFzIFsyRywgM0cpIGFuZCBbNEcsIDdHKS4gTW9yZSBkZXRhaWxzCj4g
ICAgIGNhbiBiZQo+ICAgICA+PsKgIMKgIMKgZm91bmQgaGVyZToKPiAgICAgPj7CoCDCoAo+ICAg
ICDCoGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9DQUttcXlLTXRBenQ1c2FDVU1kNHZYWWZn
QVFpYnB6UUpBaHRUU3VTYit5ZUtoY1lwZndAbWFpbC5nbWFpbC5jb20vVC8gPGh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2FsbC9DQUttcXlLTXRBenQ1c2FDVU1kNHZYWWZnQVFpYnB6UUpBaHRUU3VT
Yit5ZUtoY1lwZndAbWFpbC5nbWFpbC5jb20vVC8+IDxodHRwczovL2xvcmUua2VybmVsLm9yZy9h
bGwvQ0FLbXF5S010QXp0NXNhQ1VNZDR2WFlmZ0FRaWJwelFKQWh0VFN1U2IreWVLaGNZcGZ3QG1h
aWwuZ21haWwuY29tL1QvIDxodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvQ0FLbXF5S010QXp0
NXNhQ1VNZDR2WFlmZ0FRaWJwelFKQWh0VFN1U2IreWVLaGNZcGZ3QG1haWwuZ21haWwuY29tL1Qv
Pj4KPiAgICAgPj4KPiAgICAgPj7CoCDCoCDCoFdoZW4gcnVuIGdydWIuZWZpIGZyb20gdWVmaSBz
aGVsbCwgYSByZWxvY2F0aW9uIHByb2JsZW0KPiAgICAgaGFwcGVuZWQgaW4KPiAgICAgPj7CoCDC
oCDCoGdydWJfYXJjaF9kbF9yZWxvY2F0ZV9zeW1ib2xzKCkgb2YgZ3J1Yi1jb3JlL2tlcm4vcmlz
Y3YvZGwuYzoKPiAgICAgPj4KPiAgICAgPj7CoCDCoCDCoMKgIMKgIMKgIMKgIGNhc2UgUl9SSVND
Vl9DQUxMOgo+ICAgICA+PsKgIMKgIMKgwqAgwqAgwqAgwqAgY2FzZSBSX1JJU0NWX0NBTExfUExU
Ogo+ICAgICA+PsKgIMKgIMKgwqAgwqAgwqAgwqAgwqAgewo+ICAgICA+PsKgIMKgIMKgwqAgwqAg
wqAgwqAgwqAgwqAgZ3J1Yl91aW50MzJfdCAqYWJzX3BsYWNlID0gcGxhY2U7Cj4gICAgID4+wqAg
wqAgwqDCoCDCoCDCoCDCoCDCoCDCoCBncnViX3NzaXplX3Qgb2ZmID0gc3ltX2FkZHIgLSAoZ3J1
Yl9hZGRyX3QpIHBsYWNlOwo+ICAgICA+PsKgIMKgIMKgwqAgwqAgwqAgwqAgwqAgwqAgZ3J1Yl91
aW50MzJfdCBoaTIwLCBsbzEyOwo+ICAgICA+Pgo+ICAgICA+PsKgIMKgIMKgwqAgwqAgwqAgwqAg
wqAgwqAgaWYgKG9mZiAhPSAoZ3J1Yl9pbnQzMl90KSBvZmYpCj4gICAgID4+wqAgwqAgwqDCoCDC
oCDCoCDCoCDCoCDCoCDCoCByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX01PRFVMRSwg
InJlbG9jYXRpb24KPiAgICAgPj7CoCDCoCDCoG92ZXJmbG93Iik7Cj4gICAgID4+Cj4gICAgID4+
wqAgwqAgwqBJdCByZXF1aXJlcyBgb2ZmJyBpbiB0aGUgcmFuZ2Ugb2YgaW50MzIsIGJ1dCBpdCdz
IG5vdAo+ICAgICBlbmZvcmNlZCBzaW5jZSB0aGUKPiAgICAgPj7CoCDCoCDCoD40R0IgbWVtb3J5
IGNhbiBiZSB1c2VkLiBJJ20gbm90IGZhbWlsaWFyIHdpdGggZ3J1YiwgYnV0IHRoaXMKPiAgICAg
cGF0Y2ggZG9lcwo+ICAgICA+PsKgIMKgIMKgd29yayBmb3IgbWU6Cj4gICAgID4+Cj4gICAgID4+
wqAgwqAgwqAtLS0gYS9pbmNsdWRlL2dydWIvcmlzY3Y2NC9lZmkvbWVtb3J5LmgKPiAgICAgPj7C
oCDCoCDCoCsrKyBiL2luY2x1ZGUvZ3J1Yi9yaXNjdjY0L2VmaS9tZW1vcnkuaAo+ICAgICA+PsKg
IMKgIMKgQEAgLTEsNiArMSw2IEBACj4gICAgID4+wqAgwqAgwqDCoCNpZm5kZWYgR1JVQl9NRU1P
UllfQ1BVX0hFQURFUgo+ICAgICA+PsKgIMKgIMKgwqAjaW5jbHVkZSA8Z3J1Yi9lZmkvbWVtb3J5
Lmg+Cj4gICAgID4+Cj4gICAgID4+wqAgwqAgwqAtI2RlZmluZSBHUlVCX0VGSV9NQVhfVVNBQkxF
X0FERFJFU1MgMHhmZmZmZmZmZmZmZmZVTEwKPiAgICAgPj7CoCDCoCDCoCsjZGVmaW5lIEdSVUJf
RUZJX01BWF9VU0FCTEVfQUREUkVTUyAweGZmZmZmZmZmVUxMCj4gICAgID4+Cj4gICAgID4+wqAg
wqAgwqBBbnkgY29tbWVudHM/Cj4gICAgID4+Cj4gICAgID4+wqAgwqAgwqBUaGFua3MsCj4gICAg
ID4+wqAgwqAgwqBGZWkuCj4gICAgID4+Cj4gICAgID4+wqAgwqAgwqBfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+ICAgICA+PsKgIMKgIMKgR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKPiAgICAgPj7CoCDCoCDCoEdydWItZGV2ZWxAZ251Lm9yZyA8bWFpbHRv
OkdydWItZGV2ZWxAZ251Lm9yZz4KPiAgICAgPG1haWx0bzpHcnViLWRldmVsQGdudS5vcmcgPG1h
aWx0bzpHcnViLWRldmVsQGdudS5vcmc+Pgo+ICAgICA+PsKgIMKgIMKgaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo+ICAgICA8aHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbD4KPiAgICAgPj7CoCDCoCDCoDxodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4gICAgIDxodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsPj4KPiAgICAgPj4K
PiAgICAgPj4KPiAgICAgPj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KPiAgICAgPj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiAgICAgPj4gR3J1Yi1k
ZXZlbEBnbnUub3JnIDxtYWlsdG86R3J1Yi1kZXZlbEBnbnUub3JnPgo+ICAgICA+PiBodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4gICAgIDxodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsPgo+ICAgICA+Cj4gCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
