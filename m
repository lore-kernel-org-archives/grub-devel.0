Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46193CD6E54
	for <grub-devel@archiver.kernel.org>; Wed, 11 Oct 2023 10:22:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqWLC-0006LA-Nj; Wed, 11 Oct 2023 06:21:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qqWKt-0006Jh-3N
 for grub-devel@gnu.org; Wed, 11 Oct 2023 06:21:04 -0400
Received: from mgamail.intel.com ([192.198.163.7])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qqWKp-0001uc-CP
 for grub-devel@gnu.org; Wed, 11 Oct 2023 06:21:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1697019659; x=1728555659;
 h=message-id:date:subject:from:to:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Wtn1JbjvoQTdvMaLejzgMzSmqnvm9lJ8GAwYQARA5Yo=;
 b=ICobXI5Q7xo43pvIF9PSZ1m7wEa+eEQpqD5cTxVB0lCb6wjxsRtgfpbF
 ySNq5d5opElnqMrMZq8jFSsxEZ20wy2vHTNwlAAjd0hvgvboLhr/lBXTm
 pdtIa4Jzsr8vTx44z4lejFIKNZW59v7xkxS8Qtcx0eaw3OuizXW/MvM8s
 a9BgC2IyfgbgVoaorOuT7wp2RGMTfnLKVpWbYrBrcqxKw6Udn6ygCPXRm
 8+fLEO87XH/VIlQWC0NaNjIgL4YHYDlTfNb/k7zlJdiXKSWG5m2Y6bW/W
 AG9GASCwilod5C9zI1fieruXnWaTwTlh5ZZlLjfMvZkNpIVgFVS8JtZ0O w==;
X-IronPort-AV: E=McAfee;i="6600,9927,10859"; a="6186708"
X-IronPort-AV: E=Sophos;i="6.03,214,1694761200"; 
   d="scan'208";a="6186708"
Received: from orsmga007.jf.intel.com ([10.7.209.58])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Oct 2023 03:20:51 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=McAfee;i="6600,9927,10859"; a="747398849"
X-IronPort-AV: E=Sophos;i="6.03,214,1694761200"; d="scan'208";a="747398849"
Received: from orsmsx602.amr.corp.intel.com ([10.22.229.15])
 by orsmga007.jf.intel.com with ESMTP/TLS/AES256-GCM-SHA384;
 11 Oct 2023 03:20:50 -0700
Received: from orsmsx611.amr.corp.intel.com (10.22.229.24) by
 ORSMSX602.amr.corp.intel.com (10.22.229.15) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Wed, 11 Oct 2023 03:20:50 -0700
Received: from orsmsx610.amr.corp.intel.com (10.22.229.23) by
 ORSMSX611.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Wed, 11 Oct 2023 03:20:50 -0700
Received: from ORSEDG601.ED.cps.intel.com (10.7.248.6) by
 orsmsx610.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32 via Frontend Transport; Wed, 11 Oct 2023 03:20:50 -0700
Received: from NAM12-MW2-obe.outbound.protection.outlook.com (104.47.66.40) by
 edgegateway.intel.com (134.134.137.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.32; Wed, 11 Oct 2023 03:20:50 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fdBRsYDyj1+rrYhVTCzYdO3Pla25OEbh4Aa0msdoFiZe60b2WNAsmokZLZzWb2iLpP+ur5VU8U6wOOUIO+8ids1U+ZfbNpO29WrK43mE0nC7ZTLW/qCfViRehHERCbbQdp+OVtaVHcADfbKSxQK6cT9MYKfhUAC/k+g1Bf/hEKP7JF5mRnm6LuGV/OZooMeVkUyaZw6O9pVYB+2m13naLk/MyLAYK7s9wtMeCfWgQFYeOpUh1bYcvofK6aaYpKtuQzfZhYw5e+8VztyzR9s69m2h3T+VVF04lqDNkZA6NY6PBY7vfnqlqPahOqTS0B0q7M8fgOOc0OOAANYeb2eBNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X19+PQGk0/X7+J1IEA4oECNfly3Ry9KkGv3oS1Qmb1c=;
 b=ZjYGLXByjsVVdbdgQp9eWoS1pb66BpQxioJbPcyfOugJjQBO9vngglwJuZ7fxRVypqhLeHm3vIkbsbSoHzHGy6gZEYWWYh0HnaRj/BOusyGl6S1wy0JiJHs41KmCoMnPBB3ndVmxJEJeCj1CYoguERiFexYeF4p1qPDrEow5KCL4gMl0HUAWIEgaInCsyBOJzw5XQptS008q3vO5YhhcF8bbImBR4+WMGsZh6lSAS2RHSgoAUY3FLdY3AKr6IjAK8A/HOwA1dFNzONnj+9o8Aylv2GvtawOFnLXM//rxFPYU2Y7m/wK/3FkSLYcmRTD2eDNZw2blTGx3mlvDLg3uNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY5PR11MB4500.namprd11.prod.outlook.com (2603:10b6:a03:1c3::24)
 by CYXPR11MB8690.namprd11.prod.outlook.com (2603:10b6:930:e5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6863.44; Wed, 11 Oct
 2023 10:20:48 +0000
Received: from BY5PR11MB4500.namprd11.prod.outlook.com
 ([fe80::2283:6ae8:35f:d709]) by BY5PR11MB4500.namprd11.prod.outlook.com
 ([fe80::2283:6ae8:35f:d709%4]) with mapi id 15.20.6863.043; Wed, 11 Oct 2023
 10:20:48 +0000
Message-ID: <5b80a41e-9ff9-9ce2-c050-4410c66b9171@intel.com>
Date: Wed, 11 Oct 2023 18:20:41 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Firefox/102.0 Thunderbird/102.15.1
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
Content-Language: en-US
From: "Wu, Fei" <fei2.wu@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, "Vladimir 'phcoder'
 Serbinenko" <phcoder@gmail.com>
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
 <CAEaD8JNJUBounwvMohdy7Fda6q=vgP6cBu2wAiTX1y6SDPBVZw@mail.gmail.com>
 <91b9bb2e-61b1-9529-f6ce-95f40d9d45b1@intel.com>
In-Reply-To: <91b9bb2e-61b1-9529-f6ce-95f40d9d45b1@intel.com>
X-ClientProxiedBy: SI2PR02CA0045.apcprd02.prod.outlook.com
 (2603:1096:4:196::21) To BY5PR11MB4500.namprd11.prod.outlook.com
 (2603:10b6:a03:1c3::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY5PR11MB4500:EE_|CYXPR11MB8690:EE_
X-MS-Office365-Filtering-Correlation-Id: e086e588-d056-465c-57d4-08dbca43bce1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 1C4L2aPXiIsn+8rPivAQRZXmBxvK94fHRPGv/uyG12tiSRB8TS+JS9BklxdFQU4wV9JZPrWOWj3PVE8j9JnMOU+sC/OSNPhXvQPreTc///wgzaeDnlDV8NtSRKKLH0AQTs2oMMd6tXZl9B5XXlibsQUSzjcS/JPc99U/rNUNYlOkArwrXrC2wNuGiTFP/LEGlkK5U8+C5egzgF8Y+QNt0I5TpbgfrH4IHkUfSajGpdb0u5/kbXfTSA+KiZrlBfcAokaO6PWP9bngNaJPYm5/k+u46/Hmd18PGjoH9+CCR6Nkmxk9YaR2QhoR/CCdY8TA57gNv+mVmqTpbxzjTZ7lR3yzzlr9DY9awRFupPmefs9U45Ujc9UGxH8UFqID3e0Izo4aXonkmC5tr32d6COySdspqMc0tw11W2qxUWNlJnPOsKbL29r2AM+Lyessmg8mgNnKgue6UtcoCcTTFDLOkStIXX2Y5n6JOfO9TaxSt/PmXl8VUoQFscqokDDgChTjFoAWCvsV04CarQxMnCkFpTszg6V5DpILljUMBVRihTKCiJmksyk5eTJXCdKkOyqjQPR7mRvHyoxWBuaFRO47MFgqym6LvNqR45X5oJYLRNbUbmJr7q7SKs0ryOJAiCHo4hfTQOvO+xhu3cfYwed5qrxlMbiAoj5GVjl0ms4C2cILxATrWEZ5X414I/rp/G/m
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR11MB4500.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(376002)(346002)(396003)(366004)(136003)(39860400002)(230922051799003)(186009)(451199024)(1800799009)(64100799003)(26005)(66574015)(31696002)(478600001)(6486002)(86362001)(36756003)(6666004)(6512007)(6506007)(53546011)(41300700001)(38100700002)(5660300002)(66946007)(66556008)(66476007)(110136005)(316002)(82960400001)(2906002)(8936002)(8676002)(966005)(2616005)(83380400001)(31686004)(45980500001)(43740500002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UjZoWXdKZ1FSOUFzQk8ybi9zT21WRjNySHVCS0lCVXd4WFBpNjNPVlI5Tkdh?=
 =?utf-8?B?STkrSmJvN2JiNFFlOXJ2WjVncFYxVm5Wc0lLd3JMYks0dXZXRy9LVlJ5WnVp?=
 =?utf-8?B?MWxXUE0zMVBHeDRrTmxYYWN3UnV5NDhlOGlGc253Z2Vpa3MrNTdraFJtMldN?=
 =?utf-8?B?b2F1cmpXcW1KUXh6N3BUNWY4a05KTWVscmMyMHRIWUtzNmdLS040TlJoVEh6?=
 =?utf-8?B?VXdGYU5jbUVCaE0xVXc3OXlod0JMRjJPQngrT0pnNlZOTU1SVkFuL21CWlc2?=
 =?utf-8?B?b1dycUtYTlVTcENLb3FoaEVmczhmNVRVc0xlb0R3bURIei9IckpLNmNIZzNM?=
 =?utf-8?B?QzYzMnRTVVowdjltZnMvNks3d3ZXOGd3dWQxdGFna29MN0lzT0U0SEE5SExP?=
 =?utf-8?B?dmxwMCt3RG10WENiZkM1YjRZSHBacytUdy9DcjAwMXRBUy9yRGs5cDY3UXR6?=
 =?utf-8?B?RUJMcHAxWWt3TXBCMnM2cjA2TzFWNzlIMGtvNjgzOGtDL0ZYa1VOc2JCY3hP?=
 =?utf-8?B?aHdWSnJka1pNVUVtbUlmSlc4bWY5S0ozcWw3TnF2L0gwMmU0ZExpM29BdHV3?=
 =?utf-8?B?QUJhaVlSRDFrYWhsaDhCWG5kazJnUktRbktwTjd1QnlnTFJEN2t4UGdYZnRq?=
 =?utf-8?B?emtWUmJ1cktRTXZ6M1I1cFFGbnRPYnAvL3FEbnJ5a0cvTWZwTVZKZTJrcXdr?=
 =?utf-8?B?SDd0T2hxWEw4TG1CK2Znb1RZZ25iN3A0MVNCNnhxMmRFb3BiQ3loandONWpN?=
 =?utf-8?B?TkVsMU1EandCZGx6UFBlNXNTbjg0NFdqSzM2SzgwcHhxeFEyMlVxTjVNSlpa?=
 =?utf-8?B?TDdqbSsrOGU5Q2lmWmFNem9CaG9hRlk3SUd0QjhqYUtZbVFXSHpBV3RVcTYr?=
 =?utf-8?B?a2I1VTZ3UEl5K3B3TEpCVU1vREp0ekNuYW5EM3BlNlJEM0xxdUFoV2JndWZn?=
 =?utf-8?B?VTN5OTZ6SWlhT2lRdWJycGtTb0pTNzgvYjJCdEcrcXV3ZFhzeDBDRVpYaEVm?=
 =?utf-8?B?M3V0Y3BYelNWTWhEZ0dKZWo2eWE1V2g3cHFtSngxS2NxOXRudWVHYm5hOGlw?=
 =?utf-8?B?TEpvWjhRNjR6SHpqOEdJMUpzVlUvYkMrY1NHdTh2Y0hJM0IwUEpaOU8rQW14?=
 =?utf-8?B?T01pZGd5Y3dNY29LbGVqWEVZalQwZjR0d0Q5TEdCdkxqaStvRkdvVHBhRW5n?=
 =?utf-8?B?ekVOZXo3RWtjZEJ5REJCa3lpWUZFd2ZIVWgxM1ZUTlMzR09tbWxyVHhLUWJV?=
 =?utf-8?B?VFV5NnNXNXRFclpUZ2RRV3ZIc0k3YzVOemRNV2czTE1vTE0xNjVZL3lmLzFH?=
 =?utf-8?B?NzhxcjVwcS90bTdtZHBKYjRGbVlkWHR1bCtBSFlEc3Viby9oQWRucWNuZXN0?=
 =?utf-8?B?MGZpY2IzMjhGMkRaUDBROStDcy8waW9DUGVsd0NpUWJnVDhJT051UHVlR1I1?=
 =?utf-8?B?ZU1SUGZNbW9zaGQ5M0dzTHdlYWoxY2FEYUZTWkk4WjZuclNpUGxmd3FJQjh2?=
 =?utf-8?B?cWZhamV3K3NtSmd0N2J0R0o5eTIzWFdHR20vNmZjQjZFLzJzN2oza0pqS2N5?=
 =?utf-8?B?Uk1JUzhSaVhsMWRUY3c1SldvY0JGbXZkZktlZk02SmVPd0Z5YmNLSThPbXYx?=
 =?utf-8?B?Q1A3RVpyaW5VYVpxUmV1Z1N2YVFlYUdTdEl6cldodVZpTVlzdlpMUjJqSjAx?=
 =?utf-8?B?UERPKzhlM0c2QTIxa0tWc25sOFM3K04xWnd3Znhpd1NweVl1ejJONFFKSVBC?=
 =?utf-8?B?TjFKUUJxTUozWnFMSzIwSDdZSERCdXZwN2pvVy9pazhyaUtoeHpIck9JM01R?=
 =?utf-8?B?OGFpMVpjVUlmWnF3UE1VdUppM2duOE05MFBpNTM5U1ZIZ1hNTHdiVmFsZG1B?=
 =?utf-8?B?cVRZdUswcnhSbTRRanZMc05rdWN1NlN0QTlPS0lIcGxmNGNwNy8vN1JRVnpD?=
 =?utf-8?B?TzVmbTY0MU1PQSsybS84K2VySk1tMzVWZEMralQ0bVhpK2VJQXZZdjRmelFZ?=
 =?utf-8?B?U21RZU9zRGRIczl0UEVxdGlLbzJwdkQ1dHEzMGF6MG1lKzIweTdJM2ZHYnVQ?=
 =?utf-8?B?Z25TV1ZaWWZBN3hKZmlxY29mV3Z2WTBkdmRGTHdjRE9PdUtid2hFZmJLVG5N?=
 =?utf-8?Q?CBxp8OsIEaYme1MZpSyImNa/J?=
X-MS-Exchange-CrossTenant-Network-Message-Id: e086e588-d056-465c-57d4-08dbca43bce1
X-MS-Exchange-CrossTenant-AuthSource: BY5PR11MB4500.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Oct 2023 10:20:48.6059 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vPKkPA8pfNStAM86eoz72TemUvrtC6Jc+mjbbxzUwoT8Jk06l8k6GhshmDvQuQTpEBhr+Xc4rM2TFunSMRMPsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR11MB8690
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.198.163.7; envelope-from=fei2.wu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-3.339, SPF_HELO_NONE=0.001,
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

T24gMTAvOS8yMDIzIDExOjE0IEFNLCBXdSwgRmVpIHdyb3RlOgo+IE9uIDkvMjcvMjAyMyAxMToy
MyBQTSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3JvdGU6Cj4+IFRoYXQgaXMgbm90
IHRoZSBjb3JyZWN0IHNvbHV0aW9uLiBDb3JyZWN0IHNvbHV0aW9uIGlzIHRvIHVzZSB0cmFtcG9s
aW5lCj4+IGZhY2lsaXR5IGxpa2UgZS5nLiBwcGMgZG9lcy4gQ2FuIHlvdSBwb3N0IHRoZSBmdWxs
IHJlcHJvZHVjdGlvbgo+PiBpbnN0cnVjdGlvbnM/Cj4+CkhpIFZsYWRpbWlyLAoKQ291bGQgeW91
IHBsZWFzZSBleHBsYWluIGEgbGl0dGxlIG1vcmUgYWJvdXQgd2h5IHRoaXMgaXMgbm90IGdvb2Qs
IGFuZApob3cgZG9lcyB0aGUgdHJhbXBvbGluZSBhZGRyZXNzIHRoYXQ/IElJVUMsIHg4Nl82NCBz
ZXRzCkdSVUJfRUZJX01BWF9VU0FCTEVfQUREUkVTUyB0byAweGZmZmZmZmZmIGZvciB0aGUgc2Ft
ZSByZWFzb24uCgpUaGFua3MsCkZlaS4KCj4gMS4gcHJlcGFyZSB0aGUgaG9zdCBmb3IgcGNpZSBw
YXNzdGhyb3VnaCwgZS5nLiBvbiB1YnVudHUsIHB1dCBzb21ldGhpbmcKPiBsaWtlIHRoZSBmb2xs
b3dpbmcgdG8ga2VybmVsIGNtZCwgdGhlIHBjaSBpZHMgYXJlIHRoZSBwY2kgZGV2aWNlcyB0bwo+
IHBhc3N0aHJvdWdoOgo+IAlpbnRlbF9pb21tdT1vbiBpb21tdT1wdCB2ZmlvLXBjaS5pZHM9MTBk
ZTowZjAyLDEwZGU6MGUwOAo+IAo+IDIuIGFwcGx5IHRoZSBwYXRjaCBtZW50aW9uZWQgYmVsb3cg
dG8gcWVtdSBjb21taXQgY2NiODZmMDc5YTllNAo+IDMuIHJ1biBxZW11IGFzIGZvbGxvd3M6Cj4g
Cj4gcWVtdS1zeXN0ZW0tcmlzY3Y2NAo+ICAtbm9ncmFwaGljIFwKPiAgLU0gdmlydCxwZmxhc2gw
PXBmbGFzaDAscGZsYXNoMT1wZmxhc2gxLGFjcGk9b2ZmIFwKPiAgLW0gM0cgLXNtcCAyIFwKPiAg
LWJsb2NrZGV2Cj4gbm9kZS1uYW1lPXBmbGFzaDAsZHJpdmVyPWZpbGUscmVhZC1vbmx5PW9uLGZp
bGVuYW1lPVJJU0NWX1ZJUlRfQ09ERS5mZCBcCj4gIC1ibG9ja2RldiBub2RlLW5hbWU9cGZsYXNo
MSxkcml2ZXI9ZmlsZSxmaWxlbmFtZT1SSVNDVl9WSVJUX1ZBUlMuZmQgXAo+ICAtZGV2aWNlIHZm
aW8tcGNpLGhvc3Q9MDE6MDAuMCAtZGV2aWNlIHZmaW8tcGNpLGhvc3Q9MDE6MDAuMSBcCj4gIC1k
ZXZpY2UgdmlydGlvLWJsay1kZXZpY2UsZHJpdmU9aGQwIFwKPiAgLWRyaXZlIGZpbGU9ZmF0OnJ3
Oi9ob21lL3d1ZmVpL3NyYy9mYXQsaWQ9aGQwCj4gCj4gNC4gYnVpbGQgYW5kIHB1dCBncnViLmVm
aSB0byB0aGUgZGlyZWN0b3J5ICdmYXQnCj4gNS4gb24gdWVmaSBzaGVsbCwgcnVuIGdydWIuZWZp
Cj4gCj4gVGhhbmtzLAo+IEZlaS4KPiAKPj4gTGUgbHVuLiAyNSBzZXB0LiAyMDIzLCAxMDo1Mywg
V3UsIEZlaSA8ZmVpMi53dUBpbnRlbC5jb20KPj4gPG1haWx0bzpmZWkyLnd1QGludGVsLmNvbT4+
IGEgw6ljcml0wqA6Cj4+Cj4+ICAgICBIaSBBbGwsCj4+Cj4+ICAgICBJJ20gZW5hYmxpbmcgUENJ
ZSBwYXNzdGhyb3VnaCBvbiBxZW11IHJpc2N2LCB0aGUgcGh5c2ljYWwgbWVtb3J5Cj4+ICAgICBy
YW5nZSBiZXR3ZWVuIDNHQiBhbmQgNEdCIGlzIHJlc2VydmVkLiBUaGVyZWZvcmUgaWYgZ3Vlc3Qg
aGFzIDRHQiByYW0sCj4+ICAgICB0d28gcmFuZ2VzIGFyZSBjcmVhdGVkIGFzIFsyRywgM0cpIGFu
ZCBbNEcsIDdHKS4gTW9yZSBkZXRhaWxzIGNhbiBiZQo+PiAgICAgZm91bmQgaGVyZToKPj4gICAg
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9DQUttcXlLTXRBenQ1c2FDVU1kNHZYWWZnQVFp
YnB6UUpBaHRUU3VTYit5ZUtoY1lwZndAbWFpbC5nbWFpbC5jb20vVC8gPGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL2FsbC9DQUttcXlLTXRBenQ1c2FDVU1kNHZYWWZnQVFpYnB6UUpBaHRUU3VTYit5
ZUtoY1lwZndAbWFpbC5nbWFpbC5jb20vVC8+Cj4+Cj4+ICAgICBXaGVuIHJ1biBncnViLmVmaSBm
cm9tIHVlZmkgc2hlbGwsIGEgcmVsb2NhdGlvbiBwcm9ibGVtIGhhcHBlbmVkIGluCj4+ICAgICBn
cnViX2FyY2hfZGxfcmVsb2NhdGVfc3ltYm9scygpIG9mIGdydWItY29yZS9rZXJuL3Jpc2N2L2Rs
LmM6Cj4+Cj4+ICAgICDCoCDCoCDCoCDCoCBjYXNlIFJfUklTQ1ZfQ0FMTDoKPj4gICAgIMKgIMKg
IMKgIMKgIGNhc2UgUl9SSVNDVl9DQUxMX1BMVDoKPj4gICAgIMKgIMKgIMKgIMKgIMKgIHsKPj4g
ICAgIMKgIMKgIMKgIMKgIMKgIMKgIGdydWJfdWludDMyX3QgKmFic19wbGFjZSA9IHBsYWNlOwo+
PiAgICAgwqAgwqAgwqAgwqAgwqAgwqAgZ3J1Yl9zc2l6ZV90IG9mZiA9IHN5bV9hZGRyIC0gKGdy
dWJfYWRkcl90KSBwbGFjZTsKPj4gICAgIMKgIMKgIMKgIMKgIMKgIMKgIGdydWJfdWludDMyX3Qg
aGkyMCwgbG8xMjsKPj4KPj4gICAgIMKgIMKgIMKgIMKgIMKgIMKgIGlmIChvZmYgIT0gKGdydWJf
aW50MzJfdCkgb2ZmKQo+PiAgICAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX0JBRF9NT0RVTEUsICJyZWxvY2F0aW9uCj4+ICAgICBvdmVyZmxvdyIpOwo+
Pgo+PiAgICAgSXQgcmVxdWlyZXMgYG9mZicgaW4gdGhlIHJhbmdlIG9mIGludDMyLCBidXQgaXQn
cyBub3QgZW5mb3JjZWQgc2luY2UgdGhlCj4+ICAgICA+NEdCIG1lbW9yeSBjYW4gYmUgdXNlZC4g
SSdtIG5vdCBmYW1pbGlhciB3aXRoIGdydWIsIGJ1dCB0aGlzIHBhdGNoIGRvZXMKPj4gICAgIHdv
cmsgZm9yIG1lOgo+Pgo+PiAgICAgLS0tIGEvaW5jbHVkZS9ncnViL3Jpc2N2NjQvZWZpL21lbW9y
eS5oCj4+ICAgICArKysgYi9pbmNsdWRlL2dydWIvcmlzY3Y2NC9lZmkvbWVtb3J5LmgKPj4gICAg
IEBAIC0xLDYgKzEsNiBAQAo+PiAgICAgwqAjaWZuZGVmIEdSVUJfTUVNT1JZX0NQVV9IRUFERVIK
Pj4gICAgIMKgI2luY2x1ZGUgPGdydWIvZWZpL21lbW9yeS5oPgo+Pgo+PiAgICAgLSNkZWZpbmUg
R1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNTIDB4ZmZmZmZmZmZmZmZmVUxMCj4+ICAgICArI2Rl
ZmluZSBHUlVCX0VGSV9NQVhfVVNBQkxFX0FERFJFU1MgMHhmZmZmZmZmZlVMTAo+Pgo+PiAgICAg
QW55IGNvbW1lbnRzPwo+Pgo+PiAgICAgVGhhbmtzLAo+PiAgICAgRmVpLgo+Pgo+PiAgICAgX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPj4gICAgIEdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0Cj4+ICAgICBHcnViLWRldmVsQGdudS5vcmcgPG1haWx0bzpHcnVi
LWRldmVsQGdudS5vcmc+Cj4+ICAgICBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCj4+ICAgICA8aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbD4KPj4KPj4KPj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KPj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPj4gR3J1Yi1kZXZl
bEBnbnUub3JnCj4+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
