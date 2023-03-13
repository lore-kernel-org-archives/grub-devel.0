Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pbiM4-0003Wi-5U
	for mharc-grub-devel@gnu.org; Mon, 13 Mar 2023 09:36:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pbiM0-0003Uj-QF
 for grub-devel@gnu.org; Mon, 13 Mar 2023 09:36:46 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1pbiLx-0008IO-Dt
 for grub-devel@gnu.org; Mon, 13 Mar 2023 09:36:44 -0400
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 32DD2uG6020044
 for <grub-devel@gnu.org>; Mon, 13 Mar 2023 13:36:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2022-7-12;
 bh=+X68pYOG9OwuvjNK7MR3tIu3Y2LShXfGFVOuCpKhnnI=;
 b=X3N9UtpCPPMjH0LfWsl/oiVOiSi3QIZzVYJ6fWkDFjXfJYDcdFvlUOJjBx/pwDFszKnh
 geOPWI5DruYNvbPzmScSy3v291tMxWGf6bLHxARLj+JYT5woBSajDU+8UFxh4Ro3WQdG
 BHdblWVXsSi4Fn4IvqkF/ccAcJts9uT9lrC9vtR/9X/tNqpGZlYLvt//ts0rCNTM3XUX
 g9nklSa/0zJqVwOM0wOHjl/gxFxXa3VFP6V9PE4qehThMuP103GB2I5I3bTS/wGI0vwd
 ydyz06R0/GWmCaE587RaHgzdV3KV7rGxLTXEa2o9eGdFwRPtMCPuq6rItxy7t/5epCMT /Q== 
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3p8ge2ut0c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 13 Mar 2023 13:36:37 +0000
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 32DDVLs5025178
 for <grub-devel@gnu.org>; Mon, 13 Mar 2023 13:36:36 GMT
Received: from nam04-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam04lp2041.outbound.protection.outlook.com [104.47.74.41])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3p8g34n9n1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 13 Mar 2023 13:36:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=dz/lABsLChP2qUu3/q+5WgoV6iYS1AeeiUTpqL2bJ9zxBvPSp9+mA3rDXJ5VPFZ21JHhVH44dTfZPVm7yVlDI0/Va9LZAzhNJzIo7qhpi67gnaHYyOq2bQ7zRZUZXNj0ntbRH6KD/xVpVpBE7Vd6tajmCwc9g2z3yWQgoTpA0cOJbM3IO+30a5WjRsnguxR7y7gBG3o4uprMwjxb8DXFWLMVnWA70uMPnLNRzUk11J0dwgLDE1lRYMTg2EmyfnH5vUSbn6CkpF3sGS9+VXoIhVXAr6aj6+uL22rDGJxBXxH21VJ9hUvOsodDx/ATdk/Pbl+a13SM2xwLC1xm3fdJAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+X68pYOG9OwuvjNK7MR3tIu3Y2LShXfGFVOuCpKhnnI=;
 b=lQvN7/qGNoDTFXUp6LldzlYn+SeiD9MYytsajwgfV2/hnVubYpz9ZZXQ/aW9zAHVq02nMHomRZBFZHthNFL2Z4vy1GYYDNbSL/ZgLLmC9lgoyOyPqE/GLXVoVGBMcxk5kBOaUD2snWO5GsDXr7rSwnnEcwR3BuJjY+phfg+MYi5vmtCrvQV2X7lRqDBCruMf47M0IRY+C96DqxsQyFghm1xeEurhOk3gjz8+lCNjBObI/lhjP+BvCEs0fQj5SABF6jefPk3+aEnjxihuiCKlfmevZgufmZAPds5dW7mK9OjQY7Lq80ilQ7BEID05Wdbi9C5MF28Wd55/b5rUDHf6xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+X68pYOG9OwuvjNK7MR3tIu3Y2LShXfGFVOuCpKhnnI=;
 b=d27H4ReTPH+CWJ6tVepe8CkTIeNvPmC+pNRCRrk00Fo7wZR6mHbY7+m1Q5BGO0vjD0UWDFaxcSw2YZ2U/ktK2Z7V6vxde4k6Q7nGvIYn/ez0kQPRqCttY7cgtGMfyZLrLuV+aQHPeDswvkASVvuap07Y6uzX8aIafIaeVy/SndY=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by IA1PR10MB6712.namprd10.prod.outlook.com (2603:10b6:208:42f::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.24; Mon, 13 Mar
 2023 13:36:34 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::a07b:801c:b62a:dc6a]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::a07b:801c:b62a:dc6a%5]) with mapi id 15.20.6178.024; Mon, 13 Mar 2023
 13:36:34 +0000
Date: Mon, 13 Mar 2023 14:36:27 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alec Brown <alec.r.brown@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-module-verifierXX.c: Add module_size parameter
 to functions for sanity checking
Message-ID: <ZA8m2/u8xNT/9Id2@tomti.i.net-space.pl>
References: <1678391039-5974-1-git-send-email-alec.r.brown@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1678391039-5974-1-git-send-email-alec.r.brown@oracle.com>
X-ClientProxiedBy: BE1P281CA0108.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:7b::17) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|IA1PR10MB6712:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d808cb3-8806-4f0a-c3ce-08db23c7f62c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: Hszsps0ESkVG086J0J+h+Gh48FwIsb2ua/lB6I+ZIJXe7WTg623F2DmBud1FcI71VB8Xw9n5xeRc50rngsk3i7QrRWwXuwCpW75ywbeccriHA6DSDJWpPZuXe1vYCv0ulaX8k4RM+GZLGFQIP+Nu2kXkqX6OxO+eHHRc729MWNJfatbFyjKO7bg6ECPWBp7L4V6nN5EhUiXoIwt+3aeLoNdo26OfsIwmLQwDZ2Y3dkmNNXx5E7In3PnWrdMECqGJK91PsjC9PKHCI73EzWzjBv7GveqSx+UYG5oSgnMsJ3QtpdQ9Ct9PaMeWP9SGF/wJOMSL8hLTlnPo9hZ+qIfaZylNADAJRaubDH59DWsfLKrpkZclaCNplsTC2oo0rQe0qWTbeTLddzYuDFFEZKdZef1QPnPk/sikbkxgU0RZ5/b4AVsoA5THxwt945IZDoJvIfqezJwAwobgsVSRJbCzTJlQUsytMDWcnHD5iDRjA2xWGtbb9x1n8TUWp7cPRYXeNJCnuYIa7700DH9nSouwO6IUBkhhJUwWMEGA0vneVVkHmWnGrz4Ya+r5DIRH+n0kMXDmA+HgN8KWhK31aMiBun1TyoxW0QbdEOQUOze7gAtqSFXoimaryc/kHfhwACWc6wdq5CVptEE/lSKp0t6P1A==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(39860400002)(346002)(366004)(376002)(136003)(396003)(451199018)(44832011)(6486002)(478600001)(2906002)(86362001)(6636002)(316002)(83380400001)(5660300002)(4326008)(66556008)(66946007)(8676002)(66476007)(41300700001)(9686003)(26005)(186003)(6666004)(6506007)(6512007)(6862004)(8936002)(38100700002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wtbKtur2yH2o8/cd6Wa8F5il4ipkxklMY4KQT5Cv89HDQ1MP++xwn2bibL/O?=
 =?us-ascii?Q?GLqn4FOQ7z0GMxlU07O7KG1yrrjfF+FDTiaZiiDzqTqE3A7WrAepobIRA8ok?=
 =?us-ascii?Q?qwgOmY8jW1bjW3PnBHfIkU7BuMNWuHQFSz+NLcvaxMVQ3JSmwEKPNSKIqFqP?=
 =?us-ascii?Q?S+RiSN7lVjIFyTFHzE+ieJmCV4ozsClWUKRnY1BoswfaIlMmrPXRqc21dqOr?=
 =?us-ascii?Q?5FzReflNOXail+RBOWslBrG6rujecFyLWkMguJF+tfQT+mw+N/8wwm+hEyXo?=
 =?us-ascii?Q?TnbggvLZMCuxHa3uHx1QlYzLw9zf+3wkr2ktgOj0DpSXz/lwS+Fw2cwsLLxw?=
 =?us-ascii?Q?2gY2MfWgPOS2KLRocrtIHRbhb6NTuIkUBAPHsZAfPYDFbgU+GAeuKVH4JTzb?=
 =?us-ascii?Q?JyH+EdflAHnf1iItgKVchfIQxlge/JH6GR2S1K4MJ8wy+ynm7G3iEe1XJZPq?=
 =?us-ascii?Q?+CGidYuR98yoDbHiyqZhqPXfnoeDtDcSiDAc54HYQ0ID3FtPdDFpP5VKeWR+?=
 =?us-ascii?Q?/Bo4jzNCfKKiPELROH9vRW3mTvAUM2GZNMDSu9fESlpWuRv/7MxfcCVzn/6s?=
 =?us-ascii?Q?PGw+ZlCxImsUEHuxPaYP8/UNec+F2TFnncZkcX0z2kb9vNVpS60k5H4+q5UZ?=
 =?us-ascii?Q?flAbuQEaB1RZhTrmU/sdwPG12gTrQqoV7M2LPttHVx9VrT9qIjLEzT3SGeV4?=
 =?us-ascii?Q?FGPoGp7KPm9yAAGFiB4hC33j0buxZ+3lEkL4VEvZftWdpU4t2IRFFP6JVP73?=
 =?us-ascii?Q?pTN7/4gcYP2WmlmiqguYuXhKEjOerBQ1b+pGx4re0i5uduqy1x2otvboPgCd?=
 =?us-ascii?Q?RStElM7vtvfYJ+7RfCGYzE5SYOMMcQkj47+rZebgPyd/9NSCSRBXWsP6YZeL?=
 =?us-ascii?Q?rUSCul5JNBgZ9PNPep4XfdfyIe5nYsZxbVUoUED+cwqWIEnQJxwEAWqjPTmo?=
 =?us-ascii?Q?CJVI9XbgChiEZ6GRLOfGj1zYR0ndv9CVj6HJ4FsmSbGcD83a1uL7WwK5hYbx?=
 =?us-ascii?Q?OpjZv/Mxfx9EdjezX73ZmFQNQ94VX4833YxDUP+eAd9R2mUInTph3A6YCrUu?=
 =?us-ascii?Q?jiM4Tg60tnXVQLbQGrLBXeJu7d56VzdxlDbRvnXeJkotGTnjdtBZDE1La+kx?=
 =?us-ascii?Q?Zdtck/AGUXR1PV4dWW4M+9R3kMHLo5grWmKJ130klVQz7it32C5h2b6CTNrl?=
 =?us-ascii?Q?fSVgaxo+/xAj1QimIJLsWeBhth726PvKcfP5/9O4iRgTe6VQnTnSCaJ3+neY?=
 =?us-ascii?Q?SQ+bMJtVIsv9FItdvdGpx15Y4i1g1rCrag6fLH9OhpihMnvWcvSR8asnXwgt?=
 =?us-ascii?Q?/XusygYU1Zdi1MVDU3oBdPf2TfPNotiDYJYwd0jnMR/APgk9+tyr1O8qJZZK?=
 =?us-ascii?Q?GOMgzwEBVk6+Kkvd8KBsydrTpUH8j65iuVOtDvY0Zpx7gM50vYFQ8L03cd1I?=
 =?us-ascii?Q?qxt3rBCOzdIpPa2RsCuGKtwAG4hLPlFKJE+tj2UZpDu/U+m1FpmzDGrkdRjb?=
 =?us-ascii?Q?GkLDqC81Oo8KBgdJMCOPulFFvniU5uOOZdxuvPUz1kb4ijwKroUEgfbs2vLT?=
 =?us-ascii?Q?JqbfsdvOAfPtJhXSZb8x0nriW3nJWMpZ23fZr9Ejqm0jtFTPGo2twqwXC/+N?=
 =?us-ascii?Q?HQ=3D=3D?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 2jrdTn9VD+ceCDMcPM+RAWWyMeLpMP48r9aAmSrrDX2ahvFJvNO/rZXxpzKJbWADpvwy1T1biAy0kvuWwzpYJeIUfh//vZk+GaTfbULhwVzI103sRBxWWiQUrEnGpJONZETh9qDmrB8mbeyQdczh652UWTVzn538eTKBlHkFPChbmSfBT9tFBzGdghM8XKl6N3TpBYYcTt6Ae/N1DebXXgxmu6Okl6M4nMg47qG1NGyBY6GcKcVk3gUpv6QnaMM+mWYbfdJjlfrrZnsSLFwq7WthtYDqIk+siXuyv5zGr7kz9JT5tsQSEvNhs+c0tb80EVKdmaT9R4UNcoFkFlEsGnEv0iBsLKR7Wg1sS1FY+OzwBM4PYO1i8UvBdpwoUdAwbmXd9TIW/SSeFKfbxZ1D/6vBUyvkJWhRp6hoFDx9L8InE+fkTVnrT11AqS4OFhUGUVJQ9eoqB75Qvqh+R9xer4kP0iI0fU08JDAUOC4VRUqkYUHwViNP2liKasBXDR0nniM0SZSeawFOUF31t4BpXVsVyO/lg9ZRJ+ok0VSr7dyLasWqQCPzIsnLpjtv1Dc+tP1yreKl9IH4C85rDPol+zvrfbSMgdPItbf+dBjXgjQWGbD/fCr2VkJHxXFVARlV/pIuNGDnlHF7epsHY41JABpLY+xQSlh3ms/QefIH0ROiBE4tEwJdN7zfiEvSSDkvx8nqidk/Oee0Vwmg7B6mgy1dXHsPgkuw6fvblsC+bcJFiO0jLwmPEcaL9wMEgnlG
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d808cb3-8806-4f0a-c3ce-08db23c7f62c
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Mar 2023 13:36:34.5055 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BxgbmXW5E1QpdfYJu3eZlIvF2tusJK2n1dkVFkx111HATc5fVK4RCzgyqpqgmXSaa4okhBMN+74QGveeUOqTDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6712
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-03-13_06,2023-03-13_02,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 malwarescore=0
 mlxlogscore=901 mlxscore=0 suspectscore=0 bulkscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2303130108
X-Proofpoint-GUID: 1H5ju0Cy4EAD0G8OFgpkdIi-8WKxDhT6
X-Proofpoint-ORIG-GUID: 1H5ju0Cy4EAD0G8OFgpkdIi-8WKxDhT6
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 13 Mar 2023 13:36:46 -0000

On Thu, Mar 09, 2023 at 02:43:59PM -0500, Alec Brown wrote:
> In grub-module-verifierXX.c, the function grub_module_verifyXX() performs an
> initial check that the ELF section headers are within the module's size, but
> doesn't check if the sections being accessed have contents that are within the
> module's size. In particular, we need to check that sh_offset and sh_size are
> less than the module's size. However, for some section header types we don't
> need to make these checks. For the type SHT_NULL, the section header is marked
> as inactive and the rest of the members within the section header have undefined
> values, so we don't need to check for sh_offset or sh_size. In the case of the
> type SHT_NOBITS, sh_offset has a conceptual offset which may be beyond the
> module size. Also, this type's sh_size may have a non-zero size, but a section
> of this type will take up no space in the module. This can all be checked in the
> function get_shdr(), but in order to do so, the parameter module_size must be
> added to functions so that the value of the module size can be used in
> get_shdr() from grub_module_verifyXX().
>
> Also, had to rework some for loops to ensure the index passed to get_shdr() is
> within bounds.
>
> Signed-off-by: Alec Brown <alec.r.brown@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

