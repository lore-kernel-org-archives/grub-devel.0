Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 248C1C3DA5D
	for <grub-devel@archiver.kernel.org>; Thu, 25 Jul 2024 10:24:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sWveE-0003cG-Sg; Thu, 25 Jul 2024 06:24:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <federico.vaga@cern.ch>)
 id 1sWveB-0003bz-G4
 for grub-devel@gnu.org; Thu, 25 Jul 2024 06:24:31 -0400
Received: from
 mail-switzerlandnorthazon11021113.outbound.protection.outlook.com
 ([40.107.167.113] helo=ZRZP278CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <federico.vaga@cern.ch>)
 id 1sWve8-0001Wr-Mk
 for grub-devel@gnu.org; Thu, 25 Jul 2024 06:24:31 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qF2Uv5vNQ2FMGUBBan4TFmOtpLqkiJRDBXn0lReMC/gcg/KWKvfLAZtSMyDF3acRVgdCQVX+moOYEsEEc/C+hy1/gJtIsPKEJ9XVVbZN/T3JMe6CB20YG38o3X5tUAkrzW9ckl9j+KwdOuhAtClu1NH+W51SBNkStpXCdH0elhrCnjc8bbcVcBwgJGXccHqUHgpd0Q6vNMh1yGB4V94ndxJeCMAHBfnrcpqdBgHhbzkOh94Mf3swV+vky3HQgHvTHoVoFrMMCsSjBcz3cSMcjMlxgNujJqB8GKHygg+9LuBxew9l2OytKdZxAnXfS7UGVKxvPgEPJZEkxg6h7K4sBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sDXVXyRdI3y/BpoLarfg2zHCxnK03SNvTwyNvFU6Pa8=;
 b=DxcNQn969OmFh7WRgK33YRVoqykPQLvfHjhZztYcTQvPDQJjUNkG3NuO0yNktylAMd+OmK2V2xKqfCV++q8604wDlwhpduiaB/tVoG7iCcnDpofJQYmhzEyFQIGDxyojhLt4S3nXs7YAIW1Sl1+z82bLIgBLShJ9ACunYJpd+NYMIYYPw/y9tM5TrQFPe1mPW9cXg/+o3XhDmTWTZwlInHPkcBvGGRy02HqGHNKT45s/ksA/twYA+RQfShOF6AeYCTtymYyKGsCvX4n+pifYsXa6NSSVud0nzbApnOoQ4pxV2xQbeJRbwON0XYvv27YaQTe3sT+3fiJpL4cIOWkjMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 51.107.16.99) smtp.rcpttodomain=gnu.org smtp.mailfrom=cern.ch; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=cern.ch; dkim=pass
 (signature was verified) header.d=cern.ch; arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sDXVXyRdI3y/BpoLarfg2zHCxnK03SNvTwyNvFU6Pa8=;
 b=KlyXL6Fe4UQEZNxBSSlalcUjbpEcpt5yTweQZEyIsm3/Bjp5WLQQV+l5fJTSkkAr/aXahaufjO8CePk2j4CYsfjxboVB5EsPSWV+kvNdAsW9e5gUMfYBgj8Njc6LDPBGGoKbDVklfUAK3942veNJtz39ICS/t2/Xmisss4h3EGM=
Received: from DB8PR06CA0022.eurprd06.prod.outlook.com (2603:10a6:10:100::35)
 by ZR0P278MB0821.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:4d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7784.28; Thu, 25 Jul
 2024 10:19:22 +0000
Received: from DB1PEPF000509E6.eurprd03.prod.outlook.com
 (2603:10a6:10:100:cafe::9c) by DB8PR06CA0022.outlook.office365.com
 (2603:10a6:10:100::35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7784.28 via Frontend
 Transport; Thu, 25 Jul 2024 10:19:22 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 51.107.16.99)
 smtp.mailfrom=cern.ch; dkim=pass (signature was verified)
 header.d=cern.ch;dmarc=pass action=none header.from=cern.ch;
Received-SPF: Pass (protection.outlook.com: domain of cern.ch designates
 51.107.16.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=51.107.16.99; helo=mx4.crn.activeguard.cloud; pr=C
Received: from mx4.crn.activeguard.cloud (51.107.16.99) by
 DB1PEPF000509E6.mail.protection.outlook.com (10.167.242.56) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.20.7784.11
 via Frontend Transport; Thu, 25 Jul 2024 10:19:22 +0000
Received: from xguard (ag_core.activeguard.xor [172.18.0.5])
 by mx4.crn.activeguard.cloud (Postfix) with ESMTP id A2CF18148A;
 Thu, 25 Jul 2024 12:19:21 +0200 (CEST)
Received: from ZRAP278CU002.outbound.protection.outlook.com
 (mail-switzerlandnorthazlp17010003.outbound.protection.outlook.com
 [40.93.85.3])
 by mx4.crn.activeguard.cloud (Postfix) with ESMTPS id C82C381486;
 Thu, 25 Jul 2024 12:19:20 +0200 (CEST)
Authentication-Results-Original: auth.opendkim.xorlab.com; dkim=pass (1024-bit
 key; unprotected) header.d=cern.ch
 header.i=@cern.ch header.a=rsa-sha256
 header.s=selector1 header.b=KlyXL6Fe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sDXVXyRdI3y/BpoLarfg2zHCxnK03SNvTwyNvFU6Pa8=;
 b=KlyXL6Fe4UQEZNxBSSlalcUjbpEcpt5yTweQZEyIsm3/Bjp5WLQQV+l5fJTSkkAr/aXahaufjO8CePk2j4CYsfjxboVB5EsPSWV+kvNdAsW9e5gUMfYBgj8Njc6LDPBGGoKbDVklfUAK3942veNJtz39ICS/t2/Xmisss4h3EGM=
Authentication-Results-Original: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cern.ch;
Received: from GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:3b::10)
 by ZRAP278MB0173.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.7784.29; Thu, 25 Jul
 2024 10:19:20 +0000
Received: from GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM
 ([fe80::8b3b:9623:ab83:5c3d]) by GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM
 ([fe80::8b3b:9623:ab83:5c3d%4]) with mapi id 15.20.7784.020; Thu, 25 Jul 2024
 10:19:20 +0000
Date: Thu, 25 Jul 2024 12:19:18 +0200
From: Federico Vaga <federico.vaga@cern.ch>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Oliver Steffen <osteffen@redhat.com>
Subject: Re: Idea / Feedback Request: GRUB Manual - Modules Documentation
 Improvements
Message-ID: <k6wic6pjpdzz5pm4b6ipqtymzf5kbfki3il3exgdylg5r3akyb@5lmwttg4g3cz>
References: <CA+04=DZs3sMVm+0HOBT8GXzi6J=mvX+rkFXi6xRQhejZ4AkgVw@mail.gmail.com>
 <CA+bRGFqkw-bN9YzaRht9=3e5aWc0tRvasEwoZ5mkxXBH4zbZgQ@mail.gmail.com>
 <CA+04=DbLfANpeUfxe_jjO4ZUhp3L+4HeSq=SBQbv+DwWjnG0=A@mail.gmail.com>
Content-Disposition: inline
In-Reply-To: <CA+04=DbLfANpeUfxe_jjO4ZUhp3L+4HeSq=SBQbv+DwWjnG0=A@mail.gmail.com>
X-ClientProxiedBy: FR4P281CA0345.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ea::6) To GVAP278MB0230.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:3b::10)
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GVAP278MB0230:EE_|ZRAP278MB0173:EE_|DB1PEPF000509E6:EE_|ZR0P278MB0821:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e944c1f-89d0-4215-5df6-08dcac934077
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Message-Info-Original: =?utf-8?B?Z0o0TTgwVnE0WEJxMHZna3llUnhRZ0pPSFVhT1p1SDc3dTd5bi91Wms1WnNa?=
 =?utf-8?B?eWZDdk9rS0tlaUlXU2x3NWpaRVhmL3JQSDJFaUc3Nkk1Y2VMb1FmU0EwSHdp?=
 =?utf-8?B?THB5UlNKVC9GUGROejQ4RXNoejBSdFQ4TG5lcXVvcDZ5MlpGRnE2WVA0YXp2?=
 =?utf-8?B?eE1WTDgrUVNzbENxdzR5eTNuUTFrV3RsbEdRYm05M3VPQnJURksvZGFhN1Rl?=
 =?utf-8?B?MFNvdW9LZ25rQmsrUkdRaC9GTWNudVZXS3BUdFZCb3lreloxMk5iVnozcnZQ?=
 =?utf-8?B?N0RXaDdLTXhMRzlFVmZ0MTBTTnJ4ZElxc2NBWk5waWRNRXBEMDZVNlZaL1dD?=
 =?utf-8?B?YWxkQkdsQW1PbjZHSThmRHBhVCt6WHIybkRFano2Q3V6NVY3TXF0eEZvUWl4?=
 =?utf-8?B?aXFUcU1ib2ZZODlXeG9VVFUra2dFajgrTTRGMjhkVDdRd2RmOTBlMFIyQVZ5?=
 =?utf-8?B?dWJET3dyMWJtVjU0dGt3WFBZNndlY0Z3N2p5QVB2cUprWjFNNW5McjNCM1BI?=
 =?utf-8?B?ajZ0U1BucE5ibTZmYnhOS2hCLzZTdE5kWVVhY2RLM0FqNUVQbmxhem9ta1Yz?=
 =?utf-8?B?cDJ0UDlpWjgrczBRT1dwYnNjUmdFaG9WQUt1UDNkbVV3ZVBYTVBwTVMvTVhT?=
 =?utf-8?B?L1RmTjlrVTU4MnpTaHlxL1NZcHBQd0ZrWm9sVGFXbTJaK3BQSVdHN1JDaWtQ?=
 =?utf-8?B?WUFjZkZxMTM2eUhrc29iRWlHNU9pRlZkYjgyejJsMjFMcnhlaXBlRnJKbVE0?=
 =?utf-8?B?N1BCbk50S0dUdnlwd1FRQm5YTnFMLzZld0hrMWt6N1V0aWQyakYvb2dnM3BP?=
 =?utf-8?B?OHh1VnEvMHN4VlhnblFDS3o4L2U3Y3lpWDZNUWdXK25STjJucFRiRTd6R1JR?=
 =?utf-8?B?Lzc5Qm1lVStsNFM0RHlYaEs2eTZ0WWdLQ2tjeU1aT3FPb1JlUjFpU0dSV0lk?=
 =?utf-8?B?WDVBQmVaSUVjeldWTFNkV1p4dmZZZHBxRkxiUElwK3NMQThiN3BGUjdKc1lL?=
 =?utf-8?B?OStyOGd4VFBVVW5VdEFvNStXRFpYRFp1czI4MTVYZzNEM3lVclA3c2dJeDYy?=
 =?utf-8?B?WGZLWkVtQk9HNldRU2NqT2pncGVvMThvVElnUmpkNENCMkpla1lwT01QOVJG?=
 =?utf-8?B?M1NOMTBFTS92UFZjVDZEWjg0b3AzbFRGMUtKdzFSRWszRjV1cXJENEVuM1Qw?=
 =?utf-8?B?MHdaTWo4MW93dFJjSHVkNktpbk40ZGNxRFFRSjY0YkpqQ1ozM0EvZmhKZXpG?=
 =?utf-8?B?QWtCa1NDQmpBZVZzdTlIZWJadGtMV0p1aXVVc1FaRmh4OGMrT0svSzlFZ2V5?=
 =?utf-8?B?bmMzdEwzQTlxanEwSWJTaURIUjRIMWdLODJzeWwyTGVXYXVCM3ZmWERQcUVE?=
 =?utf-8?B?d1NDQURUS2RSOGs5dm5EWW5BT09GQysxN2xsMGJMcThuMGFuZFJHQnVtczhp?=
 =?utf-8?B?c1kwMmVvNjBxOFJVdDdpSkxFZnBpTm9vaDUyWXo1bDQ1TUFiZS9YOG8zeno3?=
 =?utf-8?B?Yy9DemJpQlY1UG1DWjRPckVlSmhFUFVlVGdveXN4SU9FT205WElQbzVnNW5l?=
 =?utf-8?B?U3dCMDJlcmpCclhGRmZLZ09DNjhIZ3gxNThNb2RleXBWNUM4MHdyVnNqcWJ6?=
 =?utf-8?B?dUlxMytQYWpSNUpjSlJyckc3b1AxcUFWaXBxYTI4SURlTlIwTnhtSkhhY2dy?=
 =?utf-8?B?ekdBbXp0MlZoWXdVRWJveXhNM1krL0xkeDJ5N1FBSlJoSmE4WXBCQkI0V1NP?=
 =?utf-8?B?NGdvUTRTVHFHS3oySE1BTGlONnlYcldNRUJwNFd1NGlkdUc5V3JSRHo5MHJ1?=
 =?utf-8?B?WnNpdFd6QXQ2VlpPdFpxUT09?=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZRAP278MB0173
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509E6.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: bccb2712-c3d7-4903-31bc-08dcac933f17
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|35042699022|1800799024|36860700013|82310400026|376014; 
X-Microsoft-Antispam-Message-Info: =?utf-8?B?bjlCS0Mxd2U5MndSTWlkQzRGRWtUeHh4aHZYditHbUw4K2d1d0Z3WGx1ZzZt?=
 =?utf-8?B?SlhzUjA1YTFWNFpjUGxsNzVoRUliUEYwNkx0TkZEdm5ZZktlU1U1RVRiempL?=
 =?utf-8?B?UDQxaWNXOWpTV0JtNHRpZ1VrcGhWSEhnYTdMR2J5VzAyMTd0MGhVN09QYkxq?=
 =?utf-8?B?UXlvVUp2WVZISWs5dTVET2dPcStmeGNBN2NYZWJxbm1nZGpvRDVXNHlPRlFQ?=
 =?utf-8?B?NlZXdHJWdkdkQ1kwZVhoQlo2ZUY5OVYyaXA4cit2SFlqYkQvS2h2bmFuTHI0?=
 =?utf-8?B?S1Y1b3hGMjhuN3BFUHduUUs2U2lvNTRYenI1QXRhY2tkYU9RSDF2Rk1ZN1NQ?=
 =?utf-8?B?dmoxeXNnTlFNdm94VW5VVWJudzkwOTBkTm5sVFFrd2NVaEVBYlF6NnJoYUg1?=
 =?utf-8?B?dEVzdkxqMlZsbjMzYXhITlIrSWtRT251cm93R2ZwZ1E4Rkg2WUMvWkVXcXYz?=
 =?utf-8?B?VlkrUzdDanZWUFRmQUZNSVdPYlUyS0ZtZGJDdndCdFg3S2IzLy9aWE1SelA4?=
 =?utf-8?B?UjhYUGJZbVgyK28xSFhmZmlocWVVazRTcDJtZEM0MWlOZkU3NUsyQWtHT1pz?=
 =?utf-8?B?MzVDMFd4bVhKZkZCQjQ2ZXZCYkt4MGhKOGd0MkFHci9zb0I5OXJhakNrL2Er?=
 =?utf-8?B?WVRNbEN3cjZmM0JLcExuS3VNMWpBZWNkYTA0OGI0ZHlIZEpndFM0RzI3c0lN?=
 =?utf-8?B?Q05lMis4aWYwQzZJdlk2cXlPMjZFWEltNGwrU29Nc2Rsc056SFk2anpRODhT?=
 =?utf-8?B?U05PS2hGWndyVENHYk5UNFpIN2RTejJka0JacTljWm9xZjUvY0cwSDE1cHBk?=
 =?utf-8?B?WG5UVkpiaWU1WHB2VU1sc3JzTHhWTUptNVNCZmhTdjRXaTJRczdFbXpxUWE0?=
 =?utf-8?B?czM0SjZ3WDd0dk5SRmNiS2hBQUhQTFplQkZNKzhRK0JYcEhIQTVyTlpIMFJk?=
 =?utf-8?B?OHBCWGhXVXJkeE9pRitaNGRpSmJoZktUbHZnSkxodSsxL2dwdVNjazh1VHpR?=
 =?utf-8?B?VXNzYTI4S2paR1o4NERvdVNFM212OUxrRjFmV1UxbGJjU25tbENHdlNOYlJi?=
 =?utf-8?B?Ti9NOFN4bTJ4OStjY2NnVTRacEdrNW9sKzlHZ2sydXo4NzJsSG1oRDRXWlBB?=
 =?utf-8?B?Y0hEVU95cHNQK0o4MXB1UTYrZ1ZEbFIzNVpOR2t5VFdidWs2NjMwNE13UDBN?=
 =?utf-8?B?UGQvSGtDNlpHZDB1MTJ1TlprcXlhTTczTUw2Tkp5czluZXc1MnRJSGk4NHEx?=
 =?utf-8?B?Ulo1RjRiY1BzQ3QwV1VDYVJJUTZyZ3Y3NXV2OE1QT24xSUJXSUNoV0ZjZHNX?=
 =?utf-8?B?eDZlSjh0SE1sUkowN1ZXaDVrN3ErcHVEZThBMCtqOFRhdElndDhWTEpqSWxx?=
 =?utf-8?B?WGEzb3NmVXZWS0RicTZkalU1OVJ4bGVtT21ScTdLZE8wcEtwamY3RVU1YVZ6?=
 =?utf-8?B?eFdhZityUHRCMTFuaHdsSTREdGpRc3F3Y3lrTmRWOUhGWjZSNUxMeTlNampC?=
 =?utf-8?B?Mzk2VlA5WDRSRm1PdGVLN3VKOU12YllacXJkenJ4Ynl4bnMyUW9IS001aUZH?=
 =?utf-8?B?eTRxM1QveVlEeTk3ancvNjR0TWF5c1VsVjhJWkxSWFo4MVNOb3hjRFNNY1dt?=
 =?utf-8?B?bUJTbnJlQXI5eE1xYjE3QmV0eC9ZL3psUzVzbUJJK2RIZnNsVlk3NGdpaWxn?=
 =?utf-8?B?UUY0dmxhOEdqM2ZzdlBxMHg2ZVlxQUkyQzJ6eURCYWt2aVQyUXpZL3QyODZ4?=
 =?utf-8?B?Ly9uNWhJRFFXZThId09yUnhuVGRZaGtDZ3BRNnoyc0R6cXcxRnZOY1NxSFo1?=
 =?utf-8?B?ZktVNnB3bitYaGp6bzNnemkzWjJrbkgxQVUwY1VNSVkxaXVyL21FU2x5bjhn?=
 =?utf-8?B?S0pJajJQamNCUUhGZ3pHQytpMTdOVWdiNDhxd2FRTDNCc2NqWHVOUXlVNS9T?=
 =?utf-8?Q?YeCN2kCFz5gxzOSy2T459Z4kWdytEtD0?=
X-Forefront-Antispam-Report: CIP:51.107.16.99; CTRY:CH; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:mx4.crn.activeguard.cloud; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(35042699022)(1800799024)(36860700013)(82310400026)(376014);
 DIR:OUT; SFP:1102; 
X-OriginatorOrg: cern.ch
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Jul 2024 10:19:22.0252 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e944c1f-89d0-4215-5df6-08dcac934077
X-MS-Exchange-CrossTenant-Id: c80d3499-4a40-4a8c-986e-abce017d6b19
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=c80d3499-4a40-4a8c-986e-abce017d6b19; Ip=[51.107.16.99];
 Helo=[mx4.crn.activeguard.cloud]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E6.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR0P278MB0821
Received-SPF: pass client-ip=40.107.167.113;
 envelope-from=federico.vaga@cern.ch;
 helo=ZRZP278CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBKdWwgMjIsIDIwMjQgYXQgMDk6MzE6MjFBTSAtMDUwMCwgQW5kcmV3IEhhbWlsdG9u
IHdyb3RlOgo+VGhhbmsgeW91IGZvciB0aGUgZmVlZGJhY2ssIEkganVzdCB3YW50ZWQgdG8gc2hh
cmUgdGhhdCBJIGFtIHdvcmtpbmcgb24KPnRoaXMgbm93IC0gYnV0IGl0IHdpbGwgdGFrZSBzb21l
IHRpbWUgdG8gd29yayB0aHJvdWdoIGFsbCB0aGUgbW9kdWxlcy4KPgo+Cj5UaGFua3MhCj4tIEFu
ZHJldwo+Cj5PbiBUaHUsIEp1bCAxMSwgMjAyNCBhdCA4OjM04oCvQU0gT2xpdmVyIFN0ZWZmZW4g
PG9zdGVmZmVuQHJlZGhhdC5jb20+IHdyb3RlOgo+Cj4+IFF1b3RpbmcgQW5kcmV3IEhhbWlsdG9u
ICgyMDI0LTA2LTI3IDE4OjMxOjU5KQo+PiA+IEhlbGxvLAo+PiA+Cj4+ID4gSSdtIGludGVyZXN0
ZWQgaW4gaGVscGluZyBleHBhbmQgdGhlIGRvY3VtZW50YXRpb24gaW4gdGhlIEdSVUIgTWFudWFs
Cj4+IChzZWN0aW9uCj4+ID4gMTYpIHJlZ2FyZGluZyBhdmFpbGFibGUgbW9kdWxlcyBhbmQgYSBk
ZXNjcmlwdGlvbiBvZiBlYWNoLiBDdXJyZW50bHkgdGhpcwo+PiA+IHNlY3Rpb24gaXMgbm90ZWQg
YXMgImN1cnJlbnRseSBpbmNvbXBsZXRlIiAtIEknZCBsaWtlIHRvIGV4cGFuZCB1cG9uCj4+IHRo
aXMgYW5kCj4+ID4gcmVtb3ZlIHRoaXMgbm90ZS4KPj4KPj4gSSBsaWtlIGl0ISBXb3VsZCBiZSBu
aWNlIHRvIGhhdmUgYXQgbGVhc3Qgc29tZSBiYXNpYyBkZXNjcmlwdGlvbiBvZiB0aGUKPj4gbW9k
dWxlcy4KClllcyBwbGVhc2UsIHRoYXQgd291bGQgaGVscCBhIGxvdCEKCi0tIApGZWRlcmljbyBW
YWdhIC0gQ0VSTiBCRS1DRU0tRURMCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
