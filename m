Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3688CCFA13
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 16:34:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIUq5-000694-QR; Mon, 10 Nov 2025 11:34:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <michael.lawnick@nokia.com>)
 id 1vITNS-0006gL-Qs
 for grub-devel@gnu.org; Mon, 10 Nov 2025 10:00:31 -0500
Received: from mail-northeuropeazon11011052.outbound.protection.outlook.com
 ([52.101.65.52] helo=DU2PR03CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <michael.lawnick@nokia.com>)
 id 1vITNL-0001Qe-DZ
 for grub-devel@gnu.org; Mon, 10 Nov 2025 10:00:18 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m05KUUSN+uU+xyRhjiNSmHwF7oX4kDakEMoRZvshK+XS7TaIO2KAz7gLKQ5pYiu81fF2xijgHSzWj9BYRpUUzj7QgZqmYv6zCjkx6ypvFJCoZUQ7Hgmdd8usCvXTmEq6ZU4o/nrRr3n0xvqwmZwAu2YJDDBjdBtoUK92OelnJirDPKQ0243fCU47azu09+wKVk1n4gahZYTiwYdXeV/G9+ZHby+914U6dN/Nd8kmVfVJOzslbw+jJigNh5sFn7Jy7QQEd57hS3L3jGNsTZ80TLC/VzIVMhv3f5ZpTgnOUoBfuHduba6ys+o94kDhoZN1tmSqJiztTSqgLPr+l7MsrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tphxmfm8B8FMK438eVtVAG3hRr5IJApsVaxtcAUx6Kc=;
 b=dRk66BUKHxBez+PwVgX0wersZkTk38WobPVsFJRXo3kUKQNTtDy0QavZpMOCstKkkT2w/FWy2aIrGiOBC/M785Ueg07OhKdlcpdQUT77EAYbRxTr7G+qvg4eTAzL//Des4QAYS6h4fTVjeTMhRv1XeLOKZefJwmg+OSyx8o3MJi1WAsJbMGF+8OLpnW8iiC9I0kuPT6+W8jAGdmsNgOx3LGIkXBmqgBdmByCjKVaX0pMCFr9+aPQOvq1lgEOgJZ0RpnJh0X0du50fUt7iaitVKL9RpGPS0KgGDRpYcGulAGZjH7vk/QgixkKEUZUy8TycKWFLiaBiA+DjE3GkHMUsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tphxmfm8B8FMK438eVtVAG3hRr5IJApsVaxtcAUx6Kc=;
 b=nVGPe/OfZHkFeqqglvYcTROamN2m8kLNqOJ7rHq7syh0uPJJzIqoqeAUuRXBCqSA3q1OakTEW1X5JsFWpSQ/rYOrdKYlhgBM2bogqmrBz6iPW0MENeCBmjLCBhrUmVkNKnh/kJ3+IrVIGnhTkIzRXBVHxIcf0xg0pp8+RuHRHZ+8GHies+Rs9o0q1fMYSVe9R5oZ/L0T+Xle/Hbues4EMLaG2J8irZrrttNspqk+VdtV543DXEqw6zO2lgFopyv37hA99phXXf92RCIE9zIw109bcOdRVIporHyAYekvlPFM/ilPh/jV+H885TyFTSkwdBAg0R5qXsmo9zxSSUrOhQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from DB5PR07MB9516.eurprd07.prod.outlook.com (2603:10a6:10:48e::6)
 by DU2PR07MB8177.eurprd07.prod.outlook.com (2603:10a6:10:272::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.9275.16; Mon, 10 Nov
 2025 14:55:05 +0000
Received: from DB5PR07MB9516.eurprd07.prod.outlook.com
 ([fe80::9532:b23:fda2:d3d5]) by DB5PR07MB9516.eurprd07.prod.outlook.com
 ([fe80::9532:b23:fda2:d3d5%4]) with mapi id 15.20.9298.007; Mon, 10 Nov 2025
 14:55:05 +0000
Message-ID: <ac428e84-0c04-47e8-8c65-1c3a9f55ba67@nokia.com>
Date: Mon, 10 Nov 2025 15:55:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
To: grub-devel@gnu.org
References: <20251110073813.20146-1-mchang@suse.com>
Content-Language: en-GB
In-Reply-To: <20251110073813.20146-1-mchang@suse.com>
X-ClientProxiedBy: FR3P281CA0009.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1d::8) To DB5PR07MB9516.eurprd07.prod.outlook.com
 (2603:10a6:10:48e::6)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB5PR07MB9516:EE_|DU2PR07MB8177:EE_
X-MS-Office365-Filtering-Correlation-Id: 84932c49-044c-4fa0-d7e0-08de2069226a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?RVZzZU82cDJZV1pobjNRc0dxSVhvM2ZFNHVtMngrYVgwblN3Vld0QVVYZ3Bz?=
 =?utf-8?B?UUtHUW9ldFNVNDZ4Um5CbTVwdlBQWHZ0V3RsMGNWNHlvemU4U3NDbE1tQ2JX?=
 =?utf-8?B?bU5ZaEcxeTNBb3pGZlRRcXFaSzVUb2ZzVHAzMzlkRzJPaSttQ1ZlK0VndFJE?=
 =?utf-8?B?bG9ZVWE3cVlSZk1hdXRuc3NhZnZMOUJlWTRXdm5HamNRMkQvL0Z3UXFUVGIz?=
 =?utf-8?B?dldCbHZBcHhjb2U1WnpJMkl0MEc3cUxPdzU1bG8xNlVURUxuVzUvbGMvZlh1?=
 =?utf-8?B?YTBobVhLMWEvdWthQ202b2d2RWY1bzFURjJPWmZ5b3VMN3c5aVFHUDZyRnpN?=
 =?utf-8?B?L1pQdGhCd1Zlc2hvN3QvRWhCcTl3VFZiRlh0b2VXNDJkaUZRRktwSHQ1bDdw?=
 =?utf-8?B?azl3QWxWUDdaY0xRSkxuUlpXc2JoaTRzeEJVdm90NVVIZk1nbFRKWS9KK2xQ?=
 =?utf-8?B?TUFyMHJIT2FsSy9XWG1WTmRLNkxtVTMwenRrQTFVbjN6cG4rMXNKek5lajRD?=
 =?utf-8?B?Uy9kWmRUTGtxZEM1alRDb3NMZytMN2YzMFllRTk1bkl4UGVMTUYzZi9NMjhv?=
 =?utf-8?B?WmtYN0phVERjRTJBTWN3aWdZOUhidGVPS0gwZ0ZTL3pBdmtxTlJudi9xTG1Z?=
 =?utf-8?B?VWhLbFBTb0ZyMGFNdWoxcnRIbmVXb25hNnpjZ1l2ZE1BenlCWHVrSHlYcm9a?=
 =?utf-8?B?RzJhVDZFK2laWWVtSmFIdklQMXlBTkZWK0hqdkg5c1l1WU8xVGRCajcyekV5?=
 =?utf-8?B?Lyt6UXlObmc3bEgvMXlkZDd0R3ZiZG0yYmp0Vjh3WE9YMHc0bHZNNHBsOTRJ?=
 =?utf-8?B?MVpmS3UybDlOdGpVckNIQkVKZlJUcUl1Z2ljdm11MGlPN1ZoREZhemRPWVdO?=
 =?utf-8?B?RmZNcWRmeCtkdUE4L0lSRVBNN2NGZmw3c0R5bEd3TTNkRTR6R0E3eVQzS3F2?=
 =?utf-8?B?azZIUllEbXRPMzZSWXdqYUxuNE55UkNHMFBvOEE5RGUrOSsyOW9PYVo0blF1?=
 =?utf-8?B?dFRxbHd6cVZNZWd5SUxhV2dONWt4d1hFVEtHa0NvSWFPNlVsSTFWVmU0eHcv?=
 =?utf-8?B?QS9CZmcyNkxyeldVOHZidjBqVzJxUm9aeHpNUW54MHhtMEJSbnI0NnVOTEhk?=
 =?utf-8?B?V0IvSUwrTTkwTFMrYTAyVnd3S1RpUGgvUU1BSEZBRTlBb3hFclBaeDFZdURE?=
 =?utf-8?B?bXBPS0dSYUhGR3RpdngvQmJ6dUtmMG1rN1dmWS8yN0NXM2dNZHY1aGNaOS9o?=
 =?utf-8?B?Zzd5ZHZnekdkcnhIL2gxcFpXUkIrWUxtQmE0QWZhbFk4MVNyTkNycFJYcTY0?=
 =?utf-8?B?cHRCUklnT0FlU2l3RmlaYXdlSzA3czA4RDdCdHM5NW1abW9YNEtnNkowSHI1?=
 =?utf-8?B?ZUdxdzBXeklQLzdlWHo5WDJoVGtwQVpISHBlSnpkcldhRGNrZGFyWldyT09i?=
 =?utf-8?B?YVdiOExCcXJJUjNvK2VQeVlCZStBSjVYL2lKWVBaejdpR0VreEVnL2RZZHV5?=
 =?utf-8?B?ZGtUYjBLVUsyN0JRSFNMOFhNcnNDUU1aS3IrVkExTVc4U2twdi94SU1KWVNK?=
 =?utf-8?B?RWxpMXpUSnBlTmVqSlRENjZBWXkxVGM4c0p6R0V6SndwQkt5c1plSEp6c05k?=
 =?utf-8?B?a0xnN1JXYlBhLzNwV096emF6aGNuSjBPbUhwZHRTRnQvOXl4clhhaUhqRkkw?=
 =?utf-8?B?a3ZSZ3g5b0toejFzenJLcFM4eCtUT2g3MnBDREx2WFRpVHVkOXJ0d0E4enF0?=
 =?utf-8?B?eGxJc0IrRmMrT3lLVGxhSkgzN2M2RzhGVGUyUmRsZzdGY2dYaUE4MmgrYWZs?=
 =?utf-8?B?eWRBamxGK2RZaEpPcXJOSFZHZlduUm1Xdy9FYzRqdldQSFQvWlVXUVpodENC?=
 =?utf-8?B?Yi9odWswNWo3OEg2TlVzYzVoTU5GZnlERzZsbTZKV0hWSU5yQ0tEanJsVVcr?=
 =?utf-8?Q?KNe68sVNdwV8pJMOauXC707LzGIB2lAW?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB5PR07MB9516.eurprd07.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016); DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWorbm9wanFWQWdYZDlLUE5Gbkx0RUc0dDNmN3NqT3JQN0Z0TVJsa3FpV0RW?=
 =?utf-8?B?VDM2bVdwc2tqb29NU1hYSG1PMk1qMTZFZWZmNnQ2VHJhWnEyTi8zVUNSRnhi?=
 =?utf-8?B?cm55UmZSM3p1REkwVk9SbEt1MTNIZS84ZGNRelJXR1lIYS96azdhMTJqeVph?=
 =?utf-8?B?dmFVYndTSHBvYUk2WTVDU0NXblE2NE9naXE3dW5UeGJuS1cvaWNyNmJGVmZO?=
 =?utf-8?B?OHgxUmNpYXhTMnhKVmRhQ3dWd0M0N2lUS3p0eHdNdlVTeklXc0swSUVPWnJX?=
 =?utf-8?B?Vy9BdEF6QnM4QzBBUDJtL09YdTBrYTFmaWJuZksrQnJ2SDZ3a2RYbXRlVi9J?=
 =?utf-8?B?VWRDZm5Ua3FHSmNJWTZLdmJqa0ZidkxQTlZNbjRiZGVYdnhZUDgvd1Q3emxZ?=
 =?utf-8?B?K0hsQlpkMGI2dW90d1ZiQ0N6QXBBTXhOcFo2REFDRDVLZVFmOGNjd3dMNitx?=
 =?utf-8?B?dVR3YnJRSnNUdWJOUndFYVlidklIMm9qay9LRk9HZEpHRVk1MFhGVmRaVnBl?=
 =?utf-8?B?dE9vcCtVelVMb3hUQ3VXNUwvRUo3U1BrQ1BTMzJOS1ZQQXF4RUdXeDVrb3Br?=
 =?utf-8?B?ZVZJc0NSSm5Pa2wwU0dWVytteXZsenhsNy9IUlh1WWdzU0U3TGpQcFFWZHpH?=
 =?utf-8?B?M1RnZnVIRFhEcmpJSUFIaVAybzEycUh5eTQ1L05sRUl1WDQ0OWJ0RGxORExN?=
 =?utf-8?B?YnRoRGZoRGh2SE93QklkZDVXK0ppS1BsWUZ5Z0RGb2RabjVld0o4aUhNSm1v?=
 =?utf-8?B?bmsxQ2Y0c1BIUmxBU3NWRm1yZUljaEUxR052K3pTeE5MQzdwT0k5NS95SVR6?=
 =?utf-8?B?bzFyUzhyWEorbS9PVHp2enZGMzR5K05wVzgvYk5SRXo0NVpud3FxUkZsQTJR?=
 =?utf-8?B?YTByNUlYZjAyR3RTV3lLMTRCdTE0L3k0bExVd080WnhZUGRVQmcyRDlqbFdw?=
 =?utf-8?B?Q1N2OTRQY01hbU1hb3VlUkZkdWhVdXFVM3dMam9FY3dDMmFDd0VIUEgzM0tY?=
 =?utf-8?B?Y2dPeXFSa2FtLy9iRlUzZWI2MmhEaWd2c2lIRzFlS2RyQUVkVXcxVk0yeHNt?=
 =?utf-8?B?aWVBSStFSTgrdWlHa1lrb2NhVm5qcklMWEdobXdWWHlBMjJZTTZLSUs4K2Q2?=
 =?utf-8?B?WW4zTUhxakc1ZC95dit4RERSTVR6TFVZZCtRMVRLSDBtYzlVTGVzVzFwdEdJ?=
 =?utf-8?B?bk1GZWFMSDdVckt4eHU3dVJTdzBuU1V1ODd0SlRsRzVZV0phT3RxVVAvajFu?=
 =?utf-8?B?dHVVdVI4eG9QdEVwN1JMekwrSFZLbENSWEJEV29UNTRRRUpZeG9GMk5Ha1lr?=
 =?utf-8?B?RGxMRnMzKy9ZeTFMbThra1FlRWV0aG4yRnlWZUNBM2lERVJZY0E3aXBUdWJ3?=
 =?utf-8?B?VUhQUlBVckk5Q21IeGhlQklGZDlQYitkTlVxalc1NUlSby8rVUI2RzZEa1B2?=
 =?utf-8?B?V3N0MWgwTjUvRTJOMU5tSjYrOEhkNnRJMzFLVUpQVHlFQ0tNVW80RTdTTWN1?=
 =?utf-8?B?dXN0b08wMDZjaEVNTWVQUU1OVVZSUTVTZFFWZkthK3orZHdFM2M2aDFpMlVG?=
 =?utf-8?B?aTZZOEtiM1k3WjdxNUJmZTR4V0d3QmlFbVNnRUVsU2dST240QTlrWHNScUdB?=
 =?utf-8?B?WWNzSmpTUDc3T09oSTBncDYxUnBGc1ltSE5sWGwyN0FmcXVURXZXNWUrTmVj?=
 =?utf-8?B?N3NpOFNPUWRtaGdZNFN4aXN6ai85aGFQQ2dKRU55Y1JDdmtnZWs0OHZ5QUJ6?=
 =?utf-8?B?dGtqYVNkSWYxRU5hSmc1VnFDeFpqUUl4U1c2MFJyb2lRM1lJRk1nVjMxN2VV?=
 =?utf-8?B?U1VEQ3psa3ZzUVRjNWVvdW9mejUxWDQzcFZ5OUtzV0RlUXJZeDd3OEV4a1l5?=
 =?utf-8?B?cXdub0pDN2JCeUwyL24zYnNDZ3NDdVlhcWpnZkZITkRzTnNsQk4rVDVKQjl4?=
 =?utf-8?B?akVqSWhPR2g2K2hnV1ZwcHJ5MkhpSkI2bVJuUUg0YjhnMzFLY1hqRjd4Y2NF?=
 =?utf-8?B?a1ZuTG1TVlpxRCtkcUxsa1NvOFFCc3FVbDVqTkFuTEtJMjZSU1AvTC9FY1ps?=
 =?utf-8?B?amRjRlFXS3FURnBYMzZHaXdqbmFZZkcrU0g5K0xHUFdIQUwvTEV6cHVvaEVa?=
 =?utf-8?B?d0ltSjBiYTdxa1JVWEFxRzY1T1ZwazlMWlNCM3hmbzhaajNTMzdmYi92UFVp?=
 =?utf-8?B?cUE9PQ==?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84932c49-044c-4fa0-d7e0-08de2069226a
X-MS-Exchange-CrossTenant-AuthSource: DB5PR07MB9516.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Nov 2025 14:55:05.6431 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zk2HGbV1UrJMsKNMG30GeGsLX65OOxyNhZLM2zUaTtOo1/oo2kGRDDVTeZDnirO5vmwGGfC8Gaa2HaL4JpSQko05pCDJNWCZ3FOHGA5CLrM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR07MB8177
Received-SPF: softfail client-ip=52.101.65.52;
 envelope-from=michael.lawnick@nokia.com;
 helo=DU2PR03CU002.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 10 Nov 2025 11:33:39 -0500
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
From: Michael Lawnick via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Lawnick <michael.lawnick@nokia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpBbSAxMC4xMS4yMDI1IHVtIDA4OjM4IHNjaHJpZWIgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1k
ZXZlbDoKPiBUaGUgZ3J1Yl9zdHJ0b2woKSBjYWxsIGluIGJsc3VraV9pc19kZWZhdWx0X2VudHJ5
KCkgY2FuIHNldCBncnViX2Vycm5vCj4gdG8gR1JVQl9FUlJfQkFEX05VTUJFUiBpZiB0aGUgaW5w
dXQgc3RyaW5nIGNhbm5vdCBiZSBjb252ZXJ0ZWQgaW50byBhbnkKPiB2YWxpZCBkaWdpdHMuCj4g
Cj4gVGhpcyBlcnJubyB2YWx1ZSBpcyBjdXJyZW50bHkgbGVmdCB1bmNsZWFyZWQsIHdoaWNoIGNh
biBsZWFkIHRvCj4gdW5leHBlY3RlZCBiZWhhdmlvciBpbiBzdWJzZXF1ZW50IGxvZ2ljIHRoYXQg
dGVzdHMgdGhlIHJlc3VsdCBvZiBhCj4gZnVuY3Rpb24gYnkgY2hlY2tpbmcgZ3J1Yl9lcnJuby4K
PiAKPiBDbGVhciBncnViX2Vycm5vIGFuZCByZXR1cm4gZmFsc2Ugd2hlbiBHUlVCX0VSUl9CQURf
TlVNQkVSIGlzIHNldCwgYXMKPiB0aGlzIHNwZWNpZmljIGVycm9yIHNob3VsZCBiZSBpZ25vcmVk
IGluIHRoaXMgY29udGV4dC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hh
bmdAc3VzZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDYgKysr
KysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5j
Cj4gaW5kZXggMjFkNzY3ZjA1Li5kZjI1YjZmYmMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2Jsc3VraS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCj4gQEAg
LTE1MTAsNiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSAoY29uc3QgY2hhciAq
ZGVmX2VudHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICplbnRyeSwgaW50Cj4gICAgICByZXR1cm4g
dHJ1ZTsKPiAgCj4gICAgZGVmX2lkeCA9IGdydWJfc3RydG9sIChkZWZfZW50cnksICZkZWZfZW50
cnlfZW5kLCAwKTsKPiArICBpZiAoZ3J1Yl9lcnJubyA9PSBHUlVCX0VSUl9CQURfTlVNQkVSKQo+
ICsgICAgewo+ICsgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKPiArICAgICAgcmV0
dXJuIGZhbHNlOwo+ICsgICAgfQo+ICsKPiAgICBpZiAoKmRlZl9lbnRyeV9lbmQgIT0gJ1wwJyB8
fCBkZWZfaWR4IDwgMCB8fCBkZWZfaWR4ID4gR1JVQl9JTlRfTUFYKQo+ICAgICAgcmV0dXJuIGZh
bHNlOwo+ICAKVGhpcyB3YXkgeW91J2xsIGNsZWFyIGEgcG9zc2libGUgcHJldmlvdXMgR1JVQl9F
UlJfQkFEX05VTUJFUgpTaG91bGRuJ3QgaXQgYmUgdGhpcyB3YXk6CiAgICAgcmV0dXJuIHRydWU7
CgorICBvbGRfZXJyID0gZ3J1Yl9lcnJubzsKKyAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7
CiAgIGRlZl9pZHggPSBncnViX3N0cnRvbCAoZGVmX2VudHJ5LCAmZGVmX2VudHJ5X2VuZCwgMCk7
CisgIGlmIChncnViX2Vycm5vID09IEdSVUJfRVJSX0JBRF9OVU1CRVIpCisgICAgeworICAgICAg
Z3J1Yl9lcnJubyA9IG9sZF9lcnI7CisgICAgICByZXR1cm4gZmFsc2U7CisgICAgfQorICAgIGdy
dWJfZXJybm8gPSBvbGRfZXJyOworCiAgIGlmICgqZGVmX2VudHJ5X2VuZCAhPSAnXDAnIHx8IGRl
Zl9pZHggPCAwIHx8IGRlZl9pZHggPiBHUlVCX0lOVF9NQVgpCiAgICAgcmV0dXJuIGZhbHNlOwoK
Sk1UQwpLUiBNaWNoYWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
