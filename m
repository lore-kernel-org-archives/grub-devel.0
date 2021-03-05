Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lIDIL-0005an-P8
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 11:27:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52316)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lIDIK-0005Xx-GP
 for grub-devel@gnu.org; Fri, 05 Mar 2021 11:27:16 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:59808)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lIDII-00024R-2D
 for grub-devel@gnu.org; Fri, 05 Mar 2021 11:27:15 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 125GPCkV154354;
 Fri, 5 Mar 2021 16:27:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=Qpso0l8rOiOQg6POYd9xIj8QKLowysP+oQ3fkNRsuD4=;
 b=FMbY4uj/GFlX7X454nQZwvIz4zsQaBpL1mXW7a0Ws+MfLGIJrKzDtx+SKCfxvMvFx+pM
 2FFHv0PjEwqBMo0W1+7xqN4yQ4xtXYYea0sN/9Bnh0uGPsSIod8UAgk3RXfUL7aTSelK
 5Q3PFNxnX0dEGNAQgDYfVwmRCKQCLWV1WipMtBv1jDaNpeIHIJpkE3JSsg71qByLvFTe
 hrEgDvFywCZ6sFJvyPVpk3wJneLr7o75z6BG5m72v0sB8gjj75bhqYItPo/US2cVc/EO
 3HBBzvAwOjIjffi0oW6vLzTWDfP8YAMnMBG3v6GcvhPEFt4qxw++ZYrNKbEL/lj1+O20 bQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 3726v7gjcp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 05 Mar 2021 16:27:11 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 125GPB8B007550;
 Fri, 5 Mar 2021 16:27:10 GMT
Received: from nam04-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam08lp2046.outbound.protection.outlook.com [104.47.73.46])
 by aserp3030.oracle.com with ESMTP id 36yyntecaa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 05 Mar 2021 16:27:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TLI0XzOiF/3HJ7WVmzhpKdDg6IUPM9LEdpIT2AJAaMRZmJKmzlpSDZ2mhOlCQnIWGht38B/DcarcNwfLLdIpW6MmRMKWvnKC6RyoVyrpXzmdaQCUJc4HiK1+P13vt8UxwvVAtKIvLOsmXQBkvDh3xeEnwg943KD5r50NqHwkHpsSv5Dvt8oVWYzEsp60OduqQA/8ShLxdSK0ixc4mzPkj8A+ybKOICUJIy4cmjIbUR+DYBVeRcn5heInuWT1CBymIHx85mWhll1kj4LOZ2uDLf1Od3j4qcceMegroe9HFMAwgOoGpuiRitaAQ6Whxy6uPwGd9d7cjnKCgiaVjqRG3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qpso0l8rOiOQg6POYd9xIj8QKLowysP+oQ3fkNRsuD4=;
 b=C9HnNwiUqDe2TKr2hHROmvMwXmnkeUMgHIRXRI01P8IrJ1YP/pElA8Z5JLKOFbPrf0iJ+bjHbi7hz7Y4sS4DZ9+kqvzOk8g41lGB4z5VlhFnrlOQEPJUfCbObW8EPb+pk+p/1tnxGkq5RBoPl3V4Dglj1+RcKwhvUHnsoL/m6hjFvwFhLH2k2AdwtIW4VxlovqHXcPUI5TiyzAqrgr01VWH8Z3XaEtkCmjNj6XLC6STtKsvpfbuNxOVgoXvMr7SquxR1rsSCtuaGIQv7XtZa1ScsrA+wiIRNayFS3RFrLhxWVQAJrLBbfexExp7mwy78O8QI5zXJtc7j1mVRM/FOnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qpso0l8rOiOQg6POYd9xIj8QKLowysP+oQ3fkNRsuD4=;
 b=Zpn0hXRDNK5yt2rXlQ8Glq6YEeY7Rc/1C5JBPRpF1Q2cq5ZsSc8EGdD70bTHSURp8LpFSZi520MuK3v1V0anK3labtKBptyNhtGPio5NMSQf+BH/i5sk0zK8iNuqZpp0HVe222LV9JEVJoZlK1MfqJeEyR3d7ZnwZS29E1l4r1E=
Authentication-Results: efficientek.com; dkim=none (message not signed)
 header.d=none; efficientek.com; dmarc=none action=none header.from=oracle.com; 
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB5253.namprd10.prod.outlook.com
 (2603:10b6:408:12f::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3890.19; Fri, 5 Mar
 2021 16:27:08 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3890.028; Fri, 5 Mar 2021
 16:27:08 +0000
Date: Fri, 5 Mar 2021 17:27:01 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v6 00/14] error: Do compile-time format string checking
 on grub>
Message-ID: <20210305162701.4cdquaj4wiwndvd3@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1614903653.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM6PR04CA0042.eurprd04.prod.outlook.com
 (2603:10a6:20b:f0::19) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM6PR04CA0042.eurprd04.prod.outlook.com (2603:10a6:20b:f0::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.3912.17 via Frontend Transport; Fri, 5 Mar 2021 16:27:07 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 5ca1c503-b0d7-472a-bea4-08d8dff3853d
X-MS-TrafficTypeDiagnostic: BN0PR10MB5253:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB5253B22AE7842B412FB2722CE3969@BN0PR10MB5253.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:9508;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 9rF51e68fkVQVpb2G1ZnQxhw1c4WnLC6LhDsdrm9gcd8d6Dhbpq9JOHs830JkCgJeoCFzmZT9h4eNwzz3nuwXiHZICEO/SAnrHPZoL1anU7oCgDjKTlXZ94HDbPiOZC+nCcGCxCyqe6s5OH/qPuY1R01VGqynwivE2qNIu7Xr/rJ1yg+o5k1Jn806RsBeXum0Ai8eHubIhguOZFVcDHCXFtLzbw2gZWqt9B3Bv5SIWBKq3UfYEYycS03FVUsmyNInmKU4n8pbd5mI/OGlDd4LDtTFvW3ODzjIr20vd9DQftjcyco40eh4ti4m53HxGOZCuO/+32zwNGQTdJv7yB/eYEC4wekfS4XncFrNDOLdZG9i/FXQIRwrHFUm/Xra6EJGQQF6S0cvURiaso+XhXLV0gBFF/VkxaQlcEn7BxtiM9+BZ2YutzGOh9QPnZtvgvgcQWqeKkK2eILwjQ6JkjlB0ZQg+NE49PLI7f+tq4CwMoE0pR44vABIf0ZaBhZjSo9Chbxws99P5TKe9vn6OhoXA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(39860400002)(396003)(366004)(376002)(136003)(346002)(8676002)(316002)(2906002)(83380400001)(956004)(1076003)(26005)(4326008)(52116002)(9686003)(7696005)(6916009)(478600001)(16526019)(186003)(55016002)(5660300002)(44832011)(66476007)(6506007)(66946007)(66556008)(86362001)(6666004)(8936002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?mHXR9pEP4Srji8N3HlMU8IMIL/JsImFy18f67UwuXbQTf8aJtMHWMK7XkAUP?=
 =?us-ascii?Q?ltbeerzGJyTy8YIGrK+CimqOEdQtqVRK5ybOPOWdoGWyRSifDhB4VQ9q4Ppf?=
 =?us-ascii?Q?A40IcFn7zsgmyb5Ks9Rh/5HWLp+pxkBegcaR9jyIOBEF1DN5CvJCUPXUtOAd?=
 =?us-ascii?Q?DrtdR4PwDmOPqWn+MpGtf1P64aaaEFYWPNqfibVimG83IKvKhxpbHlZsExxU?=
 =?us-ascii?Q?ML1Wr9N8kCPkM8mn8wP+lrTEudBtfYUCfDRTb6vm+J7Qaw3Eyn9eyTBlofRq?=
 =?us-ascii?Q?C2CMimoVyHoUVTSgR08NCFGv6oOUXa392EV8RSf8tgGeKiCTkq4zDh+QBjpS?=
 =?us-ascii?Q?1ZFFOJtE8zXKynW0Lg4YhMqEM1/e52SeVLO08+my5wqBpcf60C4w+k8sGSIg?=
 =?us-ascii?Q?BAvnUpE0oH/uvGKYmF4C/q9qgCbTHCVMac5SBl1EFVig3XvOZ05MtAnwmRjQ?=
 =?us-ascii?Q?jZnu2RTj53xIJ2n148YXCJcXYBqijVaoJQufT3/oscmWdYzUlWb0a9rnkZrB?=
 =?us-ascii?Q?MkM5tBMBuGXrHvBsY+lwVyKlC/lYXZJW5GkLnud6XH/RZ11WD+2dinY856hs?=
 =?us-ascii?Q?akuVAssyd0FpvA+iNzKWbeMPtfMGxkwZo9lp/rk4UHuGSNvyTwohKSgF62Eb?=
 =?us-ascii?Q?ILhPDbRHLuIp474GJexOH9OiX4JFMkZpokTO7iaDD7+unh9YH+laQ6hd5DDU?=
 =?us-ascii?Q?tyw2pruLFr9INqmw5fKH1opr5pKIUU7PSbBElIYYBIjyHx6hji+9WxheYzgL?=
 =?us-ascii?Q?xnEEM44Rx04RswthInf9ZQzCAHO4Iy94T3RW3ei9/FnFyWM5gfTOO3zV61An?=
 =?us-ascii?Q?tR6K6TuKChUMStw9FjdKaq19u0FXWJyNkEVUq7z/RCk1tepAckgmr8fhV3sa?=
 =?us-ascii?Q?J87sILhBkzB9/X4ctOPQlmPsToR1t8DxrGtKUf/2NcahpfWTNcwZ3i0uGczD?=
 =?us-ascii?Q?DioRawcTN36p/MbAdhLpWwklZeU4RbOross5X3sTe2ZCBSOVMzzpMPz8wZ61?=
 =?us-ascii?Q?MJGw+RyX67Pbn9eNS2pBxHClgF3GapkB8THDh1DoPIsqdV8h+W0yjyD1l87C?=
 =?us-ascii?Q?ht/iDg3RhxcgXLEWdzehMPpDNLBvPC0lvFMoTIHVhKwoNmNX/Z7pYJ6rLC9y?=
 =?us-ascii?Q?ddnQuQgJz7LnKSAw7a/WggNa0RH66/jfbaE35sE2mH6VMqD71UQKklCdzYJi?=
 =?us-ascii?Q?49swtuETvg0sjbShCypqEl9xrFH85EPZM09DQi6kh2E2s7dknw7HkVlQp326?=
 =?us-ascii?Q?Lqpr8WBlG/uTtzTd9i4VkSIh+f7UwG/7/GAlP0aD4TgCAWlDkdyBOiUdTsdf?=
 =?us-ascii?Q?G14Z+qoEVhPLJloIxiUX3wDg?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ca1c503-b0d7-472a-bea4-08d8dff3853d
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Mar 2021 16:27:08.0547 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lqj/6bZXAgaCvWEkjH1Te7OPzXDmNPklxK49TpHAwyGPDYakkOJBkooRYGdhh2OJmSg8725oIc0FOueSAspPuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB5253
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9914
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxscore=0 spamscore=0
 bulkscore=0 suspectscore=0 mlxlogscore=999 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103050082
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9914
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 phishscore=0 mlxscore=0
 suspectscore=0 adultscore=0 malwarescore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 spamscore=0 mlxlogscore=999 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103050082
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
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
X-List-Received-Date: Fri, 05 Mar 2021 16:27:16 -0000

On Thu, Mar 04, 2021 at 06:22:31PM -0600, Glenn Washburn wrote:
> Daniel, you mentioned wanting a separate patch series which is the real fix
> for patch #12. I've added it to this patch series, since they go together.
> I can send the single patch as a separate thread if that still desirable.

For all Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I will take all stuff up to #13. The #14 will be applied after 2.06 release.

Thank you for fixing these issues.

By the way, my I ask you once again to send each patch series as
separate thread. Now you are attaching all patch sets to one cover letter
which is confusing. Please stop doing that.

Daniel

> Changes since v5
>  * Fix formatting issues with spaces around format string macros and casts
>  * Add extra patch #14 which is the better fix for #12, but needs more testing
>
> Glenn
>
> Glenn Washburn (14):
>   misc: Format string for grub_error should be a literal
>   error: grub_error missing format string argument
>   error: grub_error format string add missing format code
>   dmraid_nvidia: Format string error in grub_error
>   grub_error: Use format code PRIuGRUB_SIZE for variables of type
>     grub_size_t
>   pgp: Format code for grub_error is incorrect
>   efi: Format string error in grub_error
>   error: Use PRI* macros to get correct format string code across
>     architectures
>   error: Use format code PRIxGRUB_UINT64_T for 64-bit uint argument in
>     grub_error
>   error: Use format code PRIxGRUB_UINT64_T for 64-bit arg in grub_error
>   error: Use format code PRIuGRUB_UINT64_T for 64-bit typed fileblock in
>     grub_error
>   error: Use format code llu for 64-bit uint bp->blk_prop in grub_error
>   error: Do compile-time format string checking on grub_error
>   zfs: Use grub_uint64_t instead of 1ULL in BF64_*CODE macros

