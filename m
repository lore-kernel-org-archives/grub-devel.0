Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pvvOT-0002CR-UV
	for mharc-grub-devel@gnu.org; Mon, 08 May 2023 03:34:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=485949e39=roger.pau@citrix.com>)
 id 1pvvOR-0002CB-6N
 for grub-devel@gnu.org; Mon, 08 May 2023 03:34:47 -0400
Received: from esa6.hc3370-68.iphmx.com ([216.71.155.175])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=485949e39=roger.pau@citrix.com>)
 id 1pvvOO-0000mf-SB
 for grub-devel@gnu.org; Mon, 08 May 2023 03:34:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=citrix.com; s=securemail; t=1683531284;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=PKx5rjoMLe0v4XlvfoCq+RqQxrvFYMeWQSPN5nuC3Y0=;
 b=CCjEAKsSU6oU/jXwWyx66gYpIN6siQLqhtJXtq9qzvTgD+8U54C+nLfr
 eGmcW5GqK7+OjZWc8R/+1Eq/wx2snaxbw1lxunrIWh2ivuTLTF96E3JcX
 Bn7rjsnuh+Wdl9aVfjL664AYg0ruO5sDxAcjEV0dJ1fMTa00LJnPy+V29 g=;
X-IronPort-RemoteIP: 104.47.56.173
X-IronPort-MID: 107536724
X-IronPort-Reputation: None
X-IronPort-Listener: OutboundMail
X-IronPort-SenderGroup: RELAY_O365
X-IronPort-MailFlowPolicy: $RELAYED
IronPort-Data: A9a23:eVpXaKobq+CiyhkF1jtCPiDRVbleBmLEZBIvgKrLsJaIsI4StFCzt
 garIBmAb/+DNmL2Ldt0YI7g9h8DupbVyoQ1QVdvqik0RHlDpJuZCYyVIHmrMnLJJKUvbq7FA
 +Y2MYCccZ9uHhcwgj/3b9ANeFEljfngqoLUUbKCYWYpA1c/Ek/NsDo788YhmIlknNOlNA2Ev
 NL2sqX3NUSsnjV5KQr40YrawP9UlKm06WJwUmAWP6gR5weDzyZNVvrzGInqR5fGatgMdgKFb
 76rIIGRpgvx4xorA9W5pbf3GmVirmn6ZFXmZtJ+AsBOszAazsAA+v9T2Mk0MC+7vw6hjdFpo
 OihgLTrIesf0g8gr8xGO/VQO3kW0aSrY9YrK1Dn2SCY5xWun3cBX5yCpaz5VGEV0r8fPI1Ay
 RAXAD4UaFeR3+up+bu+EcgzrcYpdtXNZpxK7xmMzRmBZRonabbqZvyToPR/hXI3jM0IGuvCb
 c0EbzYpdA7HfxBEJlYQDtQ5gfusgX78NTZfrTp5p4JuuzSVkFM3jearaYWOEjCJbZw9ckKwv
 GXJ8n6/GhgHHNee1SCE4jSngeqncSbTAdpNSebmqaQ26LGV7jcwDkVPdwufmvuojFWmRoteK
 XZKxQN7+MDe82TuFLERRSaQrH2FphMGc9xdD6gh8AiGx+zM526xCXIZRHtNZcIrsOc5QyFs0
 UWG9/vlDDpuvbnTSnOF+628qim7MiwYa2QFYEcsRA8I89DlrIwpyBjSVNNqC664kPXyAzj7x
 z3Mpy87750LjcUM26ih1V/CijOo4JPOS2YICh7/W2uk6kZyY9ejbonxsFzDt68fd8CeU0WLu
 2UCl46G9ucSAJqRlSuLBuIQALWu4PXDOzrZ6bJyI6QcG/2W0ybLVehtDPtWfS+F7u5slefVX
 XLu
IronPort-HdrOrdr: A9a23:5H17n61zkjMpDNNqQEhqgwqjBThyeYIsimQD101hICG9Lfb0qy
 n+pp4mPEHP4wr5AEtQ4uxpOMG7MBDhHO1OkPMs1NaZLUHbUQ6TQL2KgrGSpAEIdxeeygcZ79
 YZT0EcMqy6MbEZt7ed3ODQKb9Jr7e6GeKT9J7jJhxWPGNXgtRbnmNE43GgYyhLrWd9ZaYRJd
 653I5qtjCgcXMYYoCQHX8eRdXOoNXNidbPfQMGLwRP0njCsRqYrJrBVzSI1BYXVD1ChZ0493
 LergD/7qK/99mm1x7n0XPJ5Zg+oqqs9jIDPr3CtiEmEESstu+aXvUgZ1REhkF3nAib0idlrD
 ALmWZjAy080QKVQoj/m2qR5+Cp6kdT15al8y7TvZKrm72HeBsqT8VGno5XaR3f9g4pu8x9yr
 tC2yaDu4NQFg6oplWL2zHkbWAeqqOPmwtXrccDy3hEFYcOYr5YqoISuEtTDZcbBSr/rIQqCv
 NnAs3Q7OtfNQryVQGRgkB/hNi3GngjFBaPRUYP/sSTzjhNhXh8i08V3tYWkHsM/I80D5NE++
 PHOKJ1k6wmdL5hUYttQOMaBcenAG3ERhzBdGqUPFT8DakCf2nArpbmiY9Flt1CuKZ4v6fatK
 6xIG+w71RCBX4GIff+raF2zg==
X-Talos-CUID: =?us-ascii?q?9a23=3AOkhU62mRFicjpIxcSs5BCcUxYOHXOXPEyjDCe0a?=
 =?us-ascii?q?nMG9sE5zKYl2aor9CydU7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AAeB/MQ6Zm4i5rhzZ36MtGGfdxowzwKL2UWJdta4?=
 =?us-ascii?q?Eqs+fLTEpOjWn0gueF9o=3D?=
X-IronPort-AV: E=Sophos;i="5.99,258,1677560400"; d="scan'208";a="107536724"
Received: from mail-co1nam11lp2173.outbound.protection.outlook.com (HELO
 NAM11-CO1-obe.outbound.protection.outlook.com) ([104.47.56.173])
 by ob1.hc3370-68.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 08 May 2023 03:34:23 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=hDfvxMjPTq/nwyhBSCLq+rvTq+Oi/7e7W4WxqJ65ASyplX2wKPpnovscrkCwRaT6Bx+ba79JUuDakkmEROoR1sCtLBUeD2FCmikht3i/i/1H/AqGTeh3t7DIBeGzgASIaGcsGogcIUPrl/DCLAZOVciB7pqRRKIWTEq8cyRX0q3Tp40bD9PITXciZUTCcFZTEjAFqDlrHuzyrb58ydHfaNjL5EF0gqh8y6EZPQKQ6JzQS3G+tgOxs4q501S0AO4ECaWwLDnxxPfw97Qs4h7wuXxWpP90TIOMcUSL+lr6YyN2tYKuNP+JY7KuRd/H7H2fyby5AIGb9qGRDw9KnlJ0NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mB4Esyy9XOo+Sk9X7MOiKmbbOSUW+vwmqXUnkVsEZnY=;
 b=HOcjUoadtWJno5H1ZRmoozFR2We2u6lCXQjP0Dmw//xy7hZOt4aT+UJn7xPzVawoT9lHnc4zo12h2W9r7qdY4lra3UAF9zdUJe5+Rsfm6W087JTvnNLOh2aidiS/y6GIUOG04g5DrpTTq7CC2ZBL+wUSblsbf0vj40CSOgiopY+HR8N1gcjxfjJsvAp/SIzLBJNCY3IWsN8W8tvnTl4dPS+VA5v9QNwZPPH3Y6FqsFcrRcwVsRhbmKph2T3QBbJ2/Koc7pBK8HgzMZSmbv0dVdxiw5czieibPrc/ZVuOqRoL6vUtEOFt/0AeifWMc6qXFrtqfTwE5qdirtEaOoeK7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.onmicrosoft.com; s=selector2-citrix-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mB4Esyy9XOo+Sk9X7MOiKmbbOSUW+vwmqXUnkVsEZnY=;
 b=M5UMG5xlMV7ucMVqH9PB/jX618daUxw0hXNP8tgXJ/6vnfZ3zmV9cGFkOkmsL1v3rgNFdT3MfwWVzlMKDlwtaUpNxkxKQOtLgnHxK7JMgyMGu2qgkZZVaDTHM3Dxqd95k/jG+FZ/W2KSbn3xhldXvZJvLAtQHwsQGSJGvMD/93s=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from SJ0PR03MB6423.namprd03.prod.outlook.com (2603:10b6:a03:38d::21)
 by BN8PR03MB5012.namprd03.prod.outlook.com (2603:10b6:408:dd::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6363.32; Mon, 8 May
 2023 07:34:21 +0000
Received: from SJ0PR03MB6423.namprd03.prod.outlook.com
 ([fe80::b0b8:8f54:2603:54ec]) by SJ0PR03MB6423.namprd03.prod.outlook.com
 ([fe80::b0b8:8f54:2603:54ec%4]) with mapi id 15.20.6363.032; Mon, 8 May 2023
 07:34:21 +0000
Date: Mon, 8 May 2023 09:34:15 +0200
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Roger Pau Monne via Grub-devel <grub-devel@gnu.org>,
 daniel.kiper@oracle.com, alexander.burmashev@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] lib/relocator: always enforce the requested alignment in
 malloc_in_range()
Message-ID: <ZFil99AJsevihxDu@Air-de-Roger>
References: <20230427150654.75519-1-roger.pau@citrix.com>
 <20230428141524.4c3yt5hi4vxf7fds@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230428141524.4c3yt5hi4vxf7fds@tomti.i.net-space.pl>
X-ClientProxiedBy: LO4P265CA0214.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:33a::9) To SJ0PR03MB6423.namprd03.prod.outlook.com
 (2603:10b6:a03:38d::21)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB6423:EE_|BN8PR03MB5012:EE_
X-MS-Office365-Filtering-Correlation-Id: bc1cb1f2-4c13-4705-33ae-08db4f96a39c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ZZg97KCAjC1FViaFmas319WgVzaIIbLiDErTepolILgXGfYcoCZipwxdnUTBFLTdcTWYE+AU4OIaqYAmSrcrcCOi0dA2IQr/mdIY06vS1FlqIMbU4IjYJf+bwqgc8XAXZjJBxGDwT05/5VQK1MDV7zcAt28pzn9j8zJ/VPo5rK7BcfPwNd2iXj3z1Z0tMNbiAXJVGBjRaMiORBJvPmx5KP8RqDuuWLe6T8bwSS7zvs5HheOBC4euss1iCnIfoAVdwmdCO9/eL0mlaQY6CVAEH+Q5seI/nwqZBarFetmc53Nugpn16WYgqL5kh9PLelbWHhlE4ljCunVCe2ttV3CujL5pyseE/hC4JzKjlVQOekxzFLw55whO96ny7f+pFP1Uw5r7XJeaduyG5QJ73XaYzJS7KN1kypOmvryYmKKMNTlR3YPqy6jvZa8w/xd9DxpHPjC2RaIqtyd5zF3NCdZ/ZvMQnOW3U+LPLBzP9c1tWmEBxUvlkjahxOOIagMGNwcOCqzMoUZZpebbe6HnQKObwjrt+WefDMaqvGe1nRKvKuKocJEaU1T8BXzP07JitrdL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB6423.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(7916004)(39860400002)(396003)(346002)(376002)(136003)(366004)(451199021)(6512007)(6506007)(9686003)(26005)(6486002)(83380400001)(85182001)(38100700002)(86362001)(33716001)(82960400001)(186003)(41300700001)(478600001)(2906002)(5660300002)(66476007)(66556008)(6916009)(4326008)(316002)(8936002)(8676002)(66946007)(6666004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bU1qanErME1JVEZxVlBtdmxRSkg4OFc4Vi9DZU5kS2JNUnZYR2lXYnNKeGI5?=
 =?utf-8?B?cWowNkM1bi90aE1MbVVLenNOc0MzZWZrbk92eG5kbWc5SGlRL2JLNjJwY3dX?=
 =?utf-8?B?QXZhbFkyOG5oMDVDTjhtVEkxc0NyL1VaV2lraUR5Szl4RVVpZzFVSi91QXda?=
 =?utf-8?B?WktkcTFXeVV4WEo1ZjRrbldhcVAydzhiWGtXdlBFQ3h5NEFmQjVIb2gyV0Zj?=
 =?utf-8?B?VEdtTElSUHFZZTFtcGVFdWFjWGVKTitCc3ZiWjNHZHFsaDYvSnpJWGdWZzNZ?=
 =?utf-8?B?Y1pFbjJldFFscGV1QnpFRWJRUUt6ZkQ3dVZhUTZ4Z1hsUnVxTU5ZM0g4bFVk?=
 =?utf-8?B?Ykl0Z2lvN0hCdVlLOGFRdkZJRklEN0dsd0lnMG1BZnM0cC83ZGJURWRCcDlH?=
 =?utf-8?B?a2pJRzRydzhlNTIzcHhDckl6TmF5cm1GS1lYbmpmMXlLL3RYdk03S2l0elg1?=
 =?utf-8?B?b0lmbzBPWDRFeUZBbWJyTVV1SjRacDlHRGRFS0IzbWhuVm1VS0lJVzFhRFJk?=
 =?utf-8?B?U0ZhMUxSNU1ZWFZPMGlnbEk3NG1rM0N2Q29pY2kwL2JjcjdzdTVDVG8rQ2Yy?=
 =?utf-8?B?d2k1VTloM0hITlA5eG1GTmY4aUo0aTFTdytUMkpocW1ZTHV0cUo1L0EzQ1ZB?=
 =?utf-8?B?NzY1czR2NmpaMTRVSytJeXJzWDF1bDdCcFJucnJJUkp6Y1lRWjR2ZlgvaHhI?=
 =?utf-8?B?UnJDVVNuOVhWTDcrbGdaMWttVzA0cm1FSCs4cFVIcVdDdXBJWUV1THczZ3JX?=
 =?utf-8?B?NGlQeUorWGFmL3RtUU1PelJhbmtwNzJ0M1FKS2MycHozQ1NFanpSY2xxbVpS?=
 =?utf-8?B?NFVqT1JJOXF5QkNXWWhEZlNMNDB4c3FNbEJHYlRPbXhjOWxMMXlKQWkzUFdB?=
 =?utf-8?B?c0Z6a0lMZllXTnA3VGxPNE9FUmdKRHBMTnV4SHVDeHdEamVGN0hRY1VOeG1o?=
 =?utf-8?B?TS8ySnZPckJORFpzVUlWTlpKNzc5NWxsWkNhVGRZT2tWczM5Ky91WUtUV3B6?=
 =?utf-8?B?bEE0YU9KQVJuZGZGZzZYV0FyNlVJZGhvQmNaQW5lMWNqV293SFpRdUY0MWdV?=
 =?utf-8?B?RjA5Ykh1Wkl4UllWUHB4UFpKZ3ZCYUt0MkNablJBNGV2LzVOOWFRRHdlRnhu?=
 =?utf-8?B?K0NGQ0J3Z2txUnpETE5xK2NkOERudUtJYlBsY3JiVFF2QmdxTXNNajN6enRq?=
 =?utf-8?B?T2o5ais5SmpUcmUza2ZLbFBIcUhVeTUwYm1kNkU2T2ZWajdzUW56NEsvOWVB?=
 =?utf-8?B?Z0ZJSDBUTWlKMVFBNFJUYUQvTlV2d2JYbGsxaDlXdzgvZWtqNDJsaW53cFZG?=
 =?utf-8?B?MnVxWkFJbWllSE5hZlRPbEozMjI3SVhDTUh1UlcwVE95QlQ3UDViQ3d0bCtM?=
 =?utf-8?B?L3pJRVFCbG9ZM3UvMWMzVXdYQnh4QWtXdEUzS0dyZFVSSnVRbmtGRlA1WVZC?=
 =?utf-8?B?RnQrUjZ6QlNTNTdpTmd4aGtPL09lN0NKV2dJWHJ0b2IybjFPMUtHZ0E2TFRO?=
 =?utf-8?B?WjRpT014VFFNNUhQUXJCYkJMODdDRTlaWDNNQ0FMRzRyR0Uwc09Qb2I1aTZN?=
 =?utf-8?B?R1VlM2RDcUxIOE15VGVWNDlKRmZkaSt3SG1lQ1hmdklaMGUvRVNoTHV2NzNU?=
 =?utf-8?B?R0pLRHh2dzkxZDBTRHFuSUpxOVBaQWpOQlF4NmY2NUlFZURmanVRU3JpbFQy?=
 =?utf-8?B?TUFyZHk1STNUQUlBZ1crUklkVVFlaE91eWwwUmpNZkJkYys3WGhTQTVzcXpk?=
 =?utf-8?B?NGtIdHVnTS9XakhDTDZTZXBsMU01SitRV1J5bUxST2FqMEhDNVBLVnFHYWE3?=
 =?utf-8?B?VVB2VmI0ZmRRNkFFNGpzYVZ3cGdTaFJFT0NrWUNqcFltVjlQQ1FBUXRMVUZh?=
 =?utf-8?B?U3o3T29TZDFEdm5wNWxBNkRiR1lnOExHV3RQUytwVzRPckdjWjltcitscS9B?=
 =?utf-8?B?RXUyYzdNamFCV0dyREMxQUtscm5rMHZSWEMvTXpiVFZ3Y2NvTGtFb0ZPL2Ey?=
 =?utf-8?B?djM2OWF5TkpIMVVvUGMxcDd2dU9ONmJqN1ZIeUUxVVh0bUVIMmRReUh6MHdi?=
 =?utf-8?B?VEhJS0kxRGhoZlphTmQwZHlBcmJwQWVtaFpxUUE2MkRNTUhCdE9CNDA2Zkc1?=
 =?utf-8?Q?7TpOSvwwkhS8Auu1vNT8ElxA7?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 8P9uwBpotYVkI5Qw4IZZ7kkAbsmjiQomxw6BMr84njK5LuT4u4b+kVy+0m/Q2vQyx52JLEte0uhBUalsA+33ApukioaVfu2Ml3aLGgwr16WGQkQg6bi22Nu+UEoYbTC/DY5e+8PQF6bRAaVBrLtdXLiNxJFIWyCe2T0fQ6GA81houU9P/bGaQcHSIvMB/dfFhcEco5x1RmGxE5P6QOeyhhHbEIzW4yDb2ngsbF5Nu5l2Q97HfW17DzRiY1gAXvnHicA2FgpxrFrMlkzJ8Z8JUIEtk/+hnEXYUfDEYscG4X76DuETITAfkRee0CkFx0ZFrRYIpc0lrGxCWaE+/lYDTFMcR5tTbIxS+BbemGX3M1JkX4Dqew7VV8bcvEdAVw8Pk866ov6JxAWWVTcY3gNdhcfHe7cXvDMcreNzDPy9tIAJoDplNPL8qgCg4tum0dCd8QUn4BE1EJvN/glu8wS5kN+Hv4QcaaVpRod/cDscziYBMqZk1jqevOjJTgDEGrtjfddf3OK9PjhwG+XVlFqNgZqgWsoIFAh5U5oP8d1YpZTVAdRTqsa3gUubg5w5ySsf2VWkl4O5/8y1wuwBcI+RP16I6Z/o+o/UKwJSs9OhCnJt/W1pFZx78Mmt/tavUvlOx4MMhXVYp4xRIoUlVgQiynbvmmK52R5a7FpJcoQ+dysSvIsU9Iw31EleqphvYGttym8s3GhOWBSE1it1mCdpkxjU7RBQ7EECgTdq3IRInZWrOYJ9k7EgXFNsg7GCLBVS/PjSOnT57RdpepNVeVggdo7WuAAKGL5qhmwue4zESysmPAcAKshxSzezrWFJoZe0GxeTI7/W2HtHcRAu3MHGFw==
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc1cb1f2-4c13-4705-33ae-08db4f96a39c
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6423.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 May 2023 07:34:21.3424 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: crombcXPXSae6RC7Yf17gapW8qcLSphjaCBH2DCjf2poh89625zI6uKZfaizDYcEv4WoCmaCQWmxi/yD3R4azw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR03MB5012
Received-SPF: pass client-ip=216.71.155.175;
 envelope-from=prvs=485949e39=roger.pau@citrix.com;
 helo=esa6.hc3370-68.iphmx.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 08 May 2023 07:34:48 -0000

On Fri, Apr 28, 2023 at 04:15:24PM +0200, Daniel Kiper wrote:
> On Thu, Apr 27, 2023 at 05:06:54PM +0200, Roger Pau Monne via Grub-devel wrote:
> > On failure to allocate from grub_relocator_firmware_alloc_region() in
> > malloc_in_range() the function would stop enforcing the alignment, and
> > the following was returned:
> >
> > lib/relocator.c:431: trying to allocate in 0x200000-0xffbf9fff aligned 0x200000 size 0x406000
> > lib/relocator.c:1197: allocated: 0x74de2000+0x406000
> > lib/relocator.c:1407: allocated 0x74de2000/0x74de2000
> >
> > Fix this by making sure that target always contains a suitably aligned
> > address.  After the change the return from the function is:
> >
> > lib/relocator.c:431: trying to allocate in 0x200000-0xffb87fff aligned 0x200000 size 0x478000
> > lib/relocator.c:1204: allocated: 0x74c00000+0x478000
> > lib/relocator.c:1414: allocated 0x74c00000/0x74c00000
> >
> > Fixes: 3a5768645c05 ('First version of allocation from firmware')
> > Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
> 
> LGTM but I would like to hear Vladimir's opinion too.

Thanks Daniel, just a gentle ping to see if we can unblock this.

Regards, Roger.

