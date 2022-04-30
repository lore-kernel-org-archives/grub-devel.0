Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nkbBF-00061O-7g
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2022 20:41:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60494)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1nkbBC-00061C-DU
 for grub-devel@gnu.org; Fri, 29 Apr 2022 20:41:46 -0400
Received: from mga11.intel.com ([192.55.52.93]:24612)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1nkbB9-0003QZ-TS
 for grub-devel@gnu.org; Fri, 29 Apr 2022 20:41:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1651279303; x=1682815303;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=alcNucMtAXgBnM3xR/W+e0RzxC1BRG8oo3mCFb2Wczo=;
 b=Io+aVADF30xHIi5wiiM9envyQCe0YgbA4vCWqlJK0zLjXo+2pVCq5P/F
 XxAVuJo/vY1Iiwl0kaqmpZeVEoFmCdGG8RS+Kn/XNCZkOB3aC/EyyDEa2
 3ouT8h7SImqMxFd3CZ9TPn5rZsBFPLtu2y5J4Wm8EWlVcsJAmeT3IQPVl
 GlkJuMD0ULlwUmvILXc5o5RRnU9niRe3QzKcbKcFEE8RQCGaJIFtL0gMA
 v4GM5+5YnnhNebyi09IMVyPmznyg8a+986kEFvDzIllH/ZNlSq1n0nwbW
 nqvq1tR9V6J9bCnIxxFUF9oFsjFmwDZaGEdIDWN8o4rl7uaIpPbmh+RGS A==;
X-IronPort-AV: E=McAfee;i="6400,9594,10332"; a="264393070"
X-IronPort-AV: E=Sophos;i="5.91,186,1647327600"; d="scan'208";a="264393070"
Received: from orsmga003.jf.intel.com ([10.7.209.27])
 by fmsmga102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Apr 2022 17:41:37 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.91,186,1647327600"; d="scan'208";a="515101649"
Received: from orsmsx606.amr.corp.intel.com ([10.22.229.19])
 by orsmga003.jf.intel.com with ESMTP; 29 Apr 2022 17:41:37 -0700
Received: from orsmsx607.amr.corp.intel.com (10.22.229.20) by
 ORSMSX606.amr.corp.intel.com (10.22.229.19) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2308.27; Fri, 29 Apr 2022 17:41:37 -0700
Received: from ORSEDG601.ED.cps.intel.com (10.7.248.6) by
 orsmsx607.amr.corp.intel.com (10.22.229.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2308.27 via Frontend Transport; Fri, 29 Apr 2022 17:41:37 -0700
Received: from NAM04-BN8-obe.outbound.protection.outlook.com (104.47.74.46) by
 edgegateway.intel.com (134.134.137.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2308.27; Fri, 29 Apr 2022 17:41:36 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=giFMAv6fCopmOyH0nabVefabF4akJC378FY+HCMpHpmcd4tRJcyNxZhtyVquFR6im0S94jS1uhUbnBf/mERYKrZuX2Zaq5UTix9p//PdaiIuaEplTiToHg1E/LOqITFbxa/y9V56YAmqdU88q2tHbiVDDfNFCcxPTn5zjGjQBYuBoRFBqDWOP1A5k7qrB6pDxzdmFvek3E6d7dAgdscGKd6INRJ7injNBG+nei2+e/sKWSaaKKUS0X4YbVo9BAs3D00nkoIsXtjf0fpCXNy2y2LBmVGAVhf9b99XJD16E7ubziwJyTW3cBb3hm/u7+iyMRe3sXXyIGsaLZ8sbCgrtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=alcNucMtAXgBnM3xR/W+e0RzxC1BRG8oo3mCFb2Wczo=;
 b=NTd4hi9YyIQf+IVs5xTcKxDZ/fXRwTcb7jvFAg02o9kdAJijealxv8BivYFlOKZYJwsZaanzclCH/mObjj+D5GaZG7xXzp42rCuRBBMcq00bpm7XaJDBQEm29kfN0GVJU6E/D+qXn7U+KM5pgEAxJG/7AwfODGe0Xkz219gchsmKomzxlBuIVGY4V2LhSxAx/TIWHkj/NZ7azVBMgom98gtkb3EEYg810oqFMENXF1gbVEg3zNhCOdg3yti9beLVqpMbqN6QVZCBhHXYbA5mOc2tmVVbsKGQKPCAo+krHho74A/bJOk5gzPcRtU2BRb41LMTNMAFkw0sU+6SmTpcCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB3674.namprd11.prod.outlook.com (2603:10b6:5:13d::11)
 by MWHPR11MB1263.namprd11.prod.outlook.com (2603:10b6:300:2a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5186.15; Sat, 30 Apr
 2022 00:41:34 +0000
Received: from DM6PR11MB3674.namprd11.prod.outlook.com
 ([fe80::8d00:4f24:dfb7:4cee]) by DM6PR11MB3674.namprd11.prod.outlook.com
 ([fe80::8d00:4f24:dfb7:4cee%5]) with mapi id 15.20.5186.026; Sat, 30 Apr 2022
 00:41:34 +0000
From: "Lu, Ken" <ken.lu@intel.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: "Xu, Min M" <min.m.xu@intel.com>
Subject: RE: [PATCH V2] Enable TDX measurement to RTMR register
Thread-Topic: [PATCH V2] Enable TDX measurement to RTMR register
Thread-Index: AQHYN3AiWW3mG96VyUWRVgBqAi7E7q0EGZUAgAJuMdCAACp9gIABNJKg
Date: Sat, 30 Apr 2022 00:41:34 +0000
Message-ID: <DM6PR11MB3674E38C95E55BC6494E012598FF9@DM6PR11MB3674.namprd11.prod.outlook.com>
References: <20220314065222.897438-1-ken.lu@intel.com>
 <20220427143650.j63svkfufzucowl3@tomti.i.net-space.pl>
 <DM6PR11MB36744463AD0A3D072ECF5EC698FC9@DM6PR11MB3674.namprd11.prod.outlook.com>
 <20220429061549.lg3hrusgpj6y42ts@sirius.home.kraxel.org>
In-Reply-To: <20220429061549.lg3hrusgpj6y42ts@sirius.home.kraxel.org>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-reaction: no-action
dlp-version: 11.6.401.20
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 94ad5204-2ed8-4492-14c8-08da2a422dab
x-ms-traffictypediagnostic: MWHPR11MB1263:EE_
x-microsoft-antispam-prvs: <MWHPR11MB1263089B64559904F913DB5798FF9@MWHPR11MB1263.namprd11.prod.outlook.com>
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: QVqPYNFD8JNKrzffYIjh3Sv1V/MehDokEtK/1seRsyOcspslkZYciNnPqYX9ZWhYtk5xAbIPjaBsLIr5gPeS05cW4uCxVv5Nw01OABYEMuFZnhD7FTkmDHNAMH2ShA6Ld6VH+7aTbixVqpu2yflKTUMwlaONXO4SYqLlplECj2TsjgBwQAnfGGrld+ZeehJbfVQVQ+fPFczcRosb6Scqoif/7sz5bLpvIKfU6T+QroPXa40OD1yZcf9uuH84/I089zCOqB+HIx/8pYgZNFSG0V1SGW1zGbgLU2hoG1dXYMLrYIu7CsqhvtFB/U0YZlB6GLmUCPnzKXEp6UxJou7UsD00aUDygr0lB7eZxfSTvoWg88yvfd8bllkliN/0wnqsFHjkKzD6XVfbmF/jCZOZvfVwz/xoCH33jGlmnIS55P9vUW6gjfAIWPRY9vRA9y/i4yyZSmUbikUrNRlFuB4J7DQM7V6txorMDjGmzF4QLmHLzMPJBd5v4Vv+YBvPzq8n6ypI9Q2iczfX9oPmBL1/3xm7/taSU82x24TcsZy3xWtahfSu159ovuMWHvOH+7aHg3B0tBzo4K5fmTEYw96Q5TYUvbcobD0S7y6Q8w0kwuGy9xRb3dNv3hQzIPR3heoJFN+XEYIY/ZyCQJONgsJ08AyF6j//Dt+YzQZ8+ccCv9VNyr+Ww7O0ZQvPf3q2E8N2uZGTkIkd+BcX8vEDWgxZ5+TXXYXUtao144IuIYRFGWl5CEn1iVWyH51JpCZH3zm+su5S/28zqmPzT3IXxSRKC7HL4Ihjwzp1y5+ajLFBy/0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3674.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(76116006)(64756008)(2906002)(66446008)(66476007)(186003)(82960400001)(83380400001)(966005)(107886003)(4326008)(38100700002)(38070700005)(508600001)(9686003)(7696005)(52536014)(6506007)(5660300002)(86362001)(8676002)(6916009)(66556008)(122000001)(71200400001)(8936002)(66946007)(316002)(53546011)(33656002)(26005)(55016003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dUx5M0NHa0pXbHNENWd3YU92SnFNSmpnSmJtK2xHQldneTF1MHl3QTUzUGQx?=
 =?utf-8?B?ZnNuTWJGTDh0VDBUYjhoUHZESzZiT0NqTGxqbXdHeUhidit2WVhDcUdteHFr?=
 =?utf-8?B?NnVJQjI5MnQ2UjZTSGhTckZKdUdsZTVFME5UOXd1bHp0NzFJOFBnMW5YYnEv?=
 =?utf-8?B?UnFGQk16aEF6Wlg1YTFuL2hRYWlYY1JDRlpxOUQvMlZxZTJUTVBFVHFVeDFv?=
 =?utf-8?B?MVdLa1Z2MnlOWTd4UDIrK0dVSi95RFI0ZWRTSVZQQVgxYkhBVkliK0svSmVT?=
 =?utf-8?B?dW9nQWlkVWlBbVowWkRZaHlxNTJiUDkvTzFYeVBIZHFwazVxbWpHamVTNmxB?=
 =?utf-8?B?N0ZwcXVsOUY1TURZQ0NXNW5RbVIwWUZnQXI4bVlScFdGUzZYaHo3NFBuRkxB?=
 =?utf-8?B?RytoZU1lV3ZBdkcxUnpmTkV5QWVwWjV3UUtkUmRZa3hPZEN0NGo5c2xHcXI1?=
 =?utf-8?B?b3ArcEd5M0pNbTg3OWtYcVVZaWhjS0tZRWQzeFQyYitnZVpnNlZERlgvL1Vh?=
 =?utf-8?B?Q3crTlRLUFZjUldxRlc2MGM1MVNFUkphM0piR0JscTlzcnArQW5KaExxa1Fs?=
 =?utf-8?B?bkpIL1djekpaT2Vyck1nTytHbXZHQXA2dzRoZjFKaytubURIM3NkdDJvTk5o?=
 =?utf-8?B?dkg3Sk9TbFUzMWFlMktrZlEvUDhZeG1yZzYwd09QR0hmUStIbXA1NEhmd05S?=
 =?utf-8?B?ZngwcHJFNmFOc2lxUnZZVUJwR01aWW15ZzhMM2xEUjBwNXRidEhNZUFDYzJK?=
 =?utf-8?B?ZTBjRk90Z2RHWW9YZE5tOTlKeDkxL09JK245THhmQWlJOWI4NTN5NFhSWm9Q?=
 =?utf-8?B?LzVyaXkvb3ZMQ2JCRXVRUkduMm1JM0VPaWxtZnJzUUNGNHpOYnQrdXhRRUYx?=
 =?utf-8?B?VzZ4SDV6Smk2YmgxUHVZeEhQUmphMW83dzRSdjk1M2VjK2FQaFhZYnRWZjJV?=
 =?utf-8?B?YTlXVFFBWWdjcjQvMnI2ckNEeW05cHQ2ZXhva2dPTHN2dDJDOXd0YmxKZnhn?=
 =?utf-8?B?eXZrbUUvbmtCVjl1QVMvQXJKdFJ3OEcwalpsNkpSbUZGSi9mT1ArdjFpbXlH?=
 =?utf-8?B?SVY0Ykt1b1NFcldGMjlabTN0cVU5YUM5MnJnbDVJTC9Ib3hqdG5LUHIyNGFB?=
 =?utf-8?B?dkk5bTcyZk04SGpodFdtOWFiQXZrUFJOVVNHd1czNHNIR2pTaHBZaFZMLzdD?=
 =?utf-8?B?WmNHWFBDaFNaQnRJUWtnZ2RiN3YrdEJwem1QdlhRTytGZTZDcGFCK2hic1ds?=
 =?utf-8?B?L2Z1N1FFNHNoazdNU3BNdmFNRURoSzl2a1ZKbUVwclVmTUtyNUZBOE56QzVE?=
 =?utf-8?B?WEJiMy9GdHoyTDZQUU1HK0xrbzlNdGZFTU5RbkFqQVNBdUVSTTFyZndRTFdS?=
 =?utf-8?B?d0Z4Y3RLZkFBNGI3d0ZVcHNkNHE2UnFUNFNESFhJcDF6NmRyaWZXa3FuTDJN?=
 =?utf-8?B?Z1k0U0N2YmkxQmdudmVKZ1FRU2F2WUN6c1duNFhoUXpUTG5tUzlHYmFrMVV4?=
 =?utf-8?B?ZExVajd6OUVzSnVkNTVWTTJNaCsveW9BTTNEK2hEYWZyc0RnUk9PWFo3T2h6?=
 =?utf-8?B?eHFGOUwvT0FhNnQ5SEFjMnNjN25HTlRhT3FXd3hGdFZwcnRpdTJDbnBlS2cr?=
 =?utf-8?B?Tlg3VDJpei9HckNGMjFxeEhaNVpKSWpKQ0xaVFNUbjdWcDF4SHd5YU9jQXk4?=
 =?utf-8?B?Yk1oaEdMNTVObGQyaFRmT0tVL3diUGt4TWIrVHlmR1JnMlpISEVJWlhOYXJm?=
 =?utf-8?B?RGNkVzJyMW5OV2EvVGVrV3hiQzZFdC8xbUR5ZXR1bVZ0Q3pFMEtnem5OMUpL?=
 =?utf-8?B?K09uUmFYU2JIem5HSFpKYVVzMDRsa0UrSHljbUlHR0UwYzlHaXBTb2hOVTJ0?=
 =?utf-8?B?bS9QSk5EbXlaMmVkMUd5Sm9NaXQzRTRHNmV3WlZOODBDdk9EanVhYzhuZHZT?=
 =?utf-8?B?SEE1WEp3enk0R0FLM2tZMStGK1F2Uyt6TkVsYmRTWnRWYjZCNFBHMFVVNFpw?=
 =?utf-8?B?S0VCWmMxZ2p4NDlsZUU3SHlFQ0ZPOE0xampnNHdvamNnT2g3UWxhRi95cjNr?=
 =?utf-8?B?ZHBvL25mOWlSMkRkZXBoM0FRSHFTNWhwWWxFY3V5d2c0bTJ0U3RWUmVzVXRQ?=
 =?utf-8?B?eEZUdW1ueHhnZ2NCMGk5SmQ5bXZHeE5CdXBlWGd2MWpBblhMcUlOV3lJS3Q3?=
 =?utf-8?B?TWhqWWhiMUhTVmJ5ZWp1Zy9JbFE3VGxUMUU4T3QxWWwrM25tMGZEOWFmTkdV?=
 =?utf-8?B?RGJRdC9QeTBuN1c1ZlVBeGc4SUdzSExSZGpPVTBVWWIxUHpPYTdoWmpKVTRh?=
 =?utf-8?B?NDQ0NGdQa2NPclZ2WUFCTzc3eWI1ZGkyV3YxTHoreHJqek9hZzlCZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3674.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94ad5204-2ed8-4492-14c8-08da2a422dab
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Apr 2022 00:41:34.8272 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1tyJksursrn2POvxhrb1sdOfvWuRj0wz88Bl+xx1Scu3aAlYo/8UokLWv1PWUqSCGuZdtIm+5UpgOMZuMCkpZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR11MB1263
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.55.52.93; envelope-from=ken.lu@intel.com;
 helo=mga11.intel.com
X-Spam_score_int: -71
X-Spam_score: -7.2
X-Spam_bar: -------
X-Spam_report: (-7.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sat, 30 Apr 2022 00:41:46 -0000

SGkgR2VyZCwNCglUaGFua3MgZm9yIHlvdXIgY29tbWVudCwgbWFrZSBzZW5zZSEgU28gSSB3aWxs
IHVwZGF0ZSBncnViJ3Mgc3RydWN0dXJlIGFjY29yZGluZyB0byBLaXBlcidzIHN1Z2dlc3Rpb24h
DQoNClRoYW5rcwkNCktlbg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206
IEdydWItZGV2ZWwgPGdydWItZGV2ZWwtYm91bmNlcytrZW4ubHU9aW50ZWwuY29tQGdudS5vcmc+
IE9uIEJlaGFsZg0KPiBPZiBHZXJkIEhvZmZtYW5uDQo+IFNlbnQ6IEZyaWRheSwgQXByaWwgMjks
IDIwMjIgMjoxNiBQTQ0KPiBUbzogVGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRl
dmVsQGdudS5vcmc+DQo+IENjOiBYdSwgTWluIE0gPG1pbi5tLnh1QGludGVsLmNvbT4NCj4gU3Vi
amVjdDogUmU6IFtQQVRDSCBWMl0gRW5hYmxlIFREWCBtZWFzdXJlbWVudCB0byBSVE1SIHJlZ2lz
dGVyDQo+IA0KPiAgIEhpLA0KPiANCj4gPiBCdXQgSSBhbSB0aGlua2luZyBob3cgYWJvdXQgYWxp
Z24gd2l0aCB0aGUgZGVmaW5pdGlvbiBpbiBVRUZJIG5vdw0KPiA+DQo+IGh0dHBzOi8vZ2l0aHVi
LmNvbS90aWFub2NvcmUvZWRrMi9ibG9iL2QzNzJhYjU4NWEyY2RjNTM0OGFmNWY3MDFjNTZjNjMN
Cj4gMTIzNWZlNjk4L01kZVBrZy9JbmNsdWRlL1Byb3RvY29sL0NjTWVhc3VyZW1lbnQuaCNMMTAw
Lg0KPiANCj4gSXQgc3VyZWx5IG1ha2VzIHNlbnNlIHRvIHVwZGF0ZSB0aGUgdWVmaSBzcGVjcyB0
b28uDQo+IA0KPiA+IEkgd2lsbCB0YWxrIHdpdGggVUVGSSBvd25lciB0byBtYWtlIHNhbWUgY2hh
bmdlcyBmb3IgRXZlbnRbMF0gYm90aCBpbg0KPiA+IEVGSSBhbmQgZ3J1Yi9zaGltIHRvZ2V0aGVy
IGluIGZ1dHVyZS4gRG8geW91IGFncmVlPw0KPiANCj4gR2l2ZW4gdGhhdCBncnViIG1hbmFnZXMg
aXQncyBvd24gY29weSBvZiB0aGUgc3RydWN0cyBhbnl3YXkgKGluc3RlYWQgb2YgY29weWluZw0K
PiB0aGVtIG92ZXIgZnJvbSBlZGsyKSBJIGRvbid0IHNlZSBhIG5lZWQgdG8gc3luY2hyb25pemUg
dGhlIGNoYW5nZXMuICBUaGUNCj4gc3RydWN0IGxheW91dCBkb2Vzbid0IGNoYW5nZSwgc28gdGhp
cyBkb2Vzbid0IGJyZWFrIGNvbXBhdGliaWxpdHkuDQo+IA0KPiB0YWtlIGNhcmUsDQo+ICAgR2Vy
ZA0KPiANCj4gDQo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fDQo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0DQo+IEdydWItZGV2ZWxAZ251Lm9yZw0KPiBo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsDQo=

