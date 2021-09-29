Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVi0Y-0005AG-E8
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2021 18:24:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45810)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mVi0W-000571-Hn
 for grub-devel@gnu.org; Wed, 29 Sep 2021 18:24:56 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:37945)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mVi0U-0005hR-AM
 for grub-devel@gnu.org; Wed, 29 Sep 2021 18:24:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1632954291;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cM7JtoQgg06eTnyrTuYaYFHKD6XK1iSACPDGInyWg9Y=;
 b=b+zW/Gf9qZ4SRiM0+bAohgFKUWXPtuFJ9V5p7UKi0cGfnYtqUxMiU4qoHPxbbwO3oeYZTP
 d2U5UsbucZS4EMbDHiJE3j/VRaD/RHedytNhFHkhAvPmSX+1guTLyuLVCnSXP9YG3vAVEo
 cAnm2+mAV/3gbkxXOW2Cs0iThLBwo20=
Received: from EUR03-VE1-obe.outbound.protection.outlook.com
 (mail-ve1eur03lp2056.outbound.protection.outlook.com [104.47.9.56]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-25-ZBrAhe0jOeaEN0AAVJ9PFw-1; Thu, 30 Sep 2021 00:24:48 +0200
X-MC-Unique: ZBrAhe0jOeaEN0AAVJ9PFw-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=b0XWMs2sIv8R1LqRO3almKhIkI+WY7/7FmHSZ6EcaNPC3prdbKO6qFb8bgc0qQH8BriMDfxAz/SH/ZPz38/h/xgLnkB3HztVYECk9MmnHxpyV5/NLkHe9bcqNMVqxDM9ZUlClK6yGkHV3cmdqLC/JfVU7lvk3+Mw8WNRrqigV0DE3f9AYCwbpkxAFGRFTKsJGIVYrOkrTSgJN63J2G3vsz3NQjpbXwCH8wdvtj/PxB8Zy2FK0vJF/5HxSs+fX2fBSc+ipIrgY7n+rCI2yQ0bJNJWDliPuME6F4TEQJpcukaQA12NHNrP1LFBq6TVOF6M6YrKqnQ8bdY5ij1NyT5L1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
 bh=cM7JtoQgg06eTnyrTuYaYFHKD6XK1iSACPDGInyWg9Y=;
 b=Ub6x2eYGPK6IqlAKuvcOn4guZt9vbXXLj+6g+edpNJUC2+t4rHL8P4f4Ojb2EuN0oHwm3DIa784gy40QnFpmKCBWf2PGERgRRhs4L62hUAaWfe4CpbkHrVxM4JYX8B/4OyQ0Sq/ZN+nsmGT9vR1u/2nUHUrqpwvrGfVzs/AyhxYb8iL/zyOAie6R6RSTSaP4zrd+IAQoN1YEgFk0CgTPGGN919DQJuf+IqZcpWan4wZ8JYRnDM9osaUdTDPHGjD3cpfQvskRmMi/W0BkGdZY9+gOKHxp6HLiJNNXMr4e01OOUhRtMN/BX9RbAkpkrfbiefwNiwYVviPy7Q3VHXFBwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: csclub.uwaterloo.ca; dkim=none (message not signed)
 header.d=none;csclub.uwaterloo.ca; dmarc=none action=none
 header.from=suse.com;
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com (2603:10a6:20b:105::22)
 by AM6PR04MB4037.eurprd04.prod.outlook.com (2603:10a6:209:49::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4544.15; Wed, 29 Sep
 2021 22:24:46 +0000
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::78e1:ab2a:f283:d097]) by AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::78e1:ab2a:f283:d097%4]) with mapi id 15.20.4566.015; Wed, 29 Sep 2021
 22:24:46 +0000
Message-ID: <9b9583b0-4bf3-f1e7-3f05-6cd1eb23c4a7@suse.com>
Date: Thu, 30 Sep 2021 06:24:36 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.1
Subject: Re: About the code style requirement
Content-Language: en-US
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
 <20210929153823.GQ6676@csclub.uwaterloo.ca>
From: Qu Wenruo <wqu@suse.com>
In-Reply-To: <20210929153823.GQ6676@csclub.uwaterloo.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0191.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::16) To AM7PR04MB6821.eurprd04.prod.outlook.com
 (2603:10a6:20b:105::22)
MIME-Version: 1.0
Received: from [0.0.0.0] (149.28.201.231) by
 SJ0PR03CA0191.namprd03.prod.outlook.com (2603:10b6:a03:2ef::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4566.15 via Frontend
 Transport; Wed, 29 Sep 2021 22:24:44 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 051a8cae-42cf-42ec-864d-08d98397f166
X-MS-TrafficTypeDiagnostic: AM6PR04MB4037:
X-Microsoft-Antispam-PRVS: <AM6PR04MB4037AB6B7F920CA803F9B8E3D6A99@AM6PR04MB4037.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:7219;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: R48BzZPrLV9qqARuAn6uQL1gG41NaXC196if04M9xanoAiJbt1OohxO9ABGYCJTSqwjTFuVgZHFmCBW4Fy8ikDuUtAQa3fbfN0BIuYxZCba+JHY35NvI+SnPAhf2lx0NmJJI8om1V+IB/vWwhz/k0h37HPrHgw4WyMF2WL5YwOhuG4fVoibwtl3ZpQfstmFwaEH+Cx3tjnbKFq4iZ2K2ZhfM/USKllK3r1xfpH8Ynax8nnOrDZ7XuFEzj+lh2LOZ/4SH0sS2qu6QWj38eruyBv9lor1i5Y1DW58OYxzdwXPj41PD7/vchHddK48phNtZnrWafpIS5q+MNeIQeUoR00zJw5ET/uozsGOR18ux4gpegYWb35RnuVRRMR+UbufDWMWauukAjmWwMweJpXZhBS642QT6371e/G0I5n8ClFLjvDOrmncm4qUzx/QuUdxAynSAwYRtWbABKxbcmHY9EljxyvsfzQ1ozeW9RmBfa8ydPPf5iUWzvdXDQrsQZz6yfCYyg7TC+qTawImCfJgouuEiRil9Q5u8Fm4dC3OJ7Gw8lVOeqeoUS8nWR9Me8cz1R8NtkFjB6RNUbYJ1XiwFS/kcconD8wml0xokMSlh5bYNfte1aoGV+FzYDLihoIRAeWz+eMtbztjs2Zln6fdKFRcvUzss0MqROF4U/pGp9qvdgbHZ7rWUYFDU8YxzmE3MOcmXQC3m7PpFDSBZzQ1NM1lF3XifGwxUPblkmYaTltL5E9id0eGPA2GpeSy4c41P
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM7PR04MB6821.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(31696002)(6486002)(26005)(66476007)(66946007)(956004)(16576012)(316002)(8676002)(2616005)(4326008)(110136005)(6666004)(36756003)(6706004)(8936002)(86362001)(508600001)(31686004)(38100700002)(2906002)(53546011)(5660300002)(186003)(66556008)(78286007)(45980500001)(43740500002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFFqS3FHNFhNM29BY2NNQk00TzF4MGJ5Q3VJUjI3VXpUcU9SOHJublB2VlVh?=
 =?utf-8?B?RTZQaUt5UWNGY1YzSklScksrRDVhNWNXRkdmT2Y3REVyRXgxSkJDeVRHQUlp?=
 =?utf-8?B?T3dySEJ0cEk4WVRpZnA0SjhON3ZUSDNNY2UxNU9qQ24wZGNMalpEWE9GMHVX?=
 =?utf-8?B?TjcwVTRVTGVGVEtJVlV0WDZQcnlnbDk0eDBFVEMzMGdBY2dwS2tSdW0zeEhv?=
 =?utf-8?B?UkZSeXpLdlhlNFl3S0diM2VRK1ZCWVl3Z3cvcmRzOTNvQWlNeWtadkxSTGo0?=
 =?utf-8?B?YVB1TVV5bUdudkFjaWNjc2sxYjVuMkdSdElBQkJRbmxJRmJSKzc3L2NxdVdO?=
 =?utf-8?B?UHUrR1dMcG94Q2FIQ01CSjYwaVRORzZzVGFxRkhzc2prc2lvMlA4Nk52bEhV?=
 =?utf-8?B?bk11cmQ2TldpUHYreEhYbWlRTnhUY2RtOEJyc1hTVnJQR3JHUUw5VVNxMDM5?=
 =?utf-8?B?SFM3QlZDM2VGL2xmKzA3Z25tZmQ0ZTN6aHhMbmxsZEx3Z0RDajhqOTBQc2kr?=
 =?utf-8?B?N3JtL21YQkJHTjIzRU4vaWE4eE84cGlKOG1JekhRR2dOYmZRWnZDNWFhbEdM?=
 =?utf-8?B?dTdoWmFkOW14WCs0YTA5TDNBajFxZlNPVWNXNS92ZDQyMkg3SS9zVXQvR2lY?=
 =?utf-8?B?WFhqYzB5amtuTGZkT3JQbU5HUkc3S3FWSUhqSkdCdm9mb2NjODd0RzduR3Np?=
 =?utf-8?B?M05iZ0NOQ3REdnRnQWpKbzdaK0EyZ3JLZzhUZnRlL2laTDFoeDRmc2VxR3pq?=
 =?utf-8?B?cm9tQ1ZXS0NheVd6YlhVVmdqREdaTThVOGhvQlpPR3l4WjNYQ09waHJKVklB?=
 =?utf-8?B?NUhBeUQ1dTRkMnhoTzVZZzh4VHBnTFM4TURaWFlMeVN6cG85d1g1cVQ4L29Y?=
 =?utf-8?B?dittWHU0dG9MUzBhWXROOGZwVFc3N1dhM3ZzUnZ0K1V2Um5UWnB3VEROUFVU?=
 =?utf-8?B?ektybEo5ZnZMaEJld3hFR2FrQTlkMk9DUnk1TWJjWk9DS08zeEVLM0piU0h4?=
 =?utf-8?B?MWlESmlJQWxVZCthUjJOUEFTMzBYMS9hL1ZHWUkwc1pKcHh6NzR5Nks4N0Jm?=
 =?utf-8?B?TzR3dzFMSGFDUzc4bEdsM0F6ZUtpSlU0VXpzWm5McDZRZU5VUGFLQlFtQnMr?=
 =?utf-8?B?K2tXczhyL2hqRjF6VlEvRmYrRzZrOXNyU2FnaTlmWFBzcmpjbGhORFU2M2Rk?=
 =?utf-8?B?djg2QThRNjVQbEZScUU0bUpLQW1nbGZGdEJnZjVzWFVTMnI4TmFUbmVHak5I?=
 =?utf-8?B?aDh3NTV3aUxQd3YycWhYZE55YUdQZ0QxbFpYakE0OEZXYk5Jczl6RWhWQWtG?=
 =?utf-8?B?dm9NK3lZNkVsRS9MS2lNRDAzZWV3SkpVMDZUeGJVR3ZLUm9GZ3JTRldzMmR4?=
 =?utf-8?B?TWVmSVA4enNFWHhFL0thZjVuS003R3kyMVIvOElVMzFicC92L2pnQnM4eDhz?=
 =?utf-8?B?ZFdZdHdSY09IUGhmd0NjSzViNnVLUXpRbU9zb3h1RE5JMkU0dlVibytUZTlQ?=
 =?utf-8?B?T1VyRXoxZlVyVy9HVE8rNVpDZnAraFg3QTBhMTFHTWNVbGNhS3RyTE00ZEk1?=
 =?utf-8?B?Vi83SU1XcEhvMFltUVNPcG1DQXpuS1hNRngzaGVZV2JSN2NmcnBVcjFnYytV?=
 =?utf-8?B?RXVqMGZINXBBWTZtRHgvRUMwWTF1bTdoTUhaNHpMUlhjWURtaFZDSm9FWUhx?=
 =?utf-8?B?RkYxQWZZa3ZEWTNNblRhOEdyYnhkeHpEYlV1QnJ5Mi9JcGJWa2orRXlMbTFp?=
 =?utf-8?Q?+TNUmXlK+LWO6GdQptDzoZAzD8dImW8/xFEks43?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 051a8cae-42cf-42ec-864d-08d98397f166
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6821.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Sep 2021 22:24:46.5582 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ki0Xr06D8WIdTaqD/2aDqJDJGE9ZihvIyY4na5CcKlgLCr8fFi04Poy+mggeEOX2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR04MB4037
Received-SPF: pass client-ip=194.104.109.102; envelope-from=wqu@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -57
X-Spam_score: -5.8
X-Spam_bar: -----
X-Spam_report: (-5.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-3.03, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 29 Sep 2021 22:24:56 -0000



On 2021/9/29 23:38, Lennart Sorensen wrote:
> On Wed, Sep 29, 2021 at 03:04:59PM +0800, Qu Wenruo via Grub-devel wrote:
>> Oh, didn't know there would be license problem.
> 
> There often is. :)
> 
>> Then it would be complex.
>>
>> Quite some code is directly copied from kernel without modification, those
>> should still be GPL-2.0 only.
>>
>> For code already cross-ported to U-boot, it's GPL-2.0+, I guess it would be
>> OK there.
>>
>> But from what I see in btrfs-progs, most of them is still GPL 2.0.
>>
>> I guess during the cross-port to U-boot, I have already broken the GPL 2.0
>> requirement...
>>
>> Any advice on this problem?
> 
> Does libbtrfsutils provide what you need?  It appears to be LGPLv2.1+.
> 

Unfortunately no.

BTW, U-boot is GPL v2.0+, would it be possible to cross port from U-boot?

For the worst case I can craft a new interface from scratch, as GRUB 
doesn't seem to need any write operation for the fs, thus quite some 
code can be truncated and all transaction related functionality can be 
removed.

Thanks,
Qu


