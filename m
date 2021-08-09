Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mD3Kt-0005Y9-3V
	for mharc-grub-devel@gnu.org; Mon, 09 Aug 2021 07:20:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33498)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mD3Kq-0005Wd-Tl
 for grub-devel@gnu.org; Mon, 09 Aug 2021 07:20:49 -0400
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32]:26898)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1mD3Ko-00046O-26
 for grub-devel@gnu.org; Mon, 09 Aug 2021 07:20:48 -0400
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 179BCsaC027157; Mon, 9 Aug 2021 11:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2021-07-09;
 bh=Kc9Z9obcuhugwQtMbR8bpphXgTau3iKoWAJI0ZH8t8s=;
 b=Twngu+u19iBe8fOeJlMJ6xonTN05BYPn+ujKH98F9pbQjddkwzr743TYjFccdnBk0h3B
 shHaELHMErEr5uMWtcuDXW3ROGaDHnjFkTpeJHcdO/uuUnS3bHY5IRAZzgQaCAhthOms
 3kJSSWmMOkrxpThmS9WjqHVoi3GjJlz/hSpKYvlfRlLor5l6+5cwAeIE1xvYgNxBqd+O
 9E59hB7TNkZj2x9BTu8nbEfQ1RX/m5HKTsNb8PvpCNt211ZFz89Lcd55ufEHCWhZBnnu
 ZAJ2ggTcRT/NLIQS6z322650uleoXuggrv5MIUVlkxt5hNg0zgnRYBs0B62Cd/sOjR9n NA== 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : content-type : in-reply-to :
 mime-version; s=corp-2020-01-29;
 bh=Kc9Z9obcuhugwQtMbR8bpphXgTau3iKoWAJI0ZH8t8s=;
 b=i1I8Mtz3wii/uFfH2DPv4R2wAQxQb40oJRtY8ESAgF1MSYxzTw1/kFfc1jaPuboL8o3C
 Z+iG83QfdZdfnVT1j+krxhbqzrbphTB7cT2JKIS1SUQvYoi7Gj/mZh/xgqKRFxBpaI09
 4leR8yC3CqFz6BGESgqi18QZKMj97lLDuGlhTTKoxRrz6MCogNluyzTSyn3QfPhXDzh6
 XYP1oDDKfaYvgLUGjeIhrn/gbHgvQq8jo+CEiVs8D9ccMFbjqPtHcWWCAK+VNatQ5s2i
 T240GILeR7rLZqh1Re0/eyh6qpKZYFIdyUTC45QZlUmZLCCYuLUMX35b1//cGEKhrHSL ug== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by mx0b-00069f02.pphosted.com with ESMTP id 3aaqmus18p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Aug 2021 11:20:41 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 179BA2ES050561;
 Mon, 9 Aug 2021 11:20:40 GMT
Received: from nam11-co1-obe.outbound.protection.outlook.com
 (mail-co1nam11lp2173.outbound.protection.outlook.com [104.47.56.173])
 by userp3020.oracle.com with ESMTP id 3aa3xr4vwj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 09 Aug 2021 11:20:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cyStonAn5aiSijmIc946bU1DK7zW9RAyx3OIlc22vVcVTPPiUnwa+E0rOvZcXaJ/WUGsq5iHQhZqKOuPxbdONSNSWH1+GbSdJ8DcysWN9aZFi3kKcs3E/UaPa094qFoHWgoolXhOpA8DsfMhzEkFmhiC9oCmaNI1DeBl/dxASmbZ19Ua0XKwaa561I0f0eCaXrVPwnkVGBZu6RrKiK803pJh6EGVdHRNSDluUGPcEQ4Qx6TmAAtIAD5mx6DyaoxAcv1SXJmixvFuBH+afJyY6sylsF9Z8noCzak0zTNWJ1spGVHyyGQAtj5HhySMQt4ZvF9k9gOHIkphoXQrH3/uvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kc9Z9obcuhugwQtMbR8bpphXgTau3iKoWAJI0ZH8t8s=;
 b=DXX8oFlGfwSDEamVUKSvAKvxi5we59K0ZOMBTOdMkzy/tyhCyE2n94gu4gStnPSxZguL3Zh9ABtI4BPm/6Ugv0Mj8GWn48bFeJxlGhsnhJQBtKSX8krPbG3t9YJkgYzhb1TQ+wh/eXQm0fLU3hLGUJnkSvc4ahfbpmeinjLgC2lqXOyye1nGr/Du9Kb9cNZlswjRLCBQ9CHw7et6ru8JKfkw8EJ7u0XfUcDTrO+Yq7BvRpbGcjmb8Pufm2RJ6fZApPwwq/Ybp7nFBAhuYmBHNotQhJ9AsUJRjAMohCyV+gRpeDM/88xyE5fXYURpDyoxhLC0hN6e4DqKAR5ABlLqXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kc9Z9obcuhugwQtMbR8bpphXgTau3iKoWAJI0ZH8t8s=;
 b=r/KvHQbzfzClzkTK/Y24svxSZ5tbtAGgIyq2uet1ePDXp4cMA4zbCTRSl6wzuTzxWS1WUq2pAM+ZKLU3vsr4Zfr3hqcm9P5mSt8PsHZ/n1SphJuu3XX5qFsiQdHib9Pd8riflS1DO7MJHPPXuaPqWmomu/JVlthhvRk1KVP4qMA=
Authentication-Results: suse.cz; dkim=none (message not signed)
 header.d=none;suse.cz; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN6PR10MB1233.namprd10.prod.outlook.com
 (2603:10b6:405:f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4394.15; Mon, 9 Aug
 2021 11:20:37 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::50f1:baca:b51e:a240%7]) with mapi id 15.20.4373.026; Mon, 9 Aug 2021
 11:20:37 +0000
Date: Mon, 9 Aug 2021 13:20:29 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Petr Vorel <pvorel@suse.cz>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] bootstrap: Require patch
Message-ID: <20210809112029.i7x6l65mni5zdst6@tomti.i.net-space.pl>
References: <20210806064508.4489-1-pvorel@suse.cz>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210806064508.4489-1-pvorel@suse.cz>
User-Agent: NeoMutt/20170113 (1.7.2)
X-ClientProxiedBy: AS8PR05CA0028.eurprd05.prod.outlook.com
 (2603:10a6:20b:311::33) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AS8PR05CA0028.eurprd05.prod.outlook.com (2603:10a6:20b:311::33) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.4394.15 via Frontend
 Transport; Mon, 9 Aug 2021 11:20:36 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 62c09f74-5f96-4fe1-fb1f-08d95b27b65d
X-MS-TrafficTypeDiagnostic: BN6PR10MB1233:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN6PR10MB123308E59F3750C512FC0845E3F69@BN6PR10MB1233.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:345;
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: 7gY/S+YDHyGLNTWp93R4T0/f+afk326Bs5Bf6N9OoPQl3OidfOLimVnKA+Gh5AslS9wJEQ37m95tZYsttp5YDCL9yMvROBWNQPI7gjPBeuPoIGp6PkUdvaT+tB3Cr4Q4hxNQyWGh9E5kxhXWDfiQMj5DZX7seB1b7MbZZoM+1thiC2hdjL6uQqGCblz0LDv3vsUwsTAvmqiVr4hag/FhUR+dE0bsWTlG8oGqjW6Gh/TkcQx05zcxt5WdeAAcqy71U+0oYCR54ZM/tTZn7IdDCyG2xqHdgnlr7AhuL6A9Rq2Qthq6LklkjMcoANvqepsUWcAJ5UkjW2OItw1TqdLiTJa6uJzGzwCfHzm2VEfUBL0SZ+aQyC7j0mnDJq++ihYRoN3ZgHnmR7CQKrm39dKpZMRH1tzm60v38TqqpmjqvoTaBw78Yj42UsYFWR+YFN3sfeMxm4RPJmDzZBPqJW7dzz8st2Ms2BR2E8Y6srNOdZiylTprb6KjwF5trOjDVwa+t61c4KcRdUjmyUGPZYWXi289ihwM8pZ7f9BETQyQkBYZtckeFWFQXhRT60uaDh/gP0vldmPWAcdj1vqt2uzYFpzdX1EkDjFf2IQL1rZdGVGnspbYBFNFPhOrOKtjGgVfQe7MpilpwC4t2tTihs4ix0V9D5BMcu46pXYqeTTCPw1igqMPO+0pAFrCmLvWlTRpZgtr05dWjFNNBbCFf3xARw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(366004)(396003)(136003)(346002)(376002)(39860400002)(6666004)(38350700002)(38100700002)(6916009)(316002)(478600001)(52116002)(6506007)(7696005)(8936002)(5660300002)(956004)(558084003)(8676002)(186003)(55016002)(9686003)(44832011)(4326008)(2906002)(26005)(86362001)(66946007)(66476007)(83380400001)(1076003)(66556008);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?d7ItIslqUZIprDAOPErLvGoO12eApIEoDfZbMQjF6EH+yigGTG7kQnsh1b4c?=
 =?us-ascii?Q?ACKIdEkSbeqDy+GzVe5eVoq54aORBJ68r6yCZh2ju2UXL+g4D5DyXIQSPsx/?=
 =?us-ascii?Q?3YLH/6IBjz8yAxayhQyTCnoZQ1cRy3UlPd5pOVr+1pfEmcRcNfrRhBTARVf1?=
 =?us-ascii?Q?+v5KLfpJspAwUjvxY1dgqUfW0hcdFi0Nyc7VVenhq4yd1eohG2yeYu0fNvCw?=
 =?us-ascii?Q?JH7oQcc/yG/jq+iIg1pJjrkJwRt/BpA2vhHXh/uMOhfFq+xZMEWPy3mKmKgZ?=
 =?us-ascii?Q?zUacyWlZrFfvnTgSte9WO8v2pqz8bhJQW4lOPQz+SCNYg0/5udEmLqGVPEMx?=
 =?us-ascii?Q?wwuJAiisEeubFzI7TQQY8t/J7EDmPv0F2InceEQdmxveCdQIPLn+AnK6d3kS?=
 =?us-ascii?Q?Cc8isl0Bk7eCQ66nPiOV2Tb19fUTgHmun0QvANBJPyEm2KnqI95pJHX5Fm22?=
 =?us-ascii?Q?wNcymRhCrGQGVkKNvbtAdyhwjnG0yr3UecE4mY1zlKCxsb7zQRbwPFbYKN4d?=
 =?us-ascii?Q?Af4Mu1mue3dJeHO8McXUbn/7a3rfcbRilgX9E3PDHZvW4d+TDSOZTvC3gFjP?=
 =?us-ascii?Q?iZH44Wg+IXcV8FgdPeKQ2v0fk3QROZZBnugrhwS/0Sd8V1iCP/wa0XUgz1+s?=
 =?us-ascii?Q?XqmG7BJSOQyL3YjpL25+DXmt1HNrgGhXqz9REKcshEPtumRpQqPyVHcUtzl9?=
 =?us-ascii?Q?XwOq56VPQVtxwj6QlwZUAAm5SzcbVSQYfDo9DIalmyOqHtoBqx7ysjv3yGMF?=
 =?us-ascii?Q?p7S3C6hfO+0i7tTHaet19LTYRdFScvS5Rg0aVwdNpg4NxsOXRvp+Ohhotu3A?=
 =?us-ascii?Q?DtuXVbnOknl8+Lw5RQPH1QJdiYMV4lw5lHYD2CIFh0PE589Ucynqpf5qib9N?=
 =?us-ascii?Q?/4/6oedwG/yQlxnBkghHhsd3wAW8LT9B+WPVQYOy5NPjjhwQf236C6+kBG5m?=
 =?us-ascii?Q?bhRNkLeCftOtKfYhICNmiGLTmiQhOslpKk2pQ7untrK5yJvxsr9IpXHbctj8?=
 =?us-ascii?Q?XAegcdf47Ch2juKID4nqU5bqPUEJSfkF8p7ligmCAIgvoiNWzAifpgMUyeSc?=
 =?us-ascii?Q?Lhom78OSM2r+yQNnpEss+8h9xdJ7ERUHLEjma/YK+NhFG1lwgUlKtaXO/e0b?=
 =?us-ascii?Q?T/1+zgyZRSOaXIDy9gKkwhV9L6skgqcb4CjsoDnQysFuCRNodhFHx0glmlT/?=
 =?us-ascii?Q?1mXg8nSvxwa7Jz4jWUSFUVALI19YJF2f0wdVCrPUqCSosuR7cxrbjbdEIlMZ?=
 =?us-ascii?Q?0b7eMlyiqvwL7884KSeS8tKF/U6mzrXOT1pyOJB5acCvSBlXXUrtxHbAoVHn?=
 =?us-ascii?Q?Cd1n6Ug3bxXblcw14QssIgWJ?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62c09f74-5f96-4fe1-fb1f-08d95b27b65d
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Aug 2021 11:20:37.2059 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R5Dlskx7mJbjX/JBRwuhoIZw572pppQOPikMK0LiGPcY7wdebTbVH9R3qpqE15fbj/bYw4Izy9vYUfvm7IeJZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR10MB1233
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=10070
 signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 mlxscore=0
 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2107140000 definitions=main-2108090087
X-Proofpoint-GUID: bNzn-cAnaf3DkdlAyDJo491NmqBixMUJ
X-Proofpoint-ORIG-GUID: bNzn-cAnaf3DkdlAyDJo491NmqBixMUJ
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=daniel.kiper@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_BL=0.01,
 RCVD_IN_MSPIKE_L3=0.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 09 Aug 2021 11:20:49 -0000

On Fri, Aug 06, 2021 at 08:45:07AM +0200, Petr Vorel wrote:
> bootstrap.conf uses patch, let's require it.
>
> Better than multiple messages:
> ./bootstrap.conf: line 84: patch: command not found
>
> Signed-off-by: Petr Vorel <pvorel@suse.cz>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

