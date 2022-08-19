Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP41V-0004Wv-CM
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 11:35:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37910)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1oP41Q-0004WS-QJ
 for grub-devel@gnu.org; Fri, 19 Aug 2022 11:34:59 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:23546)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jag.raman@oracle.com>)
 id 1oP41N-0005QH-7s
 for grub-devel@gnu.org; Fri, 19 Aug 2022 11:34:56 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 27JFSw4W000791
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 15:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=mpzXlOJScAdu4Emrhz4yki74RMops8B+59+cfqPMh7I=;
 b=FnNm/7M3FaPw5STMhIxBp1RnkZJTS64vZ931OZ1Tp9z0SxFIHmrGVEcoVrYAijTcPucb
 L+hQsv/6uAKazgfXJyxgZArRe24MuRwjjoRiky+uMFKIQJg/T+jY86avZPlS90htt1ea
 sw4BiAoeB3z69Joj7FjtgqqU07QOSFwCbb+w86al7F6xes1U9hXgsFxsXHJUQyNEPng6
 nl4T7QieDr7+lkUtIQ2GFx9O/fz3txPRr4MpBVL4AlifswgUH32Syw/NudoX3rugRTB/
 +D/byThZQRIoHfo6Kac5+6mYNETUB+FQlhZwwRrqucx0+GihY2qqGCZFlzYPk6jAD62Y AA== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3j2cqeg3wp-15
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 15:34:47 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 27JDps9a007995
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 15:11:40 GMT
Received: from nam12-bn8-obe.outbound.protection.outlook.com
 (mail-bn8nam12lp2171.outbound.protection.outlook.com [104.47.55.171])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3hx2dbm9xc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 15:11:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=KXokpI8Cvf5vMNuxajGAowNoimi04wKsaHe3Nea9G6122fWFN1mLg9m7QarhYG1Z0TJ7Bc1e4qCcZe1dCh4bV44VSWR11wquwtAJ6H9FQeSvt+IYkinJPj3GObMfbalExAr4pCy+tHsOTOlbC8n4XENwkLGeuOLZGCRerljq4YvjEVFosS6XVvwaC4KRU3WN60yrICgDXYwUISr2sYbCpeS73b3iibQ5FfiO7Cwr22QfC8kNrV9MwepvQELaUJPyiahuIjNT74EYkC79zJg6BXL8l1zWSQ7Bf5CM0FLVU/UoBnFFNPeQuiVhUL/5Mrp7VGgxwpjTpydn/vsy3lwupg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mpzXlOJScAdu4Emrhz4yki74RMops8B+59+cfqPMh7I=;
 b=aDQextag9urcqLOW4MtPgD60ct6ODFODqWvEMitlOxBSga4/XvQXJ6X7L1Kz5RsGA9EFQMSJO8871Qlu9fis6kLSPHINSd/zSZZjmoieT/qD8by0u4YbGyJhW1AEMIiO4zTj6o0B94hewU1MiNSyAi21leWIdDu/Fw1oKaJ6gNw2RBFLHvCIizenLzySgtm3lm4ak6XhzLIxbgMVvIm31DB7NatLUj1UXiq2pUpkVcRu5WflatwAc1wvSny+wrLe18HrFjrxVcqMw6Cm00JaW67tA43Sa7hImHbDkQmxOo1J2YHOD8lamQ5tRxm0e4WzsG8goqyJCQy/UXls+rq9AQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mpzXlOJScAdu4Emrhz4yki74RMops8B+59+cfqPMh7I=;
 b=aE/YFXaMlJ9/PPWuL7HsqeFYI5gYiJEb+SzRHx/FjRYqqzQnyl7gbb2Il+tR3rzlIX9Q5wEO0IHs+Wyh5/SHmD4JOO4C0EsrZllyDroT2AINl5iuSTUsEfSv4BaXaarExGD+NBXpUqLSxR3EEc36rGt1AZkQix+PI0mJwgBanec=
Received: from MN2PR10MB4013.namprd10.prod.outlook.com (2603:10b6:208:185::25)
 by DM6PR10MB2971.namprd10.prod.outlook.com (2603:10b6:5:69::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5525.10; Fri, 19 Aug
 2022 15:11:39 +0000
Received: from MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::9d2b:e337:f68c:71ad]) by MN2PR10MB4013.namprd10.prod.outlook.com
 ([fe80::9d2b:e337:f68c:71ad%4]) with mapi id 15.20.5525.019; Fri, 19 Aug 2022
 15:11:39 +0000
From: Jag Raman <jag.raman@oracle.com>
To: Darren Kenny <darren.kenny@oracle.com>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH] fill_fs_info: pass pointer to dnode_end_t instead of value
Thread-Topic: [PATCH] fill_fs_info: pass pointer to dnode_end_t instead of
 value
Thread-Index: AQHYs9v/KZdLS0igD0WmwdQCiTD1xq22U6kAgAAAlAA=
Date: Fri, 19 Aug 2022 15:11:39 +0000
Message-ID: <D8C67285-0B35-46E2-B63F-650814041703@oracle.com>
References: <20220819145722.31111-1-jag.raman@oracle.com>
 <m2h728w9qp.fsf@oracle.com>
In-Reply-To: <m2h728w9qp.fsf@oracle.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.100.31)
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: cc91cc07-71af-47ba-dd55-08da81f51dc0
x-ms-traffictypediagnostic: DM6PR10MB2971:EE_
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: WtEVCK5aZmu4Z48e/wuPooWSmkvrCiPQXOJ6P4xY+0Go3flBhD/MZc+002H4s+FdSgSmup/iOz8XkwjlC5OT8KfmVi3BendjpT8OcjsBh3XAf9ILH8c4B7C1vHG10PCj0u/L2fPj2Pybku5jA2iJJvunv/cm1P/lh3qm7SuLMLZ/APIpygrNqBgEZimclHLJrFDOA61mloo/j1tUbWPCos1SuerIva7wfauKBvBqMGy1rYfgR0QeySmEtyI4Si7WaSIVSvZof7Q8I5Z7HjrK96mveOCcHsQG5mO8y2WVMeWiQteOZsjf+6si2d9hZQRnxxSQvxB1wfdcePix4u38WH+meP7UN5KPkE2IzZJd2o64a/CG7jax9F1CvGomwD/hjDFNnPII65Zvkz7DTQf4rp+IPntpD3v88jASft5YYs2+Kci96mvxVfZMIMgagbYcCs1SCa/5u9egysiRgFccr7AmidjLzriG5MWnYVhcry3X9AH0f74kE6GIdvApkkQo+c4dBZE3a93I+dXavP2wn/dBnzkDMWX7JDSjDxTPOpc3U9YBEClTMaHffiF2ITwXNgbrtxoJcG6xMM0ugDuoTClvWff/9wPYfFD4xaNYvN1eVfVO1GurfYBf06Kv03OzR5Zmzv9aGFZ0r91oINNM7VQm855ESA6wExzWZp8W0rMU1SKuBPd2Sc6eohLlfra1m8XZ4OUQcWb+gL4HBqyY8ThPDRM96Ehgdly2syUPxvx5UeWLP0QhaZ3h7QfY5v9jgPI0pN5ZCQMIABnGUIWiciBjovfoBK3oOMcw52flTHA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR10MB4013.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230016)(396003)(346002)(366004)(376002)(39860400002)(136003)(6512007)(2616005)(107886003)(5660300002)(54906003)(6636002)(2906002)(37006003)(186003)(36756003)(44832011)(41300700001)(53546011)(6506007)(8936002)(6862004)(83380400001)(33656002)(86362001)(91956017)(66476007)(66556008)(76116006)(8676002)(64756008)(66946007)(66446008)(122000001)(38100700002)(316002)(6486002)(38070700005)(71200400001)(478600001)(4326008)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NW9iY0JnOEJGUk5MYzFGQW16NW96SGxZVENzdjlWdHBmbTAvNU5aZGlMQjgy?=
 =?utf-8?B?VUVrbkt5TUx0NndGSkxCL1phSjNZdHhkY0EyQ0dyVGg1Q0RTUnByN3B1VHJu?=
 =?utf-8?B?N3RFTERTU3J3T3E2Q1Z5MjJtZ3ZaT1dCK0o4bytQTUhza1JLTkQvVEZDbzgy?=
 =?utf-8?B?M3FCNHRpL2U1dDJFaVorMXpjczJFMXkrOVFRT292cS9vV1A1L1E4VWFSTlVo?=
 =?utf-8?B?RnFOMnhXYVJBczNiR2M1NGRjQyswSGdyaFArejZpVXQ4U2gybDE4Q2IyeW1k?=
 =?utf-8?B?VUxGR29zbkJuR1dDTlRWUE05K0RWbEhBMmVEZzROd3hpOWVjRE1EV21TUGww?=
 =?utf-8?B?MzFxKzY3bStNYVk1OFZ3WGg2dlBOdWVWN2ZnWThOT1ZpQzdReEh2YkhJMnU4?=
 =?utf-8?B?MWJQUXdYZnZianFScHUvcjdsdWFsV3V3Q3JSbGU3S2o5M0VtKzFWdGFvUWN6?=
 =?utf-8?B?Mm53L3hUY3l4anRWek9kM1YzdFYzVVpoL3grTFJ3c09Bam1JbWd3K0pkc0o3?=
 =?utf-8?B?cFZLb2VuQzBRS2xJYncydEdwYTk3TGp0T0o5Z0lqNENEdTZOY3Q3eGYxbm5L?=
 =?utf-8?B?QmdLcU9ZVmhMVXhIOHRTSzlUSFVkcUNvT0VpOTNGdWNGTnJjWWsvM1pUWllq?=
 =?utf-8?B?eWdYR2NvTzA2VlR5Mk5EbEJZUUZEK3oycHlBejhKYXpBY3Y3cmNMNDdKZGxY?=
 =?utf-8?B?RWw3QmhuYVNPWU5EWGtyV2poL2dna0JSVGF1dksvOEY4Y1dsdlcweWJmT0pW?=
 =?utf-8?B?OVdLSHFnK2FJY0k0U3kyMXRPMkJXdURma3JPNm9lOUIzVW9kQWl1bkJwcnhH?=
 =?utf-8?B?M0hXL250cy9hVjEwb1RSSzVkbG94OUcvbndEMU0ray81b1p0dVdoa3U2REFG?=
 =?utf-8?B?T0I2ZjBwYnM5cWpCcEVqelhPeDYwaG9xdkV0VmF5YTJ0WWplQ1FHT0ZwWG5Z?=
 =?utf-8?B?UlNDRlh1TVF5YWo5aGVhdG80MmlrL2lHMEVRSEQrdVlReEtHcXhpRWVra1F6?=
 =?utf-8?B?UmtQcGpETTJTSng2ckJySEhvWHhiNlhzZWtUVy9Yblp6R0xDUE4xcEMraFlO?=
 =?utf-8?B?NGk4ZVdkMGY4QVAwSXpZQXl6VG5XUjA5bXdmNlArTy9YQmpTaDhub2lpOGY1?=
 =?utf-8?B?RXhtM1BwaXU2OElmbC9aZ3hRblU1ZzN3SHN6NWN1U2wxMXlMaGtwZkNIVTVY?=
 =?utf-8?B?eXJvdkhXSklXN2tQeFBzMlhrSXNrQXdQVmZIdU5CbWhTS2dwOCtYV2FUa1oy?=
 =?utf-8?B?YVk0SkliZ04xbXhJcVRoeXUvZUM1cXFlU1BxZURNUHhEaXBwR3FhMi9wRVJN?=
 =?utf-8?B?QWNwS1ZXK1M0UEdRY2dmR2Q1Z2dvZFBxY0YyZkdjclJtck5lVlVURnRyMDU3?=
 =?utf-8?B?aW9LeUFlQlZNWXgxVnQ1eXlLYmp1Z251ZnlwWjNIUWtOM3kyMUM5RTg2UThB?=
 =?utf-8?B?aitKc21FcEluVitNdHZiSE1OYWNTU2VxWk44YjRTdGsxZ1F2RnpKOTdBWEhJ?=
 =?utf-8?B?S2k1enRqRTJ0YzdlMGUvTnBCMnV3ZTBqZy8vcXR6Mnk2OGJvcGcyVS9Xc3NS?=
 =?utf-8?B?SEM5U05tUnlsWW0zeGlHRmYvc3dYbkgyRkFUOUNPVllMMlNPQ2dPT0Zqdkh3?=
 =?utf-8?B?NXo5TXF4MmFFS1FCbU5HL3lPUVRCQWptbTZJMk05Vk5kTnM4SjdUa0FGYkZL?=
 =?utf-8?B?cDdrc08yMTkwWjhVZ3BvbnVhaTVpaWxNc1RicDdpRnZkTzVJSXlsUHArdG5a?=
 =?utf-8?B?d3lzYURlUXFXMmt2VGovY2RHdEVhYmtOZ2UwNVpjZmpsRURKblJxL3BpdS9s?=
 =?utf-8?B?Ni9hemRoSXdqNDJGdEtXeXgwcjg5dW5scCtYbmFjOE5JbmtxRkZlV0ppMEhH?=
 =?utf-8?B?NVpXb3RuRWJsRG0wTXZwMzdmalBhODdRb1pNSEN1Q0dKZEhJSU1scWd6Tlpn?=
 =?utf-8?B?WXZFMkwvcWxlSU4wd1Ezc3VzQkFNdmRCbmNaTWJ4d3N2Z2R2Qi9EREJlUWdN?=
 =?utf-8?B?NjRMMU1sdXNXaEVQaXdEOGxxOC95RkppWGZUT1V6aUg5djduV0ZOVG8wQ0hQ?=
 =?utf-8?B?dVdxUEVaM1NXODV1d3o1VklRa0Z1blpNOEZNampZMHNCcVdDbmJIRVFOTkIv?=
 =?utf-8?B?Z1d3eE9vL2Jkd3dXTWduSGsrL1BEK0NnMkNkMjVYSno4RzBmVWhIK3JJcXdh?=
 =?utf-8?Q?a/x7GRpr8ZZ/B2ASJhmlb8g=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <43531F03C0671C4AA439E4E3C1FD0806@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 0Yvy1UFKRlg4mchWVvTPvZXLry2JWc6ADhFrF9fBLx5EFdKbq6qxY05gKQQycBB0YVzMPueG5b+R8IYTabcv/jB+ERwvAnIN1YodAOs8zX7EbE+dCetSGjj7ZknLtdGvm76Iq+iv4rKXcSyxj3N8D6pDXqYHEi085LZIpEDkNQn1w6fzrJIR60XDnepzG8dKFLTN7NLkThp/AwK/D5QIcOimPKXRTnt1xQ5fIyni0bdNj7juearLOF4nxAExBJuRtEHWSLBOm1XlCL/bcMEZ4vSVGru20f7Uuk8WqromQGItpTMMQV7weeeVtC3UH7I9RKT41dMUwhasj+iJWpk/A4LXeME6CykgM0JUK02vC2nW34p8m5rUILfm7Tj6fFAdS4EJbgUMa1UdWsEok65gkQqpPwRyyy7Bsb6M/1bLRBhSDLCHzRp6qVb8gcjOwNqNV2YnwkI0uXiZuZpCOvkRMhjzdPsQ7vdd3x5utsnvDAk6CWvm88tCwsHdAJivu5OR/rM6DxsLl7J0nWLQPXiK8Ef61/CjwTL/O29Tj1Bmc5kTv1QrcjWhnf8p4hYbpzOLrcuRgBe5roKo3MfpCdq+irhdz+uVBZYquuPVhI8S73dtgxUhoumlyjddHWQIuPc5S588LCO7yvoyN3WM6qOUkqL8juY/y+wEM2Cx+HSNlOXRpWofb7ZobcTEvKWq83Ddqvps3/AwQJ8TvT3Aapkpew==
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN2PR10MB4013.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc91cc07-71af-47ba-dd55-08da81f51dc0
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Aug 2022 15:11:39.1871 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +Y0dRkbtXF8esmj8r3S013e6Ijpqqy3Iw5CVoro6hJejqGJA2f79jF2aYU/hqPIBz0zSir1HXW8lYfxM6v2Flw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB2971
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-19_08,2022-08-18_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 spamscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2207270000 definitions=main-2208190055
X-Proofpoint-GUID: 5i6nzB_v4M2gSm5Ax6d0PtQxxWh2f5Fp
X-Proofpoint-ORIG-GUID: 5i6nzB_v4M2gSm5Ax6d0PtQxxWh2f5Fp
Received-SPF: pass client-ip=205.220.177.32; envelope-from=jag.raman@oracle.com;
 helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Fri, 19 Aug 2022 15:35:00 -0000

DQoNCj4gT24gQXVnIDE5LCAyMDIyLCBhdCAxMTowOSBBTSwgRGFycmVuIEtlbm55IDxkYXJyZW4u
a2VubnlAb3JhY2xlLmNvbT4gd3JvdGU6DQo+IA0KPiBIaSBKYWcsDQo+IA0KPiBUaGVzZSBjaGFu
Z2VzIGxvb2sgZ29vZCB0byBtZS4NCj4gDQo+IEp1c3QgdG8gY29uZmlybSwgeW91IGhhdmUgcnVu
ICdtYWtlIGNoZWNrJyBhbmQgdGhpcyBoYXMgbm8gbmVnYXRpdmUNCj4gaW1wYWN0IG9uIHRoZSB6
ZnMgdGVzdHM/DQoNCkhpIERhcnJlbiwNCg0KWWVzLCBJIHJhbiDigJhtYWtlIGNoZWNr4oCZIGFu
ZCB0aGlzIHBhdGNoIGhhZCBubyBuZWdhdGl2ZSBpbXBhY3Qgb24gdGhlIFpGUyB0ZXN0Lg0KDQo+
IA0KPiBBc3N1bWluZyB0aGF0IGlzIHRoZSBjYXNlLi4uDQo+IA0KPiBPbiBGcmlkYXksIDIwMjIt
MDgtMTkgYXQgMTA6NTc6MjIgLTA0LCBKYWdhbm5hdGhhbiBSYW1hbiB3cm90ZToNCj4+IENvdmVy
aXR5IHJlcG9ydHMgdGhhdCBkbm9kZV9lbmRfdCBhcmd1bWVudCBvZiBmaWxsX2ZzX2luZm8oKSBp
cyB0b28NCj4+IGxhcmdlIHRvIHBhc3MtYnktdmFsdWUuIFRoZXJlZm9yZSwgcmVwbGFjZSB0aGUg
YXJndW1lbnQgd2l0aCBhIHBvaW50ZXIuDQo+PiANCj4+IEZpeGVzOiBDSUQgNzM2MzENCj4+IA0K
Pj4gU2lnbmVkLW9mZi1ieTogSmFnYW5uYXRoYW4gUmFtYW4gPGphZy5yYW1hbkBvcmFjbGUuY29t
Pg0KPj4gDQo+IA0KPiBSZXZpZXdlZC1ieTogRGFycmVuIEtlbm55IDxkYXJyZW4ua2VubnlAb3Jh
Y2xlLmNvbT4NCg0KVGhhbmsgeW91IQ0KDQotLQ0KSmFnDQoNCj4gDQo+IFRoYW5rcywNCj4gDQo+
IERhcnJlbi4NCj4gDQo+PiAtLS0NCj4+IGdydWItY29yZS9mcy96ZnMvemZzLmMgfCAxNyArKysr
KysrKysrKysrLS0tLQ0KPj4gMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKyksIDQgZGVs
ZXRpb25zKC0pDQo+PiANCj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvemZzL3pmcy5jIGIv
Z3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYw0KPj4gaW5kZXggZmZhMGU1ODYzLi45NzVjNjcyNDIgMTAw
NjQ0DQo+PiAtLS0gYS9ncnViLWNvcmUvZnMvemZzL3pmcy5jDQo+PiArKysgYi9ncnViLWNvcmUv
ZnMvemZzL3pmcy5jDQo+PiBAQCAtMzk4MywxNCArMzk4MywyMyBAQCBncnViX3pmc19nZXRtZG5v
YmogKGdydWJfZGV2aWNlX3QgZGV2LCBjb25zdCBjaGFyICpmc2ZpbGVuYW1lLA0KPj4gICByZXR1
cm4gZXJyOw0KPj4gfQ0KPj4gDQo+PiArLyoNCj4+ICsgKiBOb3RlOiBmaWxsX2ZzX2luZm8oKSB1
c2VzIGZ1bmN0aW9ucyBzdWNoIGFzIG1ha2VfbWRuKCkgdGhhdCBtb2RpZnkNCj4+ICsgKiB0aGUg
aW5wdXQgZG5vZGVfZW5kX3QgcGFyYW1ldGVyLiBIb3dldmVyLCB3ZSBzaG91bGQgbm90IGFsbG93
IGl0Lg0KPj4gKyAqIFRoZXJlZm9yZSwgd2UgYXJlIG1ha2luZyBtZG5faW4gY29uc3RhbnQgLSBm
aWxsX2ZzX2luZm8oKSBtYWtlcyBhDQo+PiArICogbG9jYWwgY29weSBvZiBpdC4NCj4+ICsgKi8N
Cj4+IHN0YXRpYyBncnViX2Vycl90DQo+PiBmaWxsX2ZzX2luZm8gKHN0cnVjdCBncnViX2Rpcmhv
b2tfaW5mbyAqaW5mbywNCj4+IC0JICAgICAgZG5vZGVfZW5kX3QgbWRuLCBzdHJ1Y3QgZ3J1Yl96
ZnNfZGF0YSAqZGF0YSkNCj4+ICsJICAgICAgY29uc3QgZG5vZGVfZW5kX3QgKm1kbl9pbiwgc3Ry
dWN0IGdydWJfemZzX2RhdGEgKmRhdGEpDQo+PiB7DQo+PiAgIGdydWJfZXJyX3QgZXJyOw0KPj4g
ICBkbm9kZV9lbmRfdCBkbjsNCj4+ICAgZ3J1Yl91aW50NjRfdCBvYmpudW07DQo+PiAgIGdydWJf
dWludDY0X3QgaGVhZG9iajsNCj4+ICsgIGRub2RlX2VuZF90IG1kbjsNCj4+ICsNCj4+ICsgIGdy
dWJfbWVtY3B5ICgmbWRuLCBtZG5faW4sIHNpemVvZiAoKm1kbl9pbikpOw0KPj4gDQo+PiAgIGdy
dWJfbWVtc2V0IChpbmZvLCAwLCBzaXplb2YgKCppbmZvKSk7DQo+PiANCj4+IEBAIC00MTQ4LDcg
KzQxNTcsNyBAQCBpdGVyYXRlX3phcF9mcyAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl91aW50NjRf
dCB2YWwsDQo+PiAgIGlmIChtZG4uZG4uZG5fdHlwZSAhPSBETVVfT1RfRFNMX0RJUikNCj4+ICAg
ICByZXR1cm4gMDsNCj4+IA0KPj4gLSAgZXJyID0gZmlsbF9mc19pbmZvICgmaW5mbywgbWRuLCBj
dHgtPmRhdGEpOw0KPj4gKyAgZXJyID0gZmlsbF9mc19pbmZvICgmaW5mbywgJm1kbiwgY3R4LT5k
YXRhKTsNCj4+ICAgaWYgKGVycikNCj4+ICAgICB7DQo+PiAgICAgICBncnViX2Vycm5vID0gMDsN
Cj4+IEBAIC00MTc5LDcgKzQxODgsNyBAQCBpdGVyYXRlX3phcF9zbmFwIChjb25zdCBjaGFyICpu
YW1lLCBncnViX3VpbnQ2NF90IHZhbCwNCj4+ICAgaWYgKG1kbi5kbi5kbl90eXBlICE9IERNVV9P
VF9EU0xfREFUQVNFVCkNCj4+ICAgICByZXR1cm4gMDsNCj4+IA0KPj4gLSAgZXJyID0gZmlsbF9m
c19pbmZvICgmaW5mbywgbWRuLCBjdHgtPmRhdGEpOw0KPj4gKyAgZXJyID0gZmlsbF9mc19pbmZv
ICgmaW5mbywgJm1kbiwgY3R4LT5kYXRhKTsNCj4+ICAgaWYgKGVycikNCj4+ICAgICB7DQo+PiAg
ICAgICBncnViX2Vycm5vID0gMDsNCj4+IEBAIC00MjI0LDcgKzQyMzMsNyBAQCBncnViX3pmc19k
aXIgKGdydWJfZGV2aWNlX3QgZGV2aWNlLCBjb25zdCBjaGFyICpwYXRoLA0KPj4gICAgICAgZG5v
ZGVfZW5kX3QgZG47DQo+PiAgICAgICBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gaW5mbzsNCj4+
IA0KPj4gLSAgICAgIGVyciA9IGZpbGxfZnNfaW5mbyAoJmluZm8sIGRhdGEtPmRub2RlLCBkYXRh
KTsNCj4+ICsgICAgICBlcnIgPSBmaWxsX2ZzX2luZm8gKCZpbmZvLCAmZGF0YS0+ZG5vZGUsIGRh
dGEpOw0KPj4gICAgICAgaWYgKGVycikNCj4+IAl7DQo+PiAJICB6ZnNfdW5tb3VudCAoZGF0YSk7
DQo+PiAtLSANCj4+IDIuMjAuMQ0KDQo=

