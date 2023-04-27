Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ps3DU-0006eK-V8
	for mharc-grub-devel@gnu.org; Thu, 27 Apr 2023 11:07:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=4741af1c4=roger.pau@citrix.com>)
 id 1ps3DT-0006e0-EK
 for grub-devel@gnu.org; Thu, 27 Apr 2023 11:07:27 -0400
Received: from esa6.hc3370-68.iphmx.com ([216.71.155.175])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prvs=4741af1c4=roger.pau@citrix.com>)
 id 1ps3DQ-0004lX-Db
 for grub-devel@gnu.org; Thu, 27 Apr 2023 11:07:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=citrix.com; s=securemail; t=1682608044;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=tJEc1M9dcNPIIox89WEm0T4ZojjrxCMwC7RYqP6kuho=;
 b=PJdVMCvJPi7ehdDM65/XnFOYsWvJVDZ2d21xN9arQgnZm3nZTZrdkZi0
 rmvC2Xy9ONUeP7kvLowZdTGG1VebCbDcMPLQ7oBpcyEpH+JZGKYYK9Qg3
 twiOT5ZOEynWb6SglmjC+Gj9qxkMmbY20M9YcljFhPD0ev81xwWBgxRtG g=;
X-IronPort-RemoteIP: 104.47.55.176
X-IronPort-MID: 106427543
X-IronPort-Reputation: None
X-IronPort-Listener: OutboundMail
X-IronPort-SenderGroup: RELAY_O365
X-IronPort-MailFlowPolicy: $RELAYED
IronPort-Data: A9a23:KAzfhKPvRzUu52rvrR15lsFynXyQoLVcMsEvi/4bfWQNrUoq1zMPz
 jdJWGyOOfvcZjb8fN13bovk80sBvJ+EndZhHQto+SlhQUwRpJueD7x1DKtS0wC6dZSfER09v
 63yTvGacajYm1eF/k/F3oDJ9CU6jufQAOKnUoYoAwgpLSd8UiAtlBl/rOAwh49skLCRDhiE/
 Nj/uKUzAnf8s9JPGj9SuvPrRC9H5qyo42tE5ANmP5ingXeF/5UrJMNHTU2OByOQrrl8RoaSW
 +vFxbelyWLVlz9F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq/0Te5p0TJvsEAXq7vh3S9zxHJ
 HehgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/ZqAJGpfh66wGMa04AWEX0txPAWVq2
 /EjETsudSnAleGOkbu0esA506zPLOGzVG8ekldJ6GiDSNwAEdXESaiM4sJE1jAtgMwIBezZe
 8cSdTtoalLHfgFLPVAUTpk5mY9EhFGmK2Ee9A3T+PdxujeNpOBy+OGF3N79YNuFSN8Thk+Fj
 mnH4374ElcRM9n3JT+tqyry2rWQwH+gMG4UPIepp/lEvV2i/FcCEBZGcXGepuO81UHrDrqzL
 GRRoELCt5Ma+1a2RJzxUgO1pFaLuANaXMBfe8U24QeMx66S4AeBC3IsSSRIY9gr8sQxQFQC2
 lyIh97zLTpirPiOUXuW+/GMqVuaMCwYPWYEaSIeCwEY+dzqu4E+kDrIVN9oFKPzhdrwcRnow
 zuNoCUkr7oWhM8Pka68+Dj6bymEo5HISks/4FXRV2f8tAdhPtf6Ocqv9ETR6utGIMCBVF6ds
 XMYms+YqucTEZWKky/LS+IIdF2028u43PTnqQYHN/EcG/6FqxZPoag4DOlCGXpU
IronPort-HdrOrdr: A9a23:J7YfbaAuFNiN9L3lHelc55DYdb4zR+YMi2TDt3oddfWaSKylfq
 GV7ZAmPHrP4gr5N0tOpTntAse9qBDnhPtICOsqTNSftWDd0QPFEGgL1+DfKlbbak/DH4BmtJ
 uICJIOb+EZDTJB/LrHCAvTKade/DFQmprY+9s3zB1WPHBXg7kL1XYeNu4CeHcGPjWvA/ACZe
 Ohz/sCnRWMU1INYP+2A3EUNtKz2uEixPrdEGY77wdM0nj0sQ+V
X-Talos-CUID: =?us-ascii?q?9a23=3A98hqbWlhF8LElcKHCOjFbo1u+7nXOUflzHP0DUK?=
 =?us-ascii?q?DMG1KU4TWW1yoqapro+M7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AgjOV0Q90TVmOr4XkPSLKieKQf/15sqOANUA8q64?=
 =?us-ascii?q?Xo8LUEQZVPC2Y0zviFw=3D=3D?=
X-IronPort-AV: E=Sophos;i="5.99,230,1677560400"; d="scan'208";a="106427543"
Received: from mail-bn8nam12lp2176.outbound.protection.outlook.com (HELO
 NAM12-BN8-obe.outbound.protection.outlook.com) ([104.47.55.176])
 by ob1.hc3370-68.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 27 Apr 2023 11:07:09 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fU8cfCAsMBQTn+5Vsa8noKOFDgjnb7yIT8fLUhdPjClsJWsAYREzNFhYMnvskgTuBTqlae+Dr0A7IgJrxM9Ewc1t3PTt5Bu6o0btymghXpEeOtgQyKER0IUC5YnsyVEDr02L7hm22Hc6Lvu46XDWwYhL3ImkT2FOF7l73+xKrqE/tpnjTLG9I6Je9lT33ySPaSrz6fcOTaC12J+34GT/DaYKKbgETeRtj19ejAQpJIQgckIZ2t68DnR/9EJR5Ne7leOT6/qMk4FlGEoxX6DG1gbNCtCy4Yn59NlQBLBw1WHsB3CmxzGFokWfWPbcix5SXyASKBVgPoo49aSOnB+a4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/WiUqU/nxNf2yKDIP6LwWAcb6HzVJx1ySkpA7hwonnE=;
 b=hvZrIrzipZO/1eClNtVZmhRuuj61iOuBlMQNKferS9VSWhLI3g/bhYtx7MOdIbV7J/RuysFFbpu7TgnhdOrwyo32eLjqbrbDsoMMMIIUzfkyJSH3hznlQoIIjRYCttispVdjtR3q7X2eIzfFsJB11t0nfJKPrWPDNeHNNfToSljoxNr8O4WERmTJdJ3MAH9bcDvPlL27Jq4eQ6releIZEaVitRR57SeUG3RlbrXgzAfmxjftGYbNx8lQGyteY16UmHyLOZBg9hwH1xvKVSqDUhswJ21/Dpirwr+kfbwAxbeRR4ns61H9OUNxrPFZtoUYxJx+2lWhrVM64DA8WUxhHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.onmicrosoft.com; s=selector2-citrix-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/WiUqU/nxNf2yKDIP6LwWAcb6HzVJx1ySkpA7hwonnE=;
 b=k0XLd5dIo1hW987IBFwmcMfxUY/2Ju9wvUPm8WUpj0OSBoC99BxZppJwbOr2hafH0zJ3rlX7K5IIPRz8R/M52JvRITwOaao/NJ4tA9Z2ODvJlXSZU24TCQnFAf1ukIjAeDs5ZyLoRgDBbd6sKhndvnDqz2LoqtEChhoqEznXGP8=
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from MW4PR03MB6428.namprd03.prod.outlook.com (2603:10b6:303:123::8)
 by SA3PR03MB7211.namprd03.prod.outlook.com (2603:10b6:806:2fb::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6319.33; Thu, 27 Apr
 2023 15:07:06 +0000
Received: from MW4PR03MB6428.namprd03.prod.outlook.com
 ([fe80::51b1:f792:6ee3:330f]) by MW4PR03MB6428.namprd03.prod.outlook.com
 ([fe80::51b1:f792:6ee3:330f%4]) with mapi id 15.20.6340.021; Thu, 27 Apr 2023
 15:07:06 +0000
From: Roger Pau Monne <roger.pau@citrix.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, dkiper@net-space.pl,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 Roger Pau Monne <roger.pau@citrix.com>
Subject: [PATCH] lib/relocator: always enforce the requested alignment in
 malloc_in_range()
Date: Thu, 27 Apr 2023 17:06:54 +0200
Message-Id: <20230427150654.75519-1-roger.pau@citrix.com>
X-Mailer: git-send-email 2.40.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO6P123CA0007.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:338::9) To MW4PR03MB6428.namprd03.prod.outlook.com
 (2603:10b6:303:123::8)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR03MB6428:EE_|SA3PR03MB7211:EE_
X-MS-Office365-Filtering-Correlation-Id: 26ffd4d0-ba44-4ab0-f2a6-08db4731108a
X-LD-Processed: 335836de-42ef-43a2-b145-348c2ee9ca5b,ExtAddr,ExtFwd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: siwEPDRAt195S3Mgvu7eFEYoQsmrlH+ANKBhz8h+DiECxFwA5U0CQxdZVtMTbEjAErPP76rT3yWVNeOzpVXX0vHbeVg28ACVvypHhS44E3QHea3lpflFqzdtSPpK37rdwlRJx0MtnbY+qG01/Z89lS6mI/5gTGivIGJTk+5GMy+AetNDgum8BmYnDRb717+2aNWZU8cm8PxI2SpOk9dP4G1hIuweuebwANivwOjPWxvAlIKVCAjYwH7j2tMASADUMYABvuiIyySR79MWdPATfr78OgybKD7uc2tQirz7Ph0xjtl0+AIHnGIIWJ8w27JEkiOyuzI/WfdzhINfCiGlS86i56iO1ued+p9kf8oxWQrOHAdE8ZD7mVSa4yjFG5PrtQtYAJVQP96fbIHCMfsfdPQURpBfcHYdSY/wVJQYJdbrMag0oXcdRrDN6o2A20r8Cws0/xYQd3LLTiuoQtWlt/Me1i1XN30pO+eCkiGcmPz4ouHdLfMo1WraPFGm1HRivIUjpBTk989nJ+ZjmIiLj4CH6SwQeNe84y1to51+9BSa+4B0BUrBzI6xsOhKBYsP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR03MB6428.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(4636009)(346002)(376002)(366004)(136003)(396003)(39860400002)(451199021)(8676002)(66476007)(66556008)(8936002)(66946007)(38100700002)(6916009)(478600001)(86362001)(2906002)(41300700001)(316002)(6666004)(4326008)(6486002)(5660300002)(107886003)(26005)(6506007)(1076003)(6512007)(186003)(82960400001)(2616005)(36756003)(83380400001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WlFIYlFCakVrQlV6SEJoNEJUbldKZTlaVXUyYlVrQlFNVEpTNVg1ZXljekc1?=
 =?utf-8?B?azVGOU5vWFJYQm1BbWNIcWhLSHEwUExXMmtIZkZ4VVhQS1A4Qmg5N2VQc2Uw?=
 =?utf-8?B?TmpaQTlrako5OVdmSjlzRkVPSmZTZHNWenVXaDNCb1JIS3B5dXRvQTJ5YmFF?=
 =?utf-8?B?UWN3Nzh4eXJTa3JVTjdJV214c0xiLzAwdUdkbllCdVhhTEl3QUFQK2lHYkhh?=
 =?utf-8?B?REowSmd6VXBQQkR4b2FRUmFGWFR4czhIcU12c1RHaDhleTNJOVp3aENwcGd1?=
 =?utf-8?B?YTJPMmZLYnRsb0UvWTBVSU1mZHR6WUdrS2w5YWtYUEVQakd0NjhSVHd5Yk84?=
 =?utf-8?B?SDRGQlQxRk1QbElUeDhJU1BhUkNuVzlHMnVFZkR2VzhIZ1U3Qkp2eEhDL2JB?=
 =?utf-8?B?Wk9FMDFhcWsvL1pybWZlWmd5cGlnRnI3ZmZha1A4YWV2VUEwbXpiVTJjb21G?=
 =?utf-8?B?OUdaV0Z5YlRtWEd4aDlvY3lDUE44ck1hOWozQ2xoVDIxZEdXMHFyc2JhbUx0?=
 =?utf-8?B?bjVyZ3VsbWJCU3Z0VmttaWUyUTdKWnZ6Z21JZDIxRXBpSU5hT2FMTWFrR1dE?=
 =?utf-8?B?ZE9VWk1TYnZrOHA5d3p1dmFZRW1JWWp2MTNpVUxFWWUwVDk2bXNBV2dKZVhJ?=
 =?utf-8?B?cjh5Vnc1UUxFNkViZCtGMGdrc3JramlVNk5STnVGbHdRQk4wWWxha21qdnhr?=
 =?utf-8?B?WHI4MVVBWEFKam9DNFlvOE9aNGMxOFlONTdRNWE5Nm9YWlEyWms4S3A2ZDZW?=
 =?utf-8?B?Zk9pQVBjNHR6SlYzZVd4RkZ2NXlUbXZVaE81RzBWaDVzcVk0TFpXeVdOY1lE?=
 =?utf-8?B?MUR6NmpYUmtOVkp2bU9kbG1BaC9KQkF3MzFTQ1lPQUU2ZEF1T2dLakU3Rkt6?=
 =?utf-8?B?dHdLN0ZHay9MREZVaTFzeWxib0FaT20wbGhFdkUzakJKK1l4TVJmRlpYeVNH?=
 =?utf-8?B?L1hzT3BYOWhCb2hsUzVwU3ppUDdyWDk5Qm4yOGlXK3dyaVV4djVjQmdZcmMr?=
 =?utf-8?B?YlRoYmc5elZXeUQzL0sxeUV6UEIyNThlM05TbDRMOFJmY1N2N2x3dWVTdXNC?=
 =?utf-8?B?RUpKZm53OGdOS1NmMHpScEpYODhCMTRRNElabXpFT1FocktLUnU1L1NsUEZW?=
 =?utf-8?B?WHk2MVRiNHFYU09PNzVVZjFyR2RzMGhRWmp6UndsRUgrWlVpaWdoV1c1YUp1?=
 =?utf-8?B?dmN1eGRPeERrTVRiUno2cm1vdnplbERxVHpOeWpLd0tRaEZJcWhqOUIxUVNC?=
 =?utf-8?B?c05URnlNVkdROEVzd2prYjkxL0hqSUtaZ1YweGVNVzVENXUrL1hiaEI0UlJr?=
 =?utf-8?B?aSt1cy9OVnNnRDZJc0laUSszNjlVVE9PcEkwaUVSb3NBZUZMZWkzcmdiV1V0?=
 =?utf-8?B?dmY2a1VlQXJDZENFWkxNMnVHSzFwMjd1R0MvbUtENXpwREh6ektnbXpMMWlx?=
 =?utf-8?B?M1RWeGI3SDNxNkY3dWd6VUZzcFRTV2gzdWJ3Q1dQNUh0bEZuZVk4enVqZ2lp?=
 =?utf-8?B?aUJvamxodW1zQlFWdlh5UTN6NlUySTNlV3RIYXFRKytaY0lTeWlOdHdzeTlN?=
 =?utf-8?B?aWJPdXJ3aEhObm1oOGlwaFd4MzZtendlMGRPelBJanZZV1IwcENvNHBwa1lK?=
 =?utf-8?B?VHVKMzMwNHplcDl2UUwybGM0Y2YrQkNjOVd6RzJBMXhjUXZ3S0VkQ2ZWK1VP?=
 =?utf-8?B?d3VhYnJOQ3NqdUlUcFlqNEJyZmRLTGp2MVl2MXFnSW5OeFd2VDZ4K001SzhN?=
 =?utf-8?B?TFlVdDhaUkJDc0FPVHRJKzZtZkJNd25uZjNmR1k5Q2N2dFVkSlVKV1N5T3NB?=
 =?utf-8?B?b0RwbmJyRUZicnMvSkRhcEFsci9UamhYYzhsTW9PdU1BSmNVVzIzSlM1NFlE?=
 =?utf-8?B?bXRIMWsvMDdrU1lHbllZa2o5VnhLa1B4T1JISFhXamlEaXc3ZzhWbXRTQm5t?=
 =?utf-8?B?MzJCeTk1bFZEVlFkS2hKSFppSTE5QXF2VzdWbFNCc2g1cmh5WHJURlQyVTEv?=
 =?utf-8?B?RjdvTFRvdS8zMDEwaURyd0NJWkFWdWxTKytvRlFpb1B2azczbVRlMFZrcDJo?=
 =?utf-8?B?b3RCZkI3anBkbTFTNmhNVnBIS3p6dG1CQXlVRzJRVjdRMmxUbFVOVkFKK2Z3?=
 =?utf-8?Q?sB26C0krFgnVF4itdj53veajA?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: HXKvlEIG6EbwsTELjgwrzLfm8Ec5Yz3ZLn3Gx4nbOeHzLEDXpbSNsZ+1Vz+bOxS0LGQOReWLMgbyvI21CY4WLZTUM6Nk/XCu4B+k2UdH3KJ10p7HjoVTY2rEMUn5cfCB54Ui0OL3dasf6tI1YAxWjhClPPeMqur40AywaqD9jjupLcrm0WPdc63Es29i5mHsoSWVTnw5psHXxG8uGG5UIw47FwKrTeiqAp0/WGvWx6c5Ndub0uZAm+SGrBxwc/hh8IkLbUeCnPAizhu/jeS3vHu1vrsdkaqePT/a61eX6Z8I75h3lZsl6mM6phC5uWR4a918Uqo3fF14dQwKJ7AzodDKJwFosFe7DIEdBX7j6vOwbalDh6yAjwsuipO+uWFBHSEInf1aRdmF5QHPNrU8fzKJBIvNpy1FSAZeWXXFGl2wTh4NaxxK1uMqQNADd6FXXrHc7P/L1kbndrA29yDeqlUOt0gtnQkhHzuN/6Zt3t7AhuLB+UwMWLh+aSBNgUqeDcy4zStGByE72RLVwRdUqfmSWoHQg5pd31rcDQAkU+8On6gxfMddE+0IPXu7Y5nhW0ARRumKGOey8Xh5233mDZcSMxZRCsUOsfaJFd+/jTvxNrUok7a9uno+lDlg0yR/GU/6hkzLyNdC8LV6dFLpO/byYEIMaydcQAFNLwcOez10b29N7RJdajaLHdESdyxMiUoH4FvoO1FD7VhdH2FNd6eACtdqYXnzyPxQ7sN4wMDfbH2BSgteQcOS84j6vJnHSVcbiHcaiffy2z8yIUhuidwkcGdUeyQ+FDTVvKNts3VqTz4jBJUkdY+e/5sRWGMdjopRoWjKnj1zCR9MsKNcQA==
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26ffd4d0-ba44-4ab0-f2a6-08db4731108a
X-MS-Exchange-CrossTenant-AuthSource: MW4PR03MB6428.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Apr 2023 15:07:06.2946 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1mOmKXUVvA8M+MfqUHl4wYwOzelfr61dcTm4oKaSmmexgAnZtFwpaHbV1vzO3L85P2dRAmWtnH7nNalI6uC0/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7211
Received-SPF: pass client-ip=216.71.155.175;
 envelope-from=prvs=4741af1c4=roger.pau@citrix.com;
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
X-List-Received-Date: Thu, 27 Apr 2023 15:07:27 -0000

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
 grub-core/lib/relocator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/lib/relocator.c b/grub-core/lib/relocator.c
index bfcc70dac3cc..d8840682c19c 100644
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
+		target = ALIGN_UP (end - size, align);
 	      if (target >= start && target >= events[j].pos)
 		goto found;
 	    }
-- 
2.40.0


