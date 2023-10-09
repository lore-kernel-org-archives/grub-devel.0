Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1B88E95A8D
	for <grub-devel@archiver.kernel.org>; Mon,  9 Oct 2023 03:15:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpgjQ-0005Qy-5P; Sun, 08 Oct 2023 23:14:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qpgjO-0005Qp-6a
 for grub-devel@gnu.org; Sun, 08 Oct 2023 23:14:54 -0400
Received: from mgamail.intel.com ([134.134.136.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qpgjM-0003ky-1p
 for grub-devel@gnu.org; Sun, 08 Oct 2023 23:14:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1696821291; x=1728357291;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Zd9sCVk8lSS+6R+Rzyinw86+sKoYMTrnwLpmjXLSCXY=;
 b=N5jn/xLNofSvI5iN/sofdGD0Woy/l5orHjJu5bHXhY6gJ3twUXtHk+H/
 dtvIWB5DBakwlTYxHO7b/Djqv8AXOnX8xKwPwD4SnJw82B8zwCfv3fdGr
 zKwu8fRWk6BvmkFYsV6INKrvCbAWnVutqyYpsOYU7dLtP0r2q/CFidyll
 sdfPG9lIm++i3JV/RQon2nJLva9xZB1oCf9RsKZ6Sh6NwCqRN7cKm88/c
 Qr45Em1B8cvN93g0Cm8pjxeZ8nnvFOtwcSTCmGwSo79H3tb/b28TaDKDx
 +3dI/PuzuHqEkUXnyd0B6c3UwLGBZPqzOt0a0aCL/nxmdNfjYjcRoXLzi g==;
X-IronPort-AV: E=McAfee;i="6600,9927,10857"; a="374383020"
X-IronPort-AV: E=Sophos;i="6.03,209,1694761200"; d="scan'208";a="374383020"
Received: from orsmga001.jf.intel.com ([10.7.209.18])
 by orsmga101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Oct 2023 20:14:47 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=McAfee;i="6600,9927,10857"; a="788021373"
X-IronPort-AV: E=Sophos;i="6.03,209,1694761200"; d="scan'208";a="788021373"
Received: from fmsmsx602.amr.corp.intel.com ([10.18.126.82])
 by orsmga001.jf.intel.com with ESMTP/TLS/AES256-GCM-SHA384;
 08 Oct 2023 20:14:46 -0700
Received: from fmsmsx610.amr.corp.intel.com (10.18.126.90) by
 fmsmsx602.amr.corp.intel.com (10.18.126.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Sun, 8 Oct 2023 20:14:46 -0700
Received: from fmsmsx602.amr.corp.intel.com (10.18.126.82) by
 fmsmsx610.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Sun, 8 Oct 2023 20:14:45 -0700
Received: from fmsedg601.ED.cps.intel.com (10.1.192.135) by
 fmsmsx602.amr.corp.intel.com (10.18.126.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32 via Frontend Transport; Sun, 8 Oct 2023 20:14:45 -0700
Received: from NAM02-SN1-obe.outbound.protection.outlook.com (104.47.57.42) by
 edgegateway.intel.com (192.55.55.70) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.32; Sun, 8 Oct 2023 20:14:45 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Ouzxys4P+2Vlf8916ctCdDHipj/82aDwtR4jQ/HmvcUq0X6eyQIYSXM2VUa9dJKW0vsl4o3d4uEiGpA8xaAaOSDbswoJVzuAu65HqDvAicVWI+7aB4BtdMl41wtfvscw06d0SpKyZ/LUhQyt8nekRCnkvQfLcg20JA2VitZCU079wnkJi6vnbYTrovXiDETSpbm85EIyejlaCxaUgicySwQizUKeSxq1z4szuhUo73u9tqU5GT4RK4AK7NG5U3EiqpqDY2OTR2rh+w1dQOIzSv7aTgf7Clfr398JeGLr1vRMljdaIi7W+auzMGcxOEzN45EaNemJQ4JDttk4nxQBFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rq86xKf5hpKHnMEma09Un5Cvy4VRRpdbXnluFSv9nPU=;
 b=HvIPZ3eUW0mq6i2DjbHBTnLWW9jZigtKVZ6ZQ2sD3vZJUrUqTg9i+fWsTgkn+Si2zSyG8rXEogEOyPwIClsc4zwLcADzVMygwiNynRXvVtaprB8dMCg1hepRxKUlvj3aD8zZuK8vsvhmQYWREPg+2iacxvE6bgFrtE7ZuZDIT/7qqYhkqNyZrAc5YVoE0RkTvX6TG3z/26RJjrItOzp9SFemKOhd2YAzQEVaLGNzuJ9BBfsJIf3BdbVJ/AgIklGqQm/jC1yhA3u7FV5lszRj8ojv0Vbn5G6nKN5UGt5d+E9ckNXWP18MjXpZ/iuMv+IT5rop3Ni5wdWul14shp9u4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY5PR11MB4500.namprd11.prod.outlook.com (2603:10b6:a03:1c3::24)
 by DM8PR11MB5607.namprd11.prod.outlook.com (2603:10b6:8:28::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6863.36; Mon, 9 Oct
 2023 03:14:43 +0000
Received: from BY5PR11MB4500.namprd11.prod.outlook.com
 ([fe80::2283:6ae8:35f:d709]) by BY5PR11MB4500.namprd11.prod.outlook.com
 ([fe80::2283:6ae8:35f:d709%4]) with mapi id 15.20.6863.032; Mon, 9 Oct 2023
 03:14:43 +0000
Message-ID: <91b9bb2e-61b1-9529-f6ce-95f40d9d45b1@intel.com>
Date: Mon, 9 Oct 2023 11:14:36 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Firefox/102.0 Thunderbird/102.15.1
Subject: Re: Relocation overflow on RISC-V with multi-range memory layout
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>, "Vladimir 'phcoder'
 Serbinenko" <phcoder@gmail.com>
References: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
 <CAEaD8JNJUBounwvMohdy7Fda6q=vgP6cBu2wAiTX1y6SDPBVZw@mail.gmail.com>
From: "Wu, Fei" <fei2.wu@intel.com>
In-Reply-To: <CAEaD8JNJUBounwvMohdy7Fda6q=vgP6cBu2wAiTX1y6SDPBVZw@mail.gmail.com>
X-ClientProxiedBy: SG2PR02CA0075.apcprd02.prod.outlook.com
 (2603:1096:4:90::15) To BY5PR11MB4500.namprd11.prod.outlook.com
 (2603:10b6:a03:1c3::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY5PR11MB4500:EE_|DM8PR11MB5607:EE_
X-MS-Office365-Filtering-Correlation-Id: 78478ab3-d939-4c0e-f9b3-08dbc875e215
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: NzJSm0CPNQFJ6AhrzKydFHmjF+PRsx45+9h/1Bej/OmLOTqRIm1wiSfPuAISRq8iqNRGPwuksB4o+9PXFk7Ex4sqVAuH2yUpDN9443U6dw63YZRTwUwHYl72mTHrlXarSTRBb7/tDoBq05ELuNxrDyNgbI9MW01I3zplop2UpVifBxMlWoD2wc36mViWuPEruabFg6zioxEIoKIfPI+b50qC22GClSXpkONm/LL8MkIm+XP3MW2uDvqs6fUbVWBOJHXd5h5o95WAHJvfmHR+6giiMeUk7gUCD2DRAvLm6Bf+ZPegjAqR3aAhdMLsSf5kIrqKqMkQJzCAUxLDaep4GUUqIMVhbSTzGT/eK+kmAw2ArNtfQjMU+CE93a6MjVwRj3ysosEXK+DdP2sqL7pc91sJFMwk3rK/PN8leIAyxLAJ05N8e9yrQZ2J8n/C8O19jTwUuex0nZ2Ym/AKC1GUvJPzzQq70d6KGzjJNLxGHnC4B2GLDt5w1ZNWLYfLDvNOWJsV3ficBcja4wme7d8zRHO94rLU+/xeW8H4rGWfvfiTL6OZIc9hYMxYcnkBmx2xDt7t+u2YfUyrUOBsT3PQvbJVvJWwCJKbhKBUGnvCBl4bkLQAiPThvs4xwWyRs4H1gQX+Q0Bm8xGPsgvOK8n+L0BLi4zn1sNILYJ2q+q9Q7v2Jt2+VWhBoX/jFNsNVbKp
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR11MB4500.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(366004)(39860400002)(346002)(136003)(396003)(376002)(230922051799003)(64100799003)(451199024)(186009)(1800799009)(53546011)(2616005)(26005)(478600001)(6506007)(6666004)(6512007)(8936002)(83380400001)(8676002)(2906002)(110136005)(66476007)(66556008)(66946007)(966005)(6486002)(5660300002)(41300700001)(316002)(38100700002)(36756003)(31696002)(86362001)(82960400001)(31686004)(43740500002)(45980500001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bzJmSXhCZ2hSNFAzdGdRR1d2dDluSlRFRUtYbm1jVzFCM21mb2lIQ1RDSHB6?=
 =?utf-8?B?aE5pK3FZL21MR2Y3Ly9lN0Q4UWxaMFJNYUlsckFGU29NR0pNNXhEdml1MUlv?=
 =?utf-8?B?cTdYNERhYVdGVWdKbGEzRC9tRzRFUTRRSXFKS25OZFpzenZ4NXRZVGRrRkNC?=
 =?utf-8?B?ZDFtUmFsK0haZURDUnUxWnV0RGJrNThRaVU1VXMySFU4c1EvczFrZWQrZlVw?=
 =?utf-8?B?UUFjWmt0L0tUSmtxWVhzMFEzckloRWszbWxXcGhMNkxvQ0dINkQrZU1qNHVM?=
 =?utf-8?B?QlhQNy9OSTdQTk5SbGVqY3Ryd1I0YmNjRFRkOEUxK3NQQW5LbXRCc0dvaWtW?=
 =?utf-8?B?YUx1dUExdzZYYisxWk5ydEh3NmtaeWU0OHZFV1pwMWZqbXZlTk16WCs5Q3Vr?=
 =?utf-8?B?aEZQRnJaVGVkZEVwWFZnbTRnN21vaS9FSUFTRDRaQ0hvZFdmRXJrWElyenVT?=
 =?utf-8?B?Q3AwMXVIV2xSWnh3ZTVuVmRKbmxpYlhyWFdra1BJczU3MlU0WVAvK0crK2Rl?=
 =?utf-8?B?RDg5VW5uSkp5VzVyb29OMjlabjhlU21QeTlORCtUNXI1SUIwQU9yK2k1WWIy?=
 =?utf-8?B?MTFndXprUTQ2ZmNoSVYwN2FPdjJ1ZnFFSTkvMEZzS2NxSHo3Q2Vad3Z3c1V4?=
 =?utf-8?B?L3J2TkdnSG5XTFZrbkd1em1SbkV2cDI1cXpoTW9rZ2hickIwdVhNb1BxMzBx?=
 =?utf-8?B?cEFXRXFZVjlEU3ZsUmFzNlg0eTFiOCtwdlNTaEJReXlNWk9zdGZkOHpDeDJY?=
 =?utf-8?B?MitpYzJDQlkvYVJldHcydGtkdG1aNVhRbHZKQUFndFdYSS9FcVBuQUNESUZH?=
 =?utf-8?B?WXVlWENoNXVBdW5qSU1nK0FKU1JUeDlwVmJreEVib3VkUEZ5QkxaWThwN1pp?=
 =?utf-8?B?M05jVFFNQndkOXlnaUtFVVVubVFJdlM2VWlqaGh4RDNWUE9KZDVRbzMyTUJr?=
 =?utf-8?B?azJqMUp6TXNhc2JzUmV2cHFuUTZEK0ViSkJTaWpOUnhDeTNtZ09mcisvYURG?=
 =?utf-8?B?VXhHVzJMdUxyMGV4Mmt2bGRWM3pHU1UxYjNsQzA3YlJ3MHREWGJQU2lZK1RY?=
 =?utf-8?B?Rkl1aENSSE13OUJTM3Y4UTJPUWp6ekljbkV3NEpHem9sMFIrMGpsOCtQYjl6?=
 =?utf-8?B?SWNUbCtra0NUczRBRjFuOFhycXNLb1BlTlh1bHAweDJjSmU3OFZkUnhBVzYx?=
 =?utf-8?B?OWVhSHJVdTRsSFBlTWRYY0hnSDJuZ1h2M1NtN2hzTm5LTUxuM2pHNEhtN3N5?=
 =?utf-8?B?U0JHTWNjM01zSnNoNzFNUmR5aVFuSXVnejlCZ1RFU2l4QzJxK3BlN3paQnBx?=
 =?utf-8?B?UmI0cGZWWmtRN2ZXV3VWRi9rcU9ZY3RFUXNJajdSVmh4SHdHdnZ5YjZCVTRr?=
 =?utf-8?B?WUhUMnBOZ0hhL3dOdHkrNXJvbjJSaFJ3OUFyV21WM3Y1L2FYWjQ2UHpQNGlx?=
 =?utf-8?B?NnhJYjFubHJNeXpGeENSMjg2TDljRUw2WEdaUWJiWnJLRWtEdXE5M1BOSyt1?=
 =?utf-8?B?N3lvVmxoMHJWSi9YVlExU1YrMEZGUlREWVBzYWJydjNQV09vSEhxQmcvL0k2?=
 =?utf-8?B?K3U5UVVpUUpNajBSOFQ5UkNqbFFHK2thVWt6TFlkZ0Y4K3U1TE1TRVMyS3Iw?=
 =?utf-8?B?bERHajRxUW5pd2FDTEpvMGl5VEppOHVtb040WHI2OGgwRDI5WGRFMy96c0wr?=
 =?utf-8?B?RnhMSlRSL2o3VzVmUDdvSXdDbndRL1Y2UWxIa1B6NGk4d0NBcVZmemJNQVB6?=
 =?utf-8?B?WlZXTGxWdUFBbWxhQ2MxbWtHYmRMWklkdXZENDNrZzJYcWwrWUV6TEdwM3Fi?=
 =?utf-8?B?R0lCNDIreFVkZnhCNDZLbFFEOXk0YXhRSlkyanViRTMyTjVmckhnVmlXN091?=
 =?utf-8?B?bkt0cVd6NUZzcEVnZ0NuaXZ4VmlEc2NTRVVKdzJZMHY4TXhqdEtlRUR2MEE3?=
 =?utf-8?B?UkV0Sm9ZTGl6Qy96UVJTdWphUjZocGQ4QlpHNmpqSEdFTVNYYjhTRGdIeUZp?=
 =?utf-8?B?bThvTUQ4ZGlGSVJJbkRYOXpyTHdTbWUxZUZ5dE5SVG5EbnU3anVqdWtCMWM5?=
 =?utf-8?B?RWlEQlVNY0tRZUU0S2RZcGRtOFJsTlBzNDU2V1RjYmVRNmlQSVl2L09NVlRt?=
 =?utf-8?Q?oqfMijxOKJ86K3H0IwARhSHnG?=
X-MS-Exchange-CrossTenant-Network-Message-Id: 78478ab3-d939-4c0e-f9b3-08dbc875e215
X-MS-Exchange-CrossTenant-AuthSource: BY5PR11MB4500.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Oct 2023 03:14:43.5466 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3f5Hw92iwpI57A3fSMHLBgjTJ9bQbHjxokE2xeLbxireAEKDi7YWHQa8oJ6p3/rqRDMnIw73zhjK/7vwN8kUhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM8PR11MB5607
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=134.134.136.20; envelope-from=fei2.wu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -61
X-Spam_score: -6.2
X-Spam_bar: ------
X-Spam_report: (-6.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-1.818, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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

T24gOS8yNy8yMDIzIDExOjIzIFBNLCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyB3cm90
ZToKPiBUaGF0IGlzIG5vdCB0aGUgY29ycmVjdCBzb2x1dGlvbi4gQ29ycmVjdCBzb2x1dGlvbiBp
cyB0byB1c2UgdHJhbXBvbGluZQo+IGZhY2lsaXR5IGxpa2UgZS5nLiBwcGMgZG9lcy4gQ2FuIHlv
dSBwb3N0IHRoZSBmdWxsIHJlcHJvZHVjdGlvbgo+IGluc3RydWN0aW9ucz8KPiAKMS4gcHJlcGFy
ZSB0aGUgaG9zdCBmb3IgcGNpZSBwYXNzdGhyb3VnaCwgZS5nLiBvbiB1YnVudHUsIHB1dCBzb21l
dGhpbmcKbGlrZSB0aGUgZm9sbG93aW5nIHRvIGtlcm5lbCBjbWQsIHRoZSBwY2kgaWRzIGFyZSB0
aGUgcGNpIGRldmljZXMgdG8KcGFzc3Rocm91Z2g6CglpbnRlbF9pb21tdT1vbiBpb21tdT1wdCB2
ZmlvLXBjaS5pZHM9MTBkZTowZjAyLDEwZGU6MGUwOAoKMi4gYXBwbHkgdGhlIHBhdGNoIG1lbnRp
b25lZCBiZWxvdyB0byBxZW11IGNvbW1pdCBjY2I4NmYwNzlhOWU0CjMuIHJ1biBxZW11IGFzIGZv
bGxvd3M6CgpxZW11LXN5c3RlbS1yaXNjdjY0CiAtbm9ncmFwaGljIFwKIC1NIHZpcnQscGZsYXNo
MD1wZmxhc2gwLHBmbGFzaDE9cGZsYXNoMSxhY3BpPW9mZiBcCiAtbSAzRyAtc21wIDIgXAogLWJs
b2NrZGV2Cm5vZGUtbmFtZT1wZmxhc2gwLGRyaXZlcj1maWxlLHJlYWQtb25seT1vbixmaWxlbmFt
ZT1SSVNDVl9WSVJUX0NPREUuZmQgXAogLWJsb2NrZGV2IG5vZGUtbmFtZT1wZmxhc2gxLGRyaXZl
cj1maWxlLGZpbGVuYW1lPVJJU0NWX1ZJUlRfVkFSUy5mZCBcCiAtZGV2aWNlIHZmaW8tcGNpLGhv
c3Q9MDE6MDAuMCAtZGV2aWNlIHZmaW8tcGNpLGhvc3Q9MDE6MDAuMSBcCiAtZGV2aWNlIHZpcnRp
by1ibGstZGV2aWNlLGRyaXZlPWhkMCBcCiAtZHJpdmUgZmlsZT1mYXQ6cnc6L2hvbWUvd3VmZWkv
c3JjL2ZhdCxpZD1oZDAKCjQuIGJ1aWxkIGFuZCBwdXQgZ3J1Yi5lZmkgdG8gdGhlIGRpcmVjdG9y
eSAnZmF0Jwo1LiBvbiB1ZWZpIHNoZWxsLCBydW4gZ3J1Yi5lZmkKClRoYW5rcywKRmVpLgoKPiBM
ZSBsdW4uIDI1IHNlcHQuIDIwMjMsIDEwOjUzLCBXdSwgRmVpIDxmZWkyLnd1QGludGVsLmNvbQo+
IDxtYWlsdG86ZmVpMi53dUBpbnRlbC5jb20+PiBhIMOpY3JpdMKgOgo+IAo+ICAgICBIaSBBbGws
Cj4gCj4gICAgIEknbSBlbmFibGluZyBQQ0llIHBhc3N0aHJvdWdoIG9uIHFlbXUgcmlzY3YsIHRo
ZSBwaHlzaWNhbCBtZW1vcnkKPiAgICAgcmFuZ2UgYmV0d2VlbiAzR0IgYW5kIDRHQiBpcyByZXNl
cnZlZC4gVGhlcmVmb3JlIGlmIGd1ZXN0IGhhcyA0R0IgcmFtLAo+ICAgICB0d28gcmFuZ2VzIGFy
ZSBjcmVhdGVkIGFzIFsyRywgM0cpIGFuZCBbNEcsIDdHKS4gTW9yZSBkZXRhaWxzIGNhbiBiZQo+
ICAgICBmb3VuZCBoZXJlOgo+ICAgICBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvQ0FLbXF5
S010QXp0NXNhQ1VNZDR2WFlmZ0FRaWJwelFKQWh0VFN1U2IreWVLaGNZcGZ3QG1haWwuZ21haWwu
Y29tL1QvIDxodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvQ0FLbXF5S010QXp0NXNhQ1VNZDR2
WFlmZ0FRaWJwelFKQWh0VFN1U2IreWVLaGNZcGZ3QG1haWwuZ21haWwuY29tL1QvPgo+IAo+ICAg
ICBXaGVuIHJ1biBncnViLmVmaSBmcm9tIHVlZmkgc2hlbGwsIGEgcmVsb2NhdGlvbiBwcm9ibGVt
IGhhcHBlbmVkIGluCj4gICAgIGdydWJfYXJjaF9kbF9yZWxvY2F0ZV9zeW1ib2xzKCkgb2YgZ3J1
Yi1jb3JlL2tlcm4vcmlzY3YvZGwuYzoKPiAKPiAgICAgwqAgwqAgwqAgwqAgY2FzZSBSX1JJU0NW
X0NBTEw6Cj4gICAgIMKgIMKgIMKgIMKgIGNhc2UgUl9SSVNDVl9DQUxMX1BMVDoKPiAgICAgwqAg
wqAgwqAgwqAgwqAgewo+ICAgICDCoCDCoCDCoCDCoCDCoCDCoCBncnViX3VpbnQzMl90ICphYnNf
cGxhY2UgPSBwbGFjZTsKPiAgICAgwqAgwqAgwqAgwqAgwqAgwqAgZ3J1Yl9zc2l6ZV90IG9mZiA9
IHN5bV9hZGRyIC0gKGdydWJfYWRkcl90KSBwbGFjZTsKPiAgICAgwqAgwqAgwqAgwqAgwqAgwqAg
Z3J1Yl91aW50MzJfdCBoaTIwLCBsbzEyOwo+IAo+ICAgICDCoCDCoCDCoCDCoCDCoCDCoCBpZiAo
b2ZmICE9IChncnViX2ludDMyX3QpIG9mZikKPiAgICAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgcmV0
dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9NT0RVTEUsICJyZWxvY2F0aW9uCj4gICAgIG92
ZXJmbG93Iik7Cj4gCj4gICAgIEl0IHJlcXVpcmVzIGBvZmYnIGluIHRoZSByYW5nZSBvZiBpbnQz
MiwgYnV0IGl0J3Mgbm90IGVuZm9yY2VkIHNpbmNlIHRoZQo+ICAgICA+NEdCIG1lbW9yeSBjYW4g
YmUgdXNlZC4gSSdtIG5vdCBmYW1pbGlhciB3aXRoIGdydWIsIGJ1dCB0aGlzIHBhdGNoIGRvZXMK
PiAgICAgd29yayBmb3IgbWU6Cj4gCj4gICAgIC0tLSBhL2luY2x1ZGUvZ3J1Yi9yaXNjdjY0L2Vm
aS9tZW1vcnkuaAo+ICAgICArKysgYi9pbmNsdWRlL2dydWIvcmlzY3Y2NC9lZmkvbWVtb3J5LmgK
PiAgICAgQEAgLTEsNiArMSw2IEBACj4gICAgIMKgI2lmbmRlZiBHUlVCX01FTU9SWV9DUFVfSEVB
REVSCj4gICAgIMKgI2luY2x1ZGUgPGdydWIvZWZpL21lbW9yeS5oPgo+IAo+ICAgICAtI2RlZmlu
ZSBHUlVCX0VGSV9NQVhfVVNBQkxFX0FERFJFU1MgMHhmZmZmZmZmZmZmZmZVTEwKPiAgICAgKyNk
ZWZpbmUgR1JVQl9FRklfTUFYX1VTQUJMRV9BRERSRVNTIDB4ZmZmZmZmZmZVTEwKPiAKPiAgICAg
QW55IGNvbW1lbnRzPwo+IAo+ICAgICBUaGFua3MsCj4gICAgIEZlaS4KPiAKPiAgICAgX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiAgICAgR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKPiAgICAgR3J1Yi1kZXZlbEBnbnUub3JnIDxtYWlsdG86R3J1Yi1kZXZl
bEBnbnUub3JnPgo+ICAgICBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCj4gICAgIDxodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsPgo+IAo+IAo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcK
PiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
