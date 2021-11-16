Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mmtXa-0003Q0-Ka
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 03:10:06 -0500
Received: from eggs.gnu.org ([209.51.188.92]:32992)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mmtXY-0003Ji-0m
 for grub-devel@gnu.org; Tue, 16 Nov 2021 03:10:04 -0500
Received: from de-smtp-delivery-102.mimecast.com ([194.104.109.102]:46716)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1mmtXU-0003P9-GG
 for grub-devel@gnu.org; Tue, 16 Nov 2021 03:10:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com;
 s=mimecast20200619; t=1637050197;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=0Ec79D1hMsBCfQt3iAP8KkX4hinqGKFKq9BIBOiGrcE=;
 b=MFt1zs6qRg3GjDdTEshiWeW+Y+3d4EFGUAJqp5WPOnzbqbmdD7QTzkGVoGVzrHrL7LXh0k
 rcdEgaIZQ3S+4ZIx0l5V0zWBmbWxYIcZE/Ifaqz4LHjLbQhjko1pAAfCw34NByJIlZt3YG
 H+YzLfb5ATXKV/c7dhFuXd1wi/M1arQ=
Received: from EUR04-DB3-obe.outbound.protection.outlook.com
 (mail-db3eur04lp2054.outbound.protection.outlook.com [104.47.12.54]) (Using
 TLS) by relay.mimecast.com with ESMTP id de-mta-1-LhTtqaiwN-uEAzCF4OMVjw-1;
 Tue, 16 Nov 2021 09:09:55 +0100
X-MC-Unique: LhTtqaiwN-uEAzCF4OMVjw-1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=kAvOUnOAFW7RK8r52ycOuwy3V6ckPVRj5+32VoL6ddy+sqkQe4tCjoS7dloWW32vP8oQYOstXdDnuQymNFN9ErgIGlLcM1HNUvpTrJdUx2DFOM2xVgGwmj24v+kYFhr08LqhFHcvL4meLt4WHu9pSNFWvPz5wSYo385u0b21TICeSL4Xmz402an0ncrMUo6CD0+sN7CY6T8HWX2ySlJP7SIyfSmh9nlyJxE+OTdoGzgFjUo7HCIKJNndanpeXbrDNqei4MwAqvxCZtzqbnbbk7GrD89qugTH0/H3wwWH6E+sCo7rKp9tP/yvojpjZUHIkO1rHWyaYsfantV5Je9aQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Ec79D1hMsBCfQt3iAP8KkX4hinqGKFKq9BIBOiGrcE=;
 b=EN0fi6eR8zhxCad/N96CKNHOf0lIXYkE/GyPCdfuy89QJoumvvSGfIHOSakq++5YsFZLCBPGxCUxLDh77XZpdNelrtWjtxLnnevWGZDXLpFsHGCCF9OSBJS3+IEdN13cpvGXt/kghiAXPgrEsAfL5A4poe2FwuXG3rFbj3CogKz3w7m54s9r8vnzW6Ps2n3+jeFg7uXrvGclK0zPML64+9TtRDe+JoseN9ZhQSfmqPrXlW0pcUN5yXDrF/dxuTc++BT6swciAUkz/f5U4LUCCtBju3Zf1ylJJaxtJPS208Eoj6S8XUbTmZjAIrNJYP0fl7nwbWUJL/WTodZeTTF6NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com (2603:10a6:10:2f0::13)
 by DU2PR04MB8533.eurprd04.prod.outlook.com (2603:10a6:10:2d4::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4690.19; Tue, 16 Nov
 2021 08:09:55 +0000
Received: from DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::a0d2:ba21:3a3f:6478]) by DU2PR04MB9081.eurprd04.prod.outlook.com
 ([fe80::a0d2:ba21:3a3f:6478%3]) with mapi id 15.20.4713.019; Tue, 16 Nov 2021
 08:09:55 +0000
Date: Tue, 16 Nov 2021 16:09:49 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Diego Domingos <diegodo@linux.vnet.ibm.com>
Subject: Re: [PATCH 0/2] ieee1275/powerpc: implement ofpath to enable hint
 feature for FC and dm devices
Message-ID: <20211116080949.GA17545@mazu>
References: <20201120184344.9281-1-diegodo@linux.vnet.ibm.com>
 <efac8f2f-c7e5-2444-4744-30adcf7b13ac@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <efac8f2f-c7e5-2444-4744-30adcf7b13ac@redhat.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-ClientProxiedBy: HK2PR02CA0206.apcprd02.prod.outlook.com
 (2603:1096:201:20::18) To DU2PR04MB9081.eurprd04.prod.outlook.com
 (2603:10a6:10:2f0::13)
MIME-Version: 1.0
Received: from localhost (2001:b011:30d0:3d0b:6600:6aff:fe77:a7be) by
 HK2PR02CA0206.apcprd02.prod.outlook.com (2603:1096:201:20::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.4690.19 via Frontend Transport; Tue, 16 Nov 2021 08:09:54 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 72b8894b-f443-4195-dc6f-08d9a8d8792c
X-MS-TrafficTypeDiagnostic: DU2PR04MB8533:
X-Microsoft-Antispam-PRVS: <DU2PR04MB8533D23655FC4B44098E7C8AAB999@DU2PR04MB8533.eurprd04.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:6790;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: wh+t0h3eTKND0K2vueo7qOZ7n5tQTKpfCi7FSIgPXCVYnu2AG0L15qltLlK/HxrdUFcM5XM5JZSY6sgmPBfYa9FzPlzXiWdT9vMJO2A+ZfCvsC8TqoOQmzri2VNoPmmJxZiL/tylOMUZZix6b4JgTuN7UNHkVc6saUybn8DsnfDgUxh8tIzCkGntbgJgPlBBCJLhtL7KJHp5Q+IwCvAinG/9do0i6go5WKzQdpbvrHFghDl4OhigSLcp2872iGxLOk2k0E+JsA2PHwKB69bIS1g5MQE4Oo+l6fxx9V5BwBITSLtT8JWt8s78nO7ERwltUYCLu/PDumg58UyXLTP/4nGHPNa1diXYGBvZXdtYoURxjoKONWLR8yGhvXjk1YQOjqmlIQKikjNrNwmGpl9xXw8+D260iGv2R8Tb0J8S0HoFb4XFpSbosk0J67fUdGX+aIK0gB0BTlITedhzeznpNWXbeqtPztorrTRlo6aWYkXRZCbx6hnYvLf3TuoWJ2Nr0Wwb08iBng0umDnoOaA43mo5ERYpr6mv1xE6QJNco30YrgtEpMm/fl8Fg8EA2LRpFnb6LRpUsO0qKa9D/+/JqQJQBLbvlDtn1tX2BEJPHyIl4qT9EI7HErl7kfYXVpSMdyNyCJaZuDVcHto44CZrfRXc/Z6G4fHOu0vHmjPudpgXFfmtrk+/7+nnPsaJTlJ2wTzjBcnJNQNIg4ZGYFEr+kwY083cUTaCH3SjndL8FCY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DU2PR04MB9081.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(7916004)(366004)(4744005)(508600001)(6486002)(4326008)(2906002)(316002)(38100700002)(1076003)(966005)(6666004)(8936002)(53546011)(66946007)(66556008)(66476007)(86362001)(6496006)(186003)(33656002)(5660300002)(9686003)(6916009)(8676002)(33716001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dIOA008BdOVpWgbrqWTbkjHzJ/PdNPqLl2WFlZi3xeeJ2LSgdyAvyGl8nuqp?=
 =?us-ascii?Q?ULtquhVfJ/qxfkRviMyUTJgq81Mfm7jKqqI8k9qdw1xG5mZvUXBOZqDLz5sV?=
 =?us-ascii?Q?BLeNxlQ3EWReC8hHVJrdlZ+5BUWhioZJOxRfwXGq2IlHEZzxBWeAOubWFmYS?=
 =?us-ascii?Q?Qu7aZ/YDmoKcq3Aa6YC0Nhrr8j1WpTYZrxKM21U/jiVA7zvxYVZRuZvWWrmz?=
 =?us-ascii?Q?86nEzgYpW3tKL+f+pPv74713IkdZ+TpJHkp5LM7G8Etct7gUMyLcCBRJsop5?=
 =?us-ascii?Q?vzhFHlHol90akAs3gTTIlfDK5zgEKsgJwJUeqFyyPOQuhPxnjEJVJmhPCehP?=
 =?us-ascii?Q?KRsZ6Pqss02aOHnjOTQM/I0yDpu1bp8zRt3N/DCgND5DMTeA4eIrCvO6OAFD?=
 =?us-ascii?Q?l/TW5Ef2IFMnvy9wB45+60PqXIQ2wXQAnVoz0O62Zr587mWPOOM5w9RiM9TB?=
 =?us-ascii?Q?dP8x14GruyS08SOvburpUtYlA7GeDvYu4VNp/IaT6CwJWVbno1nzZ1NwPvu3?=
 =?us-ascii?Q?Ppl/unvitMaTqaa4J6agdCaBaCQNqBbe1i7zmAn+IlEGIpJZk2Z3CLpVd8ao?=
 =?us-ascii?Q?d0+ArLAjJCYG1yZq9yJMr8rgBw9xBn74eIjXEhVpgtld+oNXu2rzbf3cktL7?=
 =?us-ascii?Q?wugQZQqNRHNF6uwkh+3ty5z6Kz7OAB3PjqdvHbsl0n/IUC61rFUBwZ2Jzxgo?=
 =?us-ascii?Q?dZ4LSFdv4hlTZmEe/mofe7PdP4nHbZ/MwIbJhWDPZAI1VaXvww+1iUaxiyuL?=
 =?us-ascii?Q?S/bk43G1Z3HxLIcRo73qVysukU4ImOLd+zWFJeqsYjLlz2zgW1V5DcXZ91tG?=
 =?us-ascii?Q?zfDtHaNMhH3BlcO0wu+WAD/n2JAt5+C9bGGNaGehZdTB7TtYuCzUvhnkaEvH?=
 =?us-ascii?Q?+oVekU4NOVi4KD9RyG4qkmq+kpESdZzejuzVhI5QFwGoII92SXqZZusZbeay?=
 =?us-ascii?Q?5RzlZ0aVlLWrOIKOKgNTjxkW/LWsgXSlEiec3JRygN7DFSjr9PE1GuMeiYLD?=
 =?us-ascii?Q?kbMHMUgS0aA4KF2tg4Ia+QNmt4phoki8A/uerAgsXQzZpk2r+xSy6thM/DJ+?=
 =?us-ascii?Q?y8twylHwgIwFUAluxNkjHcjGDbIu0xgCm3ZzYA9VGbxXoD29Jr4Mutf803qj?=
 =?us-ascii?Q?9maeJiOsHtC8dzJzo4g2+3wFodEfJ9NimTGTZ+kqcLgAHl857Dux1/gB//KF?=
 =?us-ascii?Q?Z6jO3js/u4mnLe+EYhiRsMSK/F5ARUJgyBXcdKFNuWF2SGlglznGzIG7ecB+?=
 =?us-ascii?Q?QV2+4GnVSabQ/9Zej97Ug3Uas2elDMF96hSDl3GbFL+ikADkWh7qRku6wxdp?=
 =?us-ascii?Q?rOwqrAcWMYc7SXoMsHcq683JGEBxckW7QNzMRDaLcRKK7fPpk12ty2H/IQDr?=
 =?us-ascii?Q?yWUZ5Zf2fCRi7A/MJQ0PivAboAyHc2wOCIZQyxKIs8oIWCmKFyrenZADBgH9?=
 =?us-ascii?Q?LE7YNPGN5G890O47SBpwY8SWBHU76Ztd55yZZtRyiZ94mpyRGWjSZ/gh27Lb?=
 =?us-ascii?Q?OvkMMN2ZDtP2ZAVjzyJuC329RTyiGxTH/h8xIE28AiP1sQ5+6GIKgYPPI1zC?=
 =?us-ascii?Q?CarQHRi8MpidN/tG/FYA+qATaTOzAGOyTzEFFAYHlrFsc6WXC0gCzd8ahFbT?=
 =?us-ascii?Q?rCOSSOc6V/w8fFPl7Asl2Fw=3D?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72b8894b-f443-4195-dc6f-08d9a8d8792c
X-MS-Exchange-CrossTenant-AuthSource: DU2PR04MB9081.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Nov 2021 08:09:54.9957 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8l9k/ZnlJ5/2yEhj7x7lSAt5i0WwE/GJBJMUHAUA1o6z01/jYaVz0U0iTSdE+FfX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8533
Received-SPF: pass client-ip=194.104.109.102; envelope-from=mchang@suse.com;
 helo=de-smtp-delivery-102.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 16 Nov 2021 08:10:04 -0000

On Tue, Nov 16, 2021 at 08:29:49AM +0100, Javier Martinez Canillas wrote:
> Hello Diego,
> 
> On 11/20/20 19:43, Diego Domingos wrote:
> > The grub-ofpathname and hint feature for ieee1275 are not working since there is no code implemented to get the information needed about fibre channel devices and device mapper.
> > 
> > This patch series implements the codes for both groups of devices and with them we can get the --hint-ieee1275 working properly.
> > 
> 
> We are using these patches in Fedora and RHEL for some time and
> it does solve the mentioned issues.
> 
> Tested-by: Javier Martinez Canillas <javierm@redhat.com>

Same with SUSE/openSUSE.

Tested-by: Michael Chang <mchang@suse.com>

Thanks,
Michael

> 
> Best regards,
> -- 
> Javier Martinez Canillas
> Linux Engineering
> Red Hat
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


