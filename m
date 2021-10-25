Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mf7cs-0000fd-Oz
	for mharc-grub-devel@gnu.org; Mon, 25 Oct 2021 17:35:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48458)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mf7cr-0000dp-8g
 for grub-devel@gnu.org; Mon, 25 Oct 2021 17:35:25 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:62520)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mf7co-00050r-2V
 for grub-devel@gnu.org; Mon, 25 Oct 2021 17:35:24 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.1.2/8.16.1.2) with SMTP id 19PLOHuo001162; 
 Mon, 25 Oct 2021 21:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=m7Z6J4WKLXhXDusZUXpQMpIL830GcZERIEOny9wCaA0=;
 b=dA3yw43O0wYNg9h43ifNvGjNc+c9AfnLJ/vBIjeGNN2keCCJaBzDdh71qw5K9Eh+wZMv
 joInXyr1sqrkSXcElMH1P+VBJwPuv2tkBA5zbdMZFPEkubxf+cKxw4Ea3wCZqpQsUBz+
 O21l8WwAsugq7F6zeTAOBwvMDusi6wHRBNHiMbvik9jebcspBMtyWE+QcGRRYdH9xbdV
 DpyMCP/8vSSdXpevkCL7XRKU11eg9GpPK672tsvNWoT8uK5Nvpyf8THEe1dgTDzwvRvy
 P438/tPuev4jzBZGYcP8mQp4lyrgG0YeNDIBGBnYuIfb0iaTlgsKyqMS2sutpxOrEu5e dQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by mx0b-00069f02.pphosted.com with ESMTP id 3bx4ffr1aa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Oct 2021 21:35:17 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.1.2/8.16.1.2) with SMTP id 19PLRTaq064406;
 Mon, 25 Oct 2021 21:35:16 GMT
Received: from nam12-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam12lp2047.outbound.protection.outlook.com [104.47.66.47])
 by userp3030.oracle.com with ESMTP id 3bx4gyg96r-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Oct 2021 21:35:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Q1+4VtUH64EjOLrvHvZyQ/9FY2ReVXYfQMitQK/DYXVFgNtRspwg2OfY0JQEBsQqjp2FMaPY2jsdzbrER85sgtGJNW80q31xcRc58CPLRS+tbMdWpYBhY6/bZMP14bO2ojOtF/u5I+6AXaC8+NnTMW+9NRSBJVOo2mZ0i0bxEZuVQbfJ/h9y2EzivA13sc5E/YUNMF/qBiKeNXkaF9NC6Eqnen/b8rjAMstcrv+OmEd356qP0lCll3GqDkMfzCiC9fe5oWVgR9m/LZtXrIDHZ7N55V7RDsGhmXKAv7WJH390b21ysfu6KMehyHmQI1m6eVPBqfkh94eiIEnF0OGgDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m7Z6J4WKLXhXDusZUXpQMpIL830GcZERIEOny9wCaA0=;
 b=Pu/L5E4Req2A3oRe49VUl3iAPj8YHjjVmqzeoY0N/isanQHgdWxAJcKTfQykevf0ev/CGieo046XsUXDGdlCJgL+Xz0io9lx5IZeVTBFMgfJ40hnu5ZAISK73wJ1v0pateNuBNFEO5Et0bWcjd44hatYM+cucFQwqV5LRlnfqP1cAdHS5K1ozYpx1TDcZfJuSAhyN2WP0NNB3MSMUIxyHF3X+bTC28EpPs+2fM8YxejzSvi9jOggrqafoso2TdPybdwWTCyGZNW/2MD9CScXs9nta56q9eBE2wFqCFrzdRxXw5BIUJwLDnPRIsr6xR5R3hPZHHz211/v+Um8V/1inQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m7Z6J4WKLXhXDusZUXpQMpIL830GcZERIEOny9wCaA0=;
 b=Mh4pQn74em5wT3hnuJ8VogXSfjOWFZHwxyUzZJ0A4ZvKO/rU4zBSgF6qxU5h0Pd45PQq7Ok+rAc1GTju0VOLmAR9TE/M6PT8B7zHaTyRZ2X5JJScxZ1sR4ylqdGfPSTf04Oes0wJkD5giWaV5r8/gu+NVxT6MUc1Qdzx7POamSk=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from CO6PR10MB5426.namprd10.prod.outlook.com (2603:10b6:5:35e::22)
 by MWHPR10MB1870.namprd10.prod.outlook.com (2603:10b6:300:10a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4628.18; Mon, 25 Oct
 2021 21:35:13 +0000
Received: from CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84]) by CO6PR10MB5426.namprd10.prod.outlook.com
 ([fe80::8ce2:5d61:63af:eb84%9]) with mapi id 15.20.4628.020; Mon, 25 Oct 2021
 21:35:13 +0000
Date: Mon, 25 Oct 2021 23:35:06 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, darren.kenny@oracle.com
Subject: Re: [PATCH] bootstrap: When a commit hash is specified, do a shallow
 fetch if possible
Message-ID: <20211025213506.u5zr6uvfuettl3dd@tomti.i.net-space.pl>
References: <20211021174919.895813-1-development@efficientek.com>
 <20211022164415.lsh3f4v3yofxcmqf@tomti.i.net-space.pl>
 <20211022162641.2826c075@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211022162641.2826c075@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AM5PR0701CA0061.eurprd07.prod.outlook.com
 (2603:10a6:203:2::23) To CO6PR10MB5426.namprd10.prod.outlook.com
 (2603:10b6:5:35e::22)
MIME-Version: 1.0
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR0701CA0061.eurprd07.prod.outlook.com (2603:10a6:203:2::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4649.10 via Frontend
 Transport; Mon, 25 Oct 2021 21:35:11 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5a62bfe0-8360-46da-5783-08d997ff53da
X-MS-TrafficTypeDiagnostic: MWHPR10MB1870:
X-Microsoft-Antispam-PRVS: <MWHPR10MB187000327DF153031A639400E3839@MWHPR10MB1870.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: siDG7Mzkdb9JC4O80d1Cftubq2Jx68mukQhPVVzuj4uzZ3Dt46K9eqvzOT/UPVXhh71Cc6AchnzAEZsArEx3nNb0VGWptOmbYQ/yHBlYL4yKZMG/dtz3cPw4OuYnUYqIQ8XaeGg6xIzRoLqwBHZY08IbI0ve3TfTsP9lK7THknEcKxGQz9Arm/+MZDsbN0N7FgPB33y4v5hDsUHbWJgrgtaLhTcZyZixxIMHwYY+VTUYuwTHEIVMMOkHFOMuoYy9/oeagGQTnCAveRoMNeA6TnSUAs349XmQxmouOXqLq+D/W+ki+ar38RvG7w4FdN2/Baz+9whEa7rNtT6Qbzc8TWbOXhPAIYgvdnqAbqvAgYn8r7B/Dm3juGeN0nKFnz3AMHQba7tElygUOhACPjJq14rDV6F/Ihc/OdYWelBEIVW45s2Wrobv7sHSlKhWAMzfdXols6e/Zt88dG3AWUuc4LSfTKx/59Z3mNHfJaXENd5nDVhV/gCX3gGWve6UGKxH6fCKdv+sIHlPxPhRSmPKcrxQ/IG39TebSz+b1zjxn1dUZBSk+q99j7I6I8lZ1TBF1NWKB5DPl61W93WDvxZT/W+ohB/wNS5Gm5WAzKKqqcZDTSUiCjHTPwlzT3xaRrEvwMHFS+5kr7DvVjQXwU72nAdNsxjrYHD4sn8s7OZy+/J0fyJgx3eKBthyv7h9+h0nD3lj6/U1/KbIRPvMGUC+kv/8YkRUgsSZO+8nAz17kvwWk2v7ijVNX2yvOz/PcIQPo+xMMaFMiJ+7AH1AA+B1BPEZjlYLATUy8IhdkfojEkXarF8k06EzvjLM2eZOQ68TlLKagYuMfgeIZlFvzvHsPQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO6PR10MB5426.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(52116002)(186003)(26005)(966005)(86362001)(7696005)(5660300002)(4326008)(6666004)(508600001)(6506007)(38100700002)(6916009)(83380400001)(107886003)(16799955002)(55016002)(9686003)(38350700002)(316002)(2906002)(8676002)(66556008)(66946007)(956004)(66476007)(8936002)(1076003)(44832011);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XBqxcZ3O3eQbwf1q1wwYv9IC1wV0njeTn35JoCJKaV+ePPdZIBfjS/eRbCB8?=
 =?us-ascii?Q?B9FUMBOrMtWYzEyw9DZ4kNNUhGWkAEutj7E3gNmC9gJUQMiatIkeOH6wxa7q?=
 =?us-ascii?Q?HprF/mn4/PG24ibH63eKod8T5HWHrR2bYEU3W3CQ4uquau8b1EoFTvw7q9wa?=
 =?us-ascii?Q?U3B9llbBCat5ErGxOWCpWI85F4dfqeC9wqRwiiZLF/AEBT8IpBw6j1ofAyP7?=
 =?us-ascii?Q?y1+Rjd5Qj1Hr4ra3RYcBmo1e5+Wc+7Nf+aXln+TPmKtmVjSkbj/AgnUnEPf/?=
 =?us-ascii?Q?PXKfbrtlG0MaLzHR0lAWiVraXyrlUmBFnU10pkbUm+3hE5erKyZniRVZ4+8V?=
 =?us-ascii?Q?emMMTI8VYxEZVO/0jI61p2at8nFas1wLaFz1ahxfSWHSd0CkQPXBamVzC/Ep?=
 =?us-ascii?Q?U5GB2Q/gDyJXaexj/sfqev6WfDhv+HFr/vZFrkgDmLRULdET5YnnOtViFZ7H?=
 =?us-ascii?Q?CRrb3VG8OvOtS+btge918OM8iEO0ujyB/R+2cUYy6LMRkZBAoKL0wiVEBWTd?=
 =?us-ascii?Q?g6LQgj2s+AotZ+CAwTU2vKPfLWKzqOskxsZlANNMkgytq2V8ocr8/fyS52xu?=
 =?us-ascii?Q?Oowce9ej+G6XU81aPzwF3EAqlCMON5hRacOxrTtHS+hkSHqUQztmzW/QKAh3?=
 =?us-ascii?Q?OJOQTBQc2T2/6bTfuQwiPS1VdaH0M60WqTvi+YAq0yVM83jiex1XajQj8I2B?=
 =?us-ascii?Q?QP6MSg/LXBuIQUbR5Gz9Idj1zjL9EISj5+J1DdYiHfs6K0k14BI2Vk0GMkyb?=
 =?us-ascii?Q?tuqa7B/kdbGWbWc4ZiVgcWIXtVHNvrOmFBd4I9ziJF1ZL5hJj3/roql1zj27?=
 =?us-ascii?Q?1wixpX9OZ7ndeUUoOVzr89sXq70bMXXGaCBC/0FAhr/n2PrDLqJYxeDoaI/L?=
 =?us-ascii?Q?QW3r3VT63ff2dCAJKrhE13qwNnC2UeSRRfxk1lrfnOBbDMlQYr6SVWhLBb7I?=
 =?us-ascii?Q?zNJhPfsDw3dKBdIAjY1L3pMU+ngWfaEOIWSBIpN6Pir8W+Fkv5u8uCbRskZg?=
 =?us-ascii?Q?1wjG3MCCEU0IEBC0P4unnXhS5bWVspIYUG2v61p0KtPRSwVtou95GEvlzxbL?=
 =?us-ascii?Q?XLQaDk+Mx2tI32G1UHG0TBxdxaXY17PfzdQ9hIJj89azOY09VeFwdopDyKfv?=
 =?us-ascii?Q?yZt407VockjsXhLFzFID4CxfnMUTsYWb6B5DaPOHUhdvqWBEdL2tQ+N9CsdG?=
 =?us-ascii?Q?1dO69J0XGgsMYv2lhO0xqyiFXs9ji+9Pb7JCBzuGbEHExlxe+pZzUHA2mJ7V?=
 =?us-ascii?Q?efHagJMU6cGR9CaHfbnSd2hr33FndhEQde/Io1rx1i/r6FN9dFYqDONt/xNK?=
 =?us-ascii?Q?XfOPbp/YQ5FcTjg5foq6R5OGDwdFMTyKsqLW0MxF3tDNDrETjycT5kC5NIyT?=
 =?us-ascii?Q?DLJdIeqrqzORWGa6xNIpQZP3IHyhEy73yRef3HzdBI54NX3Lg0aHF4nQvqBC?=
 =?us-ascii?Q?1OjTWw4tM16QY+GVZEErWzM6/0rbcHtaH9iR+TbE3D43dfALGSzbM9t3w5Ed?=
 =?us-ascii?Q?4BA93T6eG6MCWGcS/E4pz+eXEHk7PQuADPxa2ctxwYP3CaXkllhUpbYSM2Rk?=
 =?us-ascii?Q?RFN1+tCaG3P7EsC4Q6drz7qP6GImWzDgwIRdDJKaP4CbAsmyh2IrWmFUKM8f?=
 =?us-ascii?Q?s83ifsMPy6mY1zzbKaH1vYM=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a62bfe0-8360-46da-5783-08d997ff53da
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5426.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Oct 2021 21:35:13.1606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +zUi9LbDGxEcOsD/yB/8qmpNEOXeI0/iubq9aUKPIF61CQMmC0lBvyTAZMm+dMYgWHd8n5D3QsaY3DbnhPe2sQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR10MB1870
X-Proofpoint-Virus-Version: vendor=nai engine=6300 definitions=10148
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 bulkscore=0 suspectscore=0
 mlxscore=0 adultscore=0 malwarescore=0 phishscore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2110150000
 definitions=main-2110250121
X-Proofpoint-ORIG-GUID: DMNoWmUsNd35x735klwiy--6_ZSjkPqU
X-Proofpoint-GUID: DMNoWmUsNd35x735klwiy--6_ZSjkPqU
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 25 Oct 2021 21:35:25 -0000

On Fri, Oct 22, 2021 at 04:26:41PM -0500, Glenn Washburn wrote:
> On Fri, 22 Oct 2021 18:44:15 +0200
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > On Thu, Oct 21, 2021 at 12:49:19PM -0500, Glenn Washburn wrote:
> > > The gnulib sources are large but more importantly have lots of changes. So
> > > initial checkout of the repository can take a long time when network or
> > > cpu resources are limited. The later is especially acute in a non-KVM QEMU
> > > virtual machine (which can take 40+ minutes compared to <30 seconds with
> > > this change[1]). The problem is specific to how GRUB uses gnulib, which is
> > > by pegging the desired checkout to a specific git revision. In this case,
> > > git can not do a shallow clone by using the --depth option because git does
> > > not know ahead of time how deep the revision is from the tip. So git must
> > > clone the whole repository.
> > >
> > > However, there is an alternate method that requires support from the git
> > > server[2], namely by asking for a specific commit on fetch. Refactor to use
> > > fetch and fallback to fetching the entire repository if fetching by commit
> > > hash fails.
> > >
> > > Currently the git server hosting the official gnulib git repository does not
> > > support fetch by commit hash[3]. However, there are mirrors which do support
> > > this[4], and can be specified by setting the $GNULIB_URL.
>
> This paragraph is now out of date, the git server configuration change
> happened much more quickly than I expected. So before committing it
> should be removed along with the last two references.
>
> > >
> > > [1] https://savannah.nongnu.org/support/index.php?110553#comment1
> > > [2] https://stackoverflow.com/a/3489576/2108011
> > > [3] https://savannah.nongnu.org/support/index.php?110553
> > > [4] https://github.com/coreutils/gnulib
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  bootstrap | 16 ++++++++++++++--
> > >  1 file changed, 14 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/bootstrap b/bootstrap
> > > index 5b08e7e2d..914f911f8 100755
> > > --- a/bootstrap
> > > +++ b/bootstrap
> > > @@ -665,9 +665,21 @@ if $use_gnulib; then
> > >        shallow=
> > >        if test -z "$GNULIB_REVISION"; then
> > >          git clone -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> > > +        git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
> > > +          || cleanup_gnulib
> > > +      else
> > > +        git fetch -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> > > +        mkdir -p "$gnulib_path"
> > > +        git -C "$gnulib_path" init
> > > +        git -C "$gnulib_path" remote add origin ${GNULIB_URL:-$default_gnulib_url}
> > > +        # Can not do a shallow fetch if fetch by commit hash fails because we
> > > +        # do not know how the to go to get to $GNULIB_REVISION, so we must get
> > > +        # all commits.
> > > +        git -C "$gnulib_path" fetch $shallow origin "$GNULIB_REVISION" \
> > > +          || git -C "$gnulib_path" fetch origin \
> > > +          || cleanup_gnulib
> > > +        git -C "$gnulib_path" reset --hard FETCH_HEAD
> >
> > Is this hunk from gnulib upstream? If not I would prefer if you upstream
> > it into gnulib. We should avoid custom patches for imported code as much
> > as possible.
>
> I agree in general. As mentioned in a follow up reply to this patch, I
> did submit the patch upstream[1]. The only difference is the commit

Oh, sorry, I missed this somehow.

> message. It has not been responded to yet. However, even once accepted
> upstream we'll have to cherry-pick it to the GRUB repo. Are you
> thinking we'd need to get all changes to bootstrap at that time? It
> doesn't look like there's anything that would be that useful (except
> maybe using the https repo url). I'm curious how you'd like to handle
> this.

I want to bump the gnulib version to the latest one. Though first of all
we have to upstream a few gnulib issues discovered by the Coverity.
Darren, CC-ed, is working on it.

> I don't think the issue of a custom patch in this instance is a problem
> though. Bootstrap very rarely changes, even in upstream (<10 changes in
> the last 2 years). So there I'm not concerned about having to maintain
> a lot of custom patches on top of it (like the situation of many
> distros vis-a-vis GRUB). So I think if its not accepted upstream (I
> don't see why it wouldn't be), I think we should use in GRUB because it
> provides significant reduction in bandwith and a drastic reduction in
> time to checkout on a qemu VM (but also significant not on a VM, 5min
> vs 1min) depending on the CPU resources available. This is especially
> useful for a CI/testing system that is frequently run.

If gnulib upstream folks reject it then I can consider taking this patch
into the GRUB.

> I'm fine with waiting a few weeks and see what happens upstream.

Sounds like a plan.

Daniel

> Glenn
>
> [1] https://lists.gnu.org/archive/html/bug-gnulib/2021-10/msg00052.html

