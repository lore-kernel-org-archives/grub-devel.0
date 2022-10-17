Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okRF7-0000Q8-7m
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2022 10:37:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44058)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1okRF5-0000Q0-99
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:37:23 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:48458)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1okRF2-00067F-Lo
 for grub-devel@gnu.org; Mon, 17 Oct 2022 10:37:22 -0400
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 29HEDq3P004791
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=UMVkcwu8aJHBOR8YRrfTXw7vrBbshtZdflPsgAT+S20=;
 b=op4TPh2fAfAvsCU3HZ2TrNme/U8HUljWq+5t45e4FZlVy/A5LPEGIDn4xDBWzjTWzmpS
 gCHwVZNTDWMPd0RXaKcmcI+rBxdQXzJ/38PntpQKNmVTiZ3FW2Xb1LHXD5Brc7c1CK0B
 TBeqqOOWlOW9ZZExrL16eRd9AFF9tLdbubIFTDgNReXIJxv125TgZQTAI3nhUV9bVTS8
 Dmkhf2+aiskhmSBMBjg2WJCv4QenQQ3PXby0HyXHmeJRSi+W/98JsxDmClXJqBWPC2oN
 Ussz78UnT9NkI212sMr1HkKrPbhbO4GMl6EnUWIruBg4qhA+E3f99A4aFevt6IaG8Dp+ iw== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3k7mtyuv7k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:37:15 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 29HCXQnO029767
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:37:14 GMT
Received: from nam10-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam10lp2106.outbound.protection.outlook.com [104.47.55.106])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3k8hu4xv5j-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Mon, 17 Oct 2022 14:37:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=PVCG3k3Eyynl0WRUACLPwFWtG3/Tj0qw5CZP7IPOgMS40ioIMtxJoMbxscLyN0uRQWNUHiu53Du5Jn94tCnjP9jfGzrA2C7sFCzIxEjO0IYWcre+JmFG4WZJyoHNuIpJq6gkatUu19+4JdYMUZ78+9bJpN5nNNQlnXWwc0c+fuX5Bkko7LB93JsPyGkeejwM2wsdChATE1NJvToUmGv5lKMBE5u21u++YRI/IaSl4eYUrZncjRu66FEVhmr+3ZIRB8YjvLv6s9ePrppOxQmP6u4epeVDwdGsBeYwUfE5sQuH4BpOHrJh2pOsbkLMliEWd5mjO1q4ssb3y+3SECn//Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UMVkcwu8aJHBOR8YRrfTXw7vrBbshtZdflPsgAT+S20=;
 b=VJqdC7pzucxH7AZ83i+1Z/U7vXBGKS7rBbE7khFyMYEy13lP/A6EnuaRMZlTg5qYT4BPcd1KndTKoK/jluULCwE+QETrxol4poJZdMKxlHCqXZF6Dqw3DpOEdpEicqrRQ50+SpxP4D9ihLOvDDt8UiRMC7+yLyp/rr5HAgIF2PxthEMrSBsmkjWqXBfc+gqF5BqUKHEAtSO0KMjP9YbTiF4nPoa+zSmzLKbnczTd9nXdeNtTO85sPku0ApufRDFboiiGXz+9+V7jL4mx3qpq5Qz6foyexM9AZ+vl1WNMFc+SjiTKoz5W1vy47mh/DrSY5LZJHDwoHFyGi9f8IiKfBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UMVkcwu8aJHBOR8YRrfTXw7vrBbshtZdflPsgAT+S20=;
 b=hnN/fEtvWEt3vic2NqWb9j/NXZ69VGcl5+B5QIkhP+yMDd+9PfFGTXbEdQeoVnJyQqX9y4sjQ6ZsZ1JX4rgAmkj35P4JIammbE3z8V2dShsmjZwcA657i/fk2ZAQNxXKgSsZfuM0+9cyaJEnWVRD1QX9KtH+EI67TCZNNcuEBnM=
Received: from BY5PR10MB3793.namprd10.prod.outlook.com (2603:10b6:a03:1f6::14)
 by DM6PR10MB4202.namprd10.prod.outlook.com (2603:10b6:5:222::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.5723.30; Mon, 17 Oct
 2022 14:37:12 +0000
Received: from BY5PR10MB3793.namprd10.prod.outlook.com
 ([fe80::34df:ea3:52e7:e171]) by BY5PR10MB3793.namprd10.prod.outlook.com
 ([fe80::34df:ea3:52e7:e171%4]) with mapi id 15.20.5723.033; Mon, 17 Oct 2022
 14:37:12 +0000
Message-ID: <0b32df2f-0b3d-4d61-27ea-2b3803220846@oracle.com>
Date: Mon, 17 Oct 2022 10:37:08 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.1
Subject: Re: [PATCH 0/2] Fixes for CIDs 86750 and 396931
Content-Language: en-US
To: Jagannathan Raman <jag.raman@oracle.com>, grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, darren.kenny@oracle.com, alec.r.brown@oracle.com
References: <cover.1666015159.git.jag.raman@oracle.com>
From: Ross Philipson <ross.philipson@oracle.com>
In-Reply-To: <cover.1666015159.git.jag.raman@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR14CA0017.namprd14.prod.outlook.com
 (2603:10b6:208:23e::22) To BY5PR10MB3793.namprd10.prod.outlook.com
 (2603:10b6:a03:1f6::14)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY5PR10MB3793:EE_|DM6PR10MB4202:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bb37a58-6208-4dbe-dc16-08dab04d1402
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: N+ljoIiez8zDZaxT/46/oDfd0BLKl9O2QX9IlsXvbTGCSswahLcCw6Kl4sZdFB6FbLeaQ33IUAUSxPGJzeEuNORam/L1bqO9KzoXkvniiSp793YN9aT40sF/mJfiO1K/Q/dRLeaqJpU54UinQ4kz2cbQzhUjVBkyYqLQp40HvBki3nf29NiFPlRdevrwgjn9PcCtLx8Yp6QMVFdk7zUFcK8kXE5REdsdS9M0V0XdjboGv3z7fmneTlydnrbeeoguzD9RKgkbMLKFg6m8+ajbSEzO+DZkIqZ3VTD9UZcaFWyAtXScpV7IiIWx6+/Rk9WCHYyc7oJwDSw5YKZ0vKWLWGaZsG7VdyJ//2PxsiBTU1wkEeXMLlzqnBqv+eVg3NHzN/GXaS/bY4YcT4DfDonaHWLawpr/rdoJVltqBCwQYN1+f4khTt3/GOkNMQU0pFY+z+8RixkrF49enliyfCkL3sVqOJjgZDWapANgEH3w4tgTZjZhpmQc8W+bB+N5VxGI0Mkb9yrVb4uT7q5s3D+d0XNJphkgK0LX/kXx8KejznqRru7oQ8nbt+IvTPc18gwACoaDH73Wr0zrF8FiNZTDYhuNAYAXLHl32pD90bqmgdB34g37BsMLzS99buucTfXUo9uA5sV2jo0M2UFary9WCiL9c7U2AxyfJTOg9xgVm/gX6wh/ZT2dnStcm556lWCKH9SnWjkMoVJjskxYLBdN6qu9XZW+LQe6n+INcm3AW5VF5wLhw7KOXx1YtiLqtJr++CyLrXz1uc9kti/stDo3DwbMGqdVHNLUSIk+Kb1pE5g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR10MB3793.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230022)(136003)(39860400002)(376002)(366004)(346002)(396003)(451199015)(41300700001)(38100700002)(31696002)(4326008)(44832011)(5660300002)(8936002)(31686004)(4744005)(316002)(36756003)(478600001)(6486002)(66556008)(66946007)(66476007)(6506007)(107886003)(53546011)(6512007)(2616005)(6666004)(186003)(86362001)(8676002)(2906002)(83380400001)(45980500001)(43740500002);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OG1UMkx2NlFzYWJZcUxPM2svVzZoYXBwYnZ3QnhoR2dKMHVtb0t6ZFJ2Mjdy?=
 =?utf-8?B?OVU1Q2U2RVFBbHVKM1V3ZTNDbGo0ZXU4eWRKQ2RidVJzOCtvSkZCbjNpcDF5?=
 =?utf-8?B?bGE5NndJU0J2b0NqTXBsbkdkNU5FNEg5MkYwdCtNRk9jZHE0cjhCVVN2MXNO?=
 =?utf-8?B?SkZlRkdtalo2Q1BveDNkYnMybXBkYnMvY3FsWGpIaDZaSnB5ZTkrck8zSk5q?=
 =?utf-8?B?SzA2bEZ1NER1ZkhGTjVUS3dKWmlKVnFkeisvMHBJQ3Y2d3p4U1I3c3U1cXRa?=
 =?utf-8?B?NWh0WHNYUE5qS1loV3BabDdHZk5zclRML3VyMDg3c1NIai9RRWRabWUva2F4?=
 =?utf-8?B?Zmw4MENkSE8zR1lWbWNqNFV0Rlo1U200WEN3NzVRWWZUNTNjckkxS2VYbE5B?=
 =?utf-8?B?N1pTOGxTeE52b0lpR1BlVEl3TGpxbUNvallFazBUbitnTWJVOThwdXZoOXVx?=
 =?utf-8?B?VW1kZlQwL0EreWwvRW9RYjBwemZzK2p6M3VzdCsrVllaT09WdE0rN3ZoeEJz?=
 =?utf-8?B?aWhNaWZTSEQvbUFSelh2c0I0Z0JDZ2lQaGZQdUFXY3JuOGhiZFh5eG9XS0FM?=
 =?utf-8?B?RzZFVGhrSkd5RC8wVXBxWmpweUNXNWVpUDdHTUd0emp3R2svWGpOUTFkRFd3?=
 =?utf-8?B?NXUwdGxJM2V0b0NOZnpkaHc5MHQ5Z0VVYzc0anR0WlNtYUl0aGl0V2JPRVNO?=
 =?utf-8?B?aDdxdVVBaFhHaXR1ZFlWV1dDVjBoTDcrSzBiV0psQXllLytQMXBGRFhKQnJO?=
 =?utf-8?B?TVNyRE1EWXdGakh2ejdqR3pqbHVZdjNrZ0pieDNIQnV4VDRvRkZTbVlKTml5?=
 =?utf-8?B?Mis4YlpVSU1ndnUvcDNYMWlxbnJYN2pDSkpnWkZzckpmR3ZUeXM3LzhTdXAx?=
 =?utf-8?B?YmFXbUpNKy9oTTNINEZMbkhKOStMaE9pZHNobnF3Tzd1WTE4dEhyeUg0WWZh?=
 =?utf-8?B?bC8zNzZycFJMV1BXNXUrYjBaM0xCMm9OSEgrYXFBSDN3MnBSZ3QvaXgveTdS?=
 =?utf-8?B?U3VDQTlic3BZekVqVVpCcTV4Q0N5YXJtY2piVEFQOHB3MGFvOUVXQmhVS3hv?=
 =?utf-8?B?SER2ZHV2ZExyYzdZTzJqSWtJUVZMekdZRXZUSFVDMnE3a3J0NThyWk94SGha?=
 =?utf-8?B?eVh5SVAwME96dDFITTA1NWVVZzVZR1gxYlFoOGRSZ1B1V2tFYkhKd0hRVVdM?=
 =?utf-8?B?QWVBTW9xSUptZGN3R3QvRGtrc21QOEVRTnZocG5RZ1ZUTjQ0OWtINEpXMzU4?=
 =?utf-8?B?eXdIME1CUE9wTzFqdVU5UGZ4YXlBS2p5Lzl3QVYrK2ltS3lGR3JkTEZNRlll?=
 =?utf-8?B?aVlxSW85azh4MUlpTFNVNzZNL3pQYjFMcng0MisyVnJhSjArdHp4bjdGL3kr?=
 =?utf-8?B?anJFcE5nVW5OaXNTQm4wTEJnd2tJZjhhSDM3bkU3aWR1cjZCWk1xYlRwUW9F?=
 =?utf-8?B?bzhlZHkrbWFJSkJZTGR0akNMaW5pYzFoQm9kbUJNTm1BM3I5WnY4VXpRbFp2?=
 =?utf-8?B?c1BEc093UVg4azRMUWVBZEZEaktpNVdVL0dFMjhPY00zWFlzUmJSY0k0QkxR?=
 =?utf-8?B?RlVVL2FEcnAzWU5MbCtjTzhUYWpWQk84NlYvQXc4NHdsbUtISWFOMGFsbndu?=
 =?utf-8?B?NkRrQmw4b1NzNzRBSlhwYjZucnR1bUhvU0pQcmFKOFByTWQydDV0OWNOU2li?=
 =?utf-8?B?dFZ3akdsdDEwckJ5akJkNzRhSEtzZGJKUXhBZ1VYcXJVQmh3Qzdmb2E0ZzhM?=
 =?utf-8?B?Y0VOY1RJZGJrK3BPSjVKdEJhYWVDTHdrc09KVDdQaVRxWjJ2eEQrM0RGWk1z?=
 =?utf-8?B?dXZJbW5yRUk2eTl0Nlg2M0hLM0V6cHRlbnNUV2ZRS3YyMmo0Z2JEdlhzd3F4?=
 =?utf-8?B?MjZ2ck11ZkdTWFM5amhBMlBNdWs0K0QrejkzYzh4NU1uWTVEQU03c2RML3lN?=
 =?utf-8?B?WmVlZzJlK1RDVXpkaDVQZUhSVFYzcUZqQkszNWJiSXJ2OWdZTlpwaEFhYW12?=
 =?utf-8?B?UGJvQ2tETmpGa2IyUVVCVXNTWGRzT3gzZ3RqTlRobnlCbUtZMU1KT0ZvcEdn?=
 =?utf-8?B?U243V0NJQzNUUVVkbm8vZlVmWDVjaGIrQVdrY05XYSt2eU5SRFQ5OThneWx1?=
 =?utf-8?B?TjNaU0JCRUk3NkxGK2FFMVh0U05xR3VJVjFlSm5tWjJJWHZCRUkxYnlZZ2kw?=
 =?utf-8?Q?qalAInR7BSkmiQUSw1dsK1U=3D?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bb37a58-6208-4dbe-dc16-08dab04d1402
X-MS-Exchange-CrossTenant-AuthSource: BY5PR10MB3793.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Oct 2022 14:37:12.3860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rLxZg4km7q27sZHZIEKfAsH5PEIoSAXqKYPhZXPJLmfOFbi5cwZj9VumTbTCkNQpA/+67Sa49mQvXp9VXXUV61MAChjyKSVAt7LuBH75/P8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4202
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-10-17_11,2022-10-17_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999
 malwarescore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2209130000 definitions=main-2210170084
X-Proofpoint-ORIG-GUID: 6bdae5OFS4bvLrgkdHQ7LgZvDjgbURZz
X-Proofpoint-GUID: 6bdae5OFS4bvLrgkdHQ7LgZvDjgbURZz
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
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
X-List-Received-Date: Mon, 17 Oct 2022 14:37:23 -0000

On 10/17/22 10:04, Jagannathan Raman wrote:
> Hi,
> 
> This series provides fixes for CIDs 86750 and 396931.
> 
> Kindly share your feedback.
> 
> Thank you very much!

These LGTM

Reviewed-by: Ross Philipson <ross.philipson@oracle.com>

> --
> Jag
> 
> Jagannathan Raman (2):
>    zfs: dnode_get_path(): update dangling dn_new pointer
>    kern/buffer: grub_buffer_free: handle NULL input pointer
> 
>   grub-core/fs/zfs/zfs.c  | 6 ++++++
>   grub-core/kern/buffer.c | 7 +++++--
>   2 files changed, 11 insertions(+), 2 deletions(-)
> 


