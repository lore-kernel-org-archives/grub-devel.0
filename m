Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLnNj-0003e0-EZ
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 10:07:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49444)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <e.velu@criteo.com>) id 1mLinJ-0008SP-Kd
 for grub-devel@gnu.org; Thu, 02 Sep 2021 05:14:01 -0400
Received: from mail-db8eur05on20716.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::716]:32641
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <e.velu@criteo.com>) id 1mLinG-0002gr-S4
 for grub-devel@gnu.org; Thu, 02 Sep 2021 05:14:00 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FOamHv/JIrDiRd0a73Yz+mTlDs1eX/tqNzmirbCBtPCAY5VHYmORMwQ5VH2w3U613HzQ3SDFr63rxEbiemImUuzcW8D8XH95egBOLyDtIwz2q3r9sVtEnrFCbvP9epEpWF5WBC73SyGqbE3theXBdIoYKQj1Kjt+CCrdr3syFmF9iNr6dhbWEnQ0wT+ffOGs0l1nFEMylW+HqPAvuGJYl9+DSATDhvyGtiQ4wsPTEHZfq7RrPaDTmlZvkfz2wdo07mm3urfZDFHhz4jjo/zOV4+h+tzp3fhprLhGkq1o+ybD/LJ3QAo6CWrg2e6mowQ53bRZhE3qdeu8J21lExxEvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lYmfyjPtNU1H5y3QoOgDgC0MuW7hWUDx8PJ8TL+DXbs=;
 b=RAIQ9YgdfxfQgDXaPCRChhx+bzdqAu41CyPpzIOKf75jaN3oe003qhmESuRGGK5kbjBIGXa0d/vs9+j7TcSUE55YpmPFNyWcDTTjUYD+tD4wbDcqUWM83iQmyYAkXVWDJ+RS7z4EdJ+DDrpsbqhi6+pp0YAnUAVUl91CybvgOjArHuctUxAQ4wTvTCAqTswdGCzdx3hiOBcdcylhPgWtCipAx7GiIWDfhr3V0UTki9XqFKcIwwM+bq/yQy2KdUR0oxggcjk6mJXrDRhYawlP/PY58AiMART2onT95iRSb95nyjY9q0QflYoTBBShi6BUboROYIbeaQKiIdkCxtB4fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lYmfyjPtNU1H5y3QoOgDgC0MuW7hWUDx8PJ8TL+DXbs=;
 b=j0f9vmLknWbfVKZ+OoLIbXYDO1jxR7nWXdDEd0dhEp8yZzFn/KDwIuw4r+qmuxdNHVSP7i2njqNebwVRygmmEeGKXU9nrG+XCeFDxiB4/Vx33XB3Fe7tvY9NuGULUxds1S6MRqbCcJi2yXqMZjRo3/lTYeb9PjGMk+1kCWDR4dY=
Authentication-Results: gmail.com; dkim=none (message not signed)
 header.d=none;gmail.com; dmarc=none action=none header.from=criteo.com;
Received: from DB9PR04MB8345.eurprd04.prod.outlook.com (2603:10a6:10:246::14)
 by DB6PR04MB3112.eurprd04.prod.outlook.com (2603:10a6:6:10::28) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4457.24; Thu, 2 Sep
 2021 09:08:49 +0000
Received: from DB9PR04MB8345.eurprd04.prod.outlook.com
 ([fe80::b1cf:8619:db4a:e15b]) by DB9PR04MB8345.eurprd04.prod.outlook.com
 ([fe80::b1cf:8619:db4a:e15b%2]) with mapi id 15.20.4478.021; Thu, 2 Sep 2021
 09:08:48 +0000
Subject: Re: [PATCH] kern/efi: Adding efi-watchdog command
To: Daniel Kiper <dkiper@net-space.pl>, Erwan Velu <erwanaliasr1@gmail.com>
Cc: grub-devel@gnu.org, alexander.burmashev@oracle.com, phcoder@gmail.com
References: <20210830140807.1328406-1-e.velu@criteo.com>
 <20210901162437.m3olfo74edbwxi5g@tomti.i.net-space.pl>
From: Erwan Velu <e.velu@criteo.com>
Message-ID: <2199b508-68e8-f935-0f07-8d9dc14c869c@criteo.com>
Date: Thu, 2 Sep 2021 11:08:47 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
In-Reply-To: <20210901162437.m3olfo74edbwxi5g@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-ClientProxiedBy: PR3P251CA0010.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:102:b5::17) To DB9PR04MB8345.eurprd04.prod.outlook.com
 (2603:10a6:10:246::14)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from [IPv6:2a01:cb00:de8:8800:931d:3968:77b6:44c6]
 (2a01:cb00:de8:8800:931d:3968:77b6:44c6) by
 PR3P251CA0010.EURP251.PROD.OUTLOOK.COM (2603:10a6:102:b5::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4478.17 via Frontend Transport; Thu, 2 Sep 2021 09:08:48 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ffa1088d-f02f-4736-8f84-08d96df14662
X-MS-TrafficTypeDiagnostic: DB6PR04MB3112:
X-Microsoft-Antispam-PRVS: <DB6PR04MB311299C1FE3AF5E2FEB372A2F2CE9@DB6PR04MB3112.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:4303;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Z54frBjpj27UDpY+tc4KD4bAPYBpwNgeFsL4ikmj/8olX0m8KZK+tTz5l+GtSUbSvRtLS3oSrDtgU1lzlnwS9GYWcMBp/+7YNbrmaK00D0qdUZJDkm9cbYGpRKHazCnYKrISpejWCtIvt2ZVI+BEzfC0YvscCK180jWLXgEPWo1Q9bcnXvRgEzO5XSFOJ/5tSJVWVfMQB5GlVGXsy/dfaqEflQZlikvQEThog19asu6gYCgVtu1igXA05RFuARpWUA0YRMHM2SmEldzBt9oe+cXzZrNx8XRcJRwbK24Nb8GNbne9hbFL0yBsCvYPwUxKLy612knFV9qsDKvCsPsIVzS54mJY5LB0kyEerB5eeo7uLAgXWFlxhX/RYiXPkDVzdwX4l/F0zaHv1ZT8qvBJXAQSQV8BeD8MreC2JdiU1p+jzguwxYJe7e4VFIGD65DlIGevi4BEfkOr0i/oGXiyTL09kuVRZU2/ctr57b7DUqqKyhMbbt7pU0KuRgJK6ttzEE+/V5Mxf8bIRwZ5r7FxPkaKQcbpUTqqX32sXKbap+q9CNvI9YQr/DwXEjfpziFAj/r/p457AEiVHuqsX+t5D2iXpRmlQ3WlbqiwirNFL9jChlRPmcL/h9m2cGv6AC9RUG9dJaRKokcUuqVdgw8neeFnw2Mfke8l0z6hRcuxRdteU6yPjzl41T9CgxBrmVioDkX7Pqkl+vjAw+C9jIbSQrixDib0IDeSfyJDiuSQlB8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB9PR04MB8345.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(346002)(366004)(396003)(376002)(136003)(39860400002)(31686004)(8936002)(478600001)(2616005)(38100700002)(52116002)(66946007)(66476007)(66556008)(186003)(31696002)(6486002)(2906002)(4744005)(316002)(86362001)(36756003)(4326008)(110136005)(5660300002)(8676002)(43740500002)(45980500001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXJwRm8vMDdkZXJJVW93YjgyRlJYRVJDY2MrbFVtNFV6YkRDUytWbmM5RW5D?=
 =?utf-8?B?bkVLcndWdFMzV1ExN0s3VHZVTE03a2k4Z1REa3RoUmJTSXhXTzJqc1RjcEZ4?=
 =?utf-8?B?T0llYmhEa3ZNSFl6cENPQkhVUjJJWi9YeUlFRTNGVE84YnhSN1pOOVR0RVdY?=
 =?utf-8?B?TmlSSWdBQzcyWkJ0bkF6NEU4QXlwUC8vUm55SE5ucjFEOW15MDBsLzYzMElO?=
 =?utf-8?B?Rlo2SGF0K0pVcUYxRFlCb1B1TlF1TmxsRys3S3VRN2dRNDc0a29jT1hzVitP?=
 =?utf-8?B?cGFUeVpwditwZ0VqZXVJYlRtNUxqWks4Rmt6MVM4cHBzekplYjRzaWgzc0RG?=
 =?utf-8?B?UWQzek9PYnBnMnhRaTM4dnhuTXZ4NXMwUDRzTDBuQUw1K3hpbm9sN2p3TFBS?=
 =?utf-8?B?L1QzSWU4dVBGNU1icTBzbVRreEcveE13Si9KMSt1NXJYTW9WNS9Lb01BNDN3?=
 =?utf-8?B?K2dwZlY4UTlLNGlyNE54c3NEekVKNnNBOUhxR3dBaFBBVHFMd3UyY2FZeEdh?=
 =?utf-8?B?TlBYeGJwUjZkY01zOEVLeVlSRUJOOVhKTmF0MEpRVFJnTUtCZUV3amFaaVZU?=
 =?utf-8?B?QlIyQnZ6L0pQY1l0Nkg0MjhkMmRzN0VoSnlOdlhvSmFNYjcyUGkwbHZROVdK?=
 =?utf-8?B?S3lNYktsbHV5SnIrS3QzcVRuY3JLM1BRUE9KOG5FYjhjSVN2UWEwa1dIYVNy?=
 =?utf-8?B?VHBpQlZtY21KZmlrQlh0YTQ0akVCaXVWeEtUVHY3MERsbDNiM21US3JsRFJE?=
 =?utf-8?B?aDFWZ29HUnB6VFFjbHRrVjh6cnhNUTZFYnlqVm1kZmM3Z0xxUjVURS9Ia3Ex?=
 =?utf-8?B?QXpqTWR5UE51djlxVEs0SDR2dzlFaG5iK05VeTVYdDdxemt5Qm03ZUZydE9l?=
 =?utf-8?B?djJiTitKcFoycHdJd1QwY1ZZK2JudUN4RStHMmNNLy9BYkVzeXhhRFVpZWo5?=
 =?utf-8?B?aFBZK0lhRm11LzZ5VlluNU1WRzZBYWttQ3BwdFRYbTBEYkZHc1FVdFFlaWlW?=
 =?utf-8?B?V0I5MWh6WWpFMnFHTjREY09WbEdscTdWWVBDM2lQRkVuOTYzb0svcDBZL1ZN?=
 =?utf-8?B?OHpVOTZ5dDNSQXNacTlLamdOS3MzYzZmYUp1R0lSd0VMRFRVcVZ2V0RLT1ox?=
 =?utf-8?B?bXlsQ0lML2ZNKzR0N2QxSkp3TzV3cytHR09ubTl0Y28xSE5FWldtY2hob1lW?=
 =?utf-8?B?VG5EWU1sQ3p3V1dsWE5xc3l0ajFDNVpDYUxkbmJsczBZbUs4ZzUvaU92MTZF?=
 =?utf-8?B?TXl5dWJianNoclBXOXl2LzdXdFMyY2U0aWo3bmJBczN0eXN0S1FMWGQwREFk?=
 =?utf-8?B?TFdXQTZZSWFSaUFVZWV6bjIrdlJ0dzQxTDlHbzMrUkxuLytqQmU5ZVQySWlB?=
 =?utf-8?B?OHU5cFFjL3FEZmxyUDRxTXJGYTMveEJLWFk4ODNkM0gyNnZUSUw4eXBCcVlL?=
 =?utf-8?B?cTVaVDRaV3NSVWNFcEYvNDBiSzdRcHFhckh5VkF2TDhVRGhtNXAyTG04Q1JW?=
 =?utf-8?B?VTN1VUYxenJPQ0dKMmdUZDFuRFRHRXN3WjVEa3RsZnhDNlVmd1ZSU2ppck9F?=
 =?utf-8?B?M1VUSy9QUU9LVDBORGtZa3Awc1k1V0t0SGJMc2RxN0FVYmdMRWJZT0F4NytH?=
 =?utf-8?B?TDJPRzVsZjRFcjdNbW9IV0ltN3E4L2F6L0VjQmVYQ3d0NmVabnk5cURoaGUx?=
 =?utf-8?B?VERvSmtlRm81ZmhONTdzcW5heHBhMUV3azlKbTNTeU82VXNKVFIzRUQ3NmVW?=
 =?utf-8?B?OE80NUpONGtiekxMdnd3V3Y0OEpHLzA2TGEvSHpPTkJQbmlCK1hnc3haTXdU?=
 =?utf-8?B?OVRLaVdFbGpxWEhGK09LKzdCWHlvSUxkaCtUM0FiYXNjM1hIalZDMUFUTWRP?=
 =?utf-8?Q?LhkvoEfhKJeX2?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffa1088d-f02f-4736-8f84-08d96df14662
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8345.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Sep 2021 09:08:48.6788 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DXqqKwO7QHvb+v6EXy/runq7Mq8TWNXSVDg1ukFbD7cC+5lhX7D5u8C1b5iDCgrOe6Sv6gxQJGC5tE+eS7WEmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB6PR04MB3112
Received-SPF: pass client-ip=2a01:111:f400:7e1a::716;
 envelope-from=e.velu@criteo.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-1.029, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 02 Sep 2021 10:07:54 -0400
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
X-List-Received-Date: Thu, 02 Sep 2021 09:14:01 -0000

Le 01/09/2021 à 18:24, Daniel Kiper a écrit :

First of all, thanks for your extensive review, I'll fix all this in a V2.

[...]
> Here you should add Signed-off-by of original author.

Yeah, I was wondering that but the only email I have was from his 
previous company.

I have no idea what email I should use so its useful.


[....]


