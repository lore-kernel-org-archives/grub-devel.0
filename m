Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lR0Ov-0000sW-Oz
	for mharc-grub-devel@gnu.org; Mon, 29 Mar 2021 18:30:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47272)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lR0Or-0000s8-84
 for grub-devel@gnu.org; Mon, 29 Mar 2021 18:30:22 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:32818)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lR0Op-0006wz-6W
 for grub-devel@gnu.org; Mon, 29 Mar 2021 18:30:20 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 12TMPZhU151982;
 Mon, 29 Mar 2021 22:30:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2020-01-29;
 bh=2miBTaaEK+lA0Y/MfAGpA9X+IWk0OlRq6Io8ck9NhrY=;
 b=rCShaRsJHOnPmWu6K5N6KXy6OS/KwEsg4dUbFVsj1XrbT9vtEnY0niFk1acSjWRkIPiz
 FeopKoUQGdVleq/3vVzn/YUSnPbZfyGN0jObA3/Fpe9sXHsH4SE+l5Gs+LXsTZg6B5go
 XiTbkiYptqd0B0C0njgwjjL6Ivk4jRc673rI6/wb5uEzzodeME85FfvwC0geQRitwrpU
 NcTihaQUi8bAv6ups13n7FRYrD9WHkyuKWtN/wR8Hv3MIFvzv97WTBGljKHX3v806kf4
 0x5EYR6UiIui2wYW3T8W6jQj9zpRsppwi7SdOlAnTnXAjBBSeYDTjRrr3uhVEbB9LaLH xg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 37hv4r55dj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 29 Mar 2021 22:30:09 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 12TMTXnq130342;
 Mon, 29 Mar 2021 22:30:08 GMT
Received: from nam12-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam12lp2171.outbound.protection.outlook.com [104.47.59.171])
 by aserp3030.oracle.com with ESMTP id 37je9nxyd3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 29 Mar 2021 22:30:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=L/93XRZEUjwrlYHAUUFy00wHKmyRtbXGD2fWRX1ka6yz+1wVBwliIc2eq+u1MDczJLlUatxB3bnl7YGCaFrawWUQG4kOwsztTi+zU2+OLH7sq66iIm40AfYpTirhLJMGqSd7a/MJTms7saKLs3XoE6iCmCvGPRx2iHFJq9I8nrgQbHipQNtgq/sbMkOwqNiVJAcsTG2CB2H/F8Jc50r05MsJ4DaM0hByacJypYF49td8qQwn+0r/X1hxCsfTWbNAj8wQcweg3j00b4XAsbv0JAMXfyKhPQS43UEHOGkvQoaEsZB3ROs+9LbO99dOLeni80/yWpK0TSV187wCwhPV7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IB9SfPy4NZuwCXryCuNIffzloCoPbYzBl2Cr22QGxgQ=;
 b=PwaymSTLRt0C4E6Nc5rqi/V/7FE17iUrWfXmpEQNpSFF+VmGPei6ZTjMD0AYhQJxsXO5kgXJ2kJ5vOUJxyPTdfad+LtbdP/rPKOcAD1pAwW+k88koWbTxP02VIXwQGobHZurbrItF2/q88Kk0ESQkyPPeaPLq8j/SaC6IKTtdrE2DS5poTSl7+KCXIHK4N4QnfLTbdih/DNV5lglU0tBiPgL2aGTHP5CX9JYMxC7mDg0P5V0NkSBV3n1uXYCHnBTnraS/6cMDsyBr6vILooZzA6oK12v/o1juOIR/Ga09S1+cD488Ls6iuHKJNqCdGKOt3QX62MRSUYIHRgl/zOQ6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IB9SfPy4NZuwCXryCuNIffzloCoPbYzBl2Cr22QGxgQ=;
 b=KN6jn0O8Be8tJDvhu+jWKzuMyJdan1taYQu7fRgywewTIPdb52/w63LhLyNMF6rI4dQKNSAH94joRDt6DxyIGyslae1CWoT4Jl+JrTKXC+yi6mlBbdR37UQiKx5Izhxzn20LMEWIRfJN/soizaZ3CLhMU1z64x8e/N5HakLPxqI=
Authentication-Results: gmail.com; dkim=none (message not signed)
 header.d=none;gmail.com; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1939.namprd10.prod.outlook.com
 (2603:10b6:404:100::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3977.29; Mon, 29 Mar
 2021 22:30:05 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3977.033; Mon, 29 Mar 2021
 22:30:05 +0000
Date: Tue, 30 Mar 2021 00:29:56 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Khem Raj <raj.khem@gmail.com>
Cc: Andreas Schwab <schwab@suse.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Chester Lin <clin@suse.com>, Nikita Ermakov <arei@altlinux.org>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH] RISC-V: Restore the typcast to 64bit type
Message-ID: <20210329222956.ewfwfajz7w5el342@tomti.i.net-space.pl>
References: <20210328224913.799167-1-raj.khem@gmail.com>
 <mvm5z1a5kbs.fsf@suse.de>
 <CAMKF1sqPqiehMOHNi26SN7qOFX86A1dfJyQGTDbgONhXEdLhEQ@mail.gmail.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMKF1sqPqiehMOHNi26SN7qOFX86A1dfJyQGTDbgONhXEdLhEQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AS8PR04CA0137.eurprd04.prod.outlook.com
 (2603:10a6:20b:127::22) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR04CA0137.eurprd04.prod.outlook.com (2603:10a6:20b:127::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3977.25 via Frontend
 Transport; Mon, 29 Mar 2021 22:30:04 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 0bbca523-b501-4f24-797d-08d8f302336c
X-MS-TrafficTypeDiagnostic: BN6PR10MB1939:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB193975C46A0173581065DBA3E37E9@BN6PR10MB1939.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1751;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: o9id6pG/QEJGx/CYk2gc2l3mzMa9I0D4Q5ZyRAV+RLxAbO3X6VFplEC4+y8SeGOsXw/w8Lf54bv/21pBeD7tt6hoUQKcM4+uB0sNDm5FDbEYnjmTBCX4FmtBWy1FB6pdrc4RAUyu8n8S9AgUdZcqJdS/oW7ClGr0Cge0gkbEX/ncq12kCbauVgLFAfVBvklxWdWKHC+XAh3KZzSxJJXa0lkD+UQ5Ef6Ras/HC3OhUiwKqN2m1dMBQA9chzwc6usFUzfPBSOyAG8ZS7JvQxkrd5wh+g5b25+/+HNur8seYKhnPHZBV18hME9ADuYiir1hGnMuy5LGGR/Yl3b3bu+oM5mSveMALBgOE+Ny1Ilo0MkFOjtb7pXnDuB4ZfOZ6GrHp5zzh9LMY8aKcmReNF9V+JdoT4Upc7ta9FTpaKEIDOaBVG9tsu+fuIJPFoPNZze5uagGLYV1fRL2p1ml0s2atwiRfNIEj2gTAk3hUz/lT8VH88v+u7dN3TGjFiIb+IO4I636C3ydUIMLjkMnUZ3IOeJwQm15u4h0qQms4o2jKwR6wqGUkbXOMcku1q72tg3pSS7jM3Ekgd6Rs9R7atMFdd+yHf6jaRLVsR68Qke2K1mVwOE0HV+tRiIROXaORay2WmfgvyJY5oGfLpAzbpL1kA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(346002)(136003)(396003)(366004)(39860400002)(376002)(1076003)(83380400001)(66556008)(66476007)(8936002)(44832011)(7696005)(66946007)(316002)(16526019)(478600001)(54906003)(5660300002)(66574015)(186003)(956004)(52116002)(55016002)(26005)(6916009)(38100700001)(6506007)(53546011)(2906002)(86362001)(4326008)(8676002)(6666004)(9686003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?iso-8859-1?Q?UY/m/xoZ1iPAd58LyCipdW5EJ873vftUdeHrBakQgiDA8FKBLjmRZpfCnc?=
 =?iso-8859-1?Q?c6G18gMQFwXyYnScVsTOBlSjgYMNRxSeDkoTM964p8SoUvAQyKZea4awSb?=
 =?iso-8859-1?Q?hDFwWq0WEAyDGATneWJurMpHp1jVVhkcNZhP6IUujoKZVbGD75ZbZ8I/uI?=
 =?iso-8859-1?Q?iwiH3aas5X6LJsY8xaVZaNSwYyA612QwjHqJ7PW0o4Ns/bwu9s+0sJ6yIf?=
 =?iso-8859-1?Q?JjxRiRl5rNtdAyMkRiNPK4FhxA7R6ZmMAGs3QJcXQ1VHqsz5v7k0yY4SFQ?=
 =?iso-8859-1?Q?I9fQlLcD9fMUMSBvk0GNn6OjnBiRzTezIZsM7SAvXJ9xR257Ga0SED133o?=
 =?iso-8859-1?Q?UNg1MQ0LjxgOdgWiSbkVv7IT8ezrjbeE20Q4LQiTTMC7umbATuzWdEqQS4?=
 =?iso-8859-1?Q?FTccPncTVEKZvdy/P3W42dasovm4+m5U0ToseOS3A2UED6G265vc2/gHGO?=
 =?iso-8859-1?Q?E8YzkevDZUjaDES0HXDrBtQmym4PmX6RR9py/ulnOT5x+ohXZCGlh2/pNd?=
 =?iso-8859-1?Q?MzbBZfVRS2L0dkUw3DHzbdc/yGe+/KG/lE9N19d6wp8usNEIVcqw5wwhpq?=
 =?iso-8859-1?Q?RQdf4KJ2DauAPdD5bmckKdnCe74NcUakKSGtVezxydLvTC6Pp20v6wTyMe?=
 =?iso-8859-1?Q?aN+eFfCyKfQr7HQPyCkx2nQPdsLP0Nggfa8577h6YHI9ClIaD+4DXujivO?=
 =?iso-8859-1?Q?EC81xfXyIDqGWck8zJHtHWiyLWqPU5vQUsjyY3ng4gsTgOwdrmCeiLLehL?=
 =?iso-8859-1?Q?KFrzalGp59Rudnpn+CWtcNHp8w/wqRtqnKY5Veqs1nVHF9ClsTPiGfO7Pj?=
 =?iso-8859-1?Q?ud+2HSXBZYCczNPpkUeKRG21RSap5Bi3Q4CzepLQ8SKe5POyFUISHCe05F?=
 =?iso-8859-1?Q?YRJIqmnViUd8MDLRH2GGmk6aZwsRMnK+whHhxPjTYPfy76aYKtdP3b5qqD?=
 =?iso-8859-1?Q?udXDV2X2JmHD0ZgbrTkfK0NWKbExgd8HRRbIexBgiOheQufPVDtcacQK0g?=
 =?iso-8859-1?Q?Ur4USsMiGBS6la2Ab7gtHA3Sgk216S2TTPaxMnfxO/FWy/S8eLhcg+K4E5?=
 =?iso-8859-1?Q?LQ0M8DhrGb+yyh5Ehf6kio0jV0/MGrfAfM5qV5zkrCpcaMMZSAKBaEeSm8?=
 =?iso-8859-1?Q?QW+aiMV2t+jpM/bqVZkFAFWSPVEslmLznBwQkdq0n5y0gxG4yOV1YuDNMz?=
 =?iso-8859-1?Q?3Y6R9UHQPGSUvE8teO0e+RRqFt3bdMkWZYAohlU8COzWV+eL3yVyw70elZ?=
 =?iso-8859-1?Q?mzo8eDkP0NXy2muMlPowGMXP7XCp5M4lcDD9RQoYbISa94xXOK6eSnE8Wx?=
 =?iso-8859-1?Q?FAHzt2Kjh3xXFefxjuV1W2jw1j2XPJS6spZZ6ufav9iyhRy8zinKxaWJmc?=
 =?iso-8859-1?Q?YtNx6eYbtT?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bbca523-b501-4f24-797d-08d8f302336c
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Mar 2021 22:30:05.2955 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x5Egh4nYWoiBIw0tudjqQHkL8kUsvNCSWywozQ6Onjkc+j01t+AhE3947uJd+Jyio3qJ36BxrFYJGJK266A8Yw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1939
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9938
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 adultscore=0
 suspectscore=0 bulkscore=0 mlxlogscore=999 phishscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2103250000
 definitions=main-2103290166
X-Proofpoint-ORIG-GUID: vEj6h0digVugll3KlpFbihFoPX36ZgiF
X-Proofpoint-GUID: vEj6h0digVugll3KlpFbihFoPX36ZgiF
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9938
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 phishscore=0
 adultscore=0 mlxlogscore=999 malwarescore=0 spamscore=0 suspectscore=0
 clxscore=1011 bulkscore=0 lowpriorityscore=0 impostorscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2103250000
 definitions=main-2103290165
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 29 Mar 2021 22:30:22 -0000

On Mon, Mar 29, 2021 at 11:33:11AM -0700, Khem Raj wrote:
> On Mon, Mar 29, 2021 at 3:24 AM Andreas Schwab <schwab@suse.de> wrote:
> > On Mär 28 2021, Khem Raj wrote:
> > > this makes the type promotions clear and explicit
> > > It was already typecasted to long but was accidentally dropped in [1]
> >
> > Note that long is 32-bit on riscv32, so the title is misleading (there
> > was no cast to 64-bit type before).  The cast really was a no-op, as it
> > didn't change the resulting type.  The issue is that the types of
> > sym_addr, target_section_addr and offset are Elf_Addr (aka Elf32_Addr),
> > which is an unsigned type (image_target->vaddr_offset is signed, but not
> > wider than Elf32_Addr, so it doesn't change the overall type).  Thus
> > when the result of the expression is extended to grub_int64_t it is
> > always a positive value instead of the desired sign-extended one.
> >
>
> This is right I think, I initially typecasted it to long and then
> changed to using grub_int64_t
> and could have done better on commit message. Do you prefer a new revision with
> better commit msg.

If long is 32-bit on riscv32 should not we cast to grub_int32_t then?

And then next question: Why off is defined as grub_int64_t?

Daniel

