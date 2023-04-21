Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppqX7-0006Ju-I4
	for mharc-grub-devel@gnu.org; Fri, 21 Apr 2023 09:10:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ppqX5-0006Ja-Nl
 for grub-devel@gnu.org; Fri, 21 Apr 2023 09:10:35 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1ppqX3-0008Iy-7T
 for grub-devel@gnu.org; Fri, 21 Apr 2023 09:10:35 -0400
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 33LCYoKW007881; Fri, 21 Apr 2023 13:10:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type :
 content-transfer-encoding : in-reply-to : mime-version; s=corp-2023-03-30;
 bh=+/wEymDn102aGMwqlzuxD/WJbaSmQL1+g94auoKdiDE=;
 b=3xH4jRgj95OwQ29iVuDslWWmm8H8i9tTWnq/X4iW96kNCMSJ8nmvEsrGAG2OtzP9EQ/z
 /NLpOrOykynMJMNW5mA5NWvsszeBbOjnBJyRRoeGXF0xyy48IrlAh8HCEogDAOcttwjX
 Qns0nRYutfEkW1z0LssJxJyPCy6d07UnPldrMtzZgtybH7Uz2AS+K15QvMNzRR/2TFZR
 2kXEwOMKdTXpgWUACRmSY4DsBZ1O3ZmDh+ZrOr9YymFhZ+cfPUfjQtSXtJQU40y2G5tu
 pV6NGqyNZ+6HWQT9u/5VwWwFlGZVtzoJ5Z18nhhrcbC2KFzKYnRitQn6o7asrpZcBgr4 hA== 
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3pykyd5ce1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 21 Apr 2023 13:10:30 +0000
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 33LCITNc011163; Fri, 21 Apr 2023 13:10:29 GMT
Received: from nam10-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam10lp2105.outbound.protection.outlook.com [104.47.58.105])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3pyjc94ag0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 21 Apr 2023 13:10:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AXu1xj5EArwiQKIaXcz1A+KciKDjFhFRa6PI71UUaEMCOfugIlXZKzj/IhI7rdCUiVL5c0HMR9eeHQp5Sl9t9fPvV4eVhbS1idtOtBHwMVM2PjHt7RLsDfyNvI6wmLnt9SlkQ64EJTCll9lP2xfGKNkdQ/QBH/2+8B8V3BLnvbd2Ex0hcUJ4srfzYy9h84rTUXLJdHPYVY3gu7R2J5AG+ypzscy5hLQS9Q8CBV4LvBFHFCXVJw2aMSIzfNLp55G2CwXWBch7CrBPFs+R5OeyPHvSoOLaYyWd9RCUwwmE9DJh0OfChR7EtAcC57eH6XdYaflHSRKSZUXdaeeKUI67bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+/wEymDn102aGMwqlzuxD/WJbaSmQL1+g94auoKdiDE=;
 b=IFetppPD1ImTWiFWGjOT9YMhXesUEhHs6Ro5UMLlde2E6Z74zpRc1G0Zt4Gxdm+VAJ+7OyvnN7OBaQ5NqIIkbWGMKsvczRADwQQDQCsLUbIR/EErGznyjEQSUjqrIV2ARQoW8k43IzUkCwWzTPx6Ekz8sRJag+2c9Jms0MIGN9N+mtziOvRV08xE/A+RV8SnDQSYS/Un0lV194PootQoMRRwyueGoeqXixU6vDAgFmnjZFq4adpkv/n+vYtjOTNWIgo/hDy+vkNhffQMbPeBbORVYRMwpxAJTkoGPJKvp4ulHi5+ChK8DGhbgz0NsQ+46fokBQ+Sf+kKP3iTAiIucA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+/wEymDn102aGMwqlzuxD/WJbaSmQL1+g94auoKdiDE=;
 b=AKSF8KW2WsBp7BV9CqFCmpuQDLhVWona00fxiGW56VYam0d8kUUGsLl0ly+mmOIR42YtQDm5uMCY6myBvrNSmgL1ezS7GT/z5TOUphEiKE2R5sikhq5TP+lOqb8WQnAifQ04IWbeMUcYf4LKbpB0CEZv6jOJcNQbp8bsAq3wYkE=
Received: from BN0PR10MB4822.namprd10.prod.outlook.com (2603:10b6:408:124::13)
 by PH7PR10MB6403.namprd10.prod.outlook.com (2603:10b6:510:1ad::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6319.22; Fri, 21 Apr
 2023 13:10:26 +0000
Received: from BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9]) by BN0PR10MB4822.namprd10.prod.outlook.com
 ([fe80::4204:ec15:178:b2f9%7]) with mapi id 15.20.6319.022; Fri, 21 Apr 2023
 13:10:26 +0000
Date: Fri, 21 Apr 2023 15:10:20 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, lidong.chen@oracle.com
Subject: Re: [PATCH 4/4] fs/hfsplus: Mark error strings for translation
Message-ID: <ZEKLPNRY0jFi1P6V@tomti.i.net-space.pl>
References: <cover.1682012254.git.lidong.chen@oracle.com>
 <e17fca727581b527721fdf6ff704de4a0b8b73bb.1682012254.git.lidong.chen@oracle.com>
 <CAEaD8JO4gVQDD7hi4+ZZdf1iwpW9CJDZ2rL+oaTexXKVuGr22g@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JO4gVQDD7hi4+ZZdf1iwpW9CJDZ2rL+oaTexXKVuGr22g@mail.gmail.com>
X-ClientProxiedBy: BE1P281CA0030.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:15::9) To BN0PR10MB4822.namprd10.prod.outlook.com
 (2603:10b6:408:124::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR10MB4822:EE_|PH7PR10MB6403:EE_
X-MS-Office365-Filtering-Correlation-Id: d5f5fa7c-701d-4304-862e-08db4269c609
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: UZU7a2Vb3oijudnYAOCXZY+WN7QV3jdzHmDuBZ+u/rt748EZ6m34zhxk4Be+NhBpcmC80x93oJxuFhLKUpfFSfQxWSsJPbEUsAYN9pJZlzyiq5GJtqdU/8NnGch5CLT5mi+NsMYWnjmSvaJmHGR771w/8TSACZza8v15Plpzrzh685PBbLGJY+dUZd5Ne/BVNNLp8buBgDp2ButOZ4hSgr939BV6Nkf5aNGrV0ewVx9y4cAGfhS5UOmz9zDKtucLyHeSq9d4SSj0n8oArJhMq4YzUshW78OdEaTLCNrZFzCE09WY6t64rlf1ag1xgyw493X6n7uyaKNn+tpt0s3V2gaCvxJVeMFcjcbH/QqAEsPO1IYzCx1oWamXdDLLCPLGkLlrY099R2oWl5mWTJnj6uJY5LKrkMSxg8DV4B0fhuSEWsDYGj1eWW/XUEbgGcOloqh0N6kAZaPIzKwqogYuoXZUrh3ohvso4tM3iMCxS88ztZltcuYvEkA9s1iMZ/tzGUqPxAQToN8p5W8OyGP6RsgVIi1cjUpXJOgxYQXB26heTyxRbii+mJxJfqfJGivA
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR10MB4822.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230028)(376002)(346002)(39860400002)(136003)(366004)(396003)(451199021)(83380400001)(38100700002)(2906002)(6512007)(186003)(26005)(53546011)(86362001)(8936002)(107886003)(6506007)(8676002)(9686003)(6666004)(478600001)(41300700001)(44832011)(5660300002)(6486002)(6916009)(66946007)(316002)(66476007)(4326008)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aWF6b3VFdElsZHZyZXdHS2pETGdTZEx3MnpsYmMrWElXaXp1Z2FmbjhnUU9P?=
 =?utf-8?B?bEZuSmFteWxMenNOcnR1NVlkcE9XM01ldHpQMU1UYmlXdjUwZkE0VFZ1UlFl?=
 =?utf-8?B?blFXcHF4QVJxMlhrc29ySjAxKzhWelkzZHRRSXpCemxzejFvM3lqYzZ0cWNB?=
 =?utf-8?B?NHg5NVRMS0RQb1lrWms3OFRUbVJSaG1HdWcrTTl6L282c1VXbHFGT1ZiaWE3?=
 =?utf-8?B?Vmp3ejNYRjREeWJzRFNCcjFTYVA3VlFRZVI1eUhncXFadkRvK0NJR1NocUlC?=
 =?utf-8?B?d1k0S0Irbm9VOTZub1o4a3doaXJ4NkFBeE5IVnlHVGlXaXZvUDh1UEZVYlVx?=
 =?utf-8?B?WUtYaGdMWWw0OExaNjF5bVFvMFIyRStXRVBMQ2hRb2ZINDA1cDZqd0xnQlJD?=
 =?utf-8?B?cHpKZlBGUm5YS2JZdkR0cVVLVFB6cmx3UHhDYjQrbTM4YVd4eXplNWFsbzkw?=
 =?utf-8?B?WEowRURGbm9KVkR2dlEvVlphQ1d2b1YydnFUMmlXOVVEeE1mWlpUL1NxYkV0?=
 =?utf-8?B?dFgrWlZDRjB1T0dPd2o4Q0VmTCtQVXlFUlBBeVp6R09BYXlKejZGRllrT3Fx?=
 =?utf-8?B?RUtrb2czdDhySTFvYmYrWnBBazZQUGp2VEJEekJsTmwwUlgyT21IOUYyL0dq?=
 =?utf-8?B?NVlhSkRacWZpTExOTWw1NDFFYnFqVzhRVVUxU1VkbmNSTS9OM0pQSlpxcUdM?=
 =?utf-8?B?ZHlyaTY4ZzYyMzJHTVJYQk9mVEZhOFMrQ1J0Q3Fxand3S0hIRTdYT1FDTFNY?=
 =?utf-8?B?RUJVSW5FRS9nMXc4YXErK1gvam45ZWJLdVpwVlFja3NsWXB1U2VtZk5NdTV0?=
 =?utf-8?B?ai9tTzhpbDFOOEZKellVRFF0VnN3SkxlbktSQVA0Y2RDcXVLUWFhRXFsVE1h?=
 =?utf-8?B?bFZ5ZjlQWnd6Ykh5OUtZNW9McytmQ0t6WlJwQVJsZllRK2JqdFJNOVhDSmtP?=
 =?utf-8?B?azdWeEU0ek5XaU9XOS8vQnVjaTBFR2Z5U3BrVEtwQytuWUdQajVNeXZaNm9U?=
 =?utf-8?B?ZzVnUUlGTDNyalVQNWU5Tk5VV3ljc0ttNTA2VkM5ekdZVGNGK1d6OEJuUEls?=
 =?utf-8?B?Y3M2aElJeXgzVitId2NCaGVMRUxCVUIycWtpU1J3Mmg4MTJGUzZWbWJMek1k?=
 =?utf-8?B?TDg2Z1Brbk9uSHpvWVNkelNXdm01RDF0SGtiR1V6ckQwSWZ6dWhzajIzVGE1?=
 =?utf-8?B?Rnh2NFkzTld3MVJGeDBLS3Z5TXFhb2V1a0dVZUJKMEhEeStsYkY3dnNEeE5j?=
 =?utf-8?B?L3hya2pZRm1yTnRCN2djK1hVUEFQWmNvVzl0ckk2WWk5SDJuU1FzdnRNcHp1?=
 =?utf-8?B?RG05c0E3Um1nb0dIbFpIT0JkVTZoWC9pNWpOcDR5NzVFSnhtV0hpMDc1cUxZ?=
 =?utf-8?B?VWd6ZFB4eGVjWC9wS1ZJR2o0ZVRoSEU2UjJRNHpTSlBueWlPcFJhYmtJUkFn?=
 =?utf-8?B?OUE1aVl6d3V0V3JDSlNKL0JBZFVjempvc0h4K3I2WjBLWkFVc3BiQ2FjRldG?=
 =?utf-8?B?UjllZ1U4WS9Ja1hEaDBRTTJ1ZDFVWnZJNUEvenBCRy9EQU5kSS9rOXVWUmZT?=
 =?utf-8?B?VTN4MGdrNk9vWm9xUWdub2w5ZjdVTEhBcEJMQ2VtbGxXaTkvMXdIQzl1NGRQ?=
 =?utf-8?B?Yy9vNzI3N2JRMmtUb1o2UnlmMklMdy9JLzJpazY3dUxjczlpUXlEdHdwalVN?=
 =?utf-8?B?VmNXZXVRNEo0OHRqYU1meTFESEFnSHdXRVArTnkremtWckJaSHhjeEFUUDUy?=
 =?utf-8?B?RWkraUZWSW1SUlY5TDQxZkUvZmdNVjU2Q0UyOU1IVXJwZjZBZUk5VHA5bXdy?=
 =?utf-8?B?WVlIcE12QjVybnZ3LzVPNENGcVFMOHJ1NjdtZ0YwOVNYWTR6TUpuWCs3Z2Z5?=
 =?utf-8?B?WWt4SVlIOUJqaGZ2aWcrSHBWaEgyU0R1T2lQV3AwL1ozZU5IZ1JEbU5MMVFp?=
 =?utf-8?B?UE5iVlowZ0JHS2U5NDYwT2svUmI3YkMrcXo2eG9pS0tjZG5iYWlqZ0dLM2dH?=
 =?utf-8?B?bHVGeWsxa1kyMVVJMS9QdkZqQzdlSHFCaktNdDl5YkFickdRY2l3MCtsbTZx?=
 =?utf-8?B?Y2VYMDJXSHkxSGE3SWZrVFZMdXV6dHpZQUVyZkNIY1JUKzlaemsxbDd3N09D?=
 =?utf-8?Q?tSu00MPjw56ecxO/svQPWjhRC?=
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: LEyv+8w0/4F+yL3zugKiwyxb/xIhAeoSOrrgKeMtSkoznJWQnMa9wjnkXElGw9tm/u13isdqIF4hj38ZRW8nLEYHAmu/Rdtwox2djEmEChVCjfiqu5UScbJait4y2Q5LFWXuj24c4Vr8XEEjpLTQrL78q87Pezh0i1qga8B79o6zfqg3+TPQbjKIDfpzS2IyBGFyzaYyMLtZHRpN573wF1zCulNa3aE4ebJv6prJlYUEkE62RPEySJJBiFx5Dl7H1b2vKvz6vweBa60vHZmUps6T+GgMuBgNjShiW1rzi+0D0IjWzTmEMsUsT8FuklTZdmw6DTH7L0xKlvDsSen9i1GVGvJU3fZCVHITmbD93Q+wa5xStVqIFakQIC+rmPoNKIy1CMiCtQ2bFt4O8PkZiIZp6etBVycAUbgVPCR905e9yAgMBCzCVZVI0lNz3WM0lwoZllrBFaGe2qDSbK8EnmkBm4EFtw3DxQE/YPhvYbNtQzKYeNJEU3T2JdLWLdE/KH2wPkPOZ0tIrPHToMQdJGymt4Pj69XOI+vcytKoGhCnOq/5b81X3Cgkh4SUZ+UlMoxp7vp6zKjnLg1/lICp8+pnEeZ1Xaock/lCM3GvNcLGwqAf6XCt/mHxIImYZ3UzkkdYW58CjgoAbPihxazvsfN5fKjMWCtZe2XNBfwr/t1S1JmVhhavqGTW+9yjAT+wIu2TvHMr1+9KZhWoy/jMhewI5BU/0OGeyMe9SvQFr/qKq+LIPcT+j/Jn1M2lNRMJst8OLvtzq1DxmWvA3r8uuw==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5f5fa7c-701d-4304-862e-08db4269c609
X-MS-Exchange-CrossTenant-AuthSource: BN0PR10MB4822.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Apr 2023 13:10:26.6420 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OOj+7fbcccI+l3i7GoR6KBKE5eVjFwILhkHQH0IsB432UWMVcGrwIoKMEAK4bxSK7hEvvO/znVMT5L9rU5m1Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB6403
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-04-21_06,2023-04-21_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 adultscore=0
 malwarescore=0 mlxlogscore=999 mlxscore=0 bulkscore=0 phishscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2303200000 definitions=main-2304210115
X-Proofpoint-GUID: zhz3_-7xKdhEqEF4tULMZfhYMD0ks30T
X-Proofpoint-ORIG-GUID: zhz3_-7xKdhEqEF4tULMZfhYMD0ks30T
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 21 Apr 2023 13:10:36 -0000

On Fri, Apr 21, 2023 at 12:03:52AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Is there any reason to translate those strings? They refer to deep
> HFS+ structures and problems and to common people they are meaningless
> even in their language. And someone in IT is likely to understand
> those concepts in English. I wouldn't know a word for "extent" in my
> native language. And those errors are very rare as they indicate a

Yeah, I know what you mean... :-)

> corrupted FS in the files GRUB cares about. OTOH translating them
> requires a lot of effort on translator's side for little benefit. They
> were not forgotten. They were not marked for translation on purpose.
> If we mark all errors for translation we will make our already large
> list of strings 10x larger and 90% of it are hyper-obscure error
> conditions. Error conditions are translated only if they are likely to
> occur and indicate a resolution direction like "linux command needs to
> be run before initrd command"

This patch has been suggested by me because I thought the lack of N_()
was a mistake. Your comments shed some light to this. Though I still
think some messages, e.g. "not a HFS+ filesystem", could be translated.

Daniel

> On Thu, Apr 20, 2023 at 8:00 PM Lidong Chen <lidong.chen@oracle.com> wrote:
> >
> > Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
> > ---
> >  grub-core/fs/hfsplus.c | 30 +++++++++++++++---------------
> >  1 file changed, 15 insertions(+), 15 deletions(-)
> >
> > diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
> > index cf13e8a63..f91af1477 100644
> > --- a/grub-core/fs/hfsplus.c
> > +++ b/grub-core/fs/hfsplus.c
> > @@ -179,7 +179,7 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
> >        if (node->fileid == GRUB_HFSPLUS_FILEID_OVERFLOW)
> >         {
> >           grub_error (GRUB_ERR_READ_ERROR,
> > -                     "extra extents found in an extend overflow file");
> > +                     N_("extra extents found in an extend overflow file"));
> >           break;
> >         }
> >
> > @@ -190,7 +190,7 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
> >        if (!node->data->extoverflow_tree_ready)
> >         {
> >           grub_error (GRUB_ERR_BAD_FS,
> > -                     "attempted to read extent overflow tree before loading");
> > +                     N_("attempted to read extent overflow tree before loading"));
> >           break;
> >         }
> >
> > @@ -205,8 +205,8 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
> >           || !nnode)
> >         {
> >           grub_error (GRUB_ERR_READ_ERROR,
> > -                     "no block found for the file id 0x%x and the block"
> > -                     " offset 0x%" PRIuGRUB_UINT64_T,
> > +                     N_("no block found for the file id 0x%x and the block"
> > +                     " offset 0x%" PRIuGRUB_UINT64_T),
> >                       node->fileid, fileblock);
> >           break;
> >         }
> > @@ -277,7 +277,7 @@ grub_hfsplus_mount (grub_disk_t disk)
> >        /* See if there's an embedded HFS+ filesystem.  */
> >        if (grub_be_to_cpu16 (volheader.hfs.embed_sig) != GRUB_HFSPLUS_MAGIC)
> >         {
> > -         grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
> > +         grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
> >           goto fail;
> >         }
> >
> > @@ -303,7 +303,7 @@ grub_hfsplus_mount (grub_disk_t disk)
> >        || ((volheader.hfsplus.blksize & (volheader.hfsplus.blksize - 1)) != 0)
> >        || grub_be_to_cpu32 (volheader.hfsplus.blksize) < GRUB_DISK_SECTOR_SIZE)
> >      {
> > -      grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
> > +      grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
> >        goto fail;
> >      }
> >
> > @@ -358,7 +358,7 @@ grub_hfsplus_mount (grub_disk_t disk)
> >
> >    if (data->catalog_tree.nodesize < 2)
> >      {
> > -      grub_error (GRUB_ERR_BAD_FS, "invalid catalog node size");
> > +      grub_error (GRUB_ERR_BAD_FS, N_("invalid catalog node size"));
> >        goto fail;
> >      }
> >
> > @@ -378,7 +378,7 @@ grub_hfsplus_mount (grub_disk_t disk)
> >
> >    if (data->extoverflow_tree.nodesize < 2)
> >      {
> > -      grub_error (GRUB_ERR_BAD_FS, "invalid extents overflow node size");
> > +      grub_error (GRUB_ERR_BAD_FS, N_("invalid extents overflow node size"));
> >        goto fail;
> >      }
> >
> > @@ -406,7 +406,7 @@ grub_hfsplus_mount (grub_disk_t disk)
> >   fail:
> >
> >    if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
> > -    grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
> > +    grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
> >
> >    grub_free (data);
> >    return 0;
> > @@ -550,7 +550,7 @@ grub_hfsplus_btree_iterate_node (struct grub_hfsplus_btree *btree,
> >
> >        if (node_count && first_node->next == saved_node)
> >         {
> > -         grub_error (GRUB_ERR_BAD_FS, "HFS+ btree loop");
> > +         grub_error (GRUB_ERR_BAD_FS, N_("HFS+ btree loop"));
> >           return 0;
> >         }
> >        if (!(node_count & (node_count - 1)))
> > @@ -598,7 +598,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
> >
> >    if (btree->nodesize < HFSPLUS_BTNODE_MINSZ ||
> >        btree->nodesize > HFSPLUS_BTNODE_MAXSZ)
> > -    return grub_error (GRUB_ERR_BAD_FS, "invalid HFS+ btree node size");
> > +    return grub_error (GRUB_ERR_BAD_FS, N_("invalid HFS+ btree node size"));
> >
> >    node = grub_malloc (btree->nodesize);
> >    if (! node)
> > @@ -613,7 +613,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
> >        if (save_node == currnode)
> >         {
> >           grub_free (node);
> > -         return grub_error (GRUB_ERR_BAD_FS, "HFS+ btree loop");
> > +         return grub_error (GRUB_ERR_BAD_FS, N_("HFS+ btree loop"));
> >         }
> >        if (!(node_count & (node_count - 1)))
> >         save_node = currnode;
> > @@ -626,7 +626,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
> >                                   btree->nodesize, (char *) node) <= 0)
> >         {
> >           grub_free (node);
> > -         return grub_error (GRUB_ERR_BAD_FS, "couldn't read i-node");
> > +         return grub_error (GRUB_ERR_BAD_FS, N_("couldn't read i-node"));
> >         }
> >
> >        nodedesc = (struct grub_hfsplus_btnode *) node;
> > @@ -668,7 +668,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
> >                          + 2);
> >
> >               if ((char *) pointer > node + btree->nodesize - 2)
> > -               return grub_error (GRUB_ERR_BAD_FS, "HFS+ key beyond end of node");
> > +               return grub_error (GRUB_ERR_BAD_FS, N_("HFS+ key beyond end of node"));
> >
> >               currnode = grub_be_to_cpu32 (grub_get_unaligned32 (pointer));
> >               match = 1;
> > @@ -711,7 +711,7 @@ list_nodes (void *record, void *hook_arg)
> >    if (grub_be_to_cpu16 (catkey->keylen) < HFSPLUS_CATKEY_MIN_LEN ||
> >        grub_be_to_cpu16 (catkey->keylen) > HFSPLUS_CATKEY_MAX_LEN)
> >      {
> > -      grub_error (GRUB_ERR_BAD_FS, "catalog key length is out of range");
> > +      grub_error (GRUB_ERR_BAD_FS, N_("catalog key length is out of range"));
> >        return 1;
> >      }
> >
> > --
> > 2.39.1

