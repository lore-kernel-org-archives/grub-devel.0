Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q3fUn-0007gY-CS
	for mharc-grub-devel@gnu.org; Mon, 29 May 2023 12:13:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kvlasov@virtuozzo.com>)
 id 1q3fUl-0007gO-TQ
 for grub-devel@gnu.org; Mon, 29 May 2023 12:13:19 -0400
Received: from mail-db8eur05on20720.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::720]
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kvlasov@virtuozzo.com>)
 id 1q3fUi-0001vu-OY
 for grub-devel@gnu.org; Mon, 29 May 2023 12:13:19 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=HEH4yBW305arx4+3UOtbZX0n/Ix+3go/otkHNTuj6Nn4KE7ZvU4rcEqRc82fVwOxne10eoHWnValoR5EYwEjq/vF5eJ6dOZIn9iG/118QKGeyFtZJnTPdkiCyPaO/o1jQiYoh7NfcbRfJDFVvHGG0pyZJVDS19dgNXwHQzz6eCeX/MhIn9EFWMoWyMsDIffYiAjH3iL6NGRYLD2XZdmVVBXi9Ih4xNcUESLnULMpUx/Mw9yIC5y2bBijv/0AWWWjpdA0/nvI0A4OFZX28UD2vxNEsHs8XcNTXL/2X9eoX+wt5GiuCz+j5POR3XFLDcIy/002XiC6kyaf0Xvj1kxf8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0QpatLAQSBLMNmNICjw4jfbp3Jw5C+9Ort2+omMDmc0=;
 b=PykRhJ0HdSKe80RHKo6atdwuIlp9WX6+GqUl0Q0A4V5gTm2PIvy0ryFsUTV6GRD/MijK6sRopipoDMzhBjVtMVuqFn5DMrI0QfDwjC8l1xJVQlEiqh9K3Vw3i2G2KxSW2EbkBr16dKKq+UaiT3GcnXYR92W1JfJ0agcVMKVCsm8osLrGcWzLuYS3w7O9GApZPUBg3Zw91b+Bywedkqyp/yrFy5m34K73WYV/5osc0JkimaqrqVLzcDRl4p57tyOwAuSMiBa6tySC8wB1FYlpqbob8GCWDzv/GcLvBzbnQbxRFEwb3LcQ8WxkmiPIdreO3dwUl6X9oTCQgZ3BMSBIOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0QpatLAQSBLMNmNICjw4jfbp3Jw5C+9Ort2+omMDmc0=;
 b=WVMskcnaUZ0rY3EK4uIYPQFtn5VF47dphsdWuoGpNtrQgzl1kGINyvlM7vx8/fpLlBki6ovsU3Lf+SMuj1djSkYzOp544+5KOU20rPHTmgpLYcwRv/CQBAEeJ2avm2PG9CZ1CiQO+gohOko/EjefeObMvl6XDaxNYVkugKG2+FWunP97m2mG4Qr5ySyrYi99hr7D0md6l6QRcTtrFyTUntoZugj8fiAvu/5l4B6wtRRbebKBRlOI8EwgwYABvNeVA2Ll/76EN/wwVBv+0xU5OMWG7XPYA0CBeF74H8OKFEyWv5zSHj96YvdCvgPRgtDTZHnyb7RyZ5vqjqWVP2m7QA==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from DB6PR0802MB2567.eurprd08.prod.outlook.com (2603:10a6:4:96::22)
 by AS1PR08MB7402.eurprd08.prod.outlook.com (2603:10a6:20b:4c6::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6433.22; Mon, 29 May
 2023 16:08:11 +0000
Received: from DB6PR0802MB2567.eurprd08.prod.outlook.com
 ([fe80::b96f:bd7a:ec54:6fd]) by DB6PR0802MB2567.eurprd08.prod.outlook.com
 ([fe80::b96f:bd7a:ec54:6fd%4]) with mapi id 15.20.6433.022; Mon, 29 May 2023
 16:08:11 +0000
Date: Mon, 29 May 2023 19:08:08 +0300
From: Konstantin Vlasov <konstantin.vlasov@virtuozzo.com>
Organization: Virtuozzo
Message-ID: <9810626956.20230529190808@virtuozzo.com>
To: Daniel Kiper <dkiper@net-space.pl>, 
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Fix for grub-switch-to-blscfg
In-Reply-To: <20230525193148.skdgzj7hfxfbjdu2@tomti.i.net-space.pl>
References: <1786154250.20230524235401@virtuozzo.com>
 <20230525193148.skdgzj7hfxfbjdu2@tomti.i.net-space.pl>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ZR0P278CA0163.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:45::10) To DB6PR0802MB2567.eurprd08.prod.outlook.com
 (2603:10a6:4:96::22)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB6PR0802MB2567:EE_|AS1PR08MB7402:EE_
X-MS-Office365-Filtering-Correlation-Id: 20e80c9c-c836-4fbf-961e-08db605ee639
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: HU3NR/A0NoBHoxCePEoujCMPB5BgWpYxw6/hzFoU0CcQxu0zLrOzAli7TLhfhy9B64WqraDgJqglLh0yeGktot94eAISpH1hSVn/IrTcxXQJuCbBsunyavXC6Hory4b3w4ByEbAwlACRU1jysME/RnLx/im63MzNsIhT+FMZcYKb2zoVGSZU12HH38/6h5ptaDLf5te5bqd8M/jFcouRNxJA72Wsn1Mzlza4/RsWFSmczLgIkz6eV8qxxZGG9+/2gmJrft4bPpfngRCsBj6gA6fsBRL2KFPnjZlmkifYqEnCnt82OYbp1o4Tcj7DUEyVzBqsF7ss/MqqddbBA7lTu5P2QI2IbuaffD5JvrntHduP7nyNVU81rhYKkJI1pRLSMMvGd1kl8nr20GSa68x7v1LI964/aFCZ1Z/TMpjhUGkylzYwHomweLeu/iQ5yIa1rWOZI4SjKoe9ffcoqdA9pT0EHh3ewf+wgg8whD9ispHJhd3RjzNj+/rWk/PchUylByGmUijEbDLe7ICsLSvw1nXzNYm08Dw4AmqqckLIzLSHSOUbzRu6ljDvMOyCwjdh
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB6PR0802MB2567.eurprd08.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(366004)(346002)(376002)(136003)(39850400004)(396003)(451199021)(478600001)(110136005)(5660300002)(8676002)(2906002)(8936002)(44832011)(36756003)(66556008)(66946007)(66476007)(316002)(38100700002)(41300700001)(2616005)(186003)(36916002)(6506007)(6512007)(26005)(6486002)(6666004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0owpDX6MgI22LUzVH/HYPk2om4ioa068C6GR0Yncb5urGAIjoVfNj7TGl0cn?=
 =?us-ascii?Q?KT8/Jb6iUyRdykoG2du/yh9W/de0IP0Dk9ZJJIfdjoRE6k4fzQs0xjNVJkHT?=
 =?us-ascii?Q?CjWqSCQ5EtRB6zluGOCSWsoWzRlCh3jAYONCj0Q1zfUXL8H5mZWsN6sOQH/B?=
 =?us-ascii?Q?ZEcKcm+kqDYlxK9/bCw9Do/tkpD1E4cdkBRQw7UG17He40I0ZjgnxtwnpvTi?=
 =?us-ascii?Q?0yMAlUgluagtyeRmM7EfwlSDKLkSzVtu31gy0GOIH3F4RHTNkv4X+vljjww/?=
 =?us-ascii?Q?NKGmjUnsW+bvVMg4DuBvj7nTuBExYRo5I89GQjERAsPnRo0uQ0muqRllKkEO?=
 =?us-ascii?Q?w1a02xfTXEqNyMlNqZN77gFlyXgV9siRPwOtS2NbWHk+M7Zfrij7+QmRZ1hm?=
 =?us-ascii?Q?N6pQnNYJcpcluyN2JuD2RS2tF+4d7jl9VjAPCZ2A9iGBpefH9fakIOUnvzea?=
 =?us-ascii?Q?nTCnsWTi1vhGL96ToIcaC89NTR3pzYnbg+YOftSvkdexJfTXM9HvdFcJ4PLx?=
 =?us-ascii?Q?Gi8E1q4tahrqb9t5zEXR2vm26wLE/NZnrBlNhwNGqN/g+BcIsCiR5Z5XI1bC?=
 =?us-ascii?Q?XbXiY3Z1CmykqP3G72zVtzE1ws7kKGWSxqzbU/C3dr2R49t50GLjPMqAWPwv?=
 =?us-ascii?Q?cyCPI+fcd3BU5un94jhtdZz09WupiyFi29kOdo2xpWm03HvP11gzrYxeWD0Q?=
 =?us-ascii?Q?bmOm91/gA3YpqHVtQPllrSK/g2J5kx7LbQQfzrQnXCIYCtUpfwFLs/RnNEoa?=
 =?us-ascii?Q?SU0RUykqXLa88A1Cl1kVo7RS4gvGVwNF3BoYyVWP4jTpuEFPBH33HGQ8dJHJ?=
 =?us-ascii?Q?MV+8e0F4HDEaY/FzFIl3K1z0f9DURWWEH4IvfoxSe7Kqtaj4hUiwF/dvwMEu?=
 =?us-ascii?Q?jNjQzn7tZtY8n6rL5gGG9ppjyxdJth+hqv7sO0bsUcXAUdmhbFbX5m0z1ees?=
 =?us-ascii?Q?cY0vY8jExeRLjpvK8/3dZVNSDrwYjzg8KeTeZBJYUgPyE6llf9SSDmlMVmjC?=
 =?us-ascii?Q?80tUZcLj2WYrQVW7ID0zwsZPKrQ0G0LXIAyvtAMUcHekZYebsjkDL8rI1dHJ?=
 =?us-ascii?Q?A/CPBusfG4BKK8bD5Sxtw59wGSE7t5qQLQwNYNT5JyWJ0X0kE87M5WKNBMCL?=
 =?us-ascii?Q?fEohoDty0hI2VQErXPvSLv+m+dT+2dKriYs+uh27j7LvHf4C7hLC1b8vOXJG?=
 =?us-ascii?Q?KaFS5a7diTgHnh1ZYKa5yBkN6GYF5l2Znxo+KJ4a3QvRKtRS2hReloAABC4d?=
 =?us-ascii?Q?mOGZwuygNOeQYx5FtJhBRZA1WTil1tv9+HiuF9awYdwe59kCJgcBl8hVy9Lh?=
 =?us-ascii?Q?FKqRAHc2LQ/pZxSgJowIIJC9vQyGHkqiNmy9TZMht7KtHcIwKUafvHWgBEky?=
 =?us-ascii?Q?I8FieeckbzAIJBr3NpRktsZTpwn64nYQSpaa6dm8KI3Qvy7B8WC0cjFmkyqA?=
 =?us-ascii?Q?W1slz1M59ydIMGgdHTjpNgYRTRzNgY+xsDEp1b6Wa1++5A1pdCNR+wOgMqP9?=
 =?us-ascii?Q?Rvib2B/74PWURec5ZEkJqMvP77OPuQvSlsRWJZIX1qP7BQUMrBtWJz+4vJHy?=
 =?us-ascii?Q?lzWl1TzrxYy8yHSxsOorBOqTMH1qqXRvI8dlxV9M?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20e80c9c-c836-4fbf-961e-08db605ee639
X-MS-Exchange-CrossTenant-AuthSource: DB6PR0802MB2567.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 May 2023 16:08:11.2413 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 22h/0PgEoy5Nx3T/+H1AS5xXGb0WoBiCm39J2alJBDf7UUIH32PpH+CsXA5zFMFQ1IrQ+u0m3ET5TiV/Y6hZQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7402
Received-SPF: pass client-ip=2a01:111:f400:7e1a::720;
 envelope-from=kvlasov@virtuozzo.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 29 May 2023 16:13:20 -0000

Hi, Daniel.

>> We've discovered that there are some inconsistencies in the
>> grub-switch-to-blscfg tool, that lead to generating invalid BLS configs, when
>> /boot is not a separate partition.
>>
>> The attached patch fixes it.
>>
>>
>> P. S. There is also a secondary issue, which this patch also fixes: the broken
>> "options" line generated by mkbls(). But it's automatically replaced with the
>> correct one by the subsequent call to "grub2-mkconfig" in the main code, so it's
>> more for the purity of the code, rather than out of practical necessity.

> Thanks for the patch. Sadly the BLS support is not in the GRUB upstream
> yet. So, simply it will not apply. I suggest sending the patch to the
> GRUB maintainers of distro which you are using.

Oh, sorry, I didn't realize it could be a custom addition, and didn't check with 
the actual upstream repository. Indeed, it's added by a separate patch in the 
RHEL package version which I was using.

I'll be more thorough next time.


-- 
Best regards,
 Konstantin                          mailto:konstantin.vlasov@virtuozzo.com


