Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lIDMS-0000su-BM
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 11:31:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54584)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lIDMN-0000oG-FE
 for grub-devel@gnu.org; Fri, 05 Mar 2021 11:31:27 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:35628)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lIDMJ-0004Gb-EZ
 for grub-devel@gnu.org; Fri, 05 Mar 2021 11:31:27 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 125GP05I135077;
 Fri, 5 Mar 2021 16:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=R+IiVYzE5DmEP5B10RwGItmF4VGkpVSs942XQxahxTY=;
 b=KrVaOYCLQym7JVQfZA1J55iq88r22PeOKQ069IbP1+qbCdQPMkMiNZbYT4NJr8FoiNtW
 flYRaWMFrz+kUfk/sTcDQ105DOeoJBq+8GPOGpe5fy2sAKCt1dwjp1Wu0FibypZA3jiT
 TzFf0BykGk+B4YPzINCkgAvCLHZtWWx4XUtesnGSURFR7hnizbEXrfZkKos6lhr84pve
 f3S1I3xE4NK1d6dww5awRBWQdjAL4KnOuj2A8uKWRGN9HP92USWSLaxG3z9HVOItFAya
 fmcGw4ePiKH3kWFKOnXRX4wqlX8tAO2S/R1pIbomGQLYoqlsXCXjhmjel8srfb61vxEU bg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2120.oracle.com with ESMTP id 36yeqnb1gf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 05 Mar 2021 16:31:21 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 125GPCXk007662;
 Fri, 5 Mar 2021 16:31:20 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2177.outbound.protection.outlook.com [104.47.55.177])
 by aserp3030.oracle.com with ESMTP id 36yyntehmg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 05 Mar 2021 16:31:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Fi+L0NxcNl7njrSEWB/4HMeYeNtxiS6dL+5u8sZ7Db/0+4a2SGYRaQaVPbMHB43fvrM0UDFSMZ4S8bF+WWmQEO6C0uxnXuEg6ty/dMGYLrBb3Em/JxYl0ET9vXaEw8b34ISV6MND/cwLY7g+BZoTDS/Nu3SQGiA8XopkR0v0ka6eacsl7N7VQBeGpqHJRk2Q/5TYlfm/orBdNygT3V4x64QSMpYbs1PbpdbDiUIaydVFci4sHbCPDyXXlhWQFS4DDAepkkav0Gnx1wOU4XQUTDgns/nKLq5c+oJro6bemhs+yFcxfXacNJCFy9yP41jdHzcFC5bd1uNho2JyRvc3sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+IiVYzE5DmEP5B10RwGItmF4VGkpVSs942XQxahxTY=;
 b=Qi6pukFLeDdZz04+97NbdN/bXzFbhcDui4zay0D6CT4CS8xUrUfIgWr3c4kkBrBngbgzcgNXuTsO9nOFmibq+fiZKRkcEFFZPRaj9dSPeOSGhgmiIALNjDmogyAB411lmoQ0R8XPMAGZJFwA2vO9mnH/4tLsmdJgnjogkro5UZ+C18yKvgLLVFRkqFvgV9frHEmr3S6nQmTpVfb/Gtx8M9dWLzX6gB8WeY+xnB/q0TSHiz6USQ10KHHtKoFIY0b29rbdl0JHMIX6GDILm5Elb6r7cigSdHUPUNRmvC4pFnY12jHTrHF/ZY4z0uV/m/YkkUBsJahGFlcy80YoUNpcyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+IiVYzE5DmEP5B10RwGItmF4VGkpVSs942XQxahxTY=;
 b=iLOlmm18xIDhcWCErusWLcs80M3Jg8dUTYNt3mRfWXQiclLNfOL75mmyXu5xGRxsivBJyrbr2fhDm7RQTK8KwESiyw0cjWn3GGRWTJ8OkYVoYAehwkiySVuoCzhboeZvxtrxeIR09P/eV62z8kXOFPnCWBm/GK5dNx0ZhVF4YcI=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN8PR10MB3569.namprd10.prod.outlook.com
 (2603:10b6:408:bd::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3868.27; Fri, 5 Mar
 2021 16:31:17 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Fri, 5 Mar 2021
 16:31:17 +0000
Date: Fri, 5 Mar 2021 17:31:11 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] style: Format string macro should have a space between
 quotes
Message-ID: <20210305163111.nca6v4bubm5ne25k@tomti.i.net-space.pl>
References: <20210304015104.524019-1-development@efficientek.com>
 <20210304190334.d6gnyll4oizmi4ok@tomti.i.net-space.pl>
 <20210304164650.3bcf7f17@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210304164650.3bcf7f17@crass-HP-ZBook-15-G2>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR10CA0088.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:209:8c::29) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR10CA0088.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:8c::29) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Fri, 5 Mar 2021 16:31:17 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ffc2e876-c5e9-4fdd-bafe-08d8dff41a2e
X-MS-TrafficTypeDiagnostic: BN8PR10MB3569:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN8PR10MB35694C34A12A0A366F33090CE3969@BN8PR10MB3569.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:5797;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: uC38W21oO7aRaRFPSHTnFzex98hKlcpUEbuqj8JszyXunW0DHuqNBxvBy1brRIWEkejpQaz2ELKWlNrq1DZTRtsDyriNj9bAtlL0f3nPaWHtWgW10pVMmEo1SuJNLlIRq6FbW5q2WRwJyFjFbiedV7nCGoV131rvLDvDNoxJEpZA+wQtHB2MR6p8ZqSPUHJIIal7BVgA9bvS+aBunXis02joI2+t6pAJBcye3+qa/AT2GJ0PbOppapiUYum8P3KhfSBA4Lh32h4/dFUHM18kCp1x86PCiLgbVkyGfvn7S96j5//dIjPucUlKmgAfWpE49pWw/4GQJVfV3A2SaBQRfmbK/k+WV5E3ejP8B7gj8fSHFfEjQoIVl5ALmwwaC95n9Y1a/qItgOfK+HDpFRujUTpHSRZhQrEFbz6UB8w0Y9zYlichq8IvYrT7671/SPj5Sv3dASj7lsKA9DQqT1HzockIvdkdiB1uNYvOUOnUaLCtkUFs5a8aaFS5I6gPFoxeLnG7NCZD63h0ryrHLFZYsg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(396003)(346002)(376002)(366004)(136003)(6666004)(66476007)(16526019)(316002)(66946007)(186003)(4326008)(7696005)(44832011)(9686003)(26005)(5660300002)(2906002)(66556008)(8676002)(6506007)(86362001)(6916009)(55016002)(4744005)(956004)(52116002)(8936002)(1076003)(478600001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?GfIOmXZqUQyhUYXZ5AUredpnWq0M+3CKkIBXHQ3+cKgaujp74fZZARhORW+p?=
 =?us-ascii?Q?V7STkK1Et994o/rD1Ev1f5I0u2JA1R6+VAfJnZfF/+i8+LW/1Nc3nKPmbQ/f?=
 =?us-ascii?Q?34u+RDtACJamGF7FVPasTHVhXJnAtUgw+U0BjQgq3J332RFnhf/N8CMKS4Km?=
 =?us-ascii?Q?H3uxmi9rToZwNphH7kFhh8mN+U4lsVAyzgpr2K4wOfgryYzHQqIV2PT88umu?=
 =?us-ascii?Q?H4eolwWSX++CLwSiwGIgtfareZdYS3lFfHvmy+0yQYzMnGDhqMQ2LpW9xx00?=
 =?us-ascii?Q?5lK1cnXj6NtlO8kt3sg3581u15DvIInB4cS0WPlIzCmBLRoqRnwrEEpYB+uw?=
 =?us-ascii?Q?FLdQuIc/RSBDmrsX4LmAtQqQnxSYjJjx2E+b3wQbSB5yM3dqnDKxcs3VIrFN?=
 =?us-ascii?Q?rCyNFjSxb/hzhJMBLbzmBfBxO0H7fGEUnTxihhJpqfwxDDlNtZUMLp9T6L9E?=
 =?us-ascii?Q?MJrsFvU9RGT4vzxos1rEm69tiJIkkUO3cEjnojU+1lVJlRws0Ado9ZTHgfuF?=
 =?us-ascii?Q?vcmHoY9+fOmP16CY+3fsOoq0KYhof3gyhUMoet5TqZE9MJIDXKKuKRDP4Hei?=
 =?us-ascii?Q?HlLzTDXSahxe1R570RaqHSs4Wf+XCQjNQvQN/jGbHPL/p+4/I5MMsg0naHS3?=
 =?us-ascii?Q?SilikVJuEaQavfNqpLnm36PcEUDFR7g2YuJA+9eQmcFUE/FUjLtyASXjFuFz?=
 =?us-ascii?Q?MhRq6zX60DR4MmF2FhylFIPshZh8RoyvJFcpoCZA9zJNBmkak06JRxE8O2PA?=
 =?us-ascii?Q?UBsxgNLwfrvELy92m8oh6PpJqO6t/Ly8d9Js9Of41r4Y9jGlvZUOeCHYONvJ?=
 =?us-ascii?Q?oahDc9LHUc4KFJwAwlCsR4hy+dg3Dyukt6djsfzvr/VnulcRTbv6Hf7xFKad?=
 =?us-ascii?Q?P9rZgdeBnS2JOoIqnWPUJvR3o6wAoZNrY+3GDQjJljb7yx4DJmK8n8+mTXaZ?=
 =?us-ascii?Q?+KG+2aRhmLub3yG85O7xhjLrYlLQ68MKDMWcM0cc2UojSdo4PoQXTOOUvSin?=
 =?us-ascii?Q?j9FiYsH3VT4+kgeN8bcfeHYhkBjZnsCOIcGfFbgbIRIkdapjnGt26cj5ptSR?=
 =?us-ascii?Q?uvYyKb+FOlRgMkQ7hXubu4aqVYftAQtqLoHm/js1UjxcZXqUiP22WLei6o7n?=
 =?us-ascii?Q?uKDMx4oF6CixYluMQvJ+JRx/ofrHiIKRxlZHIP4LLjFEBLdn6Sv1CWfNULg/?=
 =?us-ascii?Q?hvXplUaM3OoRBBeu7cURm5+ucjEiABvNNBeuQLUGeJRthrPvLJz5mJ/hXld0?=
 =?us-ascii?Q?C6sS+iKNUB9AiZFqZ51jizy+ZtPb8H3IhRdyaNWhhTv5jb6070EXQ0QPnQRH?=
 =?us-ascii?Q?BtP2njI4CavECFMk7QJjyoGa?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffc2e876-c5e9-4fdd-bafe-08d8dff41a2e
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Mar 2021 16:31:17.8578 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oicdgmMhN0r9cHbulxV3kBZSHh/xqVLfv2jg8JisOlidVCILM73w/A2midkb2G3opIlimkr7HkZs4qC9oTAX7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR10MB3569
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9914
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103050082
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9914
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 mlxlogscore=999 suspectscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 adultscore=0 mlxscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2103050082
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
X-List-Received-Date: Fri, 05 Mar 2021 16:31:27 -0000

On Thu, Mar 04, 2021 at 04:46:50PM -0600, Glenn Washburn wrote:
> On Thu, 4 Mar 2021 20:03:34 +0100
> Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > Does this patch fix all such issues in the GRUB source code?
> >
> > Daniel
>
> I don't know and its unclear the scope of your question. However, this
> is the grep I used to find these instances:
>
>   grep -rnE '\"PRI|PRI[a-zA-Z_0-9]+\"' <repo root>

It looks that it finds all occurrences. So,
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

