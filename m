Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oDzpj-0003sj-IB
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2022 22:53:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52522)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1oDzpf-0003sZ-Jm
 for grub-devel@gnu.org; Tue, 19 Jul 2022 22:53:04 -0400
Received: from mga17.intel.com ([192.55.52.151]:58854)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1oDzpc-0002od-Tt
 for grub-devel@gnu.org; Tue, 19 Jul 2022 22:53:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1658285580; x=1689821580;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=QlIgUB2T8yviuJAtAZ5QX7KWfev9mj+3xuEjayFZPp8=;
 b=bVLuGG7rnV1irrLdMw4FdkGMD2EgsN2qEme8AxGnK0P3WAXj9TTwEWsx
 ckpxxzAQecEpW28EUvX8KGtEZxzN7EPfz/F74QqO/2i6dYyFxUe1CSwHk
 YuEuShXvdSzLRmckyhqfro3CvjwdEKzVDM3H2+o2rfPlbly+0cnwCCYi2
 X09c8eDJ0xCQKADJuNxhz4QdWvcjDBMOp9fUIXD1DYqca8T1cohwB7jK1
 AYvHAY5kWHtjAkt6Axuacxch+PrjiTOHu6O8lQd4Lm9TV3VeqlhKJeDo2
 wsFnBvjRgwSN44t7KnL2uu1HpoNwrAxg9iuEvcwaa0y67+a7aAGv+yYid Q==;
X-IronPort-AV: E=McAfee;i="6400,9594,10413"; a="267063146"
X-IronPort-AV: E=Sophos;i="5.92,285,1650956400"; d="scan'208";a="267063146"
Received: from orsmga006.jf.intel.com ([10.7.209.51])
 by fmsmga107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Jul 2022 19:52:57 -0700
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.92,285,1650956400"; d="scan'208";a="573118334"
Received: from orsmsx603.amr.corp.intel.com ([10.22.229.16])
 by orsmga006.jf.intel.com with ESMTP; 19 Jul 2022 19:52:57 -0700
Received: from orsmsx607.amr.corp.intel.com (10.22.229.20) by
 ORSMSX603.amr.corp.intel.com (10.22.229.16) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.28; Tue, 19 Jul 2022 19:52:56 -0700
Received: from orsedg603.ED.cps.intel.com (10.7.248.4) by
 orsmsx607.amr.corp.intel.com (10.22.229.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2308.27 via Frontend Transport; Tue, 19 Jul 2022 19:52:56 -0700
Received: from NAM11-BN8-obe.outbound.protection.outlook.com (104.47.58.169)
 by edgegateway.intel.com (134.134.137.100) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2308.27; Tue, 19 Jul 2022 19:52:56 -0700
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=QWa73G/XdsiL95YNzGa0JB9WB9lpR6K9OBj5lntWWj7FhOL4Q6tYOJAn287/T6qOPHKTG9nv292NdWXEDCtmh1lCA8Pg4iZEvSgEWO5B0TXQ4Yy9gezmQyZWZLeKCx38efl24YphVEumpIzCA0ST0INQx25LG+3JJIFoH6Qp+HBF1rYml6oMInlmzoive5WGZXRDrfcpoyrq5Gv0xHmLeQMbUXsRwd6A3haMob2soWZgJ9+LfSam4+1uWJn9TQuH8T+F3M6U6yAPJBIKVgbCDDIhwWmHPd5RjwN4VxXUZvEPhnRu3E5Gy9xBjyoDeP4XDV1CZSaEUAPUHuT/2aiwzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9nDPnFDa/R9rxTN2MEzIGeooHXviTltWTT4EYE0cWsE=;
 b=adtHfZSSZmrg31l9yMy+MtKA7EXnX58ZsEPVLlFpsKvJvQMVP3f+fDeaXo3ZgoDnfs3JFBpkhA+lcjKZAw/ie64RML9djXlSXO9rb/m8GCPWhBQzdWpsUf1o/LUJ25WFKlyroJlk8Z6+tz2l92TFKTUd5zFzxBQbcsTOUK0FMiZpx6JRNIYVLwBNAo/HBYMlILFmkRjDSi4b340heMIDHg7DdEdYLiNnGNKW9H+niKkO8yzL6lGj9s7+0WLNOJROuBkTQ4cjRFwURZ68yrzA6YU3RfzNY+XCd89ttJg7tVsqlAPPaBNmdNL1HkDW1mvR392zAXr97q5O28F6+TRiEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB3674.namprd11.prod.outlook.com (2603:10b6:5:13d::11)
 by MN2PR11MB4446.namprd11.prod.outlook.com (2603:10b6:208:17a::30) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5438.15; Wed, 20 Jul
 2022 02:52:53 +0000
Received: from DM6PR11MB3674.namprd11.prod.outlook.com
 ([fe80::e1ef:c7d4:f85e:8547]) by DM6PR11MB3674.namprd11.prod.outlook.com
 ([fe80::e1ef:c7d4:f85e:8547%6]) with mapi id 15.20.5438.023; Wed, 20 Jul 2022
 02:52:53 +0000
From: "Lu, Ken" <ken.lu@intel.com>
To: Daniel Kiper <dkiper@net-space.pl>, "Lu, Ken" <ken.lu@intel.com>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "Xu, Min M" <min.m.xu@intel.com>
Subject: RE: [PATCH V4 0/3] Enable TDX measurement to RTMR register
Thread-Topic: [PATCH V4 0/3] Enable TDX measurement to RTMR register
Thread-Index: AQHYll0zPP/0K+Xt5EKbgJOnN6cFKq2FwLcAgADaF1A=
Date: Wed, 20 Jul 2022 02:52:53 +0000
Message-ID: <DM6PR11MB36747BFBF1BCF91CEFAE46E5988E9@DM6PR11MB3674.namprd11.prod.outlook.com>
References: <cover.1657673336.git.ken.lu@intel.com>
 <20220719135202.m64rwkzti4i6rqcx@tomti.i.net-space.pl>
In-Reply-To: <20220719135202.m64rwkzti4i6rqcx@tomti.i.net-space.pl>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-reaction: no-action
dlp-version: 11.6.500.17
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 2321e4cc-2d6f-47c6-1ca0-08da69faf149
x-ms-traffictypediagnostic: MN2PR11MB4446:EE_
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: O74N3NcaeHMDpPbKGiqqivMUmswhEJISocYn5N+SmcLC69JBRJp1Tn/a7py3yx7KJIw/bwhudPTdHAuObfBKFQh4+27806W1xudmi4GTJOpa+30UexbvotYnzawWaIadTAsDQhq93oGqowQmN8Fwy1a2JlYtaKTxOHKljtKnQrcsCqWmcohjMR2yqVcwxE9tGhV9uKQ0Qz55nX17M3baOfFQ5luJqva9ZgV1PTyP+qryvYLF0131w6tE/j6Jp6+XsjZJLH+CzqKPfK2QxDQYx5J2QaI6jY06S9XxsUPU5zhPyastIhUryPXEzn84SAG9Y8DF1k/AvBq37VS6igTx38EC+SqOYoLz6s7OWHZjPgk4Fcdy4GC/bOI1KIa1MP0CK25Bw6RnZP17N9sq8WH6IGR0+33SCRspi3Ivqfvp+vJVuJjxrq6pIEyXDzP4Zg3/Nyffzw5ZdMR0+WKmnZOWs/yCNhwdHEM5TOGwcwKqolM11goMeFBq2GvrqRScvi5aVfea94FoqvXbp7J90akocY8HCcUN6w5PuOz8tSNHpWMW1E75rgxw4Z1VwjU1a8A8Q/Ml7Uu7vqioZ8PwjIEfO+ND6iP2HhrVOemD2LzuGsVMI4yet77xj32l9VjnfU4iQj70xEy28bujUV4+iN7Bl+Mi7UispWmsbHp7d0pID3OXMEd4cT2zYh7fturnCWVNLVJYBUO2Lm8a8PeXzAAdUoOGBoOntkYS1B6LVyqu8KJvRHeicKLCnr0HNSeMxuO0r4a6nlHJlcJJ20/Muk22IHphuWPycCA3J2NZyX3mDOlbXk9i9LnphAOpX/AUZQgbilHIQRgzZNOwuSqMVSFS8YMnLeAuw7p1XrbTQtPAvUs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3674.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(376002)(346002)(366004)(136003)(396003)(39860400002)(38100700002)(82960400001)(122000001)(83380400001)(107886003)(186003)(38070700005)(52536014)(86362001)(33656002)(2906002)(41300700001)(54906003)(76116006)(26005)(110136005)(6506007)(7696005)(478600001)(966005)(4326008)(5660300002)(66446008)(8936002)(8676002)(316002)(53546011)(55016003)(66946007)(66476007)(64756008)(71200400001)(66556008)(9686003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?VvZ1sfSHXqZfe1etAw05vVOeM2TBYEh7CkbNPQmv7cLcHJsk1ZkKqQILdaFL?=
 =?us-ascii?Q?Zb4GmQ5rSf0YRa6JOmyfTz+4ov2U/G9QKgFvWSswEDKFIjYt5UN+rY5srNld?=
 =?us-ascii?Q?3AE9L0zPc/eYxlASo/1BgHLSXccHGlf+tl9/3+Ov4mG0KXKOaZUPsf6XnmoP?=
 =?us-ascii?Q?MWXFWmKVUm9eRdOnkkbXCUPnWj5jCLj2d88VTiJ0z5GWgFAMlX96b5moV1re?=
 =?us-ascii?Q?+ChPZYKIdjdWwezIWWnT55vaA499ck3vgusxsX1pjuqPPn3TNJHQXf4bSMxt?=
 =?us-ascii?Q?JNwfeOTCNkz5atJRE6mOav1X7T06C932BCaebe9r6cfzAyLTQe/jjKkvzb0s?=
 =?us-ascii?Q?CWKArJ+ABCDe4kik+a7hleW6yX97Bo0dxmcwwXESNgvMOAmUvMQBOckHej3T?=
 =?us-ascii?Q?3xTQDOFzDV9Acn07ESujglqjCDrNhnRfWmWpIVKJwxQTYCu19PoXoRKPxamU?=
 =?us-ascii?Q?J8c6gyr3OBfKH2kRG9XfYNPC9y2GYtota0SSUAQBGq1OGccde5ds5dTJpRRl?=
 =?us-ascii?Q?mpjlsIgu4DElpXxM0BSyyJuP35n1P6QTp3M/zIpIaYTrKtWmvxOK1wpK6tMT?=
 =?us-ascii?Q?NebVYCxaYFn73Exdfbw1Hdb7+4WCv/Q1xWpmQbWguVQc76aerysmyArxIpki?=
 =?us-ascii?Q?ttyGlHWlw4pMpjfEfzF58/BLE2dbGTvocfJFTRuSmurTIxw72Rs5TFq+0Wml?=
 =?us-ascii?Q?9+rVIbWHmlWepEvkKq0mAxVTSC97WPZZtzpBlOdUCn32Hzokj5+/c+U7t3DN?=
 =?us-ascii?Q?66tF1dvaepa4uD0LLRrTYmzS1IU6o70n4xB+jHQNMC1S4OLa7tmQica1wo49?=
 =?us-ascii?Q?5ce76pa9yjC5De+4k4DmQWrq3w4AOp/3Fq1l463Sy5qekMflCGIguPteO6hi?=
 =?us-ascii?Q?GXifsvT24ahY0669fgBDxpPwN5N4Nl7t+3ZxJTJIY8ZOVcdb82rNZdibi509?=
 =?us-ascii?Q?4i5K1khwhiqTSHOsOd8daZWqT2HufSe/BNoedT11J8CfLW9CYDV8WgUAgBF8?=
 =?us-ascii?Q?BXOvCnzUF0Fw/3S44VLeiMZXrsJyIJxcNs0LRBlNbsN3PrUXqDb2/YWS7xEx?=
 =?us-ascii?Q?RQ+MttfAfyHBdfZvMkzQceSq+M34fGIQyRCh8HVunCM+Usx+V+GsRmF8cxyZ?=
 =?us-ascii?Q?Ssh0GAv7jUl9H+QiRbLD3FWo4hi2d6kTFbb9v1VIWkV0mgr9nahXmJtP3csG?=
 =?us-ascii?Q?XanhbOFHrqyA2KCB+tBI6KPWPQU8nC/gNhh9D5f8Nt5/tE7AMzHcVoFKHb42?=
 =?us-ascii?Q?OyBCZ4jOMy7L4CV0JMiYpGrISneJkYkiBqV5EXelyCoBkjuex0DTSqwpJWOZ?=
 =?us-ascii?Q?5l0rbrzB2vvUrZvZExLRjIuW3J1Q77nd6iNMCalyJE86DdPfqBlZzjtqQo+R?=
 =?us-ascii?Q?PVdm9k9q4QOzgyDQQ+q85JmEkVecXiCAKC5B13lSGYfbsy6a2u654oG44Q1m?=
 =?us-ascii?Q?cJuYV8Baz+RQQCHSVS6ER89JKD83K1qtTpPXoNAper5a4Op+KXkBf7c2wghA?=
 =?us-ascii?Q?dO7+vX1w5ugQS2OTPZNiP9TyBbNpbEutXsf8jgP+XnrOZnVixM642hnos3Dp?=
 =?us-ascii?Q?HHqEE10JD2bMHIb6p0w=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3674.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2321e4cc-2d6f-47c6-1ca0-08da69faf149
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Jul 2022 02:52:53.6718 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LqedUK0lEKq37XEe9hamoxpCfmU+xvYduf3gX1wcB4W0QINpQiLHb/Q+rtYHiGSaoMeJv2kRdjxLF9aSlvSY5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4446
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.55.52.151; envelope-from=ken.lu@intel.com;
 helo=mga17.intel.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SCC_BODY_URI_ONLY=0.833, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 20 Jul 2022 02:53:05 -0000

> -----Original Message-----
> From: Daniel Kiper <dkiper@net-space.pl>
> Sent: Tuesday, July 19, 2022 9:52 PM
> To: Lu, Ken <ken.lu@intel.com>
> Cc: grub-devel@gnu.org; Xu, Min M <min.m.xu@intel.com>
> Subject: Re: [PATCH V4 0/3] Enable TDX measurement to RTMR register
>=20
> On Wed, Jul 13, 2022 at 10:06:09AM +0800, Lu Ken wrote:
> > Intel Trust Domain Extensions(Intel TDX) refers to an Intel technology
> > that extends Virtual Machine Extensions(VMX) and Multi-Key Total
> > Memory
> > Encryption(MK-TME) with a new kind of virtual machine guest called a
> > Trust Domain(TD)[1]. A TD runs in a CPU mode that protects the
> > confidentiality of its memory contents and its CPU state from any
> > other software, including the hosting Virtual Machine Monitor (VMM).
> >
> > Trust Domain Virtual Firmware (TDVF) is required to provide TD
> > services to the TD guest OS.[2] Its reference code is available at
> https://github.com/tianocore/edk2-staging/tree/TDVF.
> >
> > To support TD measurement/attestation, TDs provide 4 RTMR registers
> > like
> > TPM/TPM2 PCR as below:
> > - RTMR[0] is for TDVF configuration
> > - RTMR[1] is for the TD OS loader and kernel
> > - RTMR[2] is for the OS application
> > - RTMR[3] is reserved for special usage only
> >
> > This patch adds TD Measurement protocol support along with TPM/TPM2
> protocol.
> >
> > References:
> > [1]
> > https://software.intel.com/content/dam/develop/external/us/en/document
> > s/tdx-whitepaper-v4.pdf [2]
> > https://software.intel.com/content/dam/develop/external/us/en/document
> > s/tdx-virtual-firmware-design-guide-rev-1.pdf
> >
> > Lu Ken (3):
> >   efi/tpm.c: Refine the status of log event
> >   efi/tpm.c: Uses grub_strcpy() to replace grub_memcpy()
> >   efi/tpm.c: Enable EFI_CC_MEASUREMENT_PROTOCOL
>=20
> There are still some nits but I will fix them for you.
>=20
> Anyway, for all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.co=
m>...
[Lu, Ken] Thanks Daniel!
>=20
> Daniel

