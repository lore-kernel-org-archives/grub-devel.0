Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nRVRS-0006o0-3R
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2022 03:43:38 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60866)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1nRVRQ-0006kc-VE
 for grub-devel@gnu.org; Tue, 08 Mar 2022 03:43:37 -0500
Received: from mga04.intel.com ([192.55.52.120]:7141)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1nRVRN-0002LY-6I
 for grub-devel@gnu.org; Tue, 08 Mar 2022 03:43:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1646729013; x=1678265013;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/UIOn9GNjCkDs7XIPfdQL5Y6+1KZiItJQY50DCXaCJU=;
 b=TRdU3HMvDs8H074gmM7dIwUf+rB+3ff+HqKqbdUGMBdNsuGJxHJ9XTpQ
 11iokx1WErKMXwOTq6ZIP2Kq0ETvCLNCy5dap1y36J/xQwrJhtk2vWYtd
 J04sI2G00UlX9Gimc6EyvU5nHgFgE4OpW0uZnfQyfs14dg97PfU+GBrCT
 hC+YF05LkBOX/CoJQQmJF88bBvhQwdaB5gg3C7KyUYtAEEXAPrsdOT62u
 ttgEkuSoFNf9i4RpnWb5dCA3H4xn+aME5P4h1nKjeCzxTb45IRX69Q7KZ
 Fz8szPdATtzC/LhvyefdMsglHj//BNo84nrQr3Jw0frb/k5SK47u6RNX3 g==;
X-IronPort-AV: E=McAfee;i="6200,9189,10279"; a="253459555"
X-IronPort-AV: E=Sophos;i="5.90,164,1643702400"; d="scan'208";a="253459555"
Received: from orsmga006.jf.intel.com ([10.7.209.51])
 by fmsmga104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Mar 2022 00:43:29 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="5.90,164,1643702400"; d="scan'208";a="513026587"
Received: from fmsmsx604.amr.corp.intel.com ([10.18.126.84])
 by orsmga006.jf.intel.com with ESMTP; 08 Mar 2022 00:43:29 -0800
Received: from fmsmsx603.amr.corp.intel.com (10.18.126.83) by
 fmsmsx604.amr.corp.intel.com (10.18.126.84) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2308.21; Tue, 8 Mar 2022 00:43:29 -0800
Received: from fmsedg601.ED.cps.intel.com (10.1.192.135) by
 fmsmsx603.amr.corp.intel.com (10.18.126.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2308.21 via Frontend Transport; Tue, 8 Mar 2022 00:43:28 -0800
Received: from NAM04-MW2-obe.outbound.protection.outlook.com (104.47.73.176)
 by edgegateway.intel.com (192.55.55.70) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2308.21; Tue, 8 Mar 2022 00:43:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=G6EgkMjGKoELriG1AILF+d5e3ris2xHySeEMNQUOwb8aaBJVqPn0i4k4tpNkkD7U7TticQ68fc01IIo+e/mB3+XFZrY9ex0Wm1sn4B9F3o1i/U/QThsjL/yI7ie27FXEBskDmuJV4vKmyhwkWyHDDRhB0hf/n0WMubmmf9w4xQ+SMRXVMQmWiozhVfp/QT+sE2/1KXF2BocvXNGZQMWxMQkwj1u2IA19lGLwEO+5YwlVi4/amQ3U4AjeuQywUdCBKGTC8hYwMnNj8nvsPbaR0gtkavWBjykSfMnvFCqMzANaYgpDprNrJy+wql7W5HEWU70/QYPSXS8lVXTuEthufg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RmiEmJjWbV1eE6029kiY6DLgQf5ilK01YhNOrUOZHZQ=;
 b=BPU0DNp/uSGX7jcfVMFXrtcVXILMd4ALgG+5hSc4ZTc0fP8oschporOfByfQ4e3y2PC8cDv1/m5B+eCqFgKcr4w/nQ5SZOy5yiJffsG9Sz6Pel3w1sifRjcOARG+/aXte+yRLTWvBKJh1l8MyjlkYS2oBOSq7Z5rrNAAUviv/KAOFKnfsPSgTLgglUh+mXD+/HeEWQ57ZAb4VOIzFJsMPjuAv2iCx1Ha6Lf9qqkpUwmkm/8vyShKowhrpl+QhXnfNHte6FWtBjbI8W4pkCPKID5cYiwOA6p/xupIJ4MQeVO0KftFCinAo99vpxcKKtP+hqhXowDshhyyIpM//pbgBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM6PR11MB3674.namprd11.prod.outlook.com (2603:10b6:5:13d::11)
 by DM6PR11MB3739.namprd11.prod.outlook.com (2603:10b6:5:13b::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5038.17; Tue, 8 Mar
 2022 08:43:27 +0000
Received: from DM6PR11MB3674.namprd11.prod.outlook.com
 ([fe80::b5c8:afcd:ce9a:aca9]) by DM6PR11MB3674.namprd11.prod.outlook.com
 ([fe80::b5c8:afcd:ce9a:aca9%3]) with mapi id 15.20.5038.027; Tue, 8 Mar 2022
 08:43:26 +0000
From: "Lu, Ken" <ken.lu@intel.com>
To: Daniel Kiper <dkiper@net-space.pl>, "Xu, Min M" <min.m.xu@intel.com>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: RE: [PATCH] Enable TDX measurement to RTMR register via
 EFI_CC_MEASUREMENT_PROTOCOL
Thread-Topic: [PATCH] Enable TDX measurement to RTMR register via
 EFI_CC_MEASUREMENT_PROTOCOL
Thread-Index: AQHX/GCDnFpBHfUjsUWitxAoCw8iTqyjZRSAgBIaQtA=
Date: Tue, 8 Mar 2022 08:43:26 +0000
Message-ID: <DM6PR11MB3674AB4AABE2A7994EE61A6198099@DM6PR11MB3674.namprd11.prod.outlook.com>
References: <20211229030313.2487456-1-ken.lu@intel.com>
 <20220224184705.qpeqhwiamfmojth2@tomti.i.net-space.pl>
In-Reply-To: <20220224184705.qpeqhwiamfmojth2@tomti.i.net-space.pl>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-Mentions: min.m.xu@intel.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
dlp-product: dlpe-windows
dlp-reaction: no-action
dlp-version: 11.6.401.20
authentication-results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: cfdc9509-73ab-4b5e-f181-08da00dfb6ac
x-ms-traffictypediagnostic: DM6PR11MB3739:EE_
x-microsoft-antispam-prvs: <DM6PR11MB3739B733D6545EA9325C199F98099@DM6PR11MB3739.namprd11.prod.outlook.com>
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: I44e9FbbRR17kLK04hrSa+oydNkosUt+wLTH+oDZw3j7BFXRvPb5QBd2b6A702j1xt6H33HhPaTPdCLq97UppAvKCTWMcoONfhDpa3c1tlY3G+S5JwTMLraSVdZ1jXFrFLntysVleB4PlFlYU+kuo8r/p6MySQbOcXSTkbFSKrxJ3DxkB9z+Z1S4DVcKtCYH0RF4jkipYn6dlBEZS/RRPhkYu+0qfuu+jn5inENX391jGn9yAnZkKcf+8cIMQ0n6aPMBmWqFXGX6PSIm0Uep5pnRPJM2Vg0dJ6Enei9EtyAlCn8UaGdkJQZ545fZPhijTIqh5Zd7Rkc2Fa8GBCUvuGwEfOI7KZPwtvbSMGncRL0p5KSxJPFr8yzeU5VnqAMlLOmW3fIeqeieafiNvQufYH7NDokbkz2/VIjIhkQh2q8rGZ1AF8D9onii4jorsIT0Lbfq/k1pm/Pt4FK5Oc2RJ/LJXQtpDVZGA6PnP58bcPIXgB6o5HrQd7T6F0G7hYkk1yTFd6dHwrplcN8oQd7i4GZ8tRbd91Q4N0XYcFS0qPvOmpXgI0gynnmpSiHXAfWi3y02hJf/i72YpWHoXkl+mKgNSeERsTXdVYY//TEf3e569Kh2WfcxahdErpfebcy5ubiRsAqmtGFixKF6TrifjBvNb4WoyDPYKTlYF08Vp+nIvIPbkxNl+JhK0mDx3wELwQdCl48nxvLWb2Dxzw/9CqZ1N1Z2+xT8IqEua73Txt9yid37O0LxmxLL8fEhXqie54ll9IgbFDw55aRqXeRqhYxFe7JgqAZcwUBNWiLhuJjHABAesphzATWCEkEDiwjkalUJPsOoMvXjJ5MG7GGEN7PIzSXpsUE8ezRw12VrP9WZHRxiUhhligarx9jAfOxf
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3674.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230001)(366004)(71200400001)(52536014)(508600001)(8936002)(30864003)(5660300002)(66446008)(53546011)(7696005)(6506007)(9686003)(110136005)(82960400001)(86362001)(966005)(38070700005)(122000001)(38100700002)(2906002)(4326008)(8676002)(33656002)(83380400001)(6636002)(316002)(55016003)(186003)(26005)(76116006)(66946007)(64756008)(66476007)(66556008)(2004002)(15398625002);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?AXYrHIyFxtXta5XxzIEdnqqUs0dl/0effINLUM4GvWml7NGWEG0J1iDN5xRz?=
 =?us-ascii?Q?Ee9wa8QQEBrNVu4JsD9h2h9eRPIcRvVMJ6rx6cpyooW+5Uj+Utw03f62Rj+q?=
 =?us-ascii?Q?YI9DqT3/cS8xKihomcto+ffWkBaPgxa8doBmcikoJuHFVrt2GTpPvlz5567z?=
 =?us-ascii?Q?OchcWU+EKMAe4odsagmTciC9/jEFamx5QMF6hxdnvQCKe+rFfnpdI2xZBEtC?=
 =?us-ascii?Q?1cwCMshMM3elCbvi3fYp6aODX0lfHUv551Ck3FQ2mBHQA920K9xVj8hQ+Kot?=
 =?us-ascii?Q?dz54/AfGldD0QhSTye7ORxYtRwEINvwWqlG5cu8Lm5MGE/QAlNMql6sVcZ9a?=
 =?us-ascii?Q?UgjpsLuiywvkGriND1PFK2nYajDWWdqBG106Cg+Xm9DrxV65HZ/wWOl3pjsP?=
 =?us-ascii?Q?OQCRuSEY1v33txh/4wWIifuPc1FsDPib1NkJyYx7t/kCMwuUf2OKiJYqRtV1?=
 =?us-ascii?Q?K4I1d2ORCZUTzOSX4ykY6TKU9R4UWdkxKgsjyPU2MLkA2DSDBpos3uVn5GG4?=
 =?us-ascii?Q?IruhunRKFrur0k9nn7YwOQ+3TrzjqUG+m6HCXatYDx/ihjdQDPW7E8vI8unx?=
 =?us-ascii?Q?gTYHamne29efzt4psreU3H9M5lRdK8pn+ivhIriZuRhybdTG1um9UxH6QeFD?=
 =?us-ascii?Q?DCa+X3E2p44xcL+iNcCPbR/JJIq1OVTwF2BjAaIWBLTWZHQamG3NgOxWsqOd?=
 =?us-ascii?Q?xftLF5uBHEQb5WnskfiLmS76FJ3BcyCGCIamE0f7w9mHy/g0cSFwtE8eLcia?=
 =?us-ascii?Q?wWH1d4m2DVUf9oUhvFJvlqRvXxGbFLL/8ruijfpu9aO0wAUh1AONYMNr+JqS?=
 =?us-ascii?Q?jX1qMXodLrX6ZfjX+wt6Es7GJv2FEj/nJCpdebHTBe2W8nXNfha6/pZlNlKh?=
 =?us-ascii?Q?Ov6j1oRsB7xo4p4mc7D4NcJctwPzEjy/mKSm4k53utKTQIaZi9ric0ESN7Md?=
 =?us-ascii?Q?5O4VOg/yDZE1IsU49hsT5aNFl6qEHj1Ccc0rWGFQeRXn8qowwv7ZplCDUvqe?=
 =?us-ascii?Q?yuaYNVP3toXGJQz0EwcPRKJzPxhJytqOIw6/l2vP9NnD+BPwLfgwWydD+2S/?=
 =?us-ascii?Q?SHU8otJHpsq9E0qiqKrVdyFHzNIfhCGb8kfLFl3FpQ8IERPN2XbjpXih/mby?=
 =?us-ascii?Q?gKU5Z/9RGrJGqpA4X1SQQpXTIYTBshcaabzBjJR0ofdloMJArrWWG/hEtsNk?=
 =?us-ascii?Q?U/O1SvnuYVR/M5qIvmeuhuDjs7R81yvZnjEOwP/L6tB7lMU5ElbVt3lP1ANm?=
 =?us-ascii?Q?s+LDSE1pP0J3FTXWXxSJ+8+Pk/z2hCt2FdlD6dLCOvUEtIQOBbhm6BNfnEPB?=
 =?us-ascii?Q?ZqLZQsmaWrfgO1o8kkKw/6r4sM37HUtBy8RLoukkPXZMcuxuVijvYyT/amQl?=
 =?us-ascii?Q?cZH4nx13NBx7wlK57NCFq2EOX7BRRAoXdoAnz5kv8H4qJvdXCwAd0VKCIZDk?=
 =?us-ascii?Q?PSVfqIw0DK/iOCN5LTzDPcE862thWB9hYTeskF3qu0vt4+HU1vjz+RvcdJwd?=
 =?us-ascii?Q?kJXNwGi6V8QdnrfxsXMSoCjDU/714DLrYfBsDfQIYvpIcDUDPOLacnoBXP98?=
 =?us-ascii?Q?1yOKs0jIYLu6GZCrSpnRynzIVMCwa8iny5qU1E8el+1eGqlXgXAgPuEtEMqP?=
 =?us-ascii?Q?shxwXmw5JEObo7o+czwl9GA=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3674.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfdc9509-73ab-4b5e-f181-08da00dfb6ac
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Mar 2022 08:43:26.7590 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mwqU5YfE3bRXtm6ZtVZQRGcM49QSex0ldARovXwWrPNep0WamH60wlZ+X/7odE4dEPPPU7ynxo1YxJcZGUX3Lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB3739
X-OriginatorOrg: intel.com
Received-SPF: pass client-ip=192.55.52.120; envelope-from=ken.lu@intel.com;
 helo=mga04.intel.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 08 Mar 2022 08:43:37 -0000

Thanks Kiper's review and comment, sorry for later response since vacation.=
 Please see my answer in below, and will submit new patch soon.

> -----Original Message-----
> From: Daniel Kiper <dkiper@net-space.pl>
> Sent: Friday, February 25, 2022 2:47 AM
> To: Lu, Ken <ken.lu@intel.com>
> Cc: grub-devel@gnu.org; Xu, Min M <min.m.xu@intel.com>
> Subject: Re: [PATCH] Enable TDX measurement to RTMR register via
> EFI_CC_MEASUREMENT_PROTOCOL
>=20
> On Tue, Dec 28, 2021 at 10:03:13PM -0500, Lu Ken wrote:
> > Intel Trust Domain Extensions(Intel TDX) refers to an Intel technology
> > that extends Virtual Machine Extensions(VMX) and Multi-Key Total
> > Memory
> > Encryption(MK-TME) with a new kind of virtual machine guest called a
> > Trust Domain(TD)[1]. A TD runs in a CPU mode that protects the
> > confidentiality of its memory contents and its CPU state from any
> > other software, including the hosting Virtual Machine Monitor (VMM).
> >
> > Trust Domain Virtual Firmware (TDVF)[2] is required to provide TD
> > services to the TD guest OS. Its reference code is available at
> https://github.com/tianocore/edk2-staging/tree/TDVF.
> >
> > To support TDX attestation, below 4 RTMR registers are used like TPM/TP=
M2:
> > - RTMR[0] is for TDVF configuration
> > - RTMR[1] is for the TD OS loader and kernel
> > - RTMR[2] is for the OS application
> > - RTMR[3] is reserved for special usage only
> >
> > This patch adds TDX measurement via EFI_CC_MEASUREMENT_PROTOCOL[3]
> > along with TPM/TPM2 TCG protocol.
> >
> > References:
> > [1]
> > https://software.intel.com/content/dam/develop/external/us/en/document
> > s/tdx-whitepaper-v4.pdf [2]
> > https://software.intel.com/content/dam/develop/external/us/en/document
> > s/tdx-virtual-firmware-design-guide-rev-1.pdf
> > [3]
> > https://github.com/tianocore/edk2/blob/master/MdePkg/Include/Protocol/
> > CcMeasurement.h
> >
> > Signed-off-by: Lu Ken <ken.lu@intel.com>
> > ---
> >  grub-core/commands/efi/tpm.c |  44 ++++++++++
> >  include/grub/efi/cc.h        | 156
> +++++++++++++++++++++++++++++++++++
> >  2 files changed, 200 insertions(+)
> >  create mode 100644 include/grub/efi/cc.h
> >
> > diff --git a/grub-core/commands/efi/tpm.c
> > b/grub-core/commands/efi/tpm.c index a97d85368..33b70e791 100644
> > --- a/grub-core/commands/efi/tpm.c
> > +++ b/grub-core/commands/efi/tpm.c
>=20
> This is Intel specific thing (is not it?) and should not be build into ge=
neric TPM
> module. Please create separate TDX module, e.g., grub-
> core/commands/i386/efi/tdx.c.
[Lu, Ken] EFI_CC_MEASUREMENT_PROTOCOL is not Intel specific, but agreement =
between AMD/Intel and ARM, please see https://www.mail-archive.com/devel@ed=
k2.groups.io/msg38720.html
=20
>=20
> > @@ -22,6 +22,7 @@
> >  #include <grub/i18n.h>
> >  #include <grub/efi/api.h>
> >  #include <grub/efi/efi.h>
> > +#include <grub/efi/cc.h>
> >  #include <grub/efi/tpm.h>
> >  #include <grub/mm.h>
> >  #include <grub/tpm.h>
> > @@ -31,6 +32,8 @@ typedef TCG_PCR_EVENT grub_tpm_event_t;
> >
> >  static grub_efi_guid_t tpm_guid =3D EFI_TPM_GUID;  static
> > grub_efi_guid_t tpm2_guid =3D EFI_TPM2_GUID;
> > +static grub_efi_guid_t tdx_guid =3D EFI_TPM2_GUID; static
> > +grub_efi_guid_t cc_measurement_guid =3D
> > +EFI_CC_MEASUREMENT_PROTOCOL_GUID;
> >
> >  static grub_efi_handle_t *grub_tpm_handle;  static grub_uint8_t
> > grub_tpm_version; @@ -221,6 +224,45 @@ grub_tpm2_log_event
> > (grub_efi_handle_t tpm_handle, unsigned char *buf,
> >    return grub_efi_log_event_status (status);  }
> >
> > +static
> > +grub_err_t
> > +grub_cc_log_event (unsigned char *buf, grub_size_t size, grub_uint8_t =
pcr,
> > +                   const char *description) {
> > +  EFI_CC_EVENT *event;
> > +  grub_efi_status_t status;
> > +  grub_efi_cc_protocol_t *cc;
> > +  EFI_CC_MR_INDEX mr;
> > +
> > +  cc =3D grub_efi_locate_protocol (&cc_measurement_guid, NULL);
> > +
> > +  if (!cc)
>=20
> Please use NULL explicitly, i.e., if (cc =3D=3D NULL)
[Lu, Ken] Thanks for your comment, will fix in next version.

>=20
> > +    return 0;
> > +
> > +  status =3D efi_call_3 (cc->map_pcr_to_mr_index, cc, pcr, &mr);  if
> > + (status !=3D GRUB_EFI_SUCCESS)
> > +    return grub_efi_log_event_status (status);
> > +
> > +  event =3D grub_zalloc (sizeof (EFI_CC_EVENT) + grub_strlen
> > + (description) + 1);  if (!event)
>=20
> Ditto.
[Lu, Ken] Thanks for your comment, will fix in next version.

>=20
> > +    return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> > +                       N_ ("cannot allocate CC event buffer"));
> > +
> > +  event->Header.HeaderSize =3D sizeof (EFI_CC_EVENT_HEADER);
> > + event->Header.HeaderVersion =3D EFI_CC_EVENT_HEADER_VERSION;
> > + event->Header.MrIndex =3D mr;  event->Header.EventType =3D EV_IPL;
> > + event->Size =3D sizeof (*event) - sizeof (event->Event)
> > +                + grub_strlen (description) + 1;  grub_memcpy
> > + (event->Event, description, grub_strlen (description) + 1);
> > +
> > +  status =3D efi_call_5 (cc->hash_log_extend_event, cc, 0, (unsigned
> > + long)buf,
>=20
> What does 0 mean? Could use a constant here?

[Lu, Ken] It is defined at https://github.com/tianocore/edk2/blob/62fa37fe7=
b9df3c54a2d9d90aed9ff0e817ee0c6/MdePkg/Include/Protocol/CcMeasurement.h#L19=
7 from the TCG specification, https://trustedcomputinggroup.org/wp-content/=
uploads/EFI-Protocol-Specification-rev13-160330final.pdf page 33, the flag =
value could be 0 or below:

#define EFI_TCG2_EXTEND_ONLY 0x0000000000000001
#define PE_COFF_IMAGE 0x0000000000000010

Similar code for TPM at https://git.savannah.gnu.org/cgit/grub.git/tree/gru=
b-core/commands/efi/tpm.c?h=3Dgrub-2.06#n217

>=20
> Additionally, "(unsigned long)buf" cast looks incorrect. I think it shoul=
d be
> "grub_efi_physical_address_t (buf)".

[Lu, Ken] Thanks for your comment, yes, grub_efi_physical_address_t is much=
 better.

>=20
> > +                       (grub_uint64_t)size, event);
>=20
> "(grub_efi_uint64_t) size" instead of "(grub_uint64_t)size"

[Lu, Ken] Thanks for your comment, will do

>=20
> > +  grub_free (event);
> > +
> > +  return grub_efi_log_event_status (status); }
> > +
> >  grub_err_t
> >  grub_tpm_measure (unsigned char *buf, grub_size_t size, grub_uint8_t p=
cr,
> >  		    const char *description)
> > @@ -228,6 +270,8 @@ grub_tpm_measure (unsigned char *buf, grub_size_t
> size, grub_uint8_t pcr,
> >    grub_efi_handle_t tpm_handle;
> >    grub_efi_uint8_t protocol_version;
> >
> > +  grub_cc_log_event(buf, size, pcr, description);
> > +
> >    if (!grub_tpm_handle_find (&tpm_handle, &protocol_version))
> >      return 0;
> >
> > diff --git a/include/grub/efi/cc.h b/include/grub/efi/cc.h new file
> > mode 100644 index 000000000..e49cdf5d9
> > --- /dev/null
> > +++ b/include/grub/efi/cc.h
> > @@ -0,0 +1,156 @@
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2015  Free Software Foundation, Inc.
>=20
> s/2015/2022/

[Lu, Ken] Thanks for your comment, will fix.

>=20
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published
> > + by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#ifndef GRUB_EFI_CC_HEADER
> > +#define GRUB_EFI_CC_HEADER 1
>=20
> Include all headers here which define all types, structures, etc. used be=
low.

[Lu, Ken] Thanks for your comment, will fix.

>=20
> > +#define EFI_CC_MEASUREMENT_PROTOCOL_GUID \
>=20
> s/EFI_CC_MEASUREMENT_PROTOCOL_GUID/GRUB_EFI_CC_MEASUREMENT_PR
> OTOCOL_GUID/
>=20
> > +  { 0x96751a3d, 0x72f4, 0x41a6, \
> > +    { 0xa7, 0x94, 0xed, 0x5d, 0x0e, 0x67, 0xae, 0x6b } \  };
> > +
> > +typedef struct
> > +{
> > +  grub_efi_uint8_t Major;
> > +  grub_efi_uint8_t Minor;
> > +} EFI_CC_VERSION;
>=20
> Are you entirely sure this structure should not be packed? And I can see =
similar
> thing in the EDK2 implementation.

[Lu, Ken] Confirmed with EDK2 owner @Xu, Min M, this structure is not requi=
red for pack. Both EFI_TCG2_VERSION and EFI_CC_VERSION are not packed.

>=20
> And in general the definition should look more or less like this:
>=20
> struct grub_efi_cc_version
> {
>   grub_efi_uint8_t major;
>   grub_efi_uint8_t minor;
> };
> typedef struct grub_efi_cc_version_t;
>=20
> > +
> > +/*
> > + * EFI_CC Type/SubType definition
> > + */
> > +#define EFI_CC_TYPE_NONE 0
> > +#define EFI_CC_TYPE_SEV 1
> > +#define EFI_CC_TYPE_TDX 2
>=20
> Please add "GRUB_" prefix to this definitions and align values in one col=
umn with
> tabs.

[Lu, Ken] Thanks for your comment, will fix.

>=20
> > +typedef struct
> > +{
> > +  grub_efi_uint8_t Type;
> > +  grub_efi_uint8_t SubType;
> > +} EFI_CC_TYPE;
>=20
> Same questions and suggestions like in case of EFI_CC_VERSION struct.

[Lu, Ken] Like EFI_CC_VERSION, it is not required to pack after confirmed w=
ith edk2 owner.

>=20
> > +typedef grub_efi_uint32_t EFI_CC_EVENT_LOG_BITMAP;
>=20
> typedef grub_efi_uint32_t grub_efi_cc_event_log_bitmap;
>=20
> And please update all typedefs below accordingly.

[Lu, Ken] Thanks for your comment, will fix.

>=20
> > +typedef grub_efi_uint32_t EFI_CC_EVENT_LOG_FORMAT; typedef
> > +grub_efi_uint32_t EFI_CC_EVENT_ALGORITHM_BITMAP; typedef
> > +grub_efi_uint32_t EFI_CC_MR_INDEX;
> > +
> > +/*
> > + * Intel TDX measure register index
> > + */
> > +#define TDX_MR_INDEX_MRTD 0
> > +#define TDX_MR_INDEX_RTMR0 1
> > +#define TDX_MR_INDEX_RTMR1 2
> > +#define TDX_MR_INDEX_RTMR2 3
> > +#define TDX_MR_INDEX_RTMR3 4
> > +
> > +#define EFI_CC_EVENT_LOG_FORMAT_TCG_2 0x00000002 #define
> > +EFI_CC_BOOT_HASH_ALG_SHA384 0x00000004 #define
> > +EFI_CC_EVENT_HEADER_VERSION 1
>=20
> Please add to all defines above "GRUB_" prefix.

[Lu, Ken] Thanks for your comment, will fix.

>=20
> > +typedef struct tdEFI_CC_EVENT_HEADER
> > +{
> > +  /*
> > +   * Size of the event header itself (sizeof(EFI_TD_EVENT_HEADER))
> > +   */
> > +  grub_efi_uint32_t HeaderSize;
> > +
> > +  /*
> > +   * Header version. For this version of this specification,
> > +   * the value shall be 1.
> > +   */
> > +  grub_efi_uint16_t HeaderVersion;
> > +
> > +  /*
> > +   * Index of the MR that shall be extended
> > +   */
> > +  EFI_CC_MR_INDEX MrIndex;
> > +
> > +  /*
> > +   * Type of the event that shall be extended (and optionally logged)
> > +   */
> > +  grub_efi_uint32_t EventType;
> > +} GRUB_PACKED EFI_CC_EVENT_HEADER;
>=20
> Please define this type as I showed above.
 [Lu, Ken] Thanks for your comment, will fix.
>=20
> > +typedef struct tdEFI_CC_EVENT
> > +{
> > +  /*
> > +   * Total size of the event including the Size component, the header =
and the
> > +   * Event data.
> > +   */
> > +  grub_efi_uint32_t Size;
> > +  EFI_CC_EVENT_HEADER Header;
> > +  grub_efi_uint8_t Event[1];
> > +} GRUB_PACKED EFI_CC_EVENT;
>=20
> Ditto. Additionally, please align member names in one column.
>=20
> > +typedef struct
> > +{
> > +  /* Allocated size of the structure */
> > +  grub_efi_uint8_t Size;
> > +
> > +  /*
> > +   * Version of the EFI_CC_BOOT_SERVICE_CAPABILITY structure itself.
> > +   * For this version of the protocol, the Major version shall be set =
to 1
> > +   * and the Minor version shall be set to 1.
> > +   */
> > +  EFI_CC_VERSION StructureVersion;
> > +
> > +  /*
> > +   * Version of the EFI TD protocol.
> > +   * For this version of the protocol, the Major version shall be set =
to 1
> > +   * and the Minor version shall be set to 1.
> > +   */
> > +  EFI_CC_VERSION ProtocolVersion;
> > +
> > +  /*
> > +   * Supported hash algorithms
> > +   */
> > +  EFI_CC_EVENT_ALGORITHM_BITMAP HashAlgorithmBitmap;
> > +
> > +  /*
> > +   * Bitmap of supported event log formats
> > +   */
> > +  EFI_CC_EVENT_LOG_BITMAP SupportedEventLogs;
> > +
> > +  /*
> > +   * Indicates the CC type
> > +   */
> > +  EFI_CC_TYPE CcType;
> > +} EFI_CC_BOOT_SERVICE_CAPABILITY;
>=20
> Same comments as above.
>=20
> > +struct grub_efi_cc_protocol
> > +{
> > +  grub_efi_status_t (*get_capability) (
> > +      struct grub_efi_cc_protocol *this,
> > +      EFI_CC_BOOT_SERVICE_CAPABILITY *ProtocolCapability);
> > +  grub_efi_status_t (*get_event_log) (
> > +      struct grub_efi_cc_protocol *this,
> > +      EFI_CC_EVENT_LOG_FORMAT EventLogFormat,
> > +      grub_efi_physical_address_t *EventLogLocation,
> > +      grub_efi_physical_address_t *EventLogLastEntry,
> > +      grub_efi_boolean_t *EventLogTruncated);
> > +  grub_efi_status_t (*hash_log_extend_event) (
> > +      struct grub_efi_cc_protocol *this, grub_efi_uint64_t Flags,
> > +      grub_efi_physical_address_t DataToHash, grub_efi_uint64_t
> > +DataToHashLen,
>=20
> Could you put one argument in one line like, e.g., for get_event_log func=
tion?

[Lu, Ken] Thanks for your comment, will fix.
>=20
> > +      EFI_CC_EVENT *EfiCcEvent);
> > +  grub_efi_status_t (*map_pcr_to_mr_index) (struct grub_efi_cc_protoco=
l
> *this,
> > +                                            grub_efi_uint32_t PcrIndex=
,
> > +                                            EFI_CC_MR_INDEX
> > +*MrIndex); };
> > +
>=20
> Please drop this empty line.

 [Lu, Ken] Thanks for your comment, will fix.

>=20
> > +typedef struct grub_efi_cc_protocol grub_efi_cc_protocol_t;
>=20
> Daniel

