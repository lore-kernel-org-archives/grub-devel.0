Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZNou-0006Za-IP
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 22:16:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pZNos-0006Xs-HK
 for grub-devel@gnu.org; Mon, 06 Mar 2023 22:16:54 -0500
Received: from mail-db8eur05on2071.outbound.protection.outlook.com
 ([40.107.20.71] helo=EUR05-DB8-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <GLin@suse.com>) id 1pZNoq-0000ac-6P
 for grub-devel@gnu.org; Mon, 06 Mar 2023 22:16:54 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gnqQDhUE510/0P3P+MxHe0swDCteMigSMsUMRIaJve1gE/MQKTJtAllL2/cmLJ08vhDI9QvYgllAG4+pyNnQZHGu5LNAtlaRwizyywLnr9TbI6AzaRg1KzH3erb9vFGJGrOzRa59Tvfc+OGK1YQ8yLOItOzZQjtBXTa9TLuzet0plVwBOKcH0sxx0psilNGNlnYkTrWYC3tZSfS/3Y/KcBQwSj/2MdNXOfPQJOCuwqm+MyM8dY9X7nfxiPtGzQGjfGzNbMPtzsD1xzOgGUw1Lo87ZInn1yb1Gt8oeprd4/ZKCm3Nh+Iqi7N86uO/2J/jIp376ObaPXl0gXcC0ujlCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=prRo1knra0j2PznJWaMKknipRH8G1Arhrqnh6oGCe0Y=;
 b=kg1rT3uZ1yyL2JLjo/Y9F15t9a5qKFsiBLAlZXzCTFL9YVDlyG5XJO0q3CP2wJFD/aYLzYYcE5SrR7SJo08HNwkUxPumW6g6loTLASXCS8gFoDt0YZDrHhfzRUEaHOtmmO6RITlAY0vvIN1UdC99LkLLINhT1Kcdp8rLg77hb3jmvq2rfHcsMcm/NUrvCBlAQCNBYOvkKYX0CfP2SgOzOokVyJe3b+Hebk+D0S3ZFdpYcMwpTH0w/QUpBle7OQcB1t/XDV2vZ14egJmNYR55GRtmbsm7d+hSCDtDfOcRO+UPXHYYgn9lgkWQtXOZE+t6S0PMHCidnPRCPsFPqjwPyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=prRo1knra0j2PznJWaMKknipRH8G1Arhrqnh6oGCe0Y=;
 b=GB0PU7VuuVWXMRyz4avGyASYCjrYp3DE2bc3di9qZd5GivoG7INrCppVR3qkvpsfAE/CUYeg6QS8F+AFNz42iQrcQS2jz+e2rV24wylObYGxYdyESuZ0gh+F8JsZnOyWRLwV3w14BYnQ6iD/G+HKBhNEEFpR32sfG2eQD+mh6J+uRiECCO1mSTss/EHKVLAOdtHBQyWylf2hII1B7Po40p0PWvaYvZlkg5pDNqy3VBDKEeCDZdqqComtMABPWAxM8GVGN+8nzTHdHd8VCVkOmcMpWp6GQ+nLfp/R/opLSDcIODvo9tW/kU1kjsAPOBlQDIb1ks53Sb5oGpC/RNRVOw==
Authentication-Results: dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=suse.com;
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com (2603:10a6:10:c7::18)
 by DB8PR04MB7066.eurprd04.prod.outlook.com (2603:10a6:10:12e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6156.29; Tue, 7 Mar
 2023 03:16:48 +0000
Received: from DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a]) by DBBPR04MB6140.eurprd04.prod.outlook.com
 ([fe80::688f:bc10:59e2:772a%6]) with mapi id 15.20.6156.029; Tue, 7 Mar 2023
 03:16:48 +0000
Date: Tue, 7 Mar 2023 11:16:34 +0800
From: Gary Lin <glin@suse.com>
To: James Bottomley <jejb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 'Hernan Gatta ' <hegatta@linux.microsoft.com>,
 'Daniel Kiper ' <dkiper@net-space.pl>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, rharwood@redhat.com, jaredz@redhat.com,
 development@efficientek.com, mchang@suse.com
Subject: Re: [PATCH 03/14] protectors: Add TPM2 Key Protector
Message-ID: <20230307031634.tfcqb5g5o2h5xpww@GaryLaptop>
References: <20230222070054.5122-1-glin@suse.com>
 <20230222070054.5122-4-glin@suse.com>
 <cc5b8160e6e50e822c8f76806e84b2bbe73985a5.camel@linux.ibm.com>
 <20230306065157.5nofz2enagwuxtiy@GaryLaptop>
 <c69ea95f6c338543f97db78a04e95be3c689b991.camel@linux.ibm.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c69ea95f6c338543f97db78a04e95be3c689b991.camel@linux.ibm.com>
X-ClientProxiedBy: TY2PR0101CA0042.apcprd01.prod.exchangelabs.com
 (2603:1096:404:8000::28) To DBBPR04MB6140.eurprd04.prod.outlook.com
 (2603:10a6:10:c7::18)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DBBPR04MB6140:EE_|DB8PR04MB7066:EE_
X-MS-Office365-Filtering-Correlation-Id: d6d04d31-db61-4999-521d-08db1eba6304
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: B2hFKj2rd+HrIYYjrNj0vc9ESIOoPCiImMI4Ld31x/i2vOxhzMb1rbConKP94p/gjK733G3GT2goEUjkCJWZEWIujph0cwmIxwPnwSzpcGTW7RYc7+BcuYLm+nJdhNurJBTeWI1OQs4UHR9f9PqoLAjXMaWO+AQpR1Y9M5PwWwzeC8NUHkVYIPF5YhB0a7QIA4DFw6hV94dhM86TdgBpGTiY8h8gsvNIt8PLNVArq6e3lyXCcZYJ4OSRRaG4E2I6Y6u3eXBROmsoWTAZe2lfw0UkRvaYdJixnlRpfMZZ5meNB037QyC0Fj1c4xR2MDdvBupLdetF+tuI+9skSOTlmK628/0PSmTP6IKKJRax2z9u8vUbaEdi9TMlLnocf3bPxCUQcRblxjcHK7xZQKUUE6IYb7YOpigG2ssd6ejikCh22R9GMCT5r3lDNTl+7d7+Yr9MiUn9XFVymrtaOM8KnKfpKNEOaNB9ktiTc9Yr0zVicaAjvWKsQMF/Nav4bdIGQF3LY+Mwzawwk8oWA7q9+1aFCPfNG+BtTIR/YQPXppFT9VjGn+V6gQ/eASK+r696dWg3OdElqtkn9C1/bi42ApcSjaYO+/hU/XSEA8Q/+40bN6qweh8+cnwer8fPAKdQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DBBPR04MB6140.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(7916004)(346002)(136003)(376002)(366004)(39860400002)(396003)(451199018)(2906002)(7416002)(5660300002)(8936002)(41300700001)(4326008)(66476007)(66556008)(66946007)(6916009)(83380400001)(8676002)(316002)(54906003)(6666004)(107886003)(478600001)(6486002)(966005)(1076003)(6506007)(6512007)(86362001)(186003)(9686003)(33716001)(26005)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?50smyjT+jiUz2slWrGbTc1TF9vyociAxGCat/24gQwd/2psDK40MlE66oV?=
 =?iso-8859-1?Q?Ui5aR+fJ5lqxPEIFet+pyUm72gSl+EcC+bYuKP1Ktva3GxEerd+B++e7AR?=
 =?iso-8859-1?Q?Jh6+qS8z9dg0ihJWpKMiBYnhRf6xNaNqEyt6kKrMgQuWUs0oBzVhuvimXt?=
 =?iso-8859-1?Q?N5KgtVPlNQYuhQlu45LvmxFx6sHiJKMZ0hTXLKEhNQmR2jEdRLso0SqHeV?=
 =?iso-8859-1?Q?jhlSnLwXDdTgg/uWUCmgRVNX6SPbByijuhUsOhx1xy6mc1HxIcQlxUtfPf?=
 =?iso-8859-1?Q?b5LSYkwtTIgBs4/jlt4w4Tyew39Om9xJ53H21Ewk7gKVESo2tZtdS7MoJL?=
 =?iso-8859-1?Q?+5fXxSdC66zZvopQtwxbb42yNlMedricRl0K/u54ctHcRJbV6wOPwC4uTE?=
 =?iso-8859-1?Q?xVheGI6enUvmr1CNK/IUPZiCntafZf39XbWLO0pOfaH6XDRCFB2FIgNMWa?=
 =?iso-8859-1?Q?+cMjdJ0N3SohxX4g1gzzpq3HTHEQ1e6+xIjV8rCh1WhBBXH5CbXHPH6rhe?=
 =?iso-8859-1?Q?LXrCugJQ5w6UaVQ+CfHmf14sLH8p9g7P5/6qi4+uVtbQrQV3Wd4pC3FaYw?=
 =?iso-8859-1?Q?GUjb4tJRG/ABC0+IIaiHjqDuaTfnZyXrO/dkR7QF0H+dIJh1CAr1IHlzkQ?=
 =?iso-8859-1?Q?Me9Qk7Msyp7MnN6J7Pms15lciKKM9W5vJr+qG7UhdTKc5SBLbe6FnVfOFv?=
 =?iso-8859-1?Q?/T3a4o3iFDtPsfDzUY/8u3Jmia0nANetgMkS0xHvSZtWn1LzUhpqIZL9d3?=
 =?iso-8859-1?Q?sPAcud2Mb6Rq2LX/dMUpfRVIA4qwxpgfQStRRdvLoiymSegElx7XuZ34fp?=
 =?iso-8859-1?Q?ZhwdG2L119hyp1+SV1nJrQ6ybP2Ybc1gSZCsjFEJqAjsva4FB0rzWOwrWw?=
 =?iso-8859-1?Q?YoFFzLrROwfgScpsDB4zUYiWbubKRpwkLo0Kjc1ZD5Dv0OcyZOQfXhge1c?=
 =?iso-8859-1?Q?nhlsK87KIqdt5ZUcgCPl+cF5rjH3+3osEtD1GUyXMH4V7FsBLLL7vcsMfZ?=
 =?iso-8859-1?Q?N4ALrc4E1e3mYEEuSdSRNkSbl2JpLf/cCNrTkjzo9nmBq87ofHYiu55wNY?=
 =?iso-8859-1?Q?1ZjEW+U7c21ZAfiE5EZHGM0tEB/+ooo4KX3/gnkFmNyHAp46Gara+A1Tag?=
 =?iso-8859-1?Q?p7GVEad+FX+6VJtkA3MLsTzxCtrA68ZIy0Uc7zmcnfJGepkd9CQoFClgWK?=
 =?iso-8859-1?Q?whqt9mjdP6sS2vO7zTNrmxP9c8R+XO9GplNTOIojF9ZNbEVO0Qp051YgTh?=
 =?iso-8859-1?Q?OsJXSwLSxgM7rovO3DnOXypz+HVWO+0LUDsGZusxLOIt/Apxnk2WCQdh1A?=
 =?iso-8859-1?Q?E03HsIb8F5YJnrEMAPI6sHeOrWLq44OrCYqKyPk7W/JUVV3R6QL9Tx860y?=
 =?iso-8859-1?Q?8JVzE7UgHrD05CuzBYVgqItZ+zAFfJ5HFtMw7qsG1GqqMclwOCzwt7JJXj?=
 =?iso-8859-1?Q?bvaOxlLz9PL8X51qSLZrmavLTz7EqXWT36o1wSmp6Vpbt6HzmH1BZ0SLMo?=
 =?iso-8859-1?Q?n4NgWjaJ3df3Ktx5iG2QloxJ31ggpCg+azVPij/69xGdcn1fV6WuZGuKB7?=
 =?iso-8859-1?Q?Y+qJ572NfT9UOogZ84kixUqyR1cEdqd+cb7LtN/59mBjmUQak7FHYKUwGO?=
 =?iso-8859-1?Q?9nO9f+wULE8VR2BUTXuHtFQZxsM1H2rrNr?=
X-OriginatorOrg: suse.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6d04d31-db61-4999-521d-08db1eba6304
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB6140.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Mar 2023 03:16:48.2972 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: f7a17af6-1c5c-4a36-aa8b-f5be247aa4ba
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iK5He0RiWXLRP2WmgZIwyvr6LWt5oRjMHKcgjSWj2teo5XDNJBOa0t8nt4eoRgCE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7066
Received-SPF: pass client-ip=40.107.20.71; envelope-from=GLin@suse.com;
 helo=EUR05-DB8-obe.outbound.protection.outlook.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 07 Mar 2023 03:16:54 -0000

On Mon, Mar 06, 2023 at 08:20:39AM -0500, James Bottomley wrote:
> On Mon, 2023-03-06 at 14:51 +0800, Gary Lin wrote:
> > On Wed, Feb 22, 2023 at 07:41:38AM -0500, James Bottomley wrote:
> > > On Wed, 2023-02-22 at 15:00 +0800, Gary Lin via Grub-devel wrote:
> > > > +GRUB_MOD_INIT (tpm2)
> > > > +{
> > > > +  grub_tpm2_protector_init_cmd =
> > > > +    grub_register_extcmd ("tpm2_key_protector_init",
> > > > +                         grub_tpm2_protector_init_cmd_handler,
> > > > 0,
> > > > +                         N_("[-m mode] "
> > > > +                            "[-p pcr_list] "
> > > > +                            "[-b pcr_bank] "
> > > > +                            "[-k sealed_key_file_path] "
> > > > +                            "[-s srk_handle] "
> > > > +                            "[-a asymmetric_key_type] "
> > > > +                            "[-n nv_index]"),
> > > > +                         N_("Initialize the TPM2 key
> > > > protector."),
> > > > +                         grub_tpm2_protector_init_cmd_options);
> > > > +  grub_tpm2_protector_clear_cmd =
> > > > +    grub_register_extcmd ("tpm2_key_protector_clear",
> > > > +                         grub_tpm2_protector_clear_cmd_handler,
> > > > 0,
> > > > NULL,
> > > > +                         N_("Clear the TPM2 key protector if
> > > > previously initialized."),
> > > > +                         NULL);
> > > > +  grub_key_protector_register (&grub_tpm2_key_protector);
> > > 
> > Hi James,
> > 
> > > Hang on, we've spend ages standardising the format of TPM key
> > > files: 
> > > 
> > > https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html
> > > 
> > 
> > Per the spec, the type OIDs are defined as the following:
> > 
> >   id-tpmkey OBJECT IDENTIFIER ::=
> >     {joint-iso-itu-t(2) international-organizations(23) 133 10}
> > 
> >   id-loadablekey OBJECT IDENTIFIER ::=
> >     {id-tpmkey 3}
> > 
> >   id-importablekey OBJECT IDENTIFIER ::=
> >     {id-tpmkey 4}
> > 
> >   id-sealedkey OBJECT IDENTIFIER ::=
> >     {id-tpmkey 5}
> > 
> > Then I assume that the sealed key OID is 2.23.133.10.5. However, I
> > found
> > that the sealed key OID in openssl-tpm2-engine and linux kernel is
> > 2.23.133.10.1.5, and it doesn't match the tpm 2.0 key spec.
> > 
> > Did I miss anything in the spec?
> 
> Possibly not.  We went around the houses for ages with the TCG guardian
> of OID allocations trying to agree on the numbers.  It's probable the
> spec missed one of the iterations of the prefix.  If you'd like to send
> a patch to fix it, the list is:
> 
>  openssl-tpm2-engine@groups.io
> 
Well, I only spotted the missing number and have no idea of what it is.
It needs someone who knows the spec well to fix the OID properly.

Gary Lin

> The raw spec is in git here:
> 
> https://git.kernel.org/pub/scm/linux/kernel/git/jejb/openssl_tpm2_engine.git/tree/doc/draft-bottomley-tpm2-keys.xml
> 
> James
> 

