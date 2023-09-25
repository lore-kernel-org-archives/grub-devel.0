Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1F22CE7A89
	for <grub-devel@archiver.kernel.org>; Mon, 25 Sep 2023 08:52:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qkhKM-000765-GG; Mon, 25 Sep 2023 04:52:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qkhKK-00074i-G4
 for grub-devel@gnu.org; Mon, 25 Sep 2023 04:52:24 -0400
Received: from mgamail.intel.com ([192.55.52.93])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fei2.wu@intel.com>) id 1qkhKI-0001Hv-7v
 for grub-devel@gnu.org; Mon, 25 Sep 2023 04:52:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1695631942; x=1727167942; h=message-id:date:from:to:subject:
 content-transfer-encoding:mime-version;
 bh=dGb/337D83dPkSBGS3lH4y0LtI3i4w/zdWUtBHWjWZs=;
 b=XAuz5FZdYKCsWjG3K9ljGrrfI7E7F7PZUJEpwS85dUAm1NWtek0rTakE
 mFP26stIf9KhPiUsyQSjZmWzCLpdmhEBa1ZQUnzu9ERbZONQjP6MwKlLQ
 lEH0Xa7VE9vkE1ISMVtXFyF9w98IqDkIlr2RR7BnlZQL2gq6mdoopwrOI
 2wGIIFYlU7VV2UNx88r7ei2aYyRl6G/X0ZtrLjHmJzLUXw8/+9G+JT+ae
 Gh1yy5GtQ9ygh+ts/ByPCNqHEGAAfbFqTckA0bE5S2SiFJltjqwo2TZXe
 m/iVX9pJ99j1HbpEa1lEtMQJZHp5blKleFFn3yIZ9QR8zGwT10Ymc/CiA w==;
X-IronPort-AV: E=McAfee;i="6600,9927,10843"; a="378472169"
X-IronPort-AV: E=Sophos;i="6.03,174,1694761200"; d="scan'208";a="378472169"
Received: from fmsmga008.fm.intel.com ([10.253.24.58])
 by fmsmga102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 25 Sep 2023 01:51:56 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=McAfee;i="6600,9927,10843"; a="813854613"
X-IronPort-AV: E=Sophos;i="6.03,174,1694761200"; d="scan'208";a="813854613"
Received: from orsmsx603.amr.corp.intel.com ([10.22.229.16])
 by fmsmga008.fm.intel.com with ESMTP/TLS/AES256-GCM-SHA384;
 25 Sep 2023 01:51:55 -0700
Received: from orsmsx603.amr.corp.intel.com (10.22.229.16) by
 ORSMSX603.amr.corp.intel.com (10.22.229.16) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32; Mon, 25 Sep 2023 01:51:55 -0700
Received: from ORSEDG602.ED.cps.intel.com (10.7.248.7) by
 orsmsx603.amr.corp.intel.com (10.22.229.16) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.32 via Frontend Transport; Mon, 25 Sep 2023 01:51:55 -0700
Received: from NAM10-MW2-obe.outbound.protection.outlook.com (104.47.55.108)
 by edgegateway.intel.com (134.134.137.103) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.32; Mon, 25 Sep 2023 01:51:55 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=D+sgoyg5eCZTtbKSn6gx1UCROocqFjkgoaZo3wMrOjd9KTj1BeQdimprZrhQRhjQWekguJ+neGwCHhK9aeR2rvEbUVXE5JYtZX3tlxk99eA5c4gsUROPODzV3KkfqrK+43mTwTgrS9jlIttNfX+UXTpx3c/4AiaHM1Jyxnx/a22H9owUhwz9/u8P1J1f8SY3dPfhZvL3gnjwEfuI6emKp4u8wUSjwnRrEHETyH/EOTXfCFLwBlM8W6C66LHTQdY3qTYwqiQWPw5MWybRy/tUUWZBweEI5Gjf6VG/UzURNRD/J4+jBIWYYJEUzhBe6MF9Z1JvInXbg09tDO8rn6BY6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A2sJZI45kLuOYWrflAxoCBmNSqIw6rkT/Ho/mKPMt7M=;
 b=amW5U+ISdHiEsBrC2DA1CBSmiWwdWOWjEB5j6EAHlfrujIF6MuhrcHNe5wfYHDyrS9itjUPn16EerNtlyzWYwhTspCmHj1BkDGJW8wNA55g7+vHlUA70yfHIzL3JUYu/GUtvzhCdY3LPBZniybAMAn7JTul7HCXMNjgZI7a3TnhwddyTx+N/ZbE3oR7NVg3kk0ucQXaRAGPf6vJQEPGAo7iPZeiMweJnh7Bd9XQZdWa6GYmBnBetH32Jr20I+J9q5VEHQs5i+fnYJ+aBts58IzZ0HhjLjsW/+NecJIVFWXWAn/8E8FzDuU0bOM0OzvkwdJVP1P7EKKc1/OvxdB8ghQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BY5PR11MB4500.namprd11.prod.outlook.com (2603:10b6:a03:1c3::24)
 by CYYPR11MB8358.namprd11.prod.outlook.com (2603:10b6:930:c9::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6813.19; Mon, 25 Sep
 2023 08:51:53 +0000
Received: from BY5PR11MB4500.namprd11.prod.outlook.com
 ([fe80::a71b:fe6d:968d:291b]) by BY5PR11MB4500.namprd11.prod.outlook.com
 ([fe80::a71b:fe6d:968d:291b%7]) with mapi id 15.20.6813.027; Mon, 25 Sep 2023
 08:51:53 +0000
Message-ID: <6bc32199-1d4e-c366-e589-2198804824b5@intel.com>
Date: Mon, 25 Sep 2023 16:51:46 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Firefox/102.0 Thunderbird/102.15.1
Content-Language: en-US
From: "Wu, Fei" <fei2.wu@intel.com>
To: <grub-devel@gnu.org>, <agraf@suse.de>, Alistair Francis
 <alistair.francis@wdc.com>
Subject: Relocation overflow on RISC-V with multi-range memory layout
X-ClientProxiedBy: SG2PR02CA0086.apcprd02.prod.outlook.com
 (2603:1096:4:90::26) To BY5PR11MB4500.namprd11.prod.outlook.com
 (2603:10b6:a03:1c3::24)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY5PR11MB4500:EE_|CYYPR11MB8358:EE_
X-MS-Office365-Filtering-Correlation-Id: d9ba6de5-58e6-4de8-46dc-08dbbda4aa55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: g+fpg7P0EtOtBUpfnNxY79hqCoLDU8NCnJWnkNJqjy5xaaD7uEScfwyTz88nMkx22wffqV7++b3Wh3hK0KI28vjtNjuTsaYgQze4JVbJFrPlonBOF2gx2N2jXkTB6GkC8cWA4n/qE2MDmqdwh6cJ0Rez6661ULZ5Xeo4UN4n/S1Kna++8r5IEsTQvYRxaRrXZ1Fr9pcVLiVh0+PKYPvbgxpKrtFeSBLxHgU7adVeJCaXqXUGHgSCSBL3YdPDbIVGo6XHbgNV2UDGBXhkpRXXFLa27cV+quO/YfSu7+DafkEe70MM66rLQFlHtnjkNW9RYE8V4o2qzbrydTNzZ3m3xMGJeOfAnCN6ZF8JRFoe+nuzzOw2TlJfNezVN9v90IqD1+K6KpalnNRHjRZOyQH5LFAtZ6jkyfpSFSO9tiRtMESsz7vzbCQmyTOEVoE/GGZQNNcMy4hpb8YBYPhB1FSmiE0HtpKhupmQGOS1br9iwZztT54bVhWWBhzPF3oHWUquIeB2aeKCFyODfNFWb57YqqmB9TTELcGtPR2FmXrx1HMeEZl9nTxFoD3QOk/9hiOtfYzR4ktAF5FEcTUgStLoGZBYXsO9xO2YA0cNq8lUX2h/0SVRR+JvijcUOGmkKn8wRwkD96K1UMiI384ymGKKbA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR11MB4500.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230031)(39860400002)(376002)(136003)(346002)(366004)(396003)(230922051799003)(1800799009)(451199024)(186009)(8676002)(6506007)(6486002)(6666004)(478600001)(66556008)(966005)(2616005)(5660300002)(26005)(2906002)(66946007)(8936002)(66476007)(6916009)(316002)(41300700001)(36756003)(31696002)(6512007)(86362001)(82960400001)(38100700002)(31686004)(45980500001)(43740500002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R3dmaWxCTmtKbjYycjY1Zk0vZ2xGZmdPZ3RFUWs3WlFxYnpCTnZ2LzdpbVdi?=
 =?utf-8?B?cUZhdTUyaitrUm40VnBmRUFsTVd5OXJXUWVETWNiaTU4OStKUFJ6TTRLYzZj?=
 =?utf-8?B?VmxybEtnN2NZNFpNMmNRUnhMOTR4Sm54Rk1LbEpiZ3JxOEN2am9DQmVxa0JL?=
 =?utf-8?B?MkFBd2ZkdFdpTTd5bTlMOFZtWFdYK0ZXVllPalBtTGpEZTY2QU9zaUZTY095?=
 =?utf-8?B?THZadE5YbUd3TXBobTBPSTBveGkxd1dPaEFMKzllZGNhRlZWc21yaXpKM3ho?=
 =?utf-8?B?Mzc1dGQ2Y29ybjlQcE1VT0ZJaWZCTHF3aXJLa2NNQy8rZjkxRjhyWWVIcVMz?=
 =?utf-8?B?Z1ltQkREQ0R6QU1OcG5sRXpLdnJqczRoY3hyQVZHdTJKRVR0ZzJudnUxTkVB?=
 =?utf-8?B?RkJKeWQvU2owVUxaQ0hreSs5Z3A2b2lOVitZQ2VRRXhxcXRrTUFxVVNwQjZK?=
 =?utf-8?B?c1hvOU5KNmpyYzFRWnFMRElTbDhEWU05T0tCRjV4MVhNUmdZWXQ1bTMzQjcr?=
 =?utf-8?B?TXo0UlJzVGY4bzlpR2U5NXVRSDB5K2dqeVJQVEdmek5kcEREUVFad043WEdQ?=
 =?utf-8?B?blAyR2FoYm1sYXFNZ0crNGFkOGMxYVQxTVZlUkM1SEVydjgycnBIeFkvRUlu?=
 =?utf-8?B?ckQrZ0hrOTd2SHg2NVNzamplRGF0bFp3eHNEaStQSWdMMHROWGdkc2V2VE8v?=
 =?utf-8?B?ZkxPdng0dFdkd2dRUGYxV1lDWTR6REhuNnpEQ2tGNE1QNFlJSGJqN3o2Wm5J?=
 =?utf-8?B?dlREV3FJeHRXWWZnWG13dlJIbERWV0M1TGt0eVVic1FVKzM5SUFxbTcycXFU?=
 =?utf-8?B?V3RyMVg1Sk9KY2R3eGFpSFF1Tkw1QTdGSlJQQTE1cnJHdW5uMTVnR3NMNm1p?=
 =?utf-8?B?MXNhRjlKOXZGYllvTnNlbjEvRm1PY0huT2xsUDNZbVFscng2U0tNYWZiNGZK?=
 =?utf-8?B?SU9RTXFmamcycGZhSC8xci9IZng3WklhVXVud2g3MG1wQ2F6ZW9qUXN0TEpT?=
 =?utf-8?B?ZGFrQ3lNWmgzZy9ic1MvaE9ZTlF3U0FJOXFGaVF3YTNkdUJwbjlhQlFULy9q?=
 =?utf-8?B?d1VMOXBwMVJWU1o4L1M5bVgrTmNMd1plbVNZNW5JYjlnK3VURGttM0M2TnUv?=
 =?utf-8?B?RTFFNzkxaDl2czdMN0xidmZpdmhCc2RYUnhQUVZFNEc4TmFyM3BsZzlUZFpa?=
 =?utf-8?B?K0VwdzFXYU9GeUgvY3JqZTJ0VGFqeEtCOWdGeWlOb0JqVzcrS0lWOUhuR0Rh?=
 =?utf-8?B?VzJlQXdhd2lSNXdzWThFdlVhdjVIV2lITklFcFlIaVo1OEVPQ2NnQnZoRjF0?=
 =?utf-8?B?MDhmWjZpZzF0Z3hZY0kydm5jQWsrYUJ3c2lHbzR2ZTFrSnZvaW84WGEzWEpj?=
 =?utf-8?B?ZXltMFNaeTBJTkJ6TnhDYm4zUWFneElqc2djZklpZVFSczlwSkZCVHkzbGhm?=
 =?utf-8?B?TStXZDBBeldKTDREMnNoRFJJdVk5QS96aEJJY1dVODdoQTlzaVZObkpUUnoy?=
 =?utf-8?B?TzQzUkxqWG5HVkVXay9tV283Z0E5WDhNc21NN1prYmtqRm1tMm14STdOVjM1?=
 =?utf-8?B?WGc5cUJheTRZM01UMDAxb3BzRWMxVlBMa0g5K1AyaE9menR4b2tuM3RzMC9P?=
 =?utf-8?B?NjVPdEVlRkN3L2xDcFNza0dRTnRXUXAvS25QUWRrOU9xWjZhQTlpMlZmVlNw?=
 =?utf-8?B?b0dzU0ErZjJTR1lwc1dTcE5XSUY2RWlPeXFNamlRUVhNZEpETEZnNFNLaXFL?=
 =?utf-8?B?bURIQ3Q1L3dqYU0yUzBmY1kvZTYxRXNRc3lkcDBrQ2FDYlVSZkVZaC9UQTVk?=
 =?utf-8?B?MGxYMVJoL0lIVE1iemxIZWtTb212NnlRUm1nZUd1ZXU1THdmSGc5a0xzQTNt?=
 =?utf-8?B?OHBGVFlYVDhOWUppaGdJSVlrVmJ2TzNtVjFxR2VLZ0duUHIySnpGRUxNREVs?=
 =?utf-8?B?dXVwMGtEcDFLSEx6dFplWGUyS21OM0RGMlpMdzNiaG11OFcyaXZ0c3RtV1dB?=
 =?utf-8?B?ZURhWWt0dUxkMWMxYktmWFBtSVFVTUIzRTBqU0xXRS84bEJKL2Rnc2RyVTBh?=
 =?utf-8?B?Mi9mUXlRbFRoS3hnWG83TWlJQXBabVhyc01salRYY0JscUtXTTZUUWI2dHFO?=
 =?utf-8?Q?Rdnr82XlOJpS27Y1niygYuCEn?=
X-MS-Exchange-CrossTenant-Network-Message-Id: d9ba6de5-58e6-4de8-46dc-08dbbda4aa55
X-MS-Exchange-CrossTenant-AuthSource: BY5PR11MB4500.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Sep 2023 08:51:53.5371 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ucVVksqudxWQkF+DJatAcM+rE99cJKKX43Iej2YfDyppjU+QzNGnAXBQTUzDXi0rNicMEjSchp/nRwyoKYEx/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8358
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.55.52.93; envelope-from=fei2.wu@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

SGkgQWxsLAoKSSdtIGVuYWJsaW5nIFBDSWUgcGFzc3Rocm91Z2ggb24gcWVtdSByaXNjdiwgdGhl
IHBoeXNpY2FsIG1lbW9yeQpyYW5nZSBiZXR3ZWVuIDNHQiBhbmQgNEdCIGlzIHJlc2VydmVkLiBU
aGVyZWZvcmUgaWYgZ3Vlc3QgaGFzIDRHQiByYW0sCnR3byByYW5nZXMgYXJlIGNyZWF0ZWQgYXMg
WzJHLCAzRykgYW5kIFs0RywgN0cpLiBNb3JlIGRldGFpbHMgY2FuIGJlCmZvdW5kIGhlcmU6Cmh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC9DQUttcXlLTXRBenQ1c2FDVU1kNHZYWWZnQVFpYnB6
UUpBaHRUU3VTYit5ZUtoY1lwZndAbWFpbC5nbWFpbC5jb20vVC8KCldoZW4gcnVuIGdydWIuZWZp
IGZyb20gdWVmaSBzaGVsbCwgYSByZWxvY2F0aW9uIHByb2JsZW0gaGFwcGVuZWQgaW4KZ3J1Yl9h
cmNoX2RsX3JlbG9jYXRlX3N5bWJvbHMoKSBvZiBncnViLWNvcmUva2Vybi9yaXNjdi9kbC5jOgoK
ICAgICAgICBjYXNlIFJfUklTQ1ZfQ0FMTDoKICAgICAgICBjYXNlIFJfUklTQ1ZfQ0FMTF9QTFQ6
CiAgICAgICAgICB7CiAgICAgICAgICAgIGdydWJfdWludDMyX3QgKmFic19wbGFjZSA9IHBsYWNl
OwogICAgICAgICAgICBncnViX3NzaXplX3Qgb2ZmID0gc3ltX2FkZHIgLSAoZ3J1Yl9hZGRyX3Qp
IHBsYWNlOwogICAgICAgICAgICBncnViX3VpbnQzMl90IGhpMjAsIGxvMTI7CgogICAgICAgICAg
ICBpZiAob2ZmICE9IChncnViX2ludDMyX3QpIG9mZikKICAgICAgICAgICAgICByZXR1cm4gZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfQkFEX01PRFVMRSwgInJlbG9jYXRpb24Kb3ZlcmZsb3ciKTsKCkl0
IHJlcXVpcmVzIGBvZmYnIGluIHRoZSByYW5nZSBvZiBpbnQzMiwgYnV0IGl0J3Mgbm90IGVuZm9y
Y2VkIHNpbmNlIHRoZQo+NEdCIG1lbW9yeSBjYW4gYmUgdXNlZC4gSSdtIG5vdCBmYW1pbGlhciB3
aXRoIGdydWIsIGJ1dCB0aGlzIHBhdGNoIGRvZXMKd29yayBmb3IgbWU6CgotLS0gYS9pbmNsdWRl
L2dydWIvcmlzY3Y2NC9lZmkvbWVtb3J5LmgKKysrIGIvaW5jbHVkZS9ncnViL3Jpc2N2NjQvZWZp
L21lbW9yeS5oCkBAIC0xLDYgKzEsNiBAQAogI2lmbmRlZiBHUlVCX01FTU9SWV9DUFVfSEVBREVS
CiAjaW5jbHVkZSA8Z3J1Yi9lZmkvbWVtb3J5Lmg+CgotI2RlZmluZSBHUlVCX0VGSV9NQVhfVVNB
QkxFX0FERFJFU1MgMHhmZmZmZmZmZmZmZmZVTEwKKyNkZWZpbmUgR1JVQl9FRklfTUFYX1VTQUJM
RV9BRERSRVNTIDB4ZmZmZmZmZmZVTEwKCkFueSBjb21tZW50cz8KClRoYW5rcywKRmVpLgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
