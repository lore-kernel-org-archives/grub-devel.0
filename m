Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxNIB-0005Kr-MM
	for mharc-grub-devel@gnu.org; Fri, 12 May 2023 03:34:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=489db672e=roger.pau@citrix.com>)
 id 1pxNI9-0005Kb-Q7
 for grub-devel@gnu.org; Fri, 12 May 2023 03:34:18 -0400
Received: from esa2.hc3370-68.iphmx.com ([216.71.145.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=489db672e=roger.pau@citrix.com>)
 id 1pxNI7-0002cJ-NO
 for grub-devel@gnu.org; Fri, 12 May 2023 03:34:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=citrix.com; s=securemail; t=1683876855;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=kGj8BcnPek1GOHCauPrivEv9mRtn9k0l/OHa0RlP02s=;
 b=Ay0nZM4l+8lLyv8bgxHcGx+7k5yA/IkRWFtbmkkW+cFm2KbrPzHXvJ9a
 RaMnuK8c3+Ud27yI5mgLKUyZoNqpOIcnaBnJEfrc+25SPpIn4QoqjFXVA
 7qmsqDZzVNpFo+2MsmMoAizLMncD+1udVXKEMLFEcz/cSeUmc+4qhnOwN c=;
X-IronPort-RemoteIP: 104.47.59.177
X-IronPort-MID: 108661000
X-IronPort-Reputation: None
X-IronPort-Listener: OutboundMail
X-IronPort-SenderGroup: RELAY_O365
X-IronPort-MailFlowPolicy: $RELAYED
IronPort-Data: A9a23:hI3SZKDIudQ5BRVW//Xiw5YqxClBgxIJ4kV8jS/XYbTApDohgWEAy
 WtODzvQbKreN2r8e9kjOYnkpkJU7MDXydQ1QQY4rX1jcSlH+JHPbTi7wuUcHAvJd5GeExg3h
 yk6QoOdRCzhZiaE/n9BCpC48T8nk/nOHuGmYAL9EngZbRd+Tys8gg5Ulec8g4p56fC0GArIs
 t7pyyHlEAbNNwVcbyRFuspvlDs15K6p4G5B5ARnDRx2lAS2e0c9Xcp3yZ6ZdxMUcqEMdsamS
 uDKyq2O/2+x13/B3fv8z94X2mVTKlLjFVDmZkh+AsBOsTAbzsAG6Y4pNeJ0VKtio27hc+ada
 jl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CA6IoKvn3bEmp1T4E8K0YIw66VpX1tt6
 PAkFxMiXE292+ev+4zjRbw57igjBJGD0II3nFhFlGucIdN4BJfJTuPN+MNS2yo2ioZWB/HCa
 sEFaD1pKhPdfxlIPVRRA5U79AuqriCnL3sE9xTI9OxuvDe7IA9ZidABNPLPfdOHX4NNl1uwr
 WPa5WXpRBodMbRzzBLcqiLy2LaXxXuTtIQ6Tq2xrqVNgnGomEtNMl5LbQWwn8uJhRvrMz5YA
 wlOksY0loA97lGhC9XwQRC8iHGCo1gbQdU4O+Ez7gCAzuzX4h6UHEADVDdKbNFgv8gzLRQm1
 V6RksnBAzFz9aaNQHmQsK+QxRu7PSUFJGkOaDVCRxYf5tD4oIwtphXVR91nHei+ididMSnwy
 DeGoTIWiLAajMpN3KK+lW0rmBqpr5nNCwIwuAPeWzv/6hsjPdH6IYu19VLc8PBMap6DSUWMt
 2QFnM7Y6/0SCZaKl2qGR+Bl8KyV2stp+Qb02TZHd6TNPRz2k5J/Vei8OA1DGXo=
IronPort-HdrOrdr: A9a23:5ImLwaBPRRFKU8zlHejHsseALOsnbusQ8zAXPh9KJCC9I/bzqy
 nxpp8mPH/P5wr5lktQ++xoX5PwOU80lKQFmLX5WI3PYOCIghrNEGgP1+vfKl7balDDH5BmpM
 BdmsFFYbWfbGSS5fyKmjVQeOxQpeVvnprY5ts3mBxWPHpXguxbnnBE4kHxKDwGeCB2Qb4CUL
 aM7MtOoDStPVwRc8SAH3EAG8TTutHRk5riQBgeQzoq8hOHgz+E4KPzV0Hw5GZUbxp/hZMZtU
 TVmQ3w4auu99m91x/nzmfWq7hGhdf7zdNHJcqUzuwYMC/lhAqEbJloH5eCoDc2iuey70tCqq
 iFnz4Qe+BIr1/BdGC8phXgnyHmzTYV8nfnjXuVm2Hqr8DVTC8zT5Mpv/MRTjLpr24b+P1s2q
 NC2GyU87JREBP7hSz4o/zFTQtjmEaYqWcr1cQTk3tce40Db6I5l/1owGplVLM7WA7q4oEuF+
 djSOna+fZtaFufK0vUu2F+qebcLEgbL1OjeAwvq8aV2z9ZkDRS1E0D3vESmX8G6dYUV4REz/
 6sCNUmqJh+CustKY5tDuYIRsW6TkbXRwjXDW6UKVP7UIkaJnP2rYLt6rld3pDnRHUx9upypH
 39aiIZiYZrEHieSvFmnac7vywleV/NEwgEkaplltpEUr6VfsuZDcTMciFqryKamYRgPiTqYY
 fOBHtoOY6dEYKXI/cu4+TfYegmFZBMarxghv8LH3Szn+nsFqrG8sTmTde7HsucLd9jYBK0Pk
 c+
X-Talos-CUID: 9a23:hdq5GG9e1QaD2ng6GRmVv19XBJ4fUWDR8EjzDH3lNzpsUYarEVDFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3AHXt8EQ7kZuj8wiTZwQwFMubXxowy8632U2cPva5?=
 =?us-ascii?q?YnJe+dnFIZTyjvgS4F9o=3D?=
X-IronPort-AV: E=Sophos;i="5.99,269,1677560400"; d="scan'208";a="108661000"
Received: from mail-dm6nam12lp2177.outbound.protection.outlook.com (HELO
 NAM12-DM6-obe.outbound.protection.outlook.com) ([104.47.59.177])
 by ob1.hc3370-68.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 12 May 2023 03:34:07 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JnkvtjGV8pYp9/Q+56RXjl3PJy7Nz1R+ttCbJ5//OSw4XaOjBauoKAUJ5/n8ab38p0w4XadJ/YJVp7BWtHkMTUFhpcoHaJlWI/GXwjKx7R9hRKWV+ueQXX0K8RggTIjfrtIenEIPNkSXvh4ffMi2bqq0U8OSrT15KtPNroVb5WBRYkAi2wQB94ohsrbFAIjvpkCFC3+34Q17IPm+H31Ww1QBNYNw2t55gOhcHa5m4GGBXRk7t7KxokvpM/AU1YaqT8wjLzrlgZ/BZpota+F5adtOS9Sh8qjiVfs/WeJwnT6KGh9d5yGxK8kubWZmadhUBEO7ed5sEtN93C/2wpFb2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SlLBAfdn6tmwurLyNm6FKLmX8KVVNMpPWmnv5ydrgz0=;
 b=cC/lRLiuW80TcMoF27/oHvp/2QqvwpgR6aiMQQZQ2lqjHRP2pD7qv5N9+8nKmi4X+t0K7VpvSjhKoRv2MK9MvNqPsW45IQRRQPrckP8WaBqf4PSK7OhsT1Yl5ZklA61SeOo2QzFuux1j7M40tzwML/RahffD5BaxMe7HtiZLZD1PcUmcc9fRBGai2FPm+m6ZeRSDOvc0BnPiU/Qr235wvDYJ50ITs+JuersjTx6Y0B4umebRf77Ji//Mgr5b5dtSFTAUrQ3gT5sEUA7WKoOtOodm7+VF2Q+2xnIJaI5pvFd8SKMVeHjjg0IbmClQ5iuWUhm0sC5tik1VSmeXg8W2GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.onmicrosoft.com; s=selector2-citrix-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SlLBAfdn6tmwurLyNm6FKLmX8KVVNMpPWmnv5ydrgz0=;
 b=EBD9go577Lucu3BwRQUKbZYffj8pjUF4OrQBfHva3uQyZib491BSJ6AANwNK/X9CDzxaUzTFkkqO2djSkmheTl8U+Wn7LwuXqNyjAEijvZXRzs8gKJV6ggS0JCDNRNkRNHz9XxxbSs1GZLlEjP+4jkHuLe836EwX+S2hwrSSQBY=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from SJ0PR03MB6423.namprd03.prod.outlook.com (2603:10b6:a03:38d::21)
 by SA1PR03MB7122.namprd03.prod.outlook.com (2603:10b6:806:338::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6387.20; Fri, 12 May
 2023 07:34:05 +0000
Received: from SJ0PR03MB6423.namprd03.prod.outlook.com
 ([fe80::192:6bdf:b105:64dd]) by SJ0PR03MB6423.namprd03.prod.outlook.com
 ([fe80::192:6bdf:b105:64dd%3]) with mapi id 15.20.6387.022; Fri, 12 May 2023
 07:34:05 +0000
From: Roger Pau Monne <roger.pau@citrix.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, dkiper@net-space.pl,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 Roger Pau Monne <roger.pau@citrix.com>
Subject: [PATCH v2] lib/relocator: always enforce the requested alignment in
 malloc_in_range()
Date: Fri, 12 May 2023 09:33:55 +0200
Message-Id: <20230512073355.14322-1-roger.pau@citrix.com>
X-Mailer: git-send-email 2.40.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0652.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::13) To SJ0PR03MB6423.namprd03.prod.outlook.com
 (2603:10b6:a03:38d::21)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB6423:EE_|SA1PR03MB7122:EE_
X-MS-Office365-Filtering-Correlation-Id: f093fcb0-2eac-43ca-d58d-08db52bb43b1
X-LD-Processed: 335836de-42ef-43a2-b145-348c2ee9ca5b,ExtAddr,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: VyIsL0NBJM0DN4xr6rSkEUPcHQn/J5/LypUdjcFNZf4wGfRF3rcTKNW+ebJTYzdLCE1xUW5W8Ar2U5nvFywa2x1rGaOrsGYWMqn4GgXK9yABzfHvC9AS+6365jbIK5IXOEBbBHMrmSgQej6+eaWqvmQMXyeUiuUJ5WoshUF11dZyUyxWidjGXS5Xho6q6Ht1ddKo1aoeeSRBudftrJrTfeqpXVuQ99dUKcxZhBpZyThyZXa8l8XhPaIpxWoM6hkpdpM49CKt5Uc9tAA5/If6Yvs7wFiyhwS5zF/GqGYnuST6190Pn+bKrSNXFhbqSzy9VkPjEqZ9vsmKv7wm9xad/i+1gLdZv7cmMTdQIVK8Lo6WOQNEWC5lVJdEekzvt0Lq56HDhd8gVTBT1GbTOyWV1iX/2Ylzh9TDrYX7vypp4beu2lt3qElrKU2Q/kjQpQp9PoazM2PzpH5u7pExhFFTZawOuq7sEpVxvLYseZswKatlRI3XUXQXmECNCYJKn0/Jpftkld+o1vGMF8P1FmHGcikgckvZLQNHMdnXYojxLzgXU5hOXxA3cDrNA53BaP+3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB6423.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(346002)(366004)(136003)(39860400002)(376002)(396003)(451199021)(6666004)(82960400001)(4326008)(66476007)(66556008)(41300700001)(38100700002)(66946007)(316002)(2616005)(83380400001)(186003)(36756003)(2906002)(6916009)(26005)(6506007)(6486002)(1076003)(6512007)(107886003)(478600001)(86362001)(5660300002)(8676002)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zms5cmR3VmxqTlg1UVhGRFJ0L3dueWVab1p5am9nYTkxaGgzbUFtdEtHUktr?=
 =?utf-8?B?K2NoZUcwaFhTMHI5VGdkRFVGaXFkVE9kWWVCM251UXVXWlJNWC9KQWRhWE1l?=
 =?utf-8?B?ZXhNSFRpSXhvZnRlK2VHdVM0TXZLWlNtMzBWb0NIbU4zY1dnTXBZS0lWaUla?=
 =?utf-8?B?ZXI1Vk5qaVlqVVlQS0QzUXFRK29HOU9jR0hrQU1yNWJtU2NpdTlSQXN6RkJ6?=
 =?utf-8?B?ajRBM2gwV3FPekFhdHAvUE5ZRUhnbUdQakV3elBZenN3UnFCalhTQm1VVW41?=
 =?utf-8?B?TGFwam1XZC9VZEdra3RYeGZRNm5qOGZmRkpNOFNWUWkwZmltSHdHQ2wrNTJp?=
 =?utf-8?B?RUFBckpYdlRHMmxSMUNQZTYyRHdOWmIvUDVNaWpxK3hNV2ZOMUlzU0hHRTlv?=
 =?utf-8?B?aFA4ckpmdTgwbTRYYlJpQmZ5dHMrU3pBcmo5YUF6NUYvNUxucFZtdFNVV0Zu?=
 =?utf-8?B?Kyt6Z1l0RHRJU0pLVTFpN2l0OC9zc2xhaHVzWXU0dmVKOVFMVGY0eU92MXdl?=
 =?utf-8?B?VkRCNmxkZTVvNmVudExHTmc1bkh3WmJlNWhOeUpGVDFtaFl1NU9DMmw1bFlQ?=
 =?utf-8?B?LzN3SXd5TkVaOWR1M1BKN3FxNGpuQys5cVVhVEhhVFlJYmJZbEhQZjZxUkZO?=
 =?utf-8?B?WkJDY1FyVFp3eVg1R01MdFR3bW45ZUVHbXNuKzVBa2hGMkRyRTNpM3hKZC9q?=
 =?utf-8?B?ME5ZbE5GdThtcnNoNm1RVmdEWnZWSk4yNlNJOXBjR1pST2YrVDRLL28waDNT?=
 =?utf-8?B?aWd5SEVoVTMvcWhaaXpCTEJrUlRUVk5vK0phTWVxcUtRZ2lyUVdzbzVvdTNn?=
 =?utf-8?B?dFFJQnhyN01hcHd1S0k3UXVwWmJsbmhsVk9RL2FqWUFlMG5neFVoWDJEQS9y?=
 =?utf-8?B?Tm4wcFJwNi9VcEZmUmpPK3ZIUjk0MGMzb3hxK1Z6THRsUFVmOFZYWmlJUEt6?=
 =?utf-8?B?eStlVDBJa3BzTHpnWm53d2JQUXRoWEdjUlIrWjMwc3ltNU9LSWJlZVdRK1lk?=
 =?utf-8?B?ZlpUSU9nb0MyWDgwV1RYR2JZVzBUTVRRYkRqdlFVU1RxR2R3VEZGS2t6ZDlm?=
 =?utf-8?B?VTZRS0ZzOVArdlhKVDF1L0Jka1VaN1lKOUdQSFp6T1BiRkxZa1JraGR0RWpz?=
 =?utf-8?B?Mzk4enNHUDF0dzFGUWEyVWRFZGUrY0hubjdyaXB1LzJmZUEzNDJFTHg3c1dP?=
 =?utf-8?B?bTE0d0tsQUNnT0RULzRDdVNvcVlXQjBLMzVHRWhxVGk0ejRxdWIwQlN3eGNq?=
 =?utf-8?B?TXFZd3JTUzZnWWRXRFB1WDI5TDYvMnVJTmRlcDNoWEFqYUJRUGR0QmJ1aUVZ?=
 =?utf-8?B?REdxMTFYRlFiaGdxUTNiRm1BZmRxS0ttL1YwNFl4S3BnYXJ2dmErNlh5N2gv?=
 =?utf-8?B?SzdibEdUR0NDYzFicnNYNHNaZ0h6NU50UmdnaXNLZCtrUHpDWHJnMnVGektp?=
 =?utf-8?B?RUNicGxZNldOZm9DVjdVK3BUSm11UHo4NnBPYVJ1UUhiS2dWRkpTcXJxdGdB?=
 =?utf-8?B?VnZaWFJ3L0JyNlFiSDYwNTExZDN2WVlJSVM5OWpUK3ppWThMVGJtQlRlV2FI?=
 =?utf-8?B?SG5wL1J1cC9ZWHpZRmxvbXAxUWxYdWp0dVA3Sm1hZzh3aHVsMXJLUnBVc1Vw?=
 =?utf-8?B?RTUreGt2RGQ5VjVDRjYrZk9vZjZsb1hHZyt6QnhxVjJScG8xSmd0MEd0endY?=
 =?utf-8?B?Y2F0V1d0Z0VNNXZ2YmJncFI0cldPT1hxaWxJNE5xRnpwcGtoLzcyQ05sdFBo?=
 =?utf-8?B?QnNjWnQyeXI3c2VWdVcrb3dBNEFJVWVsSWFnSWozZytYY3o3d2M5UUZYZzla?=
 =?utf-8?B?RERybU5mRVAweS90UzlDUFhOZVB6ZDFMWlBEckhZUGsvZ1dHQ2QvZVE3enJO?=
 =?utf-8?B?U3phOCtHOXpyWXRVQmN2ZkRqemZZTE03Nm5leU1US2VBOVJCRHdVR3FpcTNS?=
 =?utf-8?B?SGg1amQ4Vm5UUnJzaW5iL3VzQ0dTeDhycUF2dTU2V1ZtMGsrT3RPcmdrVFlr?=
 =?utf-8?B?Sk5OQXZJTDJQM1lFVTNQWUhQZytlUlptclYvL3JlNWZnMkRmSHA1TTdqZU9M?=
 =?utf-8?B?UWNha0REazhHa0U3VjRNY0pJb1VJNXVhOVo2MXBSQ3kvSFFEVHdNenhSdG5T?=
 =?utf-8?Q?urGwT0iL+/FmBSiZ/UoZq2P+m?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: RyVnN0gBOTvgpc4ztY86YgXYKb2mhdxlDTw9TSmrCDItQvgkgPiPHMVT7bCUBhLlff07oRHe5xNEB6NjQsY9tWtoSBSaB9eDSwP1rS4m4S7wOrDXaMMB18VQ7lZG3qGKH4aghHpZHLukqPrbDSdoiBrJquAfFg6K1y9NvjVeE9Ix1tW40YDu6rUfTVmTz5NvMz1rMZIt1ehijq1oc/I6J2p48XBUexKnbb2OJ81zSjHKB/w9ESr9wGOfZsKtH0JTSaISOcjd4aoCh6qqf5Nqz5siY/iwjBQLVrv6BYDogZfuHallOYbcc5CDzGEXrSMzK6hWBOnelcnM30bSCGaE5EgOcsDaBJiaRO9ATCPz26SvKzNaxwgVhPCs4SCZ8S3ZuS5SKP0t7TZjhdzW2isjqK447KA7N4S9OgUkwaD9n5P668SSm+ZeX6umpS/7fohOKpdz4CHQXGAQiKyq6CfWRsuFKb3RErbek7DlqLVwNs44fZGjpVFn7kA43neJNTBdAnLqIeAd0Heb7o9lkdyaVkkvMwpIMQauFgF39HD0aQFIJNo0VO+RcHJarsc2YDDwUqic446RshfV074dGEm0YN2mjannBhCQbhL5t2kyw9lLv9nmDNsikg+yN3CEngiT/j8tnjCbhK0D+Tk0vi/MJ+VZGz+9b1srPx1HzcDiZccHt5pdf18GzvTkkdxc6XqUFujeJ0Mu8ht6JPP21lgUfJEFuebRIXrUKWrqFWc224Midh2qG0SB35Eh5sdQS8lGT6V34i/ImO/ntkZgtv7FOuY6RfFVFjDsXZmCONQluH9NPanUxKRXMY5Mtv10eq3AILH7572MfOj+GX1X14CYsw==
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f093fcb0-2eac-43ca-d58d-08db52bb43b1
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6423.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 May 2023 07:34:05.4116 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VgMBNfWyyvqPJ7wubGeyefxdYfCjyYpaMjTzgpzbykNYG6vg25VSsn4ZabwN/Wgu6a15Fhr/GXopNRf+VmjrCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB7122
Received-SPF: pass client-ip=216.71.145.153;
 envelope-from=prvs=489db672e=roger.pau@citrix.com;
 helo=esa2.hc3370-68.iphmx.com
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
X-List-Received-Date: Fri, 12 May 2023 07:34:18 -0000

On failure to allocate from grub_relocator_firmware_alloc_region() in
malloc_in_range() the function would stop enforcing the alignment, and
the following was returned:

lib/relocator.c:431: trying to allocate in 0x200000-0xffbf9fff aligned 0x200000 size 0x406000
lib/relocator.c:1197: allocated: 0x74de2000+0x406000
lib/relocator.c:1407: allocated 0x74de2000/0x74de2000

Fix this by making sure that target always contains a suitably aligned
address.  After the change the return from the function is:

lib/relocator.c:431: trying to allocate in 0x200000-0xffb87fff aligned 0x200000 size 0x478000
lib/relocator.c:1204: allocated: 0x74c00000+0x478000
lib/relocator.c:1414: allocated 0x74c00000/0x74c00000

Fixes: 3a5768645c05 ('First version of allocation from firmware')
Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
---
Changes since v1:
 - Fix one instance to use ALIGN_DOWN().
---
 grub-core/lib/relocator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
index bfcc70dac3cc..725bca7c3c10 100644
--- a/grub-core/lib/relocator.c
+++ b/grub-core/lib/relocator.c
@@ -744,7 +744,7 @@ malloc_in_range (struct grub_relocator *rel,
 	    {
 	      target = starta;
 	      if (target < start)
-		target = start;
+		target = ALIGN_UP (start, align);
 	      if (target + size <= end && target + size <= events[j].pos)
 		/* Found an usable address.  */
 		goto found;
@@ -761,7 +761,7 @@ malloc_in_range (struct grub_relocator *rel,
 	    {
 	      target = starta - size;
 	      if (target > end - size)
-		target = end - size;
+		target = ALIGN_DOWN (end - size, align);
 	      if (target >= start && target >= events[j].pos)
 		goto found;
 	    }
-- 
2.40.0


