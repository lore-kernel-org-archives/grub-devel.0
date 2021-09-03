Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mM2m0-0007o8-DA
	for mharc-grub-devel@gnu.org; Fri, 03 Sep 2021 02:34:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39630)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <e.velu@criteo.com>) id 1mM2ly-0007o0-Ep
 for grub-devel@gnu.org; Fri, 03 Sep 2021 02:33:58 -0400
Received: from mail-eopbgr60114.outbound.protection.outlook.com
 ([40.107.6.114]:22653 helo=EUR04-DB3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <e.velu@criteo.com>) id 1mM2lu-00032j-Sv
 for grub-devel@gnu.org; Fri, 03 Sep 2021 02:33:57 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=b4hgnWr2s9KRcIDDQMwwAb3d42XqdooM/ucWfkUG3REPYW0kv1vLyWXIKpbyA0Lj9QbhhEZUbgEjb/+MZk8mVLD/5KO2SFcULKFcl3QIwtctSGQxgZZ1P1vjRySzcNt3KEkg3QvVMs4pR20vHzaTNe+r1TrnHByz90A8XkciyVq9AesXadglp6IegPdzT4hfxZouFuo7NWfiNhDpB7UF+NJn9PJxn5NMGPeCeSW3dhJIXlho+1XdUP0QP+R+19r7UCDi8BucAXxkRrP1iJfll7vDV91rBu5A2GXPpXpnNBr4hoyCPbyqlRZvqGKqZ3YcqrI8FImSwvHyo5p/+YRETA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=RegUn53q10dVZMhDDIJrlOcTvOcZYYU7YSFqETL7Tgg=;
 b=ktsnFmzYdgGBO9mUvPq5Lcol/3hCnsreLivekDVmMx6ywflA1SAX2gAraldyEX4d8sCCkokpjJaLDJdCj79bWZa4LhXeh0iM2J7aBOwZ/zm354Tn2hMIEA8XdY92tcYLsD5w+t9ij31Qecqvz6uYkZPNuvuqbJXs/QeTqFSH0CwkEbRhEyHl26tBaIIxX/Zn4uUolEBmMCRmWMRSvvnhhNkc7klzg54+PpQcT9AZSwIos4W0QWaOgPrB41ZC77nteobPx7Sw5qG9DIi1mDq+3JdGjOSM45416ii3AY+0hfPVixlfASjzgbo4HupEfKH+yL2XXHVrMrvyMOLj7Bxa2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RegUn53q10dVZMhDDIJrlOcTvOcZYYU7YSFqETL7Tgg=;
 b=n3X0g1eP2TyDzvwUd7CsHQ5+LK3nzAm7nFzF8gAhZ39ghEfjR71+mpFZaDop3V2p4wFT4z4ORQuOfxwfnrVF5LSCMG2VHZw9JIxhkeVkP06hUgr7ySuSoBuiYPmsdjpDIhC4dqhn/qUQkCtLwIyKaiXWVBQ/cjqEklueiC7SzII=
Authentication-Results: juniper.net; dkim=none (message not signed)
 header.d=none;juniper.net; dmarc=none action=none header.from=criteo.com;
Received: from AM9PR04MB8340.eurprd04.prod.outlook.com (2603:10a6:20b:3e0::23)
 by AM0PR04MB6947.eurprd04.prod.outlook.com (2603:10a6:208:18d::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4478.19; Fri, 3 Sep
 2021 06:33:51 +0000
Received: from AM9PR04MB8340.eurprd04.prod.outlook.com
 ([fe80::8496:1aec:598a:3ed1]) by AM9PR04MB8340.eurprd04.prod.outlook.com
 ([fe80::8496:1aec:598a:3ed1%9]) with mapi id 15.20.4478.022; Fri, 3 Sep 2021
 06:33:51 +0000
Subject: Re: [PATCH v2] kern/efi: Adding efi-watchdog command
To: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: dkiper@net-space.pl, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 Arthur Mesh <amesh@juniper.net>
References: <20210902165035.1986540-1-e.velu@criteo.com>
 <20210903020920.GA10996@mazu>
From: Erwan Velu <e.velu@criteo.com>
Message-ID: <430b82c2-cda3-07ad-4050-f6f5456027ef@criteo.com>
Date: Fri, 3 Sep 2021 08:33:49 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
In-Reply-To: <20210903020920.GA10996@mazu>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-ClientProxiedBy: PR1PR01CA0006.eurprd01.prod.exchangelabs.com
 (2603:10a6:102::19) To AM9PR04MB8340.eurprd04.prod.outlook.com
 (2603:10a6:20b:3e0::23)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from [IPv6:2a01:cb00:de8:8800:931d:3968:77b6:44c6]
 (2a01:cb00:de8:8800:931d:3968:77b6:44c6) by
 PR1PR01CA0006.eurprd01.prod.exchangelabs.com (2603:10a6:102::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4478.17 via Frontend
 Transport; Fri, 3 Sep 2021 06:33:50 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 61fea4eb-53b9-4edc-c681-08d96ea4cae5
X-MS-TrafficTypeDiagnostic: AM0PR04MB6947:
X-Microsoft-Antispam-PRVS: <AM0PR04MB69476370FC8BC18F7D30229AF2CF9@AM0PR04MB6947.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: r30aE1nEoRA8YmhJ6XI45ZqV/WhDBIFkyphD0kzRz/5Yj0J4JyXbt8noJHo0ZQ/6YUh81PSIiylLnf22bttksLII1/Lr7Iefr2XvJvge5PcrK+gMlknwnX9mEF0GvvEwKXmYTU9h0TbCC8ALdk0WW9MuQIXgisWiH0cob/zbXd6tleTq0apip4jtWnAM37Ys/x9POsNCSQO7gmwOsRJs4mF9UJt0mgdaoV5bfS6O9lqFu092KJ4A/bv9a098b8JYXXaISDMCoZ7TDJ89NzrODsTZrqij6uRNQfh1X+Rh0gKD8gbTPCqrJKjz97cYE3fKtUBswXRKnoZJLPQm/6N3Mn6SmbHvOLt3LlWvlL0OqY8YuRaK1m984yW0M/kPKhnRGJgmZ4xN1OIFT7b9xrnSMmIIKJVdDg3OIb8BzDewk4BwgbKtbcCoWpoALpXoO5yVTTkQOoQvleAGG/z4SBynMJXRiIoKL/4XeofN3y6PheQCSACmSvHbucxuwkr1a07zF42GAeGMNt2mqNYD4BYjoMNk7ig3buMjfbDZODT5Fdxkju8WfN2kU48Q84pbp7CjyiRU9IpXYYIHYJQZA1my5bzVrS7i2i/2makzmzCEhVCxxvBebeqkv1bOqih1FYurPQYMX9MROVpb6PAZ9YvNCWYqKxUExa4keytgrxuDEGt/8zNoX8fr3Jbgm+qxnyfP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM9PR04MB8340.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(396003)(136003)(366004)(39850400004)(376002)(346002)(4326008)(66476007)(316002)(86362001)(66946007)(8936002)(110136005)(36756003)(66556008)(38100700002)(478600001)(8676002)(31686004)(52116002)(5660300002)(2906002)(31696002)(2616005)(6486002)(186003)(43740500002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjJTM2k4cUJieG04UmpablBEcTFnd3Z4RHBBc2N4N2NYOGFWSlIxeENQT2JN?=
 =?utf-8?B?bFFOdXlXMzBDbVhXQXJ2Y3YvMGRiVjhSNzl2eW4xbnR3WnFYdmQrYjJ6bUkw?=
 =?utf-8?B?NmJ0UGQ5NTRpV0NXKzJCZlRuMXpvZnBkY2gwSmpJczk3YzJRSnlnTGV6bVFw?=
 =?utf-8?B?WWNBWDdUa1d4WUtQRFNNVG5YMjhqeFlDbzh1elRIMHVsWFZzODZLM241QjRB?=
 =?utf-8?B?Mmg3bC8wczNSalVUeS90ZGhCUmZuNTl6UU1tOElqZXAxRWpFdWRRaGtKeUcy?=
 =?utf-8?B?c0prdzhGZTVPbWRDSnRCcnNnNGdDU3FoOTlGSFZpbmNMUXVGRTlmSTVQOVgy?=
 =?utf-8?B?eXAvaGFUZU5oZ3JMd0VwZHA2NjNRRGJvbWNMZ3oxLzZscGFZOEx2M0dKWi8w?=
 =?utf-8?B?RXRzcWwrcUhWVlU1WmJ2R2RIUlJtZTdZMjdrZW4wa0d0U2swbDZUeFZQakJl?=
 =?utf-8?B?c3NreGRWMFdzeHVoT2dCSmFyZGszRFNjQTF4c0hJRCtyTlhadHZrL1Q5TWE4?=
 =?utf-8?B?WEhFMkZKQnlnRnNjK2t2Y1lZVnc2M3lHTWpTQktiQVQya2NubkhWMllZckti?=
 =?utf-8?B?VVdoMmUxeldDcWtUMWtnZVZtNE5FcVZESTFKbmZ4cjNHRlYwNUxhTE1zY0Ro?=
 =?utf-8?B?b2k5MFVsN2dZbk9pT1h2RkFUdXc0ZjRMSm96bDdWN09SWXBwWkFzbW1TTU5u?=
 =?utf-8?B?MWRGL1lqQVhKRGdjR25TWDUxYzMrSDRYd3BNbU9EMVRiSUFUMlJHeXVnSjhR?=
 =?utf-8?B?RW1Lbnc5QlJka29wcGFhbEZvZ3NQN1dqaHB4MHFNRlVMdk1ZaDJjYUQ3aU5I?=
 =?utf-8?B?emZISWQ3SlZva0hCeXNUWk5FNEp2ZzlNRlV2UzAxWkdUeGszQWhPQ3dkWVVq?=
 =?utf-8?B?RVpXRWplNS9NVVVLN3J5L3ZaQnFhK1pXVmpObVZTNGtvSnBpT2trODFkdlBm?=
 =?utf-8?B?V245czNTcGRYTkdQTlhoUHRnTXdYMlhncUhSdmNtaG5RYkhoaTgvTHp6MVhn?=
 =?utf-8?B?a3htRXlRbmR0QWR4eHMrQmQ0MlJtY3JSOE9zMlZBemxhQ2xCK3ZzNGI2VlFv?=
 =?utf-8?B?amMvM2dWMEJyT2NidlRPY1k4b2kxZnhEbW9yYTQ3TXAwMU5qSzJVRDYxVkFP?=
 =?utf-8?B?aStyVHdFTThqWjNKa0E4czhjQkU2c2NhRVAvdjBPYUdqZERrcUNuSDAyUXFI?=
 =?utf-8?B?OUJMVHkvWXR1ejRKaDB5SzQzaXhFT3RWUEg5bFRVc0FRbjUyWnplTHUwK0VF?=
 =?utf-8?B?L0lPM2lWY0VlZ3J1ZE0yMEdaVWZWZXc1VmFzMDBSeEpON1RRSDVJODREUWkz?=
 =?utf-8?B?MWFoR1BsOG9hZFB0SUV2YnNpNWU3eDBiS01ISEsrVCtLNUUvOUVTcFFCNHFt?=
 =?utf-8?B?S0lCamNHZjRIWlVLL3prSHd1aVVMbnZOZ0d1UVJDN2dTeXdHS2FLcS9EbGlC?=
 =?utf-8?B?Y1IyS1o3cVVYYWduVDlyNG5UUVZCTkRSeU55SUpmdGVJT1VkcEFmbDN4bFZD?=
 =?utf-8?B?cTBEWnNZZ3ZBV1F3YUV5Wks4WUF1cnloY0YybDVUMGVLY3pvR2VJUUg0UHpH?=
 =?utf-8?B?S1RqbFRaZkRlODMrLy9iZm4yUlRaalRYKzdSSW1hb1B1UDdPRWR4U3BZZWxV?=
 =?utf-8?B?MlNkOGlJZEprdFZxUW45bGVRZURvbkJpek9xbXQwRW5QWDNma2dwVzJ5cTNU?=
 =?utf-8?B?Rm1TY0ZGTFhpeDBvN1BzQnpzeStHTTl2eDViMWxXbFRtSkhZajhtLyswYVpm?=
 =?utf-8?B?MmZZRC84RmJMdDV4YWdKNElZUStZZHlSdUpnWnBVWmkvS3dYRlZ4VFpmWFJi?=
 =?utf-8?B?aUMzL3BOTUpsSzJYd3lHZmh0YTJUc2RsYzRGZnRpYzd1ajVLbTlITmN2emJZ?=
 =?utf-8?Q?HCNZldi1Urv/D?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61fea4eb-53b9-4edc-c681-08d96ea4cae5
X-MS-Exchange-CrossTenant-AuthSource: AM9PR04MB8340.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Sep 2021 06:33:50.8797 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8pEa9kCdyArwhKM18Sd9XPoS0tqBxcgh85Rg+tOrr51jwNnnuXSjg2HUdV67GyHA66gngntIETmVqUF8TJdYXQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6947
Received-SPF: pass client-ip=40.107.6.114; envelope-from=e.velu@criteo.com;
 helo=EUR04-DB3-obe.outbound.protection.outlook.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-2.225, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Sep 2021 06:33:59 -0000

Le 03/09/2021 à 04:09, Michael Chang a écrit :
[...]
> I'd suggest to move this efi-watchdog command registration to
> grub_register_core_commands() in grub-core/kern/corecmd.c as that helps
> us tracing or knowing available commands in grub's rescue mode.
>
> Also it would be great to see the explaination why this command needs to
> be in the core. To my understandng it could be that users may want to
> disarm the watchdog to not interrupt their work in rescue mode during a
> troubleshooting or debug session, but I am not fully clear about the
> purpose.

Hey Michael,

I'm waiting for other reviews and will add your points into a V3.


You are perfectly right on the aim.

To be efficient, the watchdog must be enabled at soon as possible and so

cannot be set into the configuration file as we are far too late and issues

could have already hit GRUB (aka unable to read the filesystem).

So, once the option is set, every-time GRUB will boots the watchdog is 
enabled.


And yes, if you need to perform a debug session, you need being in a 
position to disable it.

That's why we need this commands in the low-level command sets of grub.

I'm not very familiar with GRUB internals, so if the corecmd is a better 
place and other agree on that,

I'll make the move in V3.


Erwan,


