Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZ4me-0002PW-9K
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 01:57:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pZ4ma-0002MY-VW
 for grub-devel@gnu.org; Mon, 06 Mar 2023 01:57:17 -0500
Received: from mail-db8eur05on20624.outbound.protection.outlook.com
 ([2a01:111:f400:7e1a::624]
 helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pZ4mZ-0001Tb-0w
 for grub-devel@gnu.org; Mon, 06 Mar 2023 01:57:16 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=G0swLxsbnwF91bL+wpysft8XHuh8jyCeW7mDkp8yHPG1BzWO7/5PguDamZoY8QePFVeNUCDHIbsOGwIjkL6LyXzVjPC8J982s08ukhKWuHmjS9bISQV0yCsEU4apVMk6RD7UULCbTs/xRXF9IPdaXjafmV/JuwBymtBNBiuXpQnt+cIdvjzP2jfIMPeSDimwL/sZTLvoauqNLqqtDb/vvo23FVsclxswd72sDgho6VWl3ls0RfwVLb7TKXT02XMJXhKm9HUFatECns7+4o5lelNmAc3vtO2VQVgGVWVtaLpP05yf6Yt3idWKSNp96HMrFmW8B8gMsZ/7fhXu7bXNYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nVPbSd8VIZ8EXqxxym9EFkLGEUvY1Byg30MX/UBu+tY=;
 b=Aqc3Ep2hNyggrBJa00Fi8iXgjzU7emclHMnQIrbV3BFhqvKQ07dwKUFGAnDAVfZmerSUHLxLe5UJ1t96Vpg1j5173vkirwqMcnvFoJARv9H4ub+gMMAxDD2X5ltpVkabSDJXE/6X5kBfHaik+AJtn9Ju0GSFQnfsj+s+BOilqJu/IW6lFBNSJT/0yzasQ4QJGNZ/ExGkVlfGM23NjOP+7pRMINlzH3Oc9X1pNGPAGhThZ7ww1aEBBTa9JLw8zUDMjVISu0y2AuXnsAa4YbmPnWjpD1QQZRtLC6MYwiXa9raSY8LpxVgEh7MCR3i2PUiwEm1jbLb8oeVm+zy4NMF9Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nVPbSd8VIZ8EXqxxym9EFkLGEUvY1Byg30MX/UBu+tY=;
 b=wv0jM6PnUZH2Cp7AYwQPa/Z92r0Ck/Otp2tLIGMu3cy4K13SlcKyFIsEtMz0Hgi0j9xMHvsfEK/T0/rD5NDsWAFaOjbwxpDkmlEPvea/xhO5X5obP2cHv2SDMR9+rMBlsYtLigyNkDX+Woj9HJP8AO4FIl2iTT7ZuPCiHEj9DH6CiowuSLeIWxVHeF3ut/yxqxWbRdx3Zj/rNVvJKSd6kQuC715Lx/9WL1r2FMMjrTy0iTwk7xRtLKjdkysy29enPwGGoFvwF54MTZxPfALAVYiHivrmbivoY+UDUn14FdOLiqUz3WOvpjjFm04C1m4+TynQG2qmOJX0Th1J/H6nUw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by AM9PR04MB8970.eurprd04.prod.outlook.com (2603:10a6:20b:409::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.28; Mon, 6 Mar
 2023 06:52:10 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6156.025; Mon, 6 Mar 2023
 06:52:10 +0000
Date: Mon, 6 Mar 2023 14:51:57 +0800
From: Gary Lin <glin@suse.com>
To: James Bottomley <jejb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 'Hernan Gatta ' <hegatta@linux.microsoft.com>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, mchang@suse.com
Subject: Re: [PATCH 03/14] protectors: Add TPM2 Key Protector
Message-ID: <20230306065157.5nofz2enagwuxtiy@GaryLaptop>
References: <20230222070054.5122-1-glin@suse.com>
 <20230222070054.5122-4-glin@suse.com>
 <cc5b8160e6e50e822c8f76806e84b2bbe73985a5.camel@linux.ibm.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cc5b8160e6e50e822c8f76806e84b2bbe73985a5.camel@linux.ibm.com>
X-ClientProxiedBy: TYAPR03CA0018.apcprd03.prod.outlook.com
 (2603:1096:404:14::30) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|AM9PR04MB8970:EE_
X-MS-Office365-Filtering-Correlation-Id: b061397d-51ec-405d-7705-08db1e0f4f0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: M7Zrcr4dDqtMM8/Gv/QIAaWVw84VJDLHTfAUwn/LqbL3pF+MaDs97tZaxn7CXXpqK0j3VU1lht5V+VdITd1NItbxWALW2OD+PghCKzQa/qMz1YLt58v3KJCG8QpyQ28sLYU90+SFolSFeAvMvMt9MZWymQojfIU9/sGxiW1IB39Fvop34rt6xLbvhBw+bNdmzQHXLWG1Zi5gyGPJfWNRGAB/ql/ulzj3Bkl+lg25ZApU45wm/Upo/4aIM/4b1TFlgh++rNboajHJjFtE9sxiIK5FOkxVL+/bMd0GGb/8fqmgKclWh6IPWv1vjWN+BdBjIUiH8WAnY+w2i9iNsSuaVy3q366Lth9LZ8OqhYlptDZK5GR2+HMvwOT6q0G2DoDbuusbBL1X0Z2asrF1FLJXgaYXtcescAOoszVK/3CVqoVblMP1fPzDD882BWtsppR9vVGkCMKCNKSkgF3WBaPNCXIyA2ycHCZg6lQw1oSA2+dQtePnfDjRsOtzphQLqy61YMSRm72CqDuKzaR02IPKMsFJs+TFk4fjsV9U2ccU54H46ZiqUZyRxXvMA4dNBpjVF9pjzW92Y0boeV78cnOJIWwG9jCdut96zHA9E1QdclIh1WFG+eYPIkrKLtFbe18M
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(136003)(346002)(39860400002)(366004)(396003)(376002)(451199018)(9686003)(186003)(6666004)(38100700002)(8936002)(66556008)(4326008)(6916009)(8676002)(66946007)(41300700001)(66476007)(2906002)(5660300002)(7416002)(478600001)(107886003)(6512007)(6506007)(1076003)(26005)(6486002)(966005)(316002)(54906003)(86362001)(83380400001)(33716001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?RCGr4vA4zgotOahMnr/Du7zIvFs74dT9BQlzO0GoqftTnB40674QJMZ4zE?=
 =?iso-8859-1?Q?jcuGOnunTpitLQMI9szA9YqWEOpao3m3D8faPPX0MXgc04WIpi93tr3C+O?=
 =?iso-8859-1?Q?rDLb3s0yk/UTSwh5CQ3ci51ibOYRGxtsQmA/oDxMQyVKFIKselG+6IPNPM?=
 =?iso-8859-1?Q?O2bqiyccf9qtk0wYsihcZvxJfo7p0F7tMTtMzokyg1tpgdiY31ijhRGfmM?=
 =?iso-8859-1?Q?lJ9ab4kjTBP/6P8eaElv0+4pUxcMAx8gAXzfcgA5xr1jaAEQbUNPfbz1v5?=
 =?iso-8859-1?Q?UUdrukcY42lIlK6yNKDA6zqTphMcw7GymOdvQtQAhgs6PtUpmloi+CrCnN?=
 =?iso-8859-1?Q?+jlDOllAePvoyrZ11F6uKolmsPMidVuU0WmkUBtTuzUtvTjGZook/HEkkr?=
 =?iso-8859-1?Q?IvkLUVJa8oEweT7Snl62GUDqaUGPRzVEv3yz02V9l8S1GP/eGZhXfvjoNh?=
 =?iso-8859-1?Q?bChwihBAkeR5sYhVO55TOV5vTU7vfkrzIIDq4zowEI5snKneB9Yzf7vUhJ?=
 =?iso-8859-1?Q?ahxFievCAPDtul4WAbXatn5zwpYZtS4cNGL/GOFw7QmZ5zg/YKwSSbUIxu?=
 =?iso-8859-1?Q?VkfQoddMj1x+84pzSryfgtYmGYGfROpo6tiHJaZbDb4BWI3FtpTfQ0NiXg?=
 =?iso-8859-1?Q?qn4SceM09YANdfFwGzpjWPgDDdnfxQ5SrIoDFOmj3HsMIS+GMcjB9gyvOP?=
 =?iso-8859-1?Q?OnfUDmKYqzaWz9RoE9+5qfl3RzCt14SwdxrkQZlzNXs3AGjNVDveLKMR01?=
 =?iso-8859-1?Q?gd97sqF/Fdkb30dN2NDcFk/HdtnUkiDWr2fNCGORIzdcSILOlivGvLn98h?=
 =?iso-8859-1?Q?v7p2DCqvr+D73dYsELJfRwDH+7AbY7ITMIDRiNmtvapP4FJlKZle8KJFRQ?=
 =?iso-8859-1?Q?QIpXMg6eOr1L1uAA3AVv41Mcv8xIgrPwpqshPDSJOLjSLd1BTJqtBe8Wsa?=
 =?iso-8859-1?Q?fGekTbgC0UiuVExrdvrUrfmO3/5xBrfMOlCcHnioR+JsKKo04eXYNgQm7/?=
 =?iso-8859-1?Q?6T8rEXqVXtM3dyroc4+athiQ4FW2SUlY+lsHkD3wxahEBIDZlcStFqC2Pf?=
 =?iso-8859-1?Q?kskDBg+EIsOp4C+wHrv2MyBUGrajLBrokyCOy4RGJBdgpd+ezzVfQkhEJ2?=
 =?iso-8859-1?Q?qNmFLPJG0yrLIwAz2FIzSxhMqOhEdX9sjdUiKQUeuvnBLw+Gfz1XEMeAH3?=
 =?iso-8859-1?Q?dFYRY28LM601pxMgw8oFltRf+NWX3McJNE5p4JbnjAc8Mn7TqMCkoaMxEl?=
 =?iso-8859-1?Q?77bwMrnHmQf9TMavkPuak0WjElJCXcTkiyI9kWag/DWHYWk2Bbc9P94kN6?=
 =?iso-8859-1?Q?OiYPN3+2E1L3+UQkCZ1k7X3HyQteaq31M4phSHjrVLM1Z4m0oEmmf+lfyj?=
 =?iso-8859-1?Q?cheG70jeVECf6JTpaEtkmxkPpxbgqKUqi+A/NDlvWCYX70pKs+AFeGDi/V?=
 =?iso-8859-1?Q?g4w5OPY0Q8MG2WbHCsn3gbt5jWDFPUw3UNfImb7L5Y4nbAAs8VfUJOp7y8?=
 =?iso-8859-1?Q?vpdMktZTWQ+VLShgCTF/q2ess7+c8CbiEOpcJGsetFgbKJRMCf47cgbAi2?=
 =?iso-8859-1?Q?sr55ZW4Zqw4uz/xB7pcfiG+Ma1RgNYr61hGelW/zCd5dSuXE5ADJOMhiFd?=
 =?iso-8859-1?Q?bT6j4km0/QKpo4o+5TQzo7T/qMKhmoobTI?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b061397d-51ec-405d-7705-08db1e0f4f0c
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Mar 2023 06:52:10.6679 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E9BKu5JIJsGyzOxNN65Ih9dC2cXR1NztEiUi5izh+UtRDVtyHDBC28puXuJ7uJTp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8970
Received-SPF: pass client-ip=2a01:111:f400:7e1a::624;
 envelope-from=GLin@suse.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 06 Mar 2023 06:57:17 -0000

On Wed, Feb 22, 2023 at 07:41:38AM -0500, James Bottomley wrote:
> On Wed, 2023-02-22 at 15:00 +0800, Gary Lin via Grub-devel wrote:
> > +GRUB_MOD_INIT (tpm2)
> > +{
> > +  grub_tpm2_protector_init_cmd =
> > +    grub_register_extcmd ("tpm2_key_protector_init",
> > +                         grub_tpm2_protector_init_cmd_handler, 0,
> > +                         N_("[-m mode] "
> > +                            "[-p pcr_list] "
> > +                            "[-b pcr_bank] "
> > +                            "[-k sealed_key_file_path] "
> > +                            "[-s srk_handle] "
> > +                            "[-a asymmetric_key_type] "
> > +                            "[-n nv_index]"),
> > +                         N_("Initialize the TPM2 key protector."),
> > +                         grub_tpm2_protector_init_cmd_options);
> > +  grub_tpm2_protector_clear_cmd =
> > +    grub_register_extcmd ("tpm2_key_protector_clear",
> > +                         grub_tpm2_protector_clear_cmd_handler, 0,
> > NULL,
> > +                         N_("Clear the TPM2 key protector if
> > previously initialized."),
> > +                         NULL);
> > +  grub_key_protector_register (&grub_tpm2_key_protector);
> 
Hi James,

> Hang on, we've spend ages standardising the format of TPM key files: 
> 
> https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
> 

Per the spec, the type OIDs are defined as the following:

  id-tpmkey OBJECT IDENTIFIER ::=
    {joint-iso-itu-t(2) international-organizations(23) 133 10}

  id-loadablekey OBJECT IDENTIFIER ::=
    {id-tpmkey 3}

  id-importablekey OBJECT IDENTIFIER ::=
    {id-tpmkey 4}

  id-sealedkey OBJECT IDENTIFIER ::=
    {id-tpmkey 5}

Then I assume that the sealed key OID is 2.23.133.10.5. However, I found
that the sealed key OID in openssl-tpm2-engine and linux kernel is
2.23.133.10.1.5, and it doesn't match the tpm 2.0 key spec.

Did I miss anything in the spec?

Cheers,

Gary Lin

> And every major TPM based key system uses this format, so a key file
> created by any TPM2 cryptosystem can be read by any other (meaning you
> can use any crypotosystem tools to manage the key).  What you're doing
> here just reinvents a non-standard format and creates a load of
> parameters that the user needs to know here, but are part of the key
> format standard, so you not only need to remember a load of information
> not in your key file, but you have to have a non-standard tool to
> create the key in the first place.
> 
> Even if you want to keep your own tool to create keys, what about
> interoperability with the kernel?  The kernel's TPM key subsystem
> (trusted keys) also speaks the above format
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/security/keys/trusted-keys/tpm2key.asn1
> 
> so  you wouldn't be able to send this key down to day dm-crypt as a
> trusted key, you'd have to create two separate key files to do that.
> 
> James
> 

