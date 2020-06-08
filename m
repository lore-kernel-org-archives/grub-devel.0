Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ji8Gv-0004cc-1R
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2020 23:16:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40716)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1ji8Gs-0004cB-RX
 for grub-devel@gnu.org; Sun, 07 Jun 2020 23:16:22 -0400
Received: from m4a0073g.houston.softwaregrp.com ([15.124.2.131]:34626)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <MChang@suse.com>) id 1ji8Gq-0007b2-BP
 for grub-devel@gnu.org; Sun, 07 Jun 2020 23:16:21 -0400
Received: FROM m4a0073g.houston.softwaregrp.com (15.120.17.146) BY
 m4a0073g.houston.softwaregrp.com WITH ESMTP; 
 Mon,  8 Jun 2020 03:14:03 +0000
Received: from M9W0068.microfocus.com (2002:f79:bf::f79:bf) by
 M4W0334.microfocus.com (2002:f78:1192::f78:1192) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Mon, 8 Jun 2020 03:15:28 +0000
Received: from NAM11-BN8-obe.outbound.protection.outlook.com (15.124.72.10) by
 M9W0068.microfocus.com (15.121.0.191) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Mon, 8 Jun 2020 03:15:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=SBGLmhjte7Tx0bT6UO3hIoAQmFHJ29Z5td1NEzucpBTFAVD2EvnVvixDXRMchGQGz7KNFSQdAdSV1LT2iO/VTLWVpUc43Lvy9hrkITQJWLqPde9uDTk9zF6R+dF4NS8OMPVpFBKP+Wu0eHrm3CeYp1PJ8iCerrnm30bBqMBwZvCpwItJd87m6sZjBRza/SDeEgaS/yJj33T+KS6tjYhcDaR+cbWFdRWC9dxAQzLEWcrsOkg/N2NKLniwzQP4jTsAVM1xlkCvz6FX4O2xk4vvIRxeJwXYVXeMz5u23DE5mqhjOIuixPqpAIlFW5UBbue1qnQvckmAtTCRplRerzFyvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VdMHr0d9BrCKuht5l4PHT4r2FnmSupDbVWS1s/RCy1E=;
 b=g7VPHMJo54uC+CvFHEiCZQNIWnBRK3esbiaT6aG1TfHSCiofYu+JHFHhvS2wUv5GmSxm5rmwmSXWOiJMpBS99k2kxuteMa6mxqBL5rVLIyGO5jiQ3WbawdRpmGdDiuFdCOi2EdCbLXDs9YjkQX3ziKGd2BihM3E7Hqhw8jlVFXadmTOKv5oxX3138X9/ojB765ckT+AsX9Xth7Ot3digPefrB+S+MWPFHvwP8lunXmi+6OIXYc0TpltW+vovIG5M2eFUKBVUjS21SYsNyQMfm1Pfj+vLyL6AvyHKheFR4ekexCFLoDEPmZsZZwO3WSLwBXel5t5K1SDOeAoyhfmy8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: redhat.com; dkim=none (message not signed)
 header.d=none;redhat.com; dmarc=none action=none header.from=suse.com;
Received: from BY5PR18MB3140.namprd18.prod.outlook.com (2603:10b6:a03:1a1::17)
 by BY5PR18MB3393.namprd18.prod.outlook.com (2603:10b6:a03:1a5::31)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3066.22; Mon, 8 Jun
 2020 03:15:25 +0000
Received: from BY5PR18MB3140.namprd18.prod.outlook.com
 ([fe80::7cf5:940a:a045:6b5d]) by BY5PR18MB3140.namprd18.prod.outlook.com
 ([fe80::7cf5:940a:a045:6b5d%3]) with mapi id 15.20.3066.023; Mon, 8 Jun 2020
 03:15:24 +0000
Date: Mon, 8 Jun 2020 11:15:15 +0800
From: Michael Chang <mchang@suse.com>
To: Javier Martinez Canillas <javierm@redhat.com>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/4] efinet: UEFI IPv6 PXE support
Message-ID: <20200608031515.GA4483@mercury>
References: <20200604073326.3255847-1-javierm@redhat.com>
 <20200604073326.3255847-4-javierm@redhat.com>
 <CAChj19OidHbQnfReG2OF-hbo6gCtXut6fBPaJ4kqKDDp3H6GtQ@mail.gmail.com>
 <20200605021552.GA3688@mercury>
 <4aa05008-3204-1b41-f7cb-04b565de3f7b@redhat.com>
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <4aa05008-3204-1b41-f7cb-04b565de3f7b@redhat.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK0PR03CA0118.apcprd03.prod.outlook.com
 (2603:1096:203:b0::34) To BY5PR18MB3140.namprd18.prod.outlook.com
 (2603:10b6:a03:1a1::17)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from mercury (2001:b400:e257:2e4b:9f25:a71c:9690:8b4f) by
 HK0PR03CA0118.apcprd03.prod.outlook.com (2603:1096:203:b0::34) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3066.18 via Frontend Transport; Mon, 8 Jun 2020 03:15:22 +0000
X-Originating-IP: [2001:b400:e257:2e4b:9f25:a71c:9690:8b4f]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: b5139173-3782-431f-c18e-08d80b5a2ec7
X-MS-TrafficTypeDiagnostic: BY5PR18MB3393:
X-Microsoft-Antispam-PRVS: <BY5PR18MB3393529F7A5B84A108793F3AAB850@BY5PR18MB3393.namprd18.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-Forefront-PRVS: 042857DBB5
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: r+0Pena2gXcBebWfxo1IQnGbaOPdYImTFRREK2+vedQc9Myb3zXZr8h1jPR0f5kBdcWxJKt5jzhS/rY6hmZXGRVUaa03sMHZrfNNyiVfpNeIz2uUSNXL1Id8Ma8PblDurT2S7dYEGrBsi8tOyiSn89sc3QCdz+iGW0+m96iBtLrwMLsCulEGsiz1FXRj73Q6wYFKdAh5CKqn3zL1/ohwn4MQkbR6o9aGTlZ9bZLH53UJm0L4Pdsw883T+KAJd552U53mY6hvmKJAJMHWGYOiG10pv3Tzh8H2qtOqRTDNI0TxKcE408SQ5/7SHVZq44zF7a7zaR4NGqgrQPe2qHDy69VZWixY8Z4PmhTXwTtjC16UXKdeG1faqDC0xmF9+InxzvrcTnh7FSYwhg5gzWjRXq498HOzcIi1PH44SSx+HSE04eKrVd0NOn4WPWPcu4FlTUFxZx9YGoSh30Nyi5CoMA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR18MB3140.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFTY:;
 SFS:(4636009)(396003)(376002)(346002)(366004)(136003)(39860400002)(52116002)(6496006)(66476007)(33656002)(66556008)(53546011)(2906002)(86362001)(6666004)(66946007)(9576002)(9686003)(33716001)(186003)(5660300002)(966005)(4326008)(83380400001)(1076003)(478600001)(55016002)(8936002)(8676002)(316002)(16526019)(6916009)(547064002);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData: Yov5B6hnazCG0XYcR7MdUYeuzurF2k4IsL+sHbtJxrhqTS+3wq+7tiFOecHPnnx7KtOj/Umn2P9nMSISMaiN9NIMlM1LzM6YATf4VFNgz7atxc0LNFOgifvt+55rS+yIdAjhXDg/cWgzk8+gHzarSImvnt0WVo8fR9yRQOP8cNevPggoUtj5qbtPKOcHxAbvNMCguNrIaHYFDTtsqrza0WSjDC7QAs9YYCbs9xB+8WmozmpLCkSDiPw1m8HWG904YfNm7za7JTQpnqhPG+mZbhj9BuKrF9k1d13nquCOPGJlUZLvOz/Vs93seYUcZwYOwY5IbKs3ie5OqqAg7ERUnAl2mJLpG9v+XzE5ar8/ctyG1q+69KgGi0S7Nde80jBIpAZ1v+7aexrNiOd5OFKdT//zlRDS8SKblkjaoT3bO9tMwt6ab9sLCp20Ck8kmLvyDloQqEz7eMGHDyAtmkJcToRsWfLkpjRNEtwP+1EZD2Tc9jAnr5KpJe1CkdLpVRd1aTczP4KwLjBta87O0n61BSkk6LXS4KStqjXyPZFmpyg=
X-MS-Exchange-CrossTenant-Network-Message-Id: b5139173-3782-431f-c18e-08d80b5a2ec7
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Jun 2020 03:15:24.2605 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EvkwseHofqMU4bd/eHEgkGNWmVgUYGhuaTrrNY6AB56EB3fcUfX9QO5VE90DWcKO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3393
X-OriginatorOrg: suse.com
Received-SPF: pass client-ip=15.124.2.131; envelope-from=MChang@suse.com;
 helo=m4a0073g.houston.softwaregrp.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/07 23:16:00
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, MSGID_FROM_MTA_HEADER=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 08 Jun 2020 03:16:23 -0000

On Fri, Jun 05, 2020 at 02:05:24PM +0200, Javier Martinez Canillas wrote:
> [adding Peter Jones as Cc that I forgot when sending the patches]
> 
> On 6/5/20 4:15 AM, Michael Chang wrote:
> > On Thu, Jun 04, 2020 at 01:37:52PM +0200, Thomas Frauendorfer wrote:
> >> Hi,
> >>
> >> You replace the 'unused[52]' field before dhcp_discover with 51 bytes.
> >> While the UEFI spec also defines the EFI_PXE_BASE_CODE_MODE struct in
> >> this way it also specifies that an EFI_IP_ADDRESS is 16-byte buffer
> >> aligned on a 4-byte boundary.
> > 
> > True.
> > 
> >> So there should probably be a grub_efi_uint8_t between tos and
> >> station_ip to ensure the correct alignment
> >
> > You're probably right if the data type for `station_ip` is
> > `grub_efi_pxe_ip_address_t`, but here it is `grub_efi_ip_address_t` declared
> > as:
> > 
> >   typedef grub_uint8_t grub_efi_ip_address_t[8] __attribute__ ((aligned(4)));
> > 
> > So the compiler would have been taking care of the alignment already ...
> >
> 
> Right, I don't think we need an explicit padding here for that reason.
> 
> > By the way, I found the mentioned hunk is different to what was posted on the
> > list[1], which had relevant fields like this:
> > 
> >   grub_uint8_t using_ipv6;
> >   grub_uint8_t unused[16];
> >   grub_efi_pxe_ip_address_t station_ip;
> >   grub_efi_pxe_ip_address_t subnet_mask;
> > 
> > Maybe Javier could help to shed some light on why the change was made ? Though
> > I'm not against it, I'm still interested to know about it if they have any
> > other concern or in case anything could be missing here. :)
> >
> > [1] https://lists.gnu.org/archive/html/grub-devel/2016-08/msg00003.html
> >
> 
> Yes, I decided to post the patches that we were carrying in our package, even
> when they diverge a little bit from your original patches. I did that because
> is what we have been testing for years and also contain some fixes for issues
> found by Peter.

OK. And thanks for doing it.

> He was also the one who changed the definitions of these structures. I think
> that was to make them more complete and closer to the spec, but he can
> comment if I got the intention wrong.

OK.
 
> I can post your original patches and then the squashed changes separately as
> a follow-up if you prefer it that way.

No. It is absoutely fine with me if you prefer to post the one used in your
package. On the other hand if you find any change that is worth to be mentioned
by a separate patch, please feel free to do so.

Thanks,
Michael

> 
> Best regards,
> -- 
> Javier Martinez Canillas
> Software Engineer - Desktop Hardware Enablement
> Red Hat
> 

