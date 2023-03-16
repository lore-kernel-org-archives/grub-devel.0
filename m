Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pclSF-0003cS-TC
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2023 07:07:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pclSA-0003aF-MC
 for grub-devel@gnu.org; Thu, 16 Mar 2023 07:07:26 -0400
Received: from mail-db8eur05on2061c.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::61c]
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1pclS8-0000YP-PR
 for grub-devel@gnu.org; Thu, 16 Mar 2023 07:07:26 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TUGEPEVFZKBVUKQH8WUDi6OTEPLltpxzFpZKYW3AoSW9dvz+A//jeom8JUE1Qc70Fkwv84lQ9lS9UBsWjkgYzmcwHABMubCaxxypM0Z63r4TnCC1lIz+nJS9ScquNxoRQGJu2EpPMEq+lcImQImVS6crucVlpECNmGmP+NewADxYTiKvQCXIm3xHsdKKav7B3Mi+q38AyqUfLknzk64rezvezEMmbm2TlvdlNeXeLVeCVHYXbznWGUNABed4FXpOHTWVb6wYO+cOatF0yn1cvyP2lblywJaCcg1qfQJGH5TcGItG9FjqakaSp0zuGTBs6zcz705KiHyPY9aRVeCC/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u/AqEcw/yCFc8ex+RYvP4x5zCjaqSs6r/Ox2mwpzwQQ=;
 b=kWDcM5etUlZLsaRVEu7wE2bzBRcf7SWkMJE+6I5gVc+XpFvwuw7TC6SJQ+vhjhg5+BHIEaMKs/8ByfEjfo4SCizMIhEKdo9LaCzOx0YOVMGNnKQnI1ZQICNEFjSr+0YDOPMREZj/j+uSi/mPD97mGZ5kKQU7ud1JmIv4QDQUcuB+UylnHM6E0RGGWiG9MxcBwujLKX+1Y/b/gtGhf8SFeEeSkPZrRbuKtY9RZULZJe4Fy/F0oNSrxy+VeHnScPpKynB4XpzjW0my1PsvrIanX9+PKZbVfqHz8JhuWwoRG+fHG/Uliv3zhRpSbUkXV7llaBU6OuIan4zsYJeKeyCGeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u/AqEcw/yCFc8ex+RYvP4x5zCjaqSs6r/Ox2mwpzwQQ=;
 b=wQYhqjRsdQsHxbf+TQmuS9sVAg7ZSIrVkQ/eEYpXfkcy+4iJKpZyR3KSnTpLoTp5RcNnvTc6oHdw0s/fY6db6ovBIH+QM3QPYYBWR6z4IyZh28Cr7iQKI+ZNq4+qzzcH3i+XXiaowEo9InKw4lIm3tNMcuesgKHZ3rdek+J2aSFlh222DopMrX4zE8sHWhXf/Nyr3C5yoHCyybQpi7yzrWnqnj4a3OBxIVzH5nCHyPCvSCjA2qKVRa3RUwr1ODfGmdH3r6W63F1ZVtb53eBBXzSUe8hgK7dZug4Cu7/8gN2roCRzc9v6K4GznQvEkQ+lf65rDDND8lV3L6PCC06flQ==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by AM8PR04MB7202.eurprd04.prod.outlook.com (2603:10a6:20b:1da::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.26; Thu, 16 Mar
 2023 11:02:17 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::f24e:f7d1:14f:b945%4]) with mapi id 15.20.6178.031; Thu, 16 Mar 2023
 11:02:17 +0000
Date: Thu, 16 Mar 2023 19:02:12 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Atish Patra <atishp@atishpatra.org>, Fabian Vogt <fvogt@suse.de>,
 glin@suse.com, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: strange grub error on ARM64
Message-ID: <20230316110212.jrkbizi34fyrw7ov@lore>
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
 <3222720.44csPzL39Z@fabians-envy>
 <CAOnJCUK1BNapzrL3J-tRXjei_49HfMoedttMQtSM=fOog+ZNhg@mail.gmail.com>
 <20230307031741.3i5tcmxzeiecxcmj@lore>
 <CAOnJCUJyR=X1t5CA69ucitOne4xgrR56vOdVPw8ttpU_jjEK+w@mail.gmail.com>
 <20230310051540.5tngmy7gu4aa3rjq@lore>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230310051540.5tngmy7gu4aa3rjq@lore>
X-ClientProxiedBy: FR2P281CA0160.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::9) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PR04MB9081:EE_|AM8PR04MB7202:EE_
X-MS-Office365-Filtering-Correlation-Id: 30e7bed4-e0d3-4c46-db44-08db260de7bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: MYOGisZvRqRrDLHY+B17i+ylgARYOZ1NFup192s/WEyf3ZqwOFVHJMp1Kkf5XjT2G2kWekaWawHRAgGsNbV0y+T8qXcH+3KxG4zR9zTnxDM6LjOGEIOvZiMPSvn9tyIs1AOt3nhTEXkzKSPZLcUUE9bPDx0AWd1okvAVhyIDFpLg8tJikFhO8xNS3/4OfxMzLDj6TxQzNpQy3AZtkw3QsPuYher6HsJ9ODGyJ9SpEREiF8dvKaB3Lk7+FYnNjXG8gvkonIx6GkD/3crG7s0+s5S5gR6oeZFe3bArVmM0em2mX1zw6is6FZva76AdNs0mn8DgKQlQlq87VImkNht+wG/LxiiN1YB+4v0sjrYyOdBeDTXcgLN2SyVm/FpFd6Pae3mLAgLsooOnYv7i+4OaIrdpjXQTrY9eXa10mLb9gQkuwj/ZTwNQeyFzmYoKJY6h/qGcvdIboz/F+trbPJgpUNiwh70ckmlDEHvpiuFhly8Hq/hKZffrObwvDtQhakTh1WiYMZSmYzgnC1yzSGVoj51607CLkqWXrf+xmshuaqzjWv4imsNBk2k4VWXPFYCM8DAzMExzQgED8Bkg0C6Rc8WWljU0X6PdeYwgr+XDdVf7sFkcV4E3M0Z5x5IM8e9wWES4e08XEeu+R+0eMqj2XA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(376002)(396003)(366004)(136003)(346002)(39860400002)(451199018)(33716001)(83380400001)(86362001)(38100700002)(478600001)(8936002)(4326008)(5660300002)(2906002)(6486002)(66556008)(8676002)(6916009)(66476007)(41300700001)(316002)(54906003)(186003)(1076003)(6666004)(9686003)(53546011)(6512007)(66946007)(6506007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmNvYUdCak9HcnpWRnZOUUdPaGZqblZsbDAvWHhsUEdlalYrSXIycHlyK09S?=
 =?utf-8?B?MTlFelZKdjE4Ym5hOS9sUXVqSHN4ZURSNkN3WW1rZlQySEUxU0o0c1QvTVAr?=
 =?utf-8?B?VUVPTmllWi9FNkNoZTlGTG0wYUxsK1dUaTZzci9xTVJUUXo3b3RXbWhSYUlk?=
 =?utf-8?B?eGx1NjNFaUZ2bXFtUVMyeEZFM1hYTzVVcnc1U0FwQk9sRUtPdHRrM1NlNUt0?=
 =?utf-8?B?K2ZzYktXSTkydFRWT3VKUHhoZ1hHbGIyK0c5ZmsxK3NMeUhvVXRZZDU5TDQv?=
 =?utf-8?B?WXJFVlVEZFo4cGJMeTVvSktkS2dJYVlFRk9xQ2t5QjBWbGRtZSs4OEcwOUdY?=
 =?utf-8?B?L1pmVC9aWDBURXp2Z2FTdFZOVndncW5kRVpNQmRyV1RQRnkvVDRyck5Rc21v?=
 =?utf-8?B?OFVHR2t6cmUvQ2w4SWUyMzJBa0VveEIyU0R2aWkzN2pQNWIyUGRvamlNakwx?=
 =?utf-8?B?TTY3eGI5U3c5UkhrZWRFM1B5T1JvMDdmUkpLK1hnRFBJMUlURVUrZy9NZXBz?=
 =?utf-8?B?cUlNa1V0U0s3SGxqNHlianlqQ09HMkVzOHVKclpqVzRWRzQ5ZTFNblFnWmlF?=
 =?utf-8?B?UmR3djJhTXJJWEdsODBtKzM2RnRRZnRUZS9IaFpkck93N3pqVkRQMUE1eXpC?=
 =?utf-8?B?cVlTSllxS21Ec3FKZXhCOVk5NVhVVHZuY0VjWUlaMlNXbXdYcjVGOWdjWDNB?=
 =?utf-8?B?V0JYcnlISlo0amdXK25aZ1ptTEpLcWtqN3pxUVJEMEFoSGx4MVpVcHp6YThC?=
 =?utf-8?B?cGpJMklVRDBHMDdtNmVaYVZoK3h3b05pNFpSVHdydzRMbVZZSWNjVnlDK04y?=
 =?utf-8?B?TGk3R0JRUVhYMkR5UmhkS1B3eUd3L1FkTUlBcnkxck8xbzdNeENtQjdYVjlt?=
 =?utf-8?B?ZTYzd2ZxdWR5YzQvRzFLdDNDekpJOXZGa3VRSzBSNUlBanRHM1dEdi9MQWk3?=
 =?utf-8?B?cGs1ZCtCOVFEMm4yQUpKRnNEV1Y3d1REMHY2czdLMEtNSEZTbkpTK0lTVHc2?=
 =?utf-8?B?TlQ3Q2FNUkgzQjB3V0c1MW9DYVM4OVpsWTNTa2dEV0hQZ0h3MGFlQUxkOVZB?=
 =?utf-8?B?cVNTSjAycUlUeVQ1SzRYeFY4UTM1dXUzcUY5UEpoY3o4TzU3cFE5TG9POWNB?=
 =?utf-8?B?dllVNmNVajd5Q2s5TXljeFNjZm80WVR3a2NkUjRKdHF3R0dsWnlVNzloWHdj?=
 =?utf-8?B?VXVoOHdSNHJ1T2hlOEN1M2Nvc3RvemtMWDhaUGtWZjUrOXJMT1gyN281ZEFS?=
 =?utf-8?B?aVdMRlY3RlZSTEZoL1A1dEg4bTJtOXp1V2hjdGZvblh6Y1BTM2lzeEV6ZFVs?=
 =?utf-8?B?N1lONVg2RGp6U3I3bkVIU3NwYzBuSFRXZmZZM2I2ZC95bEtDNDhaRFZpY0x1?=
 =?utf-8?B?REFLbm1mYWcxVUJocEtyb3B5dXQ3dTR3MHhDVUhZKytCWFAwK25pYXhpdmk3?=
 =?utf-8?B?dEhXdFkrbmgrb2I4K2lrOTIvTmgxVFo3MzZLS2pPaGRvS3hmS2QySlUyVm9R?=
 =?utf-8?B?YWF1U3hIWkFsa254NE8vck53VVVHRG9HMUlFdy9PQ3pzZnVIQ1FVOU9JcHhw?=
 =?utf-8?B?ZEViUjlTOTluenF6Nnpqd2ZmVGh3eFNjTlEyTmI3czRPZndDNWVjTnBIUjlU?=
 =?utf-8?B?eVB2bmxGVU9EaUZpUHJYbXR3UnlEMHdjUGZYOTBPTUU0b1BkMElLYU92Zkhi?=
 =?utf-8?B?T2djdDVFKzJQSGYyTVJxUEZaYld3NjlmdWRYTW1IdWdKcEw3UEdtWTZXNEFG?=
 =?utf-8?B?WDRma0dVTUtJYW42UlAzVGp5bWtlUkZCWkcrQ0ZGVzZqem56MWVxeFM5L2Jl?=
 =?utf-8?B?OUp4MlZpYXpTZlJ3bVQwYi9iVTNTa3gyTnkrY2s4cWZScW1rMHh0THhzOXMy?=
 =?utf-8?B?c0hNNndvRzdCWE9SdVpoMGd6Z0tJbEZ5cDNYVjFZK1BGaGdzVVY2QzVEc0kv?=
 =?utf-8?B?OHRrRXZPWmVQSHQrdVZOaGlCdjNyZ3k1KytnUVhsSVVWRm1kUzdkbFBhZzIw?=
 =?utf-8?B?Yzk1Y2hhR1FRNzVuQzJHZTd4TVBZblFnbEl2Z0psNnhPWjRFZm4xUDZYc2w2?=
 =?utf-8?B?QmJrMEJ2aDR4cndSTzlmWno0ME16NHgvc0piWi9yZ3J0aENxblJVbEM2bDQ0?=
 =?utf-8?B?ckQxcmFId2srdTZWUnU1THExdVNGNkJJeUp3RHpqNzF5L0MvUHJkOE80NlRx?=
 =?utf-8?Q?0nVbObyAchYNtMqlyZPTwr57q2fxsOGtna7BdG7LDQof?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30e7bed4-e0d3-4c46-db44-08db260de7bd
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Mar 2023 11:02:17.1216 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yGTJrlx4Z7nhXYsbhBBjEzSZ3ZJK4JwSZS4mLa2i3ZXRPa3ykUUJFcOXXxx2NeLw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7202
Received-SPF: pass client-ip=2a01:111:f400:7e1a::61c;
 envelope-from=MChang@suse.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Thu, 16 Mar 2023 11:07:26 -0000

On Fri, Mar 10, 2023 at 01:15:40PM +0800, Michael Chang via Grub-devel wrote:
> On Thu, Mar 09, 2023 at 02:10:54AM -0800, Atish Patra wrote:
> > On Mon, Mar 6, 2023 at 7:21 PM Michael Chang <mchang@suse.com> wrote:

[snip]

> > I have a small favor to ask. Is it possible for you to test out the
> > changes[1] on the ARM64 platform ?
> 
> Sure. I'll do it next week and come back to you for any result.

It all worked well for me until secure boot was enabled and MOK was used
to verify the kernel image. Here is the error message:

  error: ../../grub-core/loader/efi/linux.c:203:cannot load image.
  Loading Linux 5.14.21-150400.24.46-default ...
  Loading initial ramdisk ...

  Press any key to continue...
  [Security] 3rd party image[0] can be loaded after EndOfDxe: MemoryMapped(0x2,0x75754000,0x77A36200).
  DxeImageVerificationLib: Image is signed but signature is not allowed by DB and SHA256 hash of image is not found in DB/DBX.
  The image doesn't pass verification: MemoryMapped(0x2,0x75754000,0x77A36200)

It is not a problem in the patch itself, but the LoadImage based
approach hardly to work with MOK since the UEFI firmware doesn't
recognize key stores other than the standard KEK and DB of type authvar.

Thanks,
Michael

