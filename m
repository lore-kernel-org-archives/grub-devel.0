Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p7jr2-0006j2-Ue
	for mharc-grub-devel@gnu.org; Tue, 20 Dec 2022 16:08:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7jr0-0006iV-T0
 for grub-devel@gnu.org; Tue, 20 Dec 2022 16:08:50 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p7jqx-0004qk-Ud
 for grub-devel@gnu.org; Tue, 20 Dec 2022 16:08:50 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2BKKmxk0030906; Tue, 20 Dec 2022 21:08:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=rlMhadxFDX4O2xTmYQfx7YNg8xY+zICbUqy/EZ34gW0=;
 b=v3tnZXzxLGtcx2WbYZ6LyZwzMPSrGHqVPFJ5mdFh8txx7iU8PjxN8yUhRaGHOQnA8Vvz
 1JQfPUZ16kfcKdwKCLYV9qErRb92msWvLtzBzlker/5vOss53MSzl7xvh73vD+F8HUGn
 xoSM6/dEXqpNxEc6yJvEhreuUno7bW7hIwkYAA1HlVpJljvLEM4teFByRd7FGRV0vCXJ
 rnyJLcYvrTm3uInx2PhhBEXgDdc5rwiffPJCdDA83/h/GfDhTSpWMt2gB1YZ6O7Y9qyJ
 05XLS6yd7Kh1GXv+vvx8MPnjDVZAb6j3XdUln7020PoAHIFbD6wkPnTJx0sGqq1pPK1t 5g== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3mh6tn707v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 Dec 2022 21:08:41 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2BKKIq1D004636; Tue, 20 Dec 2022 21:08:40 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2175.outbound.protection.outlook.com [104.47.57.175])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3mh47byx2c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 20 Dec 2022 21:08:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=CoMUXWuKx7T/UXk63xJ1vHWdEs8dOlr0k1Qty9Cn12sliQBssba9MuTJDiqtDjLKAiXzR3YSdZ1WqYcUjY2uyMRH17fE161zsIIp0vthkN59vBD+M4LCsiDosiP+4EnZfTFXEtP0HEvkSMMGsHTF+pf3ya9XuINiGH32K8BaEVpbIFRSZnZ10Zgl39Eo1ePjdiiUmxcjGyAzZllg7AWOVEigJJCrhbFDU5CVnVrmb201i+dO6RzizpMQ7C9K8QGvTVuqgAe5XwWnih7s6bGq4N/oejCYfS50+JqQSktGkWWcyUGyEqUQqqeOxbPqeWQX2IbHQdXFaaGiDNtqCT+Q7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rlMhadxFDX4O2xTmYQfx7YNg8xY+zICbUqy/EZ34gW0=;
 b=d6jPvfAoc8ZctCG0dpF0XiO5KUczgRwjRcBocJgjLfvuyomAXcc3LrpZD5+OiM4B/bQhNivrEX9rQIsp0c1o1qmNGLfXw4BzjgCWSmG92vRWsSyLfe6RBqDbEFVXApdXRbpLnuveE/rjKKRxvUDXSOiWo0yA69QmHSC1kQbw8VyU1OFmEYI2GAouK5EYPNcdc3XRTURPeKLBKFJ0E+l8H7px0uRJwuC+0Ia8+PNBV0us1nUPkFcPHpkJk0pLFsav5c1zn02OT1d+mEIlnUjevI3YnL+j7YwiOBkArkUkaiCqu72kumPTdWshEOEycnPuycjfHN36TJjND1TxYphfVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rlMhadxFDX4O2xTmYQfx7YNg8xY+zICbUqy/EZ34gW0=;
 b=CDNjNiO6lUakk2eqQ7H/w/ddrBu2sl4pwzNVqCUp5iccqfbQs0s0xoS9ZwonYXCsN4JVQChLShTcEHwCbmvjD1CWLDqXrC8rMcO5m+GZDKn1mV/7je+Jhd5U1bIOTBGtNYyqXGA9A9RTEBKKOBo38sB+CzDH7LryHtxwbinZvxQ=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 DM4PR10MB6791.namprd10.prod.outlook.com (2603:10b6:8:109::21) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.20.5924.16; Tue, 20 Dec 2022 21:08:39 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::7a47:7bf2:e578:dce8%5]) with mapi id 15.20.5924.016; Tue, 20 Dec 2022
 21:08:39 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "fengtao40@huawei.com"
 <fengtao40@huawei.com>, "yanan@huawei.com" <yanan@huawei.com>, Daniel Kiper
 <daniel.kiper@oracle.com>,
 "lichenca2005@gmail.com" <lichenca2005@gmail.com>
Subject: Re: Proposal v2: fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Topic: Proposal v2: fs/iso9660: Prevent skipping CE or ST at start of
 continuation area
Thread-Index: AQHZEU3YPKqlkCy9UEeXHbETagMpK653S9kA
Date: Tue, 20 Dec 2022 21:08:39 +0000
Message-ID: <66375520-FE03-4158-A034-2CBD0B3D1AFD@ORACLE.COM>
References: <19021389617225107434@scdbackup.webframe.org>
 <31992389627932343306@scdbackup.webframe.org>
In-Reply-To: <31992389627932343306@scdbackup.webframe.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.1)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|DM4PR10MB6791:EE_
x-ms-office365-filtering-correlation-id: bbf0e952-d72f-4c35-bd1d-08dae2ce5dcd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: Bbe23vkQK6MQ7WLG7c6lGuGM1mAlPMdsDY18B5oqBNe2H1GXSqdoy17IZxTwNFoYzXDd5lPLq7woRJTWJ2fQm4wc6Nql0zadpDZIEPDuvB1TXedXJOknMa9D6CufpFqNhuIItASCu9i29wAsAxv62it/zW9DvOTJMnFEo0Fzm+xjUGkGeiv98X3OA5gZk4TclA0jnZuAnxAG/V/DAitcfJa+4auQ93cUL296MEfCzlbBBGwoi39BKdpZygW89Pxcw7sBbTB4zPxHBXNj6YCEdNPb5HgHmtrczG0ztgGE0dpejifW9giwDAhkKkkqZgDLDIRnRmU3UXbS5Kwh1PoYhdwyWYfB+4rkLuasLAk5d2paDBBH/mOYqFtD6bF6ZFJ9ruQ9O/WQAGdAeklyxTy1oUZtNHFHO7QEbix/SDeLBXrlZ03WnngJ2EOfIlDaNP74eVlQ/GXqAEhzQu4G3cegNcPtLD3l9s0aIrZdXFlMKE8hoM8qzjZpMrj/A9DnYsqEAZJ5qrkFhJbVgsGd6hWTsmo4Qsn6NBLavUxc/mOetfqhXJceMjiKbIyGQqG9nmIXKLcMBZcKOD1gicOTt9OaOTFh1EnB5gbRtS7LfIXH/vSea+wB3C+82u/PVZ6mkBfI3EXYIplnxi7GOq1IcFCQUQkY6kIRQkpLhcNaSJO85yZQjepj5lfBoEFIR5Iob6sk0oh+Ts6KtbYfG+TTtir3ul3bNiLeC6QRbDG4G1YZmHw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(136003)(346002)(366004)(396003)(376002)(39860400002)(451199015)(8936002)(8676002)(4326008)(38100700002)(122000001)(83380400001)(44832011)(4001150100001)(5660300002)(2906002)(36756003)(41300700001)(33656002)(53546011)(38070700005)(71200400001)(6486002)(6506007)(478600001)(316002)(2616005)(66946007)(86362001)(6916009)(54906003)(91956017)(26005)(66476007)(66446008)(186003)(6512007)(66556008)(64756008)(76116006)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SkhHbktxSmZldHVHMDlyNFcwaU93QmNUYXZ3OGp5eldrQU9OVytmYnZZNkhD?=
 =?utf-8?B?Y3poTXozWGRjWlZJU3FmZ1hQL0RvMXY4d3RvWU4rWHZlYVprTlpFaVQ3UGRB?=
 =?utf-8?B?bFZZY3Q2MWw1SWhxY0xEOXJWN1kza2sxK2NZalc2RnNLVGZyU2hDSzFUOU9C?=
 =?utf-8?B?S1hCU3V2blowSHRNZXlpVTUvRTB4R3UzSWRrdmFiaUVyMHNqSm5Xck1PT3RJ?=
 =?utf-8?B?TUhzeVd2T1FvWW1JSElmRFE3c1ZvY3p2U29HVVNVcFVjRGN6eWM1RDJFT0NW?=
 =?utf-8?B?SUlicU1UNysrVHdqNGVoeFFiWmtjNnc4WjR0SWZZeW1JNUZkWURUOGlqTnQz?=
 =?utf-8?B?MGxFSTEyWDJqMWRtb0JaRFlvSGVBQVpCeUVzVU9KTHd5RXdtZHd4SE5QRHlj?=
 =?utf-8?B?dTVKeVlNNDdsZUJkNlZwTGsrYnVYN0xDSmNadmFuVUJybEMvZjNudHdQUERM?=
 =?utf-8?B?djEzay9XMG16QmQvUVZ6MTlleFNDSnQ0dFIvdFB5aXVmeDgxTzZsYlhYK2hr?=
 =?utf-8?B?Z0ZIcnQ2OEVrYmVQSklUWGxENW1oM1pVcVFwczdRSUZ0QlcrUEZ5cUsyS2lP?=
 =?utf-8?B?TWp2blJNMERhQURpMG8xamhSdHpNUmk0WmhDTEtTT256SGJWS2s0YzNaZzdX?=
 =?utf-8?B?eE9hUjZyWFdBZm5vSk42c1B0cW1iNzVrOTJuNkRtRk9nQVdsV1FNUWhnZ3Fv?=
 =?utf-8?B?MEYzdzdwVWtPWCtjVUFBZXZkU1BIc29oSENBRW5qckFRTnV3R2JGS2FtbXY0?=
 =?utf-8?B?NG1lZWs3VFN2K2QwNDRTOXVHclY4QmpmbEZMZnRrQW9MVE8yeFdWUGtWWWdy?=
 =?utf-8?B?Zml3TDNQT0hnU0V4dVY1ZXptRm8rYTFNMjVuUXBpY0dtL1VLUldkWk9NMlBp?=
 =?utf-8?B?R1hmaXRIZExQdldMYnYrSDVGYkFSQU9nNFdMOFQvcVI4N2VOZFFSV2ZyL3Bx?=
 =?utf-8?B?Sk9JcUdWWnVUSGxCUnE4ZEd3MWwxSENIRDJLQXpyS3NGRVpHVmNDSzdRTm93?=
 =?utf-8?B?YkY2MWlZMFZaT1J2YjMvZko5WCs5eXpadXdVVXZzdkMrd0ZhelBGb0UvSU5Y?=
 =?utf-8?B?U0d3K1V4bmRYTGEycVg3M2JRTzYvK2F4NlIyb2FmcU9va1B5MkhWTTBZMUlR?=
 =?utf-8?B?NzRXdnlRcE9LT0dGZmp5NGw5TlNpWU1lY3RJbXhvb2ZvWnphdWxNOGlPa0FJ?=
 =?utf-8?B?cW5hVmxNMjlpOVh4RVJIVDF4ek05c1UwR3FIVURxQi96QVR3MVRJVEVoUERu?=
 =?utf-8?B?R2VaVlVmZlRUa2FtYWxZT2h3cSt0akdlNEVEeGZLSFlBQU5IRnA1UjRlMVIz?=
 =?utf-8?B?QjJSTDN2YXRpWG53UlY1RndkUTV6WURKa1gyZmhpckxieXpiNlJaNzBuaUtm?=
 =?utf-8?B?ajR5SjdjZGhOWWprWmxzay9OK1crMW00RExHemZoRUpNY0hlblFhVE95cURN?=
 =?utf-8?B?M01pZXlJdURWOHVBVlFFQ29CR1pJTFRoSjdLQjhXWEQvWlFTWkhJZ0Y5bG5T?=
 =?utf-8?B?aFg0bzhDanUyNklEaitEY21CSXc0RzZ3Uks5VmNqTG1mYm9TeUhqb0JtU1NM?=
 =?utf-8?B?ZWVRaHV6TGJYaWYwSzhqTDVtS2RFSVpnOFFTeXkzNTdDejJKcGI1cHF4ZVBl?=
 =?utf-8?B?YXgwYkthOUhhUkVrUHJYdTFkbG9JaVJlRWZRRVNkbFJEZlltOVlwMFJaUkZk?=
 =?utf-8?B?OVppRDRmR3F4L0QybXpIdW1TWDVSRy83akdFcjRqN01XTkxIZysyVGJTSXps?=
 =?utf-8?B?cTV6eWsyYW40Rk5XU3hzaUxPVEVvUnRTU3lRY1pUdWYvOWRhWU9SRllnMFpk?=
 =?utf-8?B?c040N3BxUVJ0VE5FWS85MG4welM2TlcvZG9FK21RcWtNdDFqRHM4MnhNMHVw?=
 =?utf-8?B?WnVhT1dlMVVBeTk1aksrd09LZnhFZVBoVlJ5aE8zdDZCaXNDdWd4T05DZ05B?=
 =?utf-8?B?R044bDBoK2Y5MnNGYUIwUnAyc3ZOWXUvcEZGaUhwZVFrNTNJWVlIcW4yUVNK?=
 =?utf-8?B?SGh5V2FFOE9OQkMxTGtFTnRZNit0NWxaa3ByVm9IWEhxUDNERUdscXhrbjBW?=
 =?utf-8?B?ZDlVQ3JQclYvOWZUdGoyVkp1SUlNT3FodVRmMFNBL2RMVzdqWGFyNDNLQVp3?=
 =?utf-8?B?bGFoZ2kxOXFwdFBoT3loNEpwc3VSOFQySU1zYXFGdk8yVkl3MVJyZjcwc2k3?=
 =?utf-8?B?Z1E9PQ==?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F891AA883B5064995C6E463A8258202@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
MIME-Version: 1.0
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbf0e952-d72f-4c35-bd1d-08dae2ce5dcd
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2022 21:08:39.0938 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KDJXtLzB6f7R1Du3f5kvXh+OaKqkhmPTPyJ3YF0HLCGJ0XOChwM3K6wc7iy5dE9NE9PTFE5qsUYRrnWa1qxDJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6791
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-20_06,2022-12-20_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 mlxlogscore=999
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2212200174
X-Proofpoint-ORIG-GUID: l64hVLDKJfebHlxc76RQz8JUImN66r5h
X-Proofpoint-GUID: l64hVLDKJfebHlxc76RQz8JUImN66r5h
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0b-00069f02.pphosted.com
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
X-List-Received-Date: Tue, 20 Dec 2022 21:08:51 -0000

DQoNCj4gT24gRGVjIDE2LCAyMDIyLCBhdCA0OjU3IEFNLCBUaG9tYXMgU2NobWl0dCA8c2NkYmFj
a3VwQGdteC5uZXQ+IHdyb3RlOg0KPiANCj4gSGksDQo+IA0KPiBpIHJlYWxpemUgdGhhdCBteSBw
cmV2aW91cyBwcm9wb3NhbCBvcGVucyBhIHBvc3NpYmlsaXR5IGZvciByZWdyZXNzaW9uIHdpdGgN
Cj4gYSB2ZXJ5IGJhZCBJU08gaW1hZ2UuDQo+IFRoZSBkYW5nZXIgaXMgaW4gYW4gZW5kbGVzcyBs
b29wIGJ5IGEgQ0UgZW50cnkgd2hpY2ggcG9pbnRzIHRvIGl0c2VsZi4NCj4gVGhlIGJ1ZyB3aGlj
aCBpIHdhbnQgdG8gc2VlIGZpeGVkIGN1cnJlbnRseSBwcmV2ZW50cyB0aGlzIHNwZWNpYWwgcGl0
ZmFsbC4NCj4gDQo+IChPdGhlciBlbmRsZXNzIGxvb3BzIGJ5IENFIGFyZSBwb3NzaWJsZSBhbmQg
bm90IHByZXZlbnRlZC4gSXQncyBtdWNoIGxpa2UNCj4gd2l0aCBzeW1ib2xpYyBsaW5rIGxvb3Bz
LiBJbiB0aGUgZW5kIG9ubHkgYSBoYXJkIGxpbWl0IG9uIHRoZSBudW1iZXIgb2YNCj4gQ0UgaG9w
cyB3b3VsZCBoZWxwLikNCj4gDQo+IFNvIGkgbm93IHByb3Bvc2Ugd2l0aCB0aGUgc2FtZSBza2V0
Y2ggb2YgYSBjb21taXQgbWVzc2FnZSwgdGhpcyBjaGFuZ2UNCj4gKGNvbXBpbGVzIGJ1dCB3YXMg
YnV0IG5vdCB0ZXN0ZWQpOg0KPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0NCj4gDQo+IGZzL2lzbzk2NjA6IFBy
ZXZlbnQgc2tpcHBpbmcgQ0Ugb3IgU1QgYXQgc3RhcnQgb2YgY29udGludWF0aW9uIGFyZWENCj4g
DQo+IElmIHByb2Nlc3Npbmcgb2YgYSBTVVNQIENFIGVudHJ5IGxlYWRzIHRvIGEgY29udGludWF0
aW9uIGFyZWEgd2hpY2ggYmVnaW5zDQo+IGJ5IGVudHJ5IENFIG9yIFNULCB0aGVuIHRoZXNlIGVu
dHJpZXMgd2VyZSBza2lwcGVkIHdpdGhvdXQgaW50ZXJwcmV0YXRpb24uDQo+IEluIGNhc2Ugb2Yg
Q0UgdGhpcyB3b3VsZCBsZWFkIHRvIHByZW1hdHVyZSBlbmQgb2YgcHJvY2Vzc2luZyB0aGUgU1VT
UCBlbnRyaWVzDQo+IG9mIHRoZSBmaWxlLg0KPiBJbiBjYXNlIG9mIFNUIHRoaXMgY291bGQgY2F1
c2UgZm9sbG93aW5nIG5vbi1TVVNQIGJ5dGVzIHRvIGJlIGludGVycHJldGVkDQo+IGFzIFNVU1Ag
ZW50cmllcy4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IFRob21hcyBTY2htaXR0IDxzY2RiYWNrdXBA
Z214Lm5ldD4NCj4gDQo+IC0tLSBncnViLWNvcmUvZnMvaXNvOTY2MC5jLmxpZG9uZ19jaGVuX3Bh
dGNoXzIJMjAyMi0xMi0xNSAxMTo0Njo1MC42NTQyOTU5MjQgKzAxMDANCj4gKysrIGdydWItY29y
ZS9mcy9pc285NjYwLmMubGlkb25nX2NoZW5fcGF0Y2hfMl9jZV9maXhfdjIJMjAyMi0xMi0xNiAx
Mzo1NDo1NS42NTQ2NTExNzMgKzAxMDANCj4gQEAgLTMzNiw2ICszMzYsMjEgQEAgZ3J1Yl9pc285
NjYwX3N1c3BfaXRlcmF0ZSAoZ3J1Yl9mc2hlbHBfbg0KPiAJICAgIH0NCj4gDQo+IAkgIGVudHJ5
ID0gKHN0cnVjdCBncnViX2lzbzk2NjBfc3VzcF9lbnRyeSAqKSBzdWE7DQo+ICsNCj4gKwkgIC8q
IFRoZSBob29rIGZ1bmN0aW9uIHdpbGwgbm90IHByb2Nlc3MgQ0Ugb3IgU1QuDQo+ICsJICAgICBB
ZHZhbmNpbmcgdG8gdGhlIG5leHQgZW50cnkgd291bGQgc2tpcCB0aGVtLiAqLw0KPiArCSAgaWYg
KGdydWJfc3RybmNtcCAoKGNoYXIgKikgZW50cnktPnNpZywgIkNFIiwgMikgPT0gMCkNCj4gKwkg
ICAgew0KPiArCSAgICAgIGNlID0gKHN0cnVjdCBncnViX2lzbzk2NjBfc3VzcF9jZSAqKSBlbnRy
eTsNCj4gKwkgICAgICBpZiAoY2VfYmxvY2sNCj4gKwkJICAhPSBncnViX2xlX3RvX2NwdTMyIChj
ZS0+YmxrKSA8PCBHUlVCX0lTTzk2NjBfTE9HMl9CTEtTWg0KPiArCQkgIHx8IG9mZiAhPSBncnVi
X2xlX3RvX2NwdTMyIChjZS0+b2ZmKSkNCj4gKwkJY29udGludWU7DQo+ICsJICAgICAgLyogRW5k
aW5nIHVwIGhlcmUgaW5kaWNhdGVzIGFuIGVuZGxlc3MgbG9vcCBieSBzZWxmIHJlZmVyZW5jZS4N
Cj4gKwkgICAgICAgICBTbyBza2lwIHRoaXMgYmFkIENFIGFzIHdhcyBkb25lIGJlZm9yZSBkZWNl
bWJlciAyMDIyLiAqLw0KPiArCSAgICB9DQo+ICsJICBpZiAoZ3J1Yl9zdHJuY21wICgoY2hhciAq
KSBlbnRyeS0+c2lnLCAiU1QiLCAyKSA9PSAwKQ0KPiArCSAgICBicmVhazsNCj4gCX0NCj4gDQo+
ICAgICAgIGlmIChob29rIChlbnRyeSwgaG9va19hcmcpKQ0KPiDigJTigJTigJTigJTigJTigJTi
gJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJTi
gJTigJTigJTigJTigJTigJTigJTigJTigJTigJTigJQNClRoYW5rIHlvdSBmb3IgcHJvdmlkaW5n
IHRoZSBkaWZmISBJIHdpbGwgY3JlYXRlIGEgbmV3IHBhdGNoIGZvciB0aGUgY2hhbmdlcy4NCg0K
VGhhbmtzLA0KTGlkb25nIA0KPiANCj4gDQo+IEhhdmUgYSBuaWNlIGRheSA6KQ0KPiANCj4gVGhv
bWFzDQo+IA0KDQo=

