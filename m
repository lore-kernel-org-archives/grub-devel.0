Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYdeb-00004t-0d
	for mharc-grub-devel@gnu.org; Thu, 07 Oct 2021 20:22:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47306)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mYdeZ-0008WQ-Mh
 for grub-devel@gnu.org; Thu, 07 Oct 2021 20:22:23 -0400
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:52201)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wqu@suse.com>) id 1mYdeX-0006DT-FB
 for grub-devel@gnu.org; Thu, 07 Oct 2021 20:22:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1633652538;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PQ/i5zjIJPSeV9eSsq2LjrQ0KaN/avM9KamOb88PZ34=;
 b=TKUaL05d/fBPR7d8BTDD9c4qoxcUKTopttUiFV1+oPsP6WGzu+Pbi7LNxCPfnN5taby9SQ
 LNlYw9Z1UgQD4C/mfUvIn/68Qx6e7V6I1CTVrfSesxe78MrfBWOIr4oMS6dnQskbo1jOW2
 wihW7qoX3KWgqR5PgFa/CP/acw7lSLs=
Received: from EUR03-AM5-obe.outbound.protection.outlook.com
 (mail-am5eur03lp2051.outbound.protection.outlook.com [104.47.8.51]) (Using
 TLS) by relay.mimecast.com with ESMTP id
 de-mta-19-dQRbZPPSOa68D0GTRlDL8A-1; Fri, 08 Oct 2021 02:22:16 +0200
X-MC-Unique: dQRbZPPSOa68D0GTRlDL8A-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Skj3tQtBcONFVZsAiPQRcYHfc44MErbI1OniupQ5CxKoZwvVKrME+35jP8xHwlWEE2hUEyQuXG9YQza9uDA4p4+37AGS9ndj/b4hLvvIGxr0hHdruwNa8oRieuV3AGrFSVXy2/VhpOuIPpvPcyHw+LMfKqWa5WccfgwCJ5/9foEVz7gC6Zj7D+GsaBbmYpNTff5J+MMr6nNlDryRoK91BmodpRXEcy+Ap5/Lsfklrw+uq2qaXq9Xtn+42SesrUrz4mqB1UCzYdoadO72zKHmFAYzLCRtfum4bvwwrz9VpH/j3HevJRdXr143d12U4R5xG8shRMofGNWm9t7UHSUI7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PQ/i5zjIJPSeV9eSsq2LjrQ0KaN/avM9KamOb88PZ34=;
 b=YoAJA+vBkicLLWRGSJWFb8KfA7oJAQt6oaE2ikzkfj8VHhXSa+waw0Vt9tJ0dBUcc+9GYPEAAMhGfLT1Lhd468Lo/Ubcxb8TY6fv9YSXdwu8n39n/wCPxPDv4HTWgO5irQhiLGDokCi32EBQcq0G23siv40mUfOhvGF0K1tiyNhtkO7PmKAG7K1sZin+GRwlhNZ89ot8ebqW50aetDw4UkOafZBaCAnZbcCaEhBSJiWlFZ7DsBeGzj1TDoq46Os6k0KXTW3brgkpE8NNVdwtqvFFCK/AIlNOZGGM7sKWAnu79PE6jT3ryMUgyuqW2ol5raMF4J00/Wld7WyhKqajHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: net-space.pl; dkim=none (message not signed)
 header.d=none;net-space.pl; dmarc=none action=none header.from=suse.com;
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com (2603:10a6:20b:105::22)
 by AM6PR04MB6647.eurprd04.prod.outlook.com (2603:10a6:20b:f2::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4587.18; Fri, 8 Oct
 2021 00:22:15 +0000
Received: from AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::2d84:325b:5918:7a19]) by AM7PR04MB6821.eurprd04.prod.outlook.com
 ([fe80::2d84:325b:5918:7a19%5]) with mapi id 15.20.4587.022; Fri, 8 Oct 2021
 00:22:15 +0000
Message-ID: <60045d08-02eb-6522-3f46-31a45bc2c2e8@suse.com>
Date: Fri, 8 Oct 2021 08:22:05 +0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.1
Content-Language: en-US
To: Daniel Kiper <dkiper@net-space.pl>
Cc: dja@axtens.net, lsorense@csclub.uwaterloo.ca, hch@infradead.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>, grub-devel@gnu.org
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
 <20210929153823.GQ6676@csclub.uwaterloo.ca>
 <9b9583b0-4bf3-f1e7-3f05-6cd1eb23c4a7@suse.com>
 <CAEaD8JNeNV-8frJeA5qCig=SMsT3WOtBySZ1aBL0Vnm+Qa2YYw@mail.gmail.com>
 <be1bdb41-6541-3810-b36b-26231317ddef@suse.com>
 <ef50b770-442c-3f96-73b0-730c6ac5bd04@suse.com>
 <CAEaD8JMhWpVs2LS2PYO5isgsTh3BokGhRNuEK1L15=USNQa-Cw@mail.gmail.com>
 <62ca7c49-7c33-13e8-ddb2-f44248a42a8b@suse.com>
 <20211007135153.oswizoynjygobzjn@tomti.i.net-space.pl>
From: Qu Wenruo <wqu@suse.com>
Subject: Re: About the code style requirement
In-Reply-To: <20211007135153.oswizoynjygobzjn@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR07CA0055.namprd07.prod.outlook.com
 (2603:10b6:a03:60::32) To AM7PR04MB6821.eurprd04.prod.outlook.com
 (2603:10a6:20b:105::22)
MIME-Version: 1.0
Received: from [0.0.0.0] (149.28.201.231) by
 BYAPR07CA0055.namprd07.prod.outlook.com (2603:10b6:a03:60::32) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4587.18 via Frontend Transport; Fri, 8 Oct 2021 00:22:12 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 941bdbd0-a598-47cd-b2a9-08d989f1adee
X-MS-TrafficTypeDiagnostic: AM6PR04MB6647:
X-Microsoft-Antispam-PRVS: <AM6PR04MB66477808773A3D43B4D32C51D6B29@AM6PR04MB6647.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: QMEzHmNdDEwmgiIX0zD163biZ16HQfjsGm+Oy3YMBICgqt96XbxPUAnf4G3BMMpg8OcJb2gmw2m4UbjvEkXQIaCCiWsllXf4UWoIVkWPqDY9tQzshnVjktBjgCPXuwUSc4KuohRruOBFWoZAjTK3a5OhhxRxzfke9NPftyKuMCB/C2vGRlSwC21utmqdgyGixoZqMefDeIK0GQtGAdWr9spWFNMLfh4Qms+WuNRnAFMDJDwlj78ZbWZkExez2nXLFDXff4MfJO32jW/G0U9qoSM/yPfxsX5mHXTpMN6L0MWaL/mMgtTNv7ioHvKTSagNqzG3iJu6CWfZOcTog59jNre1HIR8I5QP/uzncX0jljNIIOICji/TxRT+0OOJ3q5OktpO8uHVMTPHydykJqMJdVka8C6XlLz8/UX2HopLRVG2s4SW+IYMkScbsijkRH2ghhiCn8dAhg6/HVj2m2HuF5uTWDqyS07a27bkD206Ieu6C2kM2spSsJEUBwXo3avsoS+XxjqnRJqOJvnab6BKPr9i+kIQUD6VFqTY5G9getOlG8Vd7Ztj/DpoJzc9wGRlNCnj34YtY99qnZH9IA4L6iYzF6z20QnHGeWyI+FHk8ftvnw+Oc0ac9BVkTDCVFiwCCPOeAhyQsXYFLXzxaGB+3ae6poywefJX/gSCQWS3o6IIhqxCWqq9R3hrOj/9NZmpSP5WrNsOMFd6r/PQrHwR4eyxT5tcua8KBSw+UAHwuUKI3Maqat9Wi0g6A6SRTq9mm7EzvBIyjokNYlCWYBtzPpPVlZggVL7Zj2jUJP3M1xKMQKV9lso7PNU/tb4htUpXvdkYd6V+/NARFOCLGJl+GVufZd27tNYzQTKdWMPMCRWDJEHVLgh7PYHInF5qMIw
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM7PR04MB6821.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(956004)(2616005)(53546011)(6706004)(6916009)(5660300002)(186003)(6666004)(31696002)(508600001)(2906002)(31686004)(83380400001)(966005)(66556008)(66476007)(38100700002)(26005)(8676002)(86362001)(8936002)(6486002)(4326008)(16576012)(316002)(66946007)(36756003)(78286007)(43740500002)(45980500001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cW9JT3E3WXNxM3FMdEZPSFdYQnIxckRDRjMzZDJZUjRQUll4Nm9Uakd3bkdU?=
 =?utf-8?B?S25QUkY0T2lQK0Y5b2xGeXBnMEp1UDRpNmd6V1V4c1VlS2FNKzVoUUdlL2FF?=
 =?utf-8?B?ZWptcU4vRno1cXdZbGtmaXMySG9LRkcwM1ZZY1c2RWRaTzQrTzRMdWM0bWxX?=
 =?utf-8?B?NUZKSWxpWkYzS3hteU95a2VobW9MMFhaNmZHK3ZGQkVxQ2J2OFhqTzFZM2V6?=
 =?utf-8?B?WGp6bVBmVjQxNHkvTVpZdEFXUXplNUJoNjRnRWhaSk50YWd3MlFXOThpK3o1?=
 =?utf-8?B?bFdrSG5LckNXRXFjT2tMbTJDOEpYS20wMklmN3NPL2Q5WnBTUzNaOFhjNTVB?=
 =?utf-8?B?bnIvTUZIZ1p0WWMrZzB1STIxd0g2bGpRV1owSFltRGNBN3d0RnIwOTNzSDJq?=
 =?utf-8?B?eWtOWjRyZWIvUngrdkg0MlltTHloeHpNbFU4SWJWNWhSOWg2RGk5NXFuT2wx?=
 =?utf-8?B?KzlDWm96Z1d4L1NtQkx5cjVpTUt0cHZWSHNjck1DREpvWENUWDEwSEFlc0Vj?=
 =?utf-8?B?aGZxNlp2QU5tVWtOcGZjcDkzT3VRdGZzVmNMZWhNc1dyb0cwUjFXUUE1cFdN?=
 =?utf-8?B?cThSZjVkUWN2eE8vTElxNC9QLzM2Y0ZZemFjNE5oaVpIR1lQanA1YmdacE85?=
 =?utf-8?B?SHkySnIvKzluZ2ZZbUdjNXBpUEJPN3FBdlkzN0kvM1NiTEwvMi8va2JrVnhr?=
 =?utf-8?B?MFQ1SDk0YUg1WGtDMmhxR1VmUmlaY0dWTDdPbXZ5ZVJFZVNiWVFNbVRjM0FI?=
 =?utf-8?B?bEkvVkN3TUtTQUdycjBQa2hkdXViZXlUcXRlTUpGV1pibVp3aFFFYno3alMz?=
 =?utf-8?B?ZFZzTTB3VldJckMvOEsvS3hPZEZQZFRHa0ExS25ocEtIeWpaRzhpSGYwUVps?=
 =?utf-8?B?QXMyOWx2T1QzTTRjazdqbFJ6ZnNpNFp5Z1EyQ2F4VkwrbzYrVVc0M0pQS1gx?=
 =?utf-8?B?Y0JBa2ttSjgvRTlBK1JySytNRUd4VkUxaHFyR0ljOTgwc256T0E2RDdmZVhv?=
 =?utf-8?B?UW9oc1ZPc01Dak1CSVNMemM2WENEbTd1MXB0d2tITDk0OGhmaVcrTWk3RGJy?=
 =?utf-8?B?TG5YdnZYdUhmN212NEtiR3loWGVCVVpoTWt6NHh4ZUFNQkQ2cEl2Y0xJcW5T?=
 =?utf-8?B?N2lGdWVrOE9OZ29udkZIaEtOVWlIRERKb2JNaE40R3BSZHlYcDJSNjhrUjFN?=
 =?utf-8?B?NFM1WkQ3eFJSSUZoTytibFAyQ3R1NzR0T3FKUFM4Sk1WSUpubXdLOE5UdGZi?=
 =?utf-8?B?VGJTSDhOSDJDMnBKcE5NV3REbGhyb0tVNExKR2ZGb1FEUFBVdVRyOTNzbTJG?=
 =?utf-8?B?Ym1pWVhjZlZjWE9ZVllmdDd6VnBmZGV6ZXl3RWRQOE9jRjlIMERGRy82NDRx?=
 =?utf-8?B?VFhZVGlHd0ovdXRDNWUwdFlBcWxSOFFZbHBsMExGZEZ0cENITDdERVZZeVdK?=
 =?utf-8?B?RnNpUTRidmExVjhKRTkzV0VxMHh5U3dTaW5xNytjUHdMamJ0Y2x6ZjBScno3?=
 =?utf-8?B?NzZJbG01dE13aUZKakplUUdRZ3Q4aUNsYWZmRno0T2xsbWhWQ1pReHlSaDVi?=
 =?utf-8?B?QkJhaTBsYWdtaFo1MlNBYmt4TTRlWU9Zc0EyOWxlT1U1NTN1bEdMcWIrVk41?=
 =?utf-8?B?TXRpQnkybUxNRHBmekdYV25zV1FlbkJxRnFpK0RSQ2RWMEpIWEFCQ2ZtM0t5?=
 =?utf-8?B?NDV3b2pYbWdoRkMrbXJhZWh4YlYvamc2aGhuRVBnRm03WVowMnVnWHRST2da?=
 =?utf-8?Q?QWlbal2KaD3STnFDxU8CV38YCNq92Tefl3ryxij?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 941bdbd0-a598-47cd-b2a9-08d989f1adee
X-MS-Exchange-CrossTenant-AuthSource: AM7PR04MB6821.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Oct 2021 00:22:14.9474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h7xju9PGJ8ilEJuPXnFqObJKH1cn2nuvZFmiAt3wKllzZikFNR2UQo+Y+Zq0k50O
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM6PR04MB6647
Received-SPF: pass client-ip=194.104.109.102; envelope-from=wqu@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -47
X-Spam_score: -4.8
X-Spam_bar: ----
X-Spam_report: (-4.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, NICE_REPLY_A=-1.964, RCVD_IN_DNSWL_LOW=-0.7,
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
X-List-Received-Date: Fri, 08 Oct 2021 00:22:23 -0000



On 2021/10/7 21:51, Daniel Kiper wrote:
> On Fri, Oct 01, 2021 at 03:14:02PM +0800, Qu Wenruo via Grub-devel wrote:
>> On 2021/10/1 14:08, Vladimir 'phcoder' Serbinenko wrote:
> 
> [...]
> 
>>> GRUB already has a btrfs implementation. Writing new one from scratch
>>> instead of existing one is unwelcome. From scratch means new bugs.
>>> Do you have problems with existing implementation?
>>
>> In fact, quite some:
>>
>> - Can't read shared data extents of reflinked files
>>    This can be fixed without a big refactor.
>>
>> - No csum verification
>> - No support for extra checksums (xxhash/sha256/blake2)
>> - No very basic tree block sanity check
>>    The only sanity check is bytenr and fsid, which is far from ideal.
>>    The most deadly case like parent-child tree block level mismatch is
>>    not handled at all.
>>    (which can easily cause a dead loop,
>>     e.g. tree_block1 -> tree_block2 -> tree_block 1)
>>
>>> If so I prefer you
>>> to fix the exact bugs rather than attempt to rewrite the entire thing
>>> from scratch
>>
>> If only for the read failure of the reflinked files, I'd be pretty happy
>> just to fix that bug.
>>
>> But for the long run, I really prefer to have a more-or-less common base
>> which every btrfs developer can easily start their work easily.
>>
>> Your work on the existing grub btrfs code is very appreciated, but I'm not
>> sure if it is the best solution in the long run.
>>
>> Thus please let us btrfs developers to contribute our experience to make a
>> better and more unified implementation.
>> (Although still less unified due to license conflicts)
> 
> I think it would be nice to have a kind of library which could be
> imported into the GRUB source code in the similar way how it is done
> e.g. for gnulib or JSON. Please take a look at grub-core/lib directory
> and e.g. commit 528938d50 (json: Import upstream jsmn-1.1.0). Of course
> it has to have compatible license with the GRUB. You can find more info
> about licensing here [1].

Yep, it would be the best practice to import a good btrfs implementation 
directly to GRUB.

But as you know, currently we don't have such lib which is license 
compatible yet.

> 
> WRT coding style, it is described here [2]. As Daniel A. said it is GNU
> coding style with some (minor) exceptions. However, we do not enforce
> this coding style for the code which is imported into the GRUB as libraries. >
> Anyway, we want to have support for latest Btrfs features in the GRUB.
> So, I think your proposal is interesting. However, we have to get more
> details how to solve various problems. So, if you could consider various
> options and present their pros and cons then I think we can continue
> discussion how to make Btrfs development for GRUB easier.

Currently there seems to be 3 different plans:

1. Continue with current GRUB btrfs code base

    Pros: No need for a new project/code base

    Cons: Very few (if any) btrfs developers is interested in handling a
          completely different code base.
          Thus the code can easily (and is already) get out-of-sync with
          latest btrfs features.

2. Import code from U-boot

    Pros: The most unified code base (directly from btrfs-progs/kernel).
          More or less tested (only two bugs found after the cross-port
          to U-boot).
          Mostly feature rich (multi-device not implemented due to U-boot
          limit, lacking only blake2 hash support)

    Cons: License incompatible. The btrfs-progs code may be re-licensed,
          but there are still things like rbtree and list are copied from
          kernel, thus a full re-license seems unfeasible.

3. New btrfs FUSE based project <<< Trying to do in the long run

    Pros: More btrfs community members can get involved.
          Easier to test thanks to FUSE.
          License compatible (MIT planned).
          Extra educational purpose for new developers.

    Cons: A new project means new bugs.
          Still a very different code base, thus not that unified to
          btrfs-progs/kernel.
          Need extra infrastructure/interface to be cross-ported to GRUB.

> 
> Daniel
> 
> [1] https://www.gnu.org/licenses/licenses.html.en
> [2] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html
> 
Thanks for all the info, it would definitely help when I start coding 
inside GRUB.

Thanks,
Qu


