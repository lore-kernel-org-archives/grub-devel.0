Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLnNj-0003eL-NL
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 10:07:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48552)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <e.velu@criteo.com>) id 1mLmrg-00038r-Nc
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:34:48 -0400
Received: from mail-eopbgr70100.outbound.protection.outlook.com
 ([40.107.7.100]:9686 helo=EUR04-HE1-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <e.velu@criteo.com>) id 1mLmrc-0005xA-73
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:34:47 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MOHiYRlOT7DB1K/0M/cp9dUW9VYj9DOxmc3nDqiMVYUJZ6XIdZWfl3kGTTkVgbHtF5c34HgUZBjgcsOHU7J/DtUnjthhEMh8m1o7qYMR8zkAtXCf1mQAkkmFP1MJJyXi4FYrfUNiujFj+Io4gfKsdfCxu4BWYZqb1HUHasB5QnpijjuraX0xAa/tZeS0R7JQT2DI0Pm8Hv/CMyTwUxO4WdAF0dEYDXdEi9BzYi1jvGgIwCxZhHSgItwOt9i2RCOYMnH3xqTWp+PIkFQJyA4WaqlaOTDwa4EaOrL9fjAMMY0OHEEtzWIpT3vB6tdW7ocew9f3eJI0cGuEnk9UpnE9WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=9Ceyc8Ys3uH2fAMCf+NjTJVGNPCKdQcJKSzDy1DmLwA=;
 b=NhzCFSVsLpuKePq2xmRpsD9/c6QMMdVrpPQu6gofmMcDbA0T7e4OBR+23QQHAkqPncHCsr+DOoiJieLbphJT0Z9cwGpw1igNE9dpYUzF2LJyvz3nufhmSqcdxk3WfiQQCCkBZx0EnVRzP7WoXHkKy1xwCE9DMXzgpxVXThCwUn8rCGAyFbaDSGskO37+cTKdnl/f43kK1gYYzQ/6u+rg1BDIjz/kejkv+NzxJ/TyGnK9H5DynvT/LXwDzUtVYB61+a1M0k2+9B/V6Eakg1ASf6H5nHecD2snSEZIJgBGAzvR+H4/zOLITgx7ZIO59NFRgLS8UI0v7BDCc/ZzGmSbfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Ceyc8Ys3uH2fAMCf+NjTJVGNPCKdQcJKSzDy1DmLwA=;
 b=S4zVAoUp4tar3VDzjXy3FSi1C0VZgXx4t6qFmWLg799Rr557fajf2RJEhhG2zMteHOyNfOF5Gm/JMvC8e+jXlem0eTHjIXS7He9DtIU39PzSxDEfYaMyQsl+FyNey4yedEkXv0h6TRp6pDahsQ4luxnEjw78/dYfA9CGKRDzZj0=
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=criteo.com;
Received: from DB9PR04MB8345.eurprd04.prod.outlook.com (2603:10a6:10:246::14)
 by DB6PR0401MB2518.eurprd04.prod.outlook.com (2603:10a6:4:36::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4478.20; Thu, 2 Sep
 2021 13:34:39 +0000
Received: from DB9PR04MB8345.eurprd04.prod.outlook.com
 ([fe80::b1cf:8619:db4a:e15b]) by DB9PR04MB8345.eurprd04.prod.outlook.com
 ([fe80::b1cf:8619:db4a:e15b%2]) with mapi id 15.20.4478.021; Thu, 2 Sep 2021
 13:34:39 +0000
Subject: Re: [PATCH] fs/xfs: Avoid unreadble filesystem if V4 superblock
To: Daniel Kiper <dkiper@net-space.pl>, Erwan Velu <erwanaliasr1@gmail.com>
Cc: Carlos Maiolino <cmaiolino@redhat.com>, grub-devel@gnu.org,
 javierm@redhat.com
References: <CAL2JzuxvRL+P3V9XyPk8zgetF9Soy0E7XeMM2x8RPiLpihLtVQ@mail.gmail.com>
 <20210826132616.dhhiwdowapcolrdr@omega.lan>
 <CAL2JzuzjSN06CmJd_HhF7R5t-CTXo-2XJ0DYEprm=0HiB2hMkA@mail.gmail.com>
 <20210830114850.kemzuknbe4nwzkip@omega.lan>
 <20210901124057.qqmqkjh7k3dkgnsv@tomti.i.net-space.pl>
 <20210902085649.zucibvxhnez2meys@omega.lan>
 <20210902113358.hk4d52v3dowkgwt3@tomti.i.net-space.pl>
 <CAL2Jzux24bc_sxWyQCmXbf7azEvMXXkq51Kghuim5bUs9Kvmqw@mail.gmail.com>
 <20210902124912.ry56gkykav5yd5tf@tomti.i.net-space.pl>
 <CAL2Jzuza18dena0cpwFhAz+OnA-ruwXKOiZZJOMDTV-s52cPAg@mail.gmail.com>
 <20210902133157.wkfxggpnz34p2bx2@tomti.i.net-space.pl>
From: Erwan Velu <e.velu@criteo.com>
Message-ID: <72b2f9c4-ee17-12b0-66f3-2107f9ac7480@criteo.com>
Date: Thu, 2 Sep 2021 15:34:37 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
In-Reply-To: <20210902133157.wkfxggpnz34p2bx2@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-ClientProxiedBy: MR2P264CA0031.FRAP264.PROD.OUTLOOK.COM (2603:10a6:500::19)
 To DB9PR04MB8345.eurprd04.prod.outlook.com
 (2603:10a6:10:246::14)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from [IPv6:2a01:cb00:de8:8800:931d:3968:77b6:44c6]
 (2a01:cb00:de8:8800:931d:3968:77b6:44c6) by
 MR2P264CA0031.FRAP264.PROD.OUTLOOK.COM (2603:10a6:500::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4478.17 via Frontend Transport; Thu, 2 Sep 2021 13:34:38 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 2feee4bf-213f-429c-84d0-08d96e166984
X-MS-TrafficTypeDiagnostic: DB6PR0401MB2518:
X-Microsoft-Antispam-PRVS: <DB6PR0401MB2518650FF793AA44216AE88BF2CE9@DB6PR0401MB2518.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: nDn1IfcZpBAwbFHDgMP4PBWkuSWtLP8BUNsqSlarL4KzWNXBvLl2F2XiRqY4XkusZC5UoKJz5OlMEJGsqCYipRTz6uV9UGOowFE7yjaA5kvFdx4JJSRYy+N19BHGzI0/8Hlz2UE9wSIi3nXFdWz6Rj3ODKAaeIsPob/8Hfxy7L/K8kc+pJT1fgnROXQHHDTdimOOHUR/STxOZXEMLDL01mLZD3s28NC384chPB2ydgRqGeNhuV+9ZY7Ws4HvNDh+YEg7GPGCgND6fANiFtubEcnIJoy4+0D+N4OOXy7jtaCJHOEHIgWysADbm+ULTeFcOc0yibBcuLBLMlO+3QAnVu6gwSpP+tAzWhrISL72xSx7pyH1fbOwwyKmUPq8fzQjxCh689hbC+beaiI2qj7QrPMMNszFNr4Yd//dfhHai3V5fjaHk7iKvE7l7lCrk++NCc3CexZ5O/iqeGz7SWC3JhLX48ACfy/QgP+1ios9TQnIjckPL3iXJxbnzSNA9gfTPseZzZqYtqIno4oG674eHybWya1cvQsQCNvh0xZAO71BfKK4LARXd/OqMusouqRoWT7M45lEjp3kZnQB5NnB4YLyTAHuUBnS16KvEQrj4xg2By4zEDh1oEpYdt1i6KoMHiFKjjPhP12iODXaJzdekKhwPF8HTDhGz5CLKEABn66kNxmjrhfX8cvTrqlOR8OaZEnjoVaqI/0ff9ozzg2Gtr2XHRjxdZQrxAYnjZdvkAU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DB9PR04MB8345.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(396003)(136003)(346002)(366004)(39860400002)(376002)(5660300002)(2906002)(38100700002)(2616005)(8676002)(6486002)(4326008)(52116002)(31686004)(478600001)(66556008)(186003)(66476007)(83380400001)(86362001)(36756003)(110136005)(66946007)(8936002)(31696002)(316002)(4744005)(43740500002)(45980500001);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzBVTVF4QjdhR3BNVVVPVktQRjJrZjFpV2VWRXhaTmlBRysrOUtYSEVSWS9p?=
 =?utf-8?B?VGFFajd6OUthTGljbUJWZFpieUxCNFBtN3JkYlVPNHZrMkcrOXh5M2trKzR3?=
 =?utf-8?B?LzdCTFUrcGFrNVlxMnBPS2FFUjFOY0ROcTVmZUtXNy9SdTBoeG9pUnJ3aHg1?=
 =?utf-8?B?VUV5Mjg3dlZ1NU1zbWR1RG51R0pZRFU2RU1WUndQVHhSY01Bd25lR3hibHN4?=
 =?utf-8?B?aXI3M1c3cjBYVTJiL1Y0TlNheWFQRVZ4eWtrSE5kaUc3VzVpVnIwS3NMV3Q1?=
 =?utf-8?B?RG42SlhjblRVMEQ2REVwNGh2V203d0M3NjdVNUxsSDkzaXNSbnNxOVpWUVFX?=
 =?utf-8?B?MmxvZHFxSnhOL01IWUlNMXNmQUFzMEpaQVlCMHc4OEF2bi9QOEhjZWVmU1pC?=
 =?utf-8?B?Z2dSYnVSdVBlbno0OHJtUWcvYUg5alhrUFdzcEhVclo5QnBQTDN6T094UlJt?=
 =?utf-8?B?R0N2OFA1d2VOUnJCb0pucnh3a0FKTGRyVmJFbm92Um1YRE82WkQveXEzZ2xn?=
 =?utf-8?B?eFlUR01NQ2h5WUNjblJoenphUnlub0R4dUg1M3UvZjB4UWZqZW16M0ZRSll0?=
 =?utf-8?B?eXp5K2ZTZFhpVlEvMVZFTU5STTZwOENOdFhrQjdhVUZhQkV1a3BJa0JUMUt1?=
 =?utf-8?B?Z1pTYkdJWittTXIwWEZ5azJ0SWtBMVkrU3ppWTl1VEk5WVl6OWlCOUlIVy94?=
 =?utf-8?B?eVdzY29NWDlza3FJL0VtekZUSlBKUEhBQUxKWFd4ZVVsamNNRkVSMVI2RU41?=
 =?utf-8?B?SUM3VDN4bGw5WmEwVFNwWmFmck5nV200cnljaWNodDJiOTVDYnAvVU9SQll6?=
 =?utf-8?B?byt5SE9FWlNudkYxNFVaMlpDTlBmY3FzbDJHRy85dEsyYnlNejBjVkh5N2NK?=
 =?utf-8?B?ZlVxeFdrSkxsaCtKVy80aUpLL1dKOWphNGQ2U1hMcDJZVzBEdTh0VWo1US84?=
 =?utf-8?B?TnZJMlpGVm5pZDk3WlRSdWFSeFY2N3VmZ0xiZmNHS0prK0d2UVh1V3ZZNzB6?=
 =?utf-8?B?cm8ybFdkdUsvVElrOTkyNm1uamtnRFFhMm5oNDdsVGlEbU16b3gwWk1uaTM4?=
 =?utf-8?B?b2VBRDJNeXk3NVlPSXEvejBBR0x4bnJkdGgremEzSldiMVFDM2Q5UjdRKzR6?=
 =?utf-8?B?Z05USTJSRVprVkRZRDZjL3dhTThpZ0h3TUVVVXBIUWVPUENVZy9aYndNdXJJ?=
 =?utf-8?B?akVDcWhvbFN0MkRnenBzNGM4M2dlcGxOdEM3dCs4bXBxaG9OZjhUbVVvUElz?=
 =?utf-8?B?SlRORFFlZFhsRGFzZ3BFb00xeUFYSFdEWTFGN2ZtKytUL2xUaVpneGJKUGVk?=
 =?utf-8?B?ZjBKa2dOSU9jR2tJOS90SmQwTmpRY3FkTXpGU1BtVDdXVGsrMG84QlIyekZR?=
 =?utf-8?B?V0hqTGRUcHFSS09IVjB5bldVK2Mwb1NkM0RoeStNOTNtUXVVYWp2UlFJY0dh?=
 =?utf-8?B?NGdOVTRKYkhQVWNOemN3dFBGeTdtVG1FNUhqZ1B1NC9FbjhaR3UzMjY2eUVP?=
 =?utf-8?B?NjAzRTgvaGxONnlXVHJtYmxwamNHSHpkUEVaQ3VybFNob2FkZ0htTkVOVTEz?=
 =?utf-8?B?LzlqN1ZPVlNQWW1lUGZ5aExwN3ljdlY1Vzk3VHh1WWttSmJpV3RBU1RzZTF0?=
 =?utf-8?B?OG9YT0djUDgrZytEM0RGRS9JZy9ZYXRieVluRFd4YXVVSnIyN3BadlBBYnV2?=
 =?utf-8?B?MENyQ0tCSks3dTBZbHZGUzZBbXFIa3B4OWFMcnZOK0dkT2k3UTJaTU96aHlr?=
 =?utf-8?B?MGFadEc3SGNYbjBXRUpaZWJ5dTVxcEVaN2VBRS9hZHY0YUtFZGQ5alowbmIx?=
 =?utf-8?B?Y1MrSkVUajhxMWNFVmJ6UkNKV2Q5aURoRVh5NVZoYUpPdXU2MzZ0QmZYbDNU?=
 =?utf-8?Q?YNyhkpixCDB04?=
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2feee4bf-213f-429c-84d0-08d96e166984
X-MS-Exchange-CrossTenant-AuthSource: DB9PR04MB8345.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Sep 2021 13:34:38.9508 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DVSw+XHfdhCjiMnV8SNDBK2mUtLQw+e8ZGYdMhd+VxVdXKyDl9kLTGCAGoZsVqykm/Hq4wn/B26+SjNVdHU/vQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB6PR0401MB2518
Received-SPF: pass client-ip=40.107.7.100; envelope-from=e.velu@criteo.com;
 helo=EUR04-HE1-obe.outbound.protection.outlook.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-2.225, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 02 Sep 2021 13:34:48 -0000


Le 02/09/2021 à 15:31, Daniel Kiper a écrit :
> Making a release is a big hassle for the project right now. I hope it
> will change in the future but it is what it is. I think distros will
> take this patch immediately. If that helps I can announce here in
> separate thread when patch lands in the git repository.

Yeah, if we can at least point this to distro maintainers that would be 
a great workaround if releasing is too complex.

Thanks,

Erwan


