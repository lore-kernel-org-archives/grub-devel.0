Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6BE8CE80A93
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 06:17:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlNr6-0002H0-Pz; Wed, 27 Sep 2023 02:17:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qlNr2-0002FZ-P3
 for grub-devel@gnu.org; Wed, 27 Sep 2023 02:17:01 -0400
Received: from mgamail.intel.com ([134.134.136.65])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qlNqz-00062t-66
 for grub-devel@gnu.org; Wed, 27 Sep 2023 02:17:00 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1695795417; x=1727331417;
 h=message-id:date:subject:from:to:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=I//mHtdLmwJgjj/Ely3kTyOy36ED+rjCanpUvHy2vbE=;
 b=eiOB6+NTKsrRpn+kxFnE/S5KU0pHFiVP8HDcod7+lZKlwJHcH8enB4GW
 19w6WEfF3O7bLRt8wRgTdx4ASH+zcLLOFZihdCrgJqI8GqPNJZKIpf92I
 LzZwU9klpVvaCllYCVHtfcuU4ZnqXWcbf1HGnPk5mxkYAAIhUKqIFVXqo
 KrruvLmq48dfNDAAFP8AKjfmbUii9Rls0St4MEs5ZR5sav1KD+APzO2F+
 MLdYbyjbaNLzAmhIc+C6KbKm8n4oOl6PMfhJ6zs2JI899ehqjZy1oRVAh
 dQXbWehRDBsKkcrq96iLPzxSqPGdPCDR203xVh/gtt0pqnFGclyK//o5C w==;
X-IronPort-AV: E=McAfee;i="6600,9927,10845"; a="385597370"
X-IronPort-AV: E=Sophos;i="6.03,179,1694761200"; d="scan'208";a="385597370"
Received: from fmsmga007.fm.intel.com ([10.253.24.52])
 by orsmga103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Sep 2023 23:16:50 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=McAfee;i="6600,9927,10845"; a="752452332"
X-IronPort-AV: E=Sophos;i="6.03,179,1694761200"; d="scan'208";a="752452332"
Received: from fmsmsx601.amr.corp.intel.com ([10.18.126.81])
 by fmsmga007.fm.intel.com with ESMTP/TLS/AES256-GCM-SHA384;
 26 Sep 2023 23:16:50 -0700
Received: from fmsmsx610.amr.corp.intel.com (10.18.126.90) by
 fmsmsx601.amr.corp.intel.com (10.18.126.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Tue, 26 Sep 2023 23:16:50 -0700
Received: from fmsedg601.ED.cps.intel.com (10.1.192.135) by
 fmsmsx610.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32 via Frontend Transport; Tue, 26 Sep 2023 23:16:50 -0700
Received: from NAM12-DM6-obe.outbound.protection.outlook.com (104.47.59.172)
 by edgegateway.intel.com (192.55.55.70) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.32; Tue, 26 Sep 2023 23:16:50 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AfQB3Fj9MSsqHHFrxuBI1gyeFj2Oe2+zOTchTp7mgCSUvBMWqAmfSuPRluM+OntryeNuTv1lClyiAcPXh4MX8IHK40kJfc7IgT+YCEDX1vr7E8CCNiTa6F59mXiEzILt9Zk3Baz1mG6uyFlVINWnIiVzcwcEjD1Bk6rbv70mgAuQBRvOQ6BYpQYSN1BBxZ2inFPTBiBczumqyIxl4ojYOdumnkW6l6ehxYZGiAnvQhnO1ImetDE9Tvsx3V0mEYINT1MYe6w1r9OzJGusbnl3Z5ABspNDhEvYgyXeSUwNZqQeCO2carsaLNOtIr54TGOYK1CeigEWhq2Nlqsb6FRTfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zDVvbBhS0CGHqr3fHUjkXGpYSGq1UUwtkXqyfOfOfDI=;
 b=GL//R4Xdp/jt+Q+UjyFamg6NLVmbOro4tD85D8LQ3swW3cGis/gLKEx/Y8kbv5lV9d6U+U1QsgA1JcmS7iQK0/RPau+nc0AV9ASA1OKoqoVatTuh9vcWnzjiF9zAr77vb6YlnlxXpOFTrIjRAam9/TTX2ljxPMWLHGTUbsDbuXCEpPJ1lQ3H7hjDLdI3dY6Ns4zGvqbU5lJ/a+fw4bBxDlqmmiugURNrqTpOkeYV2UT1nukCSJGKVpG9rEfB2cymvZm97BOVXgNH8bimJE+Yz7GLbvYcdLfQzElthd5/ZqDsavmWcmXWm/d4SgVBTngwR5EPaRTZUPBVrwwcgnDOqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4511.namprd11.prod.outlook.com (2603:10b6:208:189::18)
 by CH3PR11MB8383.namprd11.prod.outlook.com (2603:10b6:610:171::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6813.28; Wed, 27 Sep
 2023 06:16:48 +0000
Received: from MN2PR11MB4511.namprd11.prod.outlook.com
 ([fe80::b88e:70d1:efe3:2716]) by MN2PR11MB4511.namprd11.prod.outlook.com
 ([fe80::b88e:70d1:efe3:2716%4]) with mapi id 15.20.6813.027; Wed, 27 Sep 2023
 06:16:48 +0000
Message-ID: <97936b34-d2cc-dd3d-c8ee-e40a996c1cb8@intel.com>
Date: Wed, 27 Sep 2023 14:16:40 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Firefox/102.0 Thunderbird/102.15.1
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
Content-Language: en-US
From: "Wu, Fei" <fei2.wu@intel.com>
To: <grub-devel@gnu.org>, <agraf@suse.de>, Alistair Francis
 <alistair.francis@wdc.com>
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
In-Reply-To: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
X-ClientProxiedBy: SI2PR01CA0006.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::14) To MN2PR11MB4511.namprd11.prod.outlook.com
 (2603:10b6:208:189::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4511:EE_|CH3PR11MB8383:EE_
X-MS-Office365-Filtering-Correlation-Id: 36c29b2c-3905-406d-a2eb-08dbbf215497
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: rf6vNSOcqQbhxH37NR/9KxGlfPSFn2Y5/xkha3db7I9on/iZgcyH+FF1mppH+sXpC9uYvElBrzq+hZ1YUUge99ZqR6j6hhJW0GkrG0VjM/kU/P4AsLpkF8mmwmZMkAx9ZqZL67wOynYegV4J2zvGqvASXUVq+0UR0ncbSRBpnx13Rg0Ix43GVkxUNT1JN92r7rwVV8Jb6a9WIwsnTFLMpPU5AVAIWfXL48uXjVqCUhrNz7aX5eKs/I9oPobGtw6jQ6h7c0Fs6kXWDiHZa/FANAWZETGl64e5fRjf+UP5KLtVH7XQc3UofPZ1CzF3HTww9HBbxi67bmzhT6A/xMGWxCe1jl+s8zFgEAuOAKaJ4mfmX9n16Nz47mXhypD7xHM29dkFrdEImQ3TSDGqv6zBrA6HBrqMmT5yzEPnliJ/Iy8/GTfSMG09z54L0P9MOiV/1djvOqV6LaC5KAR+TPvS7q1Horrn/GrDp/tabtDk84qa5ZFGctCnrlnUpU9oUieWA2rDQ+x0+pQsYmjPNHtb7Xl/k+2ToftFDYvO97oblND2VvgVxGcLVEPZguKReeThLT8tm7kY7XfYiN+jaR/0f8vh+nAkELCKwmlWamvbn4qFWRIZ13nM+PZMv2WV0FtRKoS9hj3Qq3djgppdGBK1eZHRIRj2+wsFfEIMjD5/w8U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4511.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(346002)(136003)(396003)(366004)(39860400002)(376002)(230922051799003)(186009)(451199024)(1800799009)(86362001)(2906002)(53546011)(6512007)(6506007)(5660300002)(36756003)(83380400001)(6666004)(82960400001)(6486002)(966005)(478600001)(38100700002)(2616005)(41300700001)(8676002)(8936002)(31686004)(26005)(66946007)(66556008)(66476007)(31696002)(316002)(6916009)(45980500001)(43740500002)(414714003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dGN1a0NPdnJQTFNZZ2ZoTEFKN0twNkZUYnI4bmxaSXFPeUxXMWVBcEZUQWJ4?=
 =?utf-8?B?em8wWmR0cW92TFBKVkNGdHhiVlB0ancwekFUa1FVcmlXRnI4R3BwWjc4QThO?=
 =?utf-8?B?WE95NE5QTTNCcTd0bDNIQnl1Q1R1aDlRL1lBWTgwcjh0aG5NZlE0eFUyWlcv?=
 =?utf-8?B?VkVzMU9xeTRJZS9jOFRVOUdpTHY5WjNnU1VERVlHL3JNTmpsWHJMekM4cUVI?=
 =?utf-8?B?RURHZXZ0NGJXaFlWWk1DQW5QSVp3QkRYbHBJSVcwajJ2UUhFMjBCdU54Si9O?=
 =?utf-8?B?cHFMNFlCTXZwT0ZmQmJGTm5sRVVCZGZnZDNSRG9GQy8wRGpOWXBxdmNRMXlh?=
 =?utf-8?B?QksrMHQ4ckFnM2J3dDNwdk10ZmRqVFFXcXhkUEg4VE5Uc0tVV0JlN3JBalAw?=
 =?utf-8?B?amtId0xJbFJSMlc1OVBiT2lsYk1zYnc3Vy9Od2MxSTltc0Zsbi9tQ1hLZGh1?=
 =?utf-8?B?bGNyMDJsNG5td3Ayd1UrdTVvT00vVkpSZ3ZWOVovV05ZS3hKMGZyT2hXUUhR?=
 =?utf-8?B?TWQ1MjBvcUIvQWoyVlhUc1BCYUw0WkVGeHI3L2tpeDlWemk0UWxxRGVXVDVQ?=
 =?utf-8?B?d2E5Z08xNVJJTTZ5Z3hyK2tNb2FoaVB3cGUyWm04V1BoeVZrTWJuZGJFUkMv?=
 =?utf-8?B?WThsbk82aXhPdk9UQTBJUFg2NVhXVUx3Q3ZEcmRXOTZoblBRb1oyVU9XTGk3?=
 =?utf-8?B?cklKK1h2ak5GUVpBTUNaMlhrQXdNck12NGFlSW0raFVCVkxwUlYvMlFzWC9z?=
 =?utf-8?B?T2lIVytaVFg0OEhHTEpEeEtmTGVuRWVVbWEwdzNBRGdMcnZydDlRVC80bGNE?=
 =?utf-8?B?M2ZCeGtST0RXREg2bkFqQWgyUkhLY3Q0SjBibng3MTFmNVdscW44UVBxd1pN?=
 =?utf-8?B?TUs1OEFmOVpIUmgvUll5U2o0MU1YRFk5ayswekVScFkrLzBaVU04amttTWxW?=
 =?utf-8?B?dmxraUZETXZMdWY2dXBCaGpyQ1ByVGYyN3FuY1RzMDRWRUdzSkN2U2pxcDMr?=
 =?utf-8?B?WnJEa0F0UTRVU3pDeDViYVZ1RGlKbTFoY0l2NEFPMURsbTZKTlBuSFJIVGFq?=
 =?utf-8?B?cWlTUHlFVzJyQnNmQUlaTjJvUWRCQjJRUjdleUlDZ2hzWm5say9KMnhWMEUw?=
 =?utf-8?B?OWlXeUM3eU0wTW04dW5ITEk5MGNyTDA0bTV2cGFCNDVadDNBL3l4YTRML0Yy?=
 =?utf-8?B?cXlnUDNnT0hGY2s2WUIrRWtLa2VNM3BCWVpFSittNGVVNVZvT2RWalk3Z2M0?=
 =?utf-8?B?S0p4alNOOS80TlpRSDRwdVg4VUlRLzVmMXI3YnpuZ1AyZnMzSTVROHJlKy94?=
 =?utf-8?B?c2M0UlIwV1c5dDJnVTN6TDZZd1ZzMDNKRnhOSytWL0JYS3RPTGVFMStXVVNa?=
 =?utf-8?B?TzMvNXU2QVBQTzJCTk5sUCtESGsxa2E1MnI0OUJOMEFoSFRLNlR1QkF5WC9Q?=
 =?utf-8?B?TEVja2VmZ3lKOTkwaWdsZFh5Q2pXZjZUZUZvK2x6MUw0SSsxekNuNXFlMXpy?=
 =?utf-8?B?RldSaTFXWmpSZzVNajYrVmdDK254NnFoa01HMDJ1UEJJbndoVndoK08wM2Yr?=
 =?utf-8?B?ekNnblRQVWhLR1NQRDhZM29UZFF4dy9CVitVT0dZeUo2YnhMWk5xbnVWZmcv?=
 =?utf-8?B?dVFzRHFsSDlSdDE4YUtGU0pPbEF5L0xrSTlHZ2JqSjZFWFZlMGRaaG1TQ21r?=
 =?utf-8?B?SVo1MEoxaTFUNVNyWTVhZnEvTzN5Q1dsWitKQWs2RjhnSGdpaW0rK0piK3Mr?=
 =?utf-8?B?QUhwNGFsK2lET3BKeGNXRmxEZFI1SklSZ3RvZHJXaWg5TGkrWFZFVkJCU0NM?=
 =?utf-8?B?aTZBbkkvSmFXbU9iVWVVZFBESVdDRThDNnYzNitTTVg0L21NRjU0UWNQelR1?=
 =?utf-8?B?RUl0UmNvbHVBWTJFSTYxZ1g5Zk12dmlORHgwYllRL1hKai9IQW0wTFpBWWti?=
 =?utf-8?B?d0RkSzJZOVcxUS9WL1ZGd0cwZmZJQmFxK3d4OXRlYjZlcWhIdm14ajZHVFNO?=
 =?utf-8?B?NFJRakFwTHJvWkVIeFBEaC9LVm1XZXFHM0xDTGdXMHgvcUJTTDhLcGVVQ0Y1?=
 =?utf-8?B?QU5LWVdEZUlmTGxDQWdna0FCQllheTc1blo4bEVqcnI3dzdMMHY4ZGtHdnZM?=
 =?utf-8?Q?BMsUb6l8tswgthnZ6R7KUsCK9?=
X-MS-Exchange-CrossTenant-Network-Message-Id: 36c29b2c-3905-406d-a2eb-08dbbf215497
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4511.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Sep 2023 06:16:48.7789 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l6mq4fqvz0tTUz5JmAJ9P5LeoS8oec5+97liB7fSGOAFwZicoTZ3oJTTSmtGAI/aGjVuxmpAZVdgfGTjV7HrpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8383
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=134.134.136.65; envelope-from=fei2.wu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -58
X-Spam_score: -5.9
X-Spam_bar: -----
X-Spam_report: (-5.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-1.473, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gOS8yNS8yMDIzIDQ6NTEgUE0sIFd1LCBGZWkgd3JvdGU6Cj4gSGkgQWxsLAo+IAo+IEknbSBl
bmFibGluZyBQQ0llIHBhc3N0aHJvdWdoIG9uIHFlbXUgcmlzY3YsIHRoZSBwaHlzaWNhbCBtZW1v
cnkKPiByYW5nZSBiZXR3ZWVuIDNHQiBhbmQgNEdCIGlzIHJlc2VydmVkLiBUaGVyZWZvcmUgaWYg
Z3Vlc3QgaGFzIDRHQiByYW0sCj4gdHdvIHJhbmdlcyBhcmUgY3JlYXRlZCBhcyBbMkcsIDNHKSBh
bmQgWzRHLCA3RykuIE1vcmUgZGV0YWlscyBjYW4gYmUKPiBmb3VuZCBoZXJlOgo+IGh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL2FsbC9DQUttcXlLTXRBenQ1c2FDVU1kNHZYWWZnQVFpYnB6UUpBaHRU
U3VTYit5ZUtoY1lwZndAbWFpbC5nbWFpbC5jb20vVC8KPiAKPiBXaGVuIHJ1biBncnViLmVmaSBm
cm9tIHVlZmkgc2hlbGwsIGEgcmVsb2NhdGlvbiBwcm9ibGVtIGhhcHBlbmVkIGluCj4gZ3J1Yl9h
cmNoX2RsX3JlbG9jYXRlX3N5bWJvbHMoKSBvZiBncnViLWNvcmUva2Vybi9yaXNjdi9kbC5jOgo+
IAo+ICAgICAgICAgY2FzZSBSX1JJU0NWX0NBTEw6Cj4gICAgICAgICBjYXNlIFJfUklTQ1ZfQ0FM
TF9QTFQ6Cj4gICAgICAgICAgIHsKPiAgICAgICAgICAgICBncnViX3VpbnQzMl90ICphYnNfcGxh
Y2UgPSBwbGFjZTsKPiAgICAgICAgICAgICBncnViX3NzaXplX3Qgb2ZmID0gc3ltX2FkZHIgLSAo
Z3J1Yl9hZGRyX3QpIHBsYWNlOwo+ICAgICAgICAgICAgIGdydWJfdWludDMyX3QgaGkyMCwgbG8x
MjsKPiAKPiAgICAgICAgICAgICBpZiAob2ZmICE9IChncnViX2ludDMyX3QpIG9mZikKPiAgICAg
ICAgICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfTU9EVUxFLCAicmVsb2Nh
dGlvbgo+IG92ZXJmbG93Iik7Cj4gCj4gSXQgcmVxdWlyZXMgYG9mZicgaW4gdGhlIHJhbmdlIG9m
IGludDMyLCBidXQgaXQncyBub3QgZW5mb3JjZWQgc2luY2UgdGhlCj4+IDRHQiBtZW1vcnkgY2Fu
IGJlIHVzZWQuIEknbSBub3QgZmFtaWxpYXIgd2l0aCBncnViLCBidXQgdGhpcyBwYXRjaCBkb2Vz
Cj4gd29yayBmb3IgbWU6Cj4gCj4gLS0tIGEvaW5jbHVkZS9ncnViL3Jpc2N2NjQvZWZpL21lbW9y
eS5oCj4gKysrIGIvaW5jbHVkZS9ncnViL3Jpc2N2NjQvZWZpL21lbW9yeS5oCj4gQEAgLTEsNiAr
MSw2IEBACj4gICNpZm5kZWYgR1JVQl9NRU1PUllfQ1BVX0hFQURFUgo+ICAjaW5jbHVkZSA8Z3J1
Yi9lZmkvbWVtb3J5Lmg+Cj4gCj4gLSNkZWZpbmUgR1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNT
IDB4ZmZmZmZmZmZmZmZmVUxMCj4gKyNkZWZpbmUgR1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNT
IDB4ZmZmZmZmZmZVTEwKPiAKQW55b25lIGNhbiBoZWxwIHRha2UgYSBsb29rPyBJIHdpbGwgc2Vu
ZCBpdCBvdXQgZm9yIHJldmlldyBpZiB0aGlzIGlzCnRoZSByaWdodCBmaXguCgpUaGUgdGVzdCBJ
IGhhdmUgZG9uZSBhZ2FpbnN0IGNvbW1pdCBkYjFmYWVkY2M6CgpxZW11LXN5c3RlbS1yaXNjdjY0
IC1ub2dyYXBoaWMgXAogLU0gdmlydCxwZmxhc2gwPXBmbGFzaDAscGZsYXNoMT1wZmxhc2gxLGFj
cGk9b2ZmIFwKIC1tIDNHIC1zbXAgMiBcCiAtYmxvY2tkZXYKbm9kZS1uYW1lPXBmbGFzaDAsZHJp
dmVyPWZpbGUscmVhZC1vbmx5PW9uLGZpbGVuYW1lPVJJU0NWX1ZJUlRfQ09ERS5mZCBcCiAtYmxv
Y2tkZXYgbm9kZS1uYW1lPXBmbGFzaDEsZHJpdmVyPWZpbGUsZmlsZW5hbWU9UklTQ1ZfVklSVF9W
QVJTLmZkIFwKIC1kZXZpY2UgdmZpby1wY2ksaG9zdD0wMTowMC4wIC1kZXZpY2UgdmZpby1wY2ks
aG9zdD0wMTowMC4xIFwKIC1kZXZpY2UgdmlydGlvLWJsay1kZXZpY2UsZHJpdmU9aGQwIFwKIC1k
cml2ZSBmaWxlPWZhdDpydzovaG9tZS93dWZlaS9zcmMvZmF0LGlkPWhkMAoKdGhlbiBydW4gZ3J1
YnJpc2N2NjQuZWZpIG9uIHVlZmkgc2hlbGw6CgpGUzA6XD4gZ3J1YnJpc2N2NjQuZWZpCi4uLgpQ
cm90ZWN0VWVmaUltYWdlQ29tbW9uIC0gMHhCRUQ5RTU0MAogIC0gMHgwMDAwMDAwMEJEQ0NCMDAw
IC0gMHgwMDAwMDAwMDAwNERGMDAwClNldFVlZmlJbWFnZU1lbW9yeUF0dHJpYnV0ZXMgLSAweDAw
MDAwMDAwQkRDQ0IwMDAgLSAweDAwMDAwMDAwMDAwMDEwMDAKKDB4MDAwMDAwMDAwMDAwNDAwMCkK
Q3B1U2V0TWVtb3J5QXR0cmlidXRlczogU2V0IG1lbW9yeSBhdHRyaWJ1dGVzIG5vdCBzdXBwb3J0
ZWQgeWV0ClNldFVlZmlJbWFnZU1lbW9yeUF0dHJpYnV0ZXMgLSAweDAwMDAwMDAwQkRDQ0MwMDAg
LSAweDAwMDAwMDAwMDAwMEMwMDAKKDB4MDAwMDAwMDAwMDAyMDAwMCkKQ3B1U2V0TWVtb3J5QXR0
cmlidXRlczogU2V0IG1lbW9yeSBhdHRyaWJ1dGVzIG5vdCBzdXBwb3J0ZWQgeWV0ClNldFVlZmlJ
bWFnZU1lbW9yeUF0dHJpYnV0ZXMgLSAweDAwMDAwMDAwQkRDRDgwMDAgLSAweDAwMDAwMDAwMDA0
RDIwMDAKKDB4MDAwMDAwMDAwMDAwNDAwMCkKQ3B1U2V0TWVtb3J5QXR0cmlidXRlczogU2V0IG1l
bW9yeSBhdHRyaWJ1dGVzIG5vdCBzdXBwb3J0ZWQgeWV0Ckluc3RhbGxQcm90b2NvbEludGVyZmFj
ZTogNzUyRjMxMzYtNEUxNi00RkRDLUEyMkEtRTVGNDY4MTJGNENBIDgzRkZGNzIwCkNwdVNldE1l
bW9yeUF0dHJpYnV0ZXM6IFNldCBtZW1vcnkgYXR0cmlidXRlcyBub3Qgc3VwcG9ydGVkIHlldApy
ZWxvY2F0aW9uIG92ZXJmbG93CkFib3J0ZWQuIFByZXNzIGFueSBrZXkgdG8gZXhpdAoKVGhhbmtz
LApGZWkuCj4gQW55IGNvbW1lbnRzPwo+IAo+IFRoYW5rcywKPiBGZWkuCgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
