Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61419D2E9DA
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 11:17:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tASPN-0006v5-Ow; Mon, 11 Nov 2024 06:16:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rasmus.villemoes@prevas.dk>)
 id 1tASPJ-0006ul-TL
 for grub-devel@gnu.org; Mon, 11 Nov 2024 06:16:35 -0500
Received: from mail-vi1eur05on2083.outbound.protection.outlook.com
 ([40.107.21.83] helo=EUR05-VI1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rasmus.villemoes@prevas.dk>)
 id 1tASPH-0002Zh-Jj
 for grub-devel@gnu.org; Mon, 11 Nov 2024 06:16:33 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hhnlwy5Kakq8nEjxPdhKjSeQhz345rKba08ebjUrtuVq/5pNF2+VIk9a+flhX+LCsxPvai0gzmuTu8LBHUeSVtHOvl+cH3C30sv5+JysuDX7V86xTHHkLKSIMezecMom/olL9woUMD0jFgyEsQPuayw5AUAfs4+z3knq+lYJl+58yHmRmrGHpIUfugZWgvqk4EP0vt/Hb1DwLons7IP/zaBPj5PENnjrSFTqxuhQS6V4UkUXwzKWIgYd0zialSF4lkdTq/Wbg01inoRAd6FfjoHZLKiSDcsq66AbiC/eRUb9CuE3PFD3oQ5dvbonsc++iAx9NUWFiQex/OuZ1plLSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dFo95bHD0vh+0IT8ouh98jJsq/A4d6rtb0x35wL18bc=;
 b=oOE4vTxCu60+wP1n0nIy6RMHGAwO7omfqv8FfcWCcy+riHkc3P+wOfGL+zAGms3faFhpqIZ7YC6WesySFIWtofmjfo2MMV23J+geQG/RnjQErfjrUMnWnennK0lCMGAvPW9rpCIsZFsfc2FLIdiddbmH7p8SssJUR+s8qU37tIJP8mB+0D0V9fZHwacttR6ntVfzo1gOnFC9JFF3dcoxsGjIbDd+jrTqgbrZU8OmI8bXEJGxD/4hShO3QuBYWEijpVC+kE2L5TkANdyk5OP1acyPFL3e2cvpRc839vAjnjlLRl++jFXnB6s53bNbZcJ3Y9rL67Uu/wJ7lDr5OlTW7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=prevas.dk; dmarc=pass action=none header.from=prevas.dk;
 dkim=pass header.d=prevas.dk; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prevas.dk; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dFo95bHD0vh+0IT8ouh98jJsq/A4d6rtb0x35wL18bc=;
 b=b6f+oYR5WINLElh2cKYvsGItpRcL6jl8wCAvpqjQKVFHr+bwXomFkc2MznF0W2eZB0r6rb9JYWbkhBciY7i+icMW8TLy6vOKlSTi8PsoX6iAfCMszGZ88QaqaprGuw7ssl+FgGWWEikrNKia4V4zS9nRC1+p8d0CZOtsmiGNfeQ=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=prevas.dk;
Received: from DB7PR10MB2475.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:41::17)
 by VE1PR10MB3776.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:161::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.8158.15; Mon, 11 Nov
 2024 11:11:20 +0000
Received: from DB7PR10MB2475.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e2c:5309:f792:ded4]) by DB7PR10MB2475.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::7e2c:5309:f792:ded4%5]) with mapi id 15.20.8158.013; Mon, 11 Nov 2024
 11:11:20 +0000
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] kern/fs: honour file->read_hook in
 grub_fs_blocklist_read()
In-Reply-To: <20241015141057.uapfr4qrtsx5gfmw@tomti.i.net-space.pl> (Daniel
 Kiper's message of "Tue, 15 Oct 2024 16:10:57 +0200")
References: <20240829110102.4062070-1-rasmus.villemoes@prevas.dk>
 <CAEaD8JPg4DK9h=s6O6NTMLQB-zG3Ahu-LMXt340V+n58t84nrA@mail.gmail.com>
 <87r08m4ifo.fsf@prevas.dk>
 <20241015141057.uapfr4qrtsx5gfmw@tomti.i.net-space.pl>
Date: Mon, 11 Nov 2024 12:11:27 +0100
Message-ID: <87r07if2jk.fsf@prevas.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-ClientProxiedBy: MM0P280CA0111.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::24) To DB7PR10MB2475.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:41::17)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB7PR10MB2475:EE_|VE1PR10MB3776:EE_
X-MS-Office365-Filtering-Correlation-Id: eaa009b4-73e6-4f45-6e30-08dd02419251
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|1800799024|366016|376014|38350700014; 
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?kqUhO7DmHQKgMCaPkD9JR7SZI//yoDdjAkS0hXrZvrUYhfx+MBKS2XZGMVLv?=
 =?us-ascii?Q?rw4ptqOgEJ8ZOYQNEKVnslvOPQPyXx2Wqvmqn42fdnw5+Xy9uqyM/gqdsC8a?=
 =?us-ascii?Q?i1dW0pv33hK8kdrrWpp8+2/1OsA9cSxVj9JvU2lEjQzD6WlhGOPRi0TN4qtN?=
 =?us-ascii?Q?JH+OSLBw82I3AhnIm15jydqzq+zIdByppOcxZX51c8ns9YlF+p579BTkLe1z?=
 =?us-ascii?Q?0a1WSvRC08oXq2FDCQSx3QiwRcvO3gl7cFcvSfdmBY3RaQtv4JBqsPQB2yW5?=
 =?us-ascii?Q?IdiDwlUHNdY9tRZ7CKMTQ3EHy4L/9jBc7dYGeIV6nei7ac9gf7vFHFmcVbR3?=
 =?us-ascii?Q?hShBfTeWJyhDblIryMY0hK1j8lAbyCbegCcc7swDaiMBUA3LbEy0Hhmah0Ym?=
 =?us-ascii?Q?hxpOtwoWOOCczYFgh3UY44Wk7pwE5+vxaqx902PhUur6YDeO2zJxw3OnPmEd?=
 =?us-ascii?Q?UotyGpQ/SePAKg0paWk2WfTRewvR6skcjQLxzaAz1Q2xPzoN/gtEX/HgY70K?=
 =?us-ascii?Q?gX55J6IWlypT6ygJXSII0qGhrCEei04iQqY+iQKqhIdkr4MYy+Yc0TzaLNHO?=
 =?us-ascii?Q?7ZLSMycyoWHqs/rVzFWPoYaZKDmSsVlat7e5GnelHSsvCO6TrjCBsLq2A7qG?=
 =?us-ascii?Q?2XM5/xiG8q6zmQIXyXskncF0N+7Ao7yBDzlP1iXIOjjy//cRk9/zTuYOciER?=
 =?us-ascii?Q?+tTolAocnQonrtbF4WavLfoXjaAnW0IZ3w86iPstp2HrKD/0mBTZqU8DtKI+?=
 =?us-ascii?Q?70gV6JgWzQo1eKz361ElPycDtT+S7PLHI5F2SqV31BevfWd5mp4+t3O8gPIu?=
 =?us-ascii?Q?JqXAkzRIqfPeDEfSEPcrJ7Y9q3ALKetczipWRWlQyy87Dk0JErNkuwXBWAAQ?=
 =?us-ascii?Q?sSywu61olnROx+ajjfcZ1MikLgk+eMO8+q2HYV8M8umq7qvU+AtZEfsrZkWw?=
 =?us-ascii?Q?qpS5pDe+5q+9uyA+AwFy7lh6u0dhgP+0rXzWXfgdKVuYXTwaGFlY1Gn1emi6?=
 =?us-ascii?Q?WLu5/HQvugMGfvlhoxoasrK9w5OxkPhcOL2eSwloFpVbV9LDTZrVAog1ko53?=
 =?us-ascii?Q?vRGEBKWm3k2gjQVWtgkRhjnvQuFDhf/HfOf3roxuUjbCfvVZnK9tiXpPrR8K?=
 =?us-ascii?Q?OEf/ulzOjn4Qt9ndOoyjFKYHtm70Ee8RZqDd33vYJ6nI6tUJydGdEzY25S7K?=
 =?us-ascii?Q?8uVDVa3EBtT7c4RYgmCkTldXgKYaCtu+IUPVEECiKbkLmrwYCVpIi4FHQogc?=
 =?us-ascii?Q?SttkuwyiLv9dvUb3j2ADFVFwOdJNmvFrNChqSMJfciChlohKOAilp6OjmBC4?=
 =?us-ascii?Q?YAiVU1q3cfqGgD1a1gTwN/Y3KWGglITty+F2AKJZrbeQpHaqauP99/4L5aPG?=
 =?us-ascii?Q?Kz6wJeg=3D?=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB7PR10MB2475.EURPRD10.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(1800799024)(366016)(376014)(38350700014); DIR:OUT;
 SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?t1duq4Y0vapF2CgjtIf2l7wkUwddXdQpfZFUTJK5XCphf52OYkJL1pM0Kalf?=
 =?us-ascii?Q?9vi272m09VvW17zDgESL/qKMnSBWY9f7E+tn7L0MU/e3z8DRs5DcwXMbNSnl?=
 =?us-ascii?Q?tRdTT+ZmscgoPwEVfyPpDRx790zwaYJQOr/UlyJs0ZAEZBiDEVxevpvGIxuw?=
 =?us-ascii?Q?r9LZyAUi0StMzWxETgyUrKOQ9KLMLRS78nvjXqOpn/vZ3WaUtGrLq7aLCqJo?=
 =?us-ascii?Q?o/ow3sTLqA+Y7D4f0q9CqFO/soePtJqGIBuEkFRSXZ0BM7UpeQfjsJxl+ch1?=
 =?us-ascii?Q?SiXJ03CNuMBdgqI2Q8F32RpKazgTBsrfrpQhBoHMa2y9V5DTnH0MwcVl6ZUN?=
 =?us-ascii?Q?RBySnzFG0TJ+nYsMX5r5JAqfA2UROprylvlZx2zcZWPtcOXOFg9RJDSRReHS?=
 =?us-ascii?Q?Jgs0Hq8CUmg0CaZ274cuGwyERup91ylX0O4WZnB3+aMRGiRfBQQakwOIgnze?=
 =?us-ascii?Q?Mjxdi+EBy7LDBt99d3BidSDyADB7nmfC56EOXN+ixEbe1FbmjxaZ1GBmsZ3z?=
 =?us-ascii?Q?7NmKWclwn3TVTKEATnuWwjOs0bzg52pf+qfZdWTxjHi4RGLnnUr+o3wl5/8d?=
 =?us-ascii?Q?AWMEmhFbab1ZSkt6UORv0aeAonp4FIViKmdy308XAspmGyVFVSlXyU0gFeb4?=
 =?us-ascii?Q?Ux+F6QU7Kw9ahRRpIEqOP5ouahVvdRAO8atSgPMPTrlNBykFVT8N4utDThef?=
 =?us-ascii?Q?vMbOvJZ+Kh+kRZXlY7XHdJ15L5baact19Oxm4GXwODlc1ibdEav9BoxWeq+K?=
 =?us-ascii?Q?+he247q70gCTKg1DTpSPglwpMH3woNu5mMUhl+t/DZjuoqDm9y92nFRiNqJA?=
 =?us-ascii?Q?LfwMCDKNrGvgrT1zUmQY3hB4rXzhchyGIq4JdvmbRH7AiGSbmmqgyi8lKftJ?=
 =?us-ascii?Q?2kL63Zo8HnZ2qWNMm+KODjA87Evqr5THd/CWyZVCM09rrbuYkv3pdgI+Mbbx?=
 =?us-ascii?Q?ZxvlInL03PBelYcPw/AAuENQHlqYwpqy0qz4FWjxhg3ZM3OWjG3uGpwTBPpg?=
 =?us-ascii?Q?S1hNmVUij5yR+Q+qWQk5MSvZu44LHBDGSbMSFIAarUo6FO6VvG2ruhnQNT4x?=
 =?us-ascii?Q?encsDJJfZEf79JxELHGiIUFHnnhN5QmxuNrwPPlEJB1+Ufkwk/aDpXikDw3S?=
 =?us-ascii?Q?/UH6vh14KV9J9USKCyKrrVwMZnVHG4Ee1riINIGWv3u57WvSx1BQlrmaLJcS?=
 =?us-ascii?Q?SbiLfhq1Opc/mVS/wddZP/P2qKXhEf1nIzm3Rs9JCr3XUSE6WpzcL1HCc8WJ?=
 =?us-ascii?Q?o7f5gxCRvmr/YksdgkUwCdLG/jNXOHTKZ3vGj6B9+/bDvNZEWmZXbh2Q5Ei+?=
 =?us-ascii?Q?BGBBZgTDcVt0+12vZNRo/18TVLNShIhh8Ta6i+I43KfnfsWvZWBxtvrJq+KA?=
 =?us-ascii?Q?JJ6hj+FSFa300YEDvkRJ2biNjpV5Fwrc00bonuhSuRTQqCLJKV/RMLdKvJSi?=
 =?us-ascii?Q?qIuxls8i0m+e+/CuIYtxuWNPm3R1D5zuDh643yHMSA1iZhhbV1n9WmoMziYA?=
 =?us-ascii?Q?zlC2b6MdjkWUB/6U/HcN7mXi5UB42gwadgT5GK/Yw4FUiKEx/J5Sb8FCzzvt?=
 =?us-ascii?Q?riyhlDFF6DVxmbHIjufTnlbE9cLm3EP4rNRR1o0t+vRUWUn95nJ66A1XzAid?=
 =?us-ascii?Q?ww=3D=3D?=
X-OriginatorOrg: prevas.dk
X-MS-Exchange-CrossTenant-Network-Message-Id: eaa009b4-73e6-4f45-6e30-08dd02419251
X-MS-Exchange-CrossTenant-AuthSource: DB7PR10MB2475.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Nov 2024 11:11:20.8892 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d350cf71-778d-4780-88f5-071a4cb1ed61
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4MwLQigYeQcX8jRPO+6DWG4O+J8kEF5gm0aqEdH1ITM6PPAwFe9R2h7OMPgcwQX4tc3uRRQFOvSPQF50JJf0X5yn3oPKi13eYDZbAWyNdfA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB3776
Received-SPF: pass client-ip=40.107.21.83;
 envelope-from=rasmus.villemoes@prevas.dk;
 helo=EUR05-VI1-obe.outbound.protection.outlook.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.743,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Rasmus Villemoes via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Rasmus Villemoes <ravi@prevas.dk>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMTUgMjAyNCwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPiB3
cm90ZToKCj4gT24gRnJpLCBPY3QgMTEsIDIwMjQgYXQgMDg6MTI6NTlQTSArMDIwMCwgUmFzbXVz
IFZpbGxlbW9lcyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPj4gIlZsYWRpbWlyICdwaGNvZGVyJyBT
ZXJiaW5lbmtvIiA8cGhjb2RlckBnbWFpbC5jb20+IHdyaXRlczoKPj4KPj4gPiBSZXZpZXdlZC1i
eTogcGhjb2RlckBnbWFpbC5jb20KPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgo+Cj4+IFRoYW5rcy4gQ2FuIHRoaXMgYmUgcGlja2VkIHVwLCBw
bGVhc2U/Cj4KPiBJIHdpbGwgdGFrZSBpdCB0b2dldGhlciB3aXRoIG90aGVyIHBhdGNoZXMgaW4g
bmV4dCByb3VuZC4uLgo+CgpTb3JyeSBmb3IgbmFnZ2luZyB5b3UsIGJ1dCB0aGlzIHNlZW1zIHRv
IGhhdmUgZmFsbGVuIHRocm91Z2ggdGhlIGNyYWNrcy4KClJhc211cwoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
