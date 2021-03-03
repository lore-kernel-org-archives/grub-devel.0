Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHVIV-0005sZ-Tc
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 12:28:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40562)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHVIU-0005sG-1t
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:28:30 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:57860)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lHVIR-0008IC-75
 for grub-devel@gnu.org; Wed, 03 Mar 2021 12:28:29 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 123HJ2NH109346;
 Wed, 3 Mar 2021 17:28:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=h7Ut2bytFmyf7codKLN8b579bXgk5N1bzyXSMoyPmBs=;
 b=pPLgMAJZ6RNsjnJiIAumM4U8D9ZgiaQIHslqXfCFWQvZMG3iSeJDCPYH/pv2lvAmfF69
 lfbuCxKNEZKehHwDYChvTGdLMfDro11Gg2ACmm9RnSjKRKxfwkIyt1dRK9lnRkdADoen
 M8OBhMMQCCw41rVJ0D3qEdKCNjCXkw2AO/z7XqJ/9UqYeRtC13beHzvwPu7ELmJKWPGx
 n1amKlZjJv3moqow+bXXEs+9ZluDWEW44nt3sz3X8D7J58bk0qLli+AWBBYbxRW5Tklc
 il1Hxx5T/bLCJeekTalVfdHW7nwbKMo+ZWTnSYDDoBoHlSKIRafVKe7+QxBl9gHAZQfq 6g== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 36yeqn480y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 03 Mar 2021 17:28:23 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 123HGaw5005644;
 Wed, 3 Mar 2021 17:28:23 GMT
Received: from nam10-bn7-obe.outbound.protection.outlook.com
 (mail-bn7nam10lp2109.outbound.protection.outlook.com [104.47.70.109])
 by userp3020.oracle.com with ESMTP id 36yyutr9c2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 03 Mar 2021 17:28:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Jy+U23xCbAn37Xj7LsvlfCSBspjp5CDTHudFYYsuFml1zZzMXS2cB9KtNV5jiAnHiIl3uBg+1prp8MUoInotQ/rKHtX3KtuYxeKx5wrxBVmqZjxq1Abk3yHM/5BeDLEPWDRyOeLIRhA98klPUgzRbSIhnCOOPuFTecUSCaTJXz/3LClJnj3XWBtVqYu8mKuI1FF1j/1SgkV3kaxe5BvcoBiQkYy/rrsSQ8soOHBFgEMej99tk7ada2ZVVaMQhrP2WLAJFcsKDo4asO1vCn6uN85Cp3EhhEYN/JHwHFVqc82+QJA061tA3RhxWYnN2ZplK8PtYWArEEV0hCzCuyj5Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h7Ut2bytFmyf7codKLN8b579bXgk5N1bzyXSMoyPmBs=;
 b=lCAj+11q2oITabac3QjLWf5mB0+mzwKqoSVn3WNG6mTcgFsHeIFemeaCtJcXmTTmM/iLbzF40J4RuzKzx2PJwQotaQWGVzEFMM3Q/lvWoxu6GNUPb96SL7GMIGrJNC2lO5KTzq0j83qwH3+qEwnsAvcG2GpOQ/v2+hOKsu8KlHLDO2yWj+CEHfl46kYDjpq2yK9aMugjyHSh6X5E9I8Vyk/WleEmOoIwODNhB6rBEdH0tHIZei4VJ1bMvZv2ywTYsOCE4SDhkwAaMhGpmR5QXdv1yR5jFBkNrJLUViSsXD+BXZXuZqxkFckhCoFnNXfA5os78s6rBWkGkdzDTLLf8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h7Ut2bytFmyf7codKLN8b579bXgk5N1bzyXSMoyPmBs=;
 b=yMIzQn1RoprJBWBRGLsNjrADWiRjf/CtHN8/JypZYy4Vf7d8ETSW0Nu0efe64Ko5qUIg/Sv5ZsL3KCSmSczxgD/hm5zolRz2V7xF+9ukm6CIeOCdVt5mvT4kqWAZ3tSgUN3aV8KvJf3ncsX4bqlu6I6eJJ+LvUu+GgCtX7UalIY=
Authentication-Results: HansenPartnership.com; dkim=none (message not signed)
 header.d=none; HansenPartnership.com;
 dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5205.namprd10.prod.outlook.com
 (2603:10b6:408:116::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17; Wed, 3 Mar
 2021 17:28:21 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Wed, 3 Mar 2021
 17:28:21 +0000
Date: Wed, 3 Mar 2021 18:28:14 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] tpm: Don't propagate measurement failures to the
 verifiers layer
Message-ID: <20210303172814.2vt2rdg6tnwdivhz@tomti.i.net-space.pl>
References: <20210227230505.2024714-1-javierm@redhat.com>
 <f4c04090e2a0c9623197f5b23ff03a6ad53a1c96.camel@HansenPartnership.com>
 <93969746-c4e2-15a0-775e-7221043f2c7f@redhat.com>
 <7e7ff4df4f7829787387e18d33b13e0f990eed0f.camel@HansenPartnership.com>
 <f11d046c-816b-33e5-0b16-2741f6e74bbf@redhat.com>
 <83a5b3c5230f5bfce88ee89a3f37bd7d06de3a03.camel@HansenPartnership.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <83a5b3c5230f5bfce88ee89a3f37bd7d06de3a03.camel@HansenPartnership.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR10CA0019.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:89::32) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0019.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:89::32) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Wed, 3 Mar 2021 17:28:20 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 562b71fe-95d6-444f-b322-08d8de69bdd5
X-MS-TrafficTypeDiagnostic: BN0PR10MB5205:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB52050A92DCFE4488FDBB8509E3989@BN0PR10MB5205.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: F5VTHb4THEVMYFCz/9nSGWCjaqjKU0d7G4FhRQLtf+54svoSe37u8zFNf0rWJntTkUsW0EnVla7MWjv7HU+We6oabgKd0hO8OsPmF417/C+U2eYoeajG6IghsSPH+0XcEQgiVdLwaHVGeFYC2eLJbdKDSFn9pIFrM6zGBx/+QdtBSIZO6Plxqzme6zAk1q5KtnalIkKwrNtuhw3WvwtyzOeXMHrL4CXT+CMMBro3xnhoncUWiaD1L4g7sX12WGI7VVbIVJseL9enbshV6gvPXD6ijgsYimVbYDUBpIveLmCGNC7HTTUnRfAm8x+yjtLdjB8ShkgxLFZgwScFfAsxEPEwAg/LxNP36Mk7BHZLKItlBfW/vL9IfKWIkunKWgiPAm4SsOQT4FyqvK5x53WL4udhlk2hNgGYNUkFDS+Com1DAsWs1AutEOa0KK8Ksv1foBuUN+C/hNi91Rxo8EI/lZZodjNcXkoMHmybLdgJa0ea5mQmYCQr246pSYp/vliFxcGdHBnDW2dscNU499Vm0A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(366004)(346002)(136003)(396003)(376002)(5660300002)(2906002)(16526019)(26005)(86362001)(55016002)(9686003)(83380400001)(316002)(6666004)(8936002)(1076003)(186003)(7696005)(6916009)(4326008)(44832011)(6506007)(66556008)(66476007)(66946007)(52116002)(8676002)(478600001)(956004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?XQ3OulsQCWcBVdK5qNtAIKUeYE8xJ6njYI9U/mkdruUvyGUsfCyVU8tP3dmA?=
 =?us-ascii?Q?kBfaq+IZKoK/xbP4Sm+PGTsAushryv723haxqs9BmyA6Jl3pqd3h0Q7FR3kR?=
 =?us-ascii?Q?VTRTBR5AefnQy+hsf/2nBVVXtIYMj4k5rNnYYYPip782GxtT/SU0yareyLDN?=
 =?us-ascii?Q?GAzmO7h2rC/3ndyeCzC+EMaHboqcpseBNjNY3iEKZB7rJt2YBdlDJ3KRvmBa?=
 =?us-ascii?Q?tdwY2iuSw+yTcsp7y4IYG+vuf5oNqv8DCplyQt5dPAdX+2O2zTDOOmDZ7SpN?=
 =?us-ascii?Q?+XoHSbfHe+SYL5Ha/FETZvf3Ci0P9mLPH5jik7b6fJjdwjTrSQbivSa2TL2y?=
 =?us-ascii?Q?Cu8fzqzWCfgiGrQPaAwJPWdMrMrLl88moTf5lUuAksKKjSVm4K50ZhlaMphj?=
 =?us-ascii?Q?6KOhbPnMecSYSlTNFdJOa2WpaoT+qFUnhnPRk4P8HEgiT/oquYEhxjUjXy09?=
 =?us-ascii?Q?TBnHlqHISIAsCp+JTbSDh/LW2o9JLG18jJEIpOt7mmBWK2pz/HOj7HmUmy3N?=
 =?us-ascii?Q?nkTUhy0bQi4Z/5OMrdq8hRkoHR1JRvTNW/OAUYAlsIf1i3fZ1IdX/nrJvy5U?=
 =?us-ascii?Q?p3QHiu2Kko5hbFzllxgh0QM+xdrfyBWGkG+urXSd+Q0BIwApV6IxTi+OqGc6?=
 =?us-ascii?Q?tCigwyddz6Vdy9CDSpgxawrB2YtWwNPb9yZ5GVtcwSd3ex5zoOYhhkOZg8iW?=
 =?us-ascii?Q?ZpggDnRQtEpHje3psXrVKKzGVXI132YuIS0OibZNcP/8boo/ceVZ+TxxZROc?=
 =?us-ascii?Q?eLM3E+Lj+T2Z5/Movmbv0SEpo7c0RrTu62qe/rkuJXBktlvMQ9nFWv5Ds9a/?=
 =?us-ascii?Q?dFLmRS/yJcT65jaxUo+UVoO0DCpcnmzwgGitnMA6lvtOQ1CflxVr0IV8eIpH?=
 =?us-ascii?Q?1kyK9w1Za+zvHi7Dw/S8rlTi7WwwKk8OLUhce+OwPbjozdlvvFAkAN7n6fDW?=
 =?us-ascii?Q?ReYipD/iugm4AlobRZBNNxtUKryuEOIA5yHNRsfMM2wNxxsissQJawTX0K2k?=
 =?us-ascii?Q?qnG0tn9ww25fmX1UTyifpz0zlpB8ousQuArQx52WSHnBG/KGNY0U8zvbGbEX?=
 =?us-ascii?Q?Eaeqahsm2Je4xZAXlqguywlw4Tibw8dMHCjyp+4PkgOwEpDBdHMBXhnaCcg2?=
 =?us-ascii?Q?9pCy9oPyEuWrd8KWE2KYQ37nDMitmaF3I4g73+gd+aZnCk6d2MoTFITnUyIc?=
 =?us-ascii?Q?Ml3te22PNu9iYdn2GfCXtpiD66u/gNAqvkySBeQL1eipisMbrlOJrbclFMOq?=
 =?us-ascii?Q?rhMt3qKtb7fsQhOZnsVzM1cI1D+pMWuZguB49L33TNM76APDhmYKcXE6RdGj?=
 =?us-ascii?Q?0JIeqM60xqxCexiPcwiAT4bi?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 562b71fe-95d6-444f-b322-08d8de69bdd5
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Mar 2021 17:28:21.2895 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aDv6M2pdoIvycVfLWx4b0FIVoggBMJmRzp4xN5OczhByPcPFJdK5mkP08riYNgkrOzEKHKIgQHYg2qhCgTH5+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5205
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9912
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 suspectscore=0
 mlxlogscore=999 bulkscore=0 adultscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103030124
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9912
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1011
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103030124
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 03 Mar 2021 17:28:30 -0000

On Sun, Feb 28, 2021 at 03:25:04PM -0800, James Bottomley wrote:

[...]

> How about a more simple solution: you sign two grub unitary EFI
> binaries, one of which does measured boot and one of which doesn't.
> Your installer is already config file driven, so by default it would
> install the measured boot one, but if there's a failure you can tell
> the user to add the config option to install the unmeasured boot one
> ... this could also be useful for various other situations where you
> want secure but not measured boot?  I'm fairly certain you could design
> a distro installer test for the problem and thus always install a
> working system.  There's no security issue because anyone who does
> attested measured boot will instantly detect someone booting via the
> signed unmeasured boot grub.
>
> Note: I'm certainly not presenting this as the optimal solution, merely
> the least effort solution that looks like it will work with the current
> grub upstream.

I think we can do this in much simpler way. Let's use one GRUB Secure
Boot signed image which contains the tpm module embedded. By default the
tpm verifier will ignore UEFI errors and always return GRUB_ERR_NONE.
However, if somebody cares about these errors they can set, e.g.,
tpm_err_ignore environment variable in grub.cfg to false. Then if the
TPM UEFI calls fail for any reason machine boot fails. Does it work for
you guys?

Daniel

