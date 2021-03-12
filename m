Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lKnz0-0005sG-AI
	for mharc-grub-devel@gnu.org; Fri, 12 Mar 2021 15:02:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45074)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lKnyy-0005lB-8G
 for grub-devel@gnu.org; Fri, 12 Mar 2021 15:02:00 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40650)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1lKnyu-0001rq-TL
 for grub-devel@gnu.org; Fri, 12 Mar 2021 15:01:59 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 12CJxQNw168784
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 20:01:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to :
 subject : message-id : content-type : mime-version; s=corp-2020-01-29;
 bh=YbTCnNSr7+kEHabnsMo0Q/5FCxBDVBpapQcWEL4TJvg=;
 b=Lae8xqoEudwsI1471dszHZV0rYf+Tt8TRBF4DL/Y9eUo8p6UQHmTdQ5hjLlcsUweTNbd
 4FmHIPs5i+gkegwpsEj7nF/9mW5Ivgb5sagYtI2Vnrd84NeXEiXAjBTzKPfZr2XXSj4U
 v8XDTzBtA1nbQ8fRlTyYK2bwYE+T00QKoWltI2IJikBE+ESqBECdsAtxd4vc/lWHbQDS
 2aotESVjS91yeY5WCRH2VU9yjtawGijRGkA/2nOW3Q9+ISE+b7z6C5MOhoD/s7E9ujID
 j2kJkbaVGhyif+zifsRXDy1zSqixowXhsfuwzylgFk993YLOmjrULHbDYdfAWd6hQUqU bw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 3742cnjys8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 20:01:52 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 12CK128g156506
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 20:01:52 GMT
Received: from nam04-mw2-obe.outbound.protection.outlook.com
 (mail-mw2nam08lp2174.outbound.protection.outlook.com [104.47.73.174])
 by userp3020.oracle.com with ESMTP id 378eyf81cc-2
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 12 Mar 2021 20:01:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=iEsbwcLGEE4ka2ShL+ZDMQ0v2WJFrRGBO+HHNxb0+FrT6ipnNI8TsSVJfvap37GTaD8NkoJQxvhbp9X2LcV24SM4dChtvMSn/reN2c5OpePsLd9aI3JBkyuUXHsUQJaG6VDPMeu93/ZKjhjDBGf1BIpjQlT+jEnrD4nuJsnQBXssrQBAi17XCuh6BIePPXK93uhn05gD4OMScxoCkvNZw9PJFFwVTV8/n9GZkZTbnRjwwhnWEKvG5lTTVFJwFcb++yBsv1CWhNCsmA46ECySlLMPIhLO8Ld3Sr13Sa+yYFRD/0L+Z8SENdkqo1gU9Ygh6rBo/lvPCESKUoeiJy/tVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YbTCnNSr7+kEHabnsMo0Q/5FCxBDVBpapQcWEL4TJvg=;
 b=WmgT6W1r9f/2WX0xFlkf0q1BbLQaUyiqZ4QvpXou65Z1UsEWAnRihQq2dc9CssApGQH3LuMYof4tvcVo3/y3NsGxBTs+D/GkhpG14RfHoaCoxbZ/CJRBp/N3WPU/Hy3DJQdJO73jGkULNvobTx3pINN5YuKQ85WjpGlvCHFeUWOmntsFWdiJkVTn2MYRskFaCodIheT9TtiVTecWKIBE9RraXPz7/nCQLAgqaFYTXmUmMgUKzYBdb4UGr3ifMASOG4fvWn4IfCvNfZCbj3xGSthhFoCkxIYYbDqNJA1nlX3vSn0n0pXPc+fkONemW3SUR0mm2vUOTHuHeHogqkKJvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YbTCnNSr7+kEHabnsMo0Q/5FCxBDVBpapQcWEL4TJvg=;
 b=aYrsET8y9IHD8Bz58bK7dK/BnmyJ+Bhq5KegLCnw2d+hFCi6dNgq5VvATUDMjJlMyXeEry3tfta9g/+XyfBGxrqFUmLgSMtCFhv3GZH2wjL9LTsjH3luGWjTILuA9zW7L918DPGsI1dVBw/KD0VwjnYHRVo3H+22XumxBSW1NyI=
Authentication-Results: gnu.org; dkim=none (message not signed)
 header.d=none;gnu.org; dmarc=none action=none header.from=oracle.com;
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38) by BN0PR10MB4887.namprd10.prod.outlook.com
 (2603:10b6:408:124::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3933.31; Fri, 12 Mar
 2021 19:57:52 +0000
Received: from BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5]) by BN6PR1001MB2228.namprd10.prod.outlook.com
 ([fe80::a06f:8b3f:14dc:8af5%3]) with mapi id 15.20.3933.031; Fri, 12 Mar 2021
 19:57:52 +0000
Date: Fri, 12 Mar 2021 20:57:45 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Subject: GRUB 2.06~rc1 released
Message-ID: <20210312195745.42xh57cmbk5lxspd@tomti.i.net-space.pl>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="b7gfwtuut6kfrmed"
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-Originating-IP: [84.10.22.86]
X-ClientProxiedBy: AM5PR0601CA0045.eurprd06.prod.outlook.com
 (2603:10a6:203:68::31) To BN6PR1001MB2228.namprd10.prod.outlook.com
 (2603:10b6:405:2e::38)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from tomti.i.net-space.pl (84.10.22.86) by
 AM5PR0601CA0045.eurprd06.prod.outlook.com (2603:10a6:203:68::31) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3912.17 via Frontend
 Transport; Fri, 12 Mar 2021 19:57:51 +0000
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 4a231ff1-7e9d-4da6-f470-08d8e5911ea7
X-MS-TrafficTypeDiagnostic: BN0PR10MB4887:
X-MS-Exchange-Transport-Forked: True
X-Microsoft-Antispam-PRVS: <BN0PR10MB4887EF5444715B2ABAA46EF7E36F9@BN0PR10MB4887.namprd10.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:10000;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: m0eXFqnDxfw4LAMNMi7PaZtbn7dzst2YkwIARhpnws2pJtrXW3tzwK/lpG47Qi3w/NPB46mAY4BuduHoeQAI0d8d2ceD0uTnPinLVqh/9fN9pypg1SMciQXd2PRu8p2cC695L7BbFZWa37M/D8kacBqdyjlhzxHjqkFqPG1cg7oSSGkmrpQ2Uu6TQafd+frxkuF0EJ8FdMXQv900gGCLtE/rd8VTP9MHR0fBJTuEGJ4XeeXlJZH8/YzCIsB4Xm2KWZJazVv9VDfYN/XYS2nEiiFRBDxda8bmjBv1W3E5ZT7uHISRoQ0byPZXTX+IiMcK6N3kbBnjOzEgx4tO1ZLESSjmexI+FpZn6Taxd14NP8g6UPoeI9vtxstrh8/2D0ExcY3N3tvJJ2R+UOOxYfDp9Lks610h6yRY9DW5rFhvn+7Ey7gpw/bMJ7TB4WtZztHrmNShhLNeeyeD76Jr2gkR84N0wMukCTshhTUib+IXnGw5zko8LtLzWLf51SYjqJOmlDBLdgXSPbDQdi38F9UAWg4gBvf8itWngut1RbHC22TnOwpUcO0Lnm1B1WIPKgzXzTZItEZ5paaJXh3atl7/1JMoTOkcNGpUestC4Ub06b88zZ2gbUd9qzRrRvL6IRFRhxpu1hb1122a9O+5tO/pg1KXmbgVuNnwsC08Mzr7C4+WGcrA3zqg+JhbBPBeAPaX8bhC7DbusEKWArCqJNTEQA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN6PR1001MB2228.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(136003)(346002)(396003)(366004)(376002)(39860400002)(7696005)(2906002)(6666004)(52116002)(956004)(86362001)(966005)(478600001)(8936002)(26005)(6916009)(66556008)(5660300002)(1076003)(316002)(44144004)(6506007)(9686003)(21480400003)(44832011)(55016002)(16526019)(186003)(8676002)(66476007)(66946007)(81973001)(2700100001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: =?us-ascii?Q?mav0fQJMDM4d50A5vngeUSZLjHU4QnrtaE+b3sWWZx/e5uP2/xmpZFvpAZ0e?=
 =?us-ascii?Q?odhwO+YvCTZ/h5nHcdGy1q//ZsBb+sfB8nmuThhxoDe6gwZ7+BhaViyY8cZ0?=
 =?us-ascii?Q?NBE3RoCusdCay+3zxfXNqetLP/i2+lLhRw5RSRfXa0gZotqwBRZkaoTWULTD?=
 =?us-ascii?Q?hSN9qGrNstUp3+Vka7M45RuPtX1629avS9kWEOJaCGkLcUl3UgrPzpAuq1mt?=
 =?us-ascii?Q?pbothYQwZOs7CqOgbe4JJNXLeH9l7aRAHTIA//Fo2PpeVnxDeSVPYivBXbxl?=
 =?us-ascii?Q?Db1XWnL2fBI0Nyx9STYyy8jwMwP7vFYJ3Vsg8II1uU07NjpWpzT1m9gJSDle?=
 =?us-ascii?Q?jgl/tIe5zhwPVNcp5PU5RKc7jeULwo3pvlq0I5gD5gjsZa9X4DxsHhyfhuZd?=
 =?us-ascii?Q?Ua4IopMYetT80oHgdJp9EQDbhk8ttM8y+jOu1Oa9D6fRtLa8k3f2qIpnHrWy?=
 =?us-ascii?Q?5+SZT1kfsrVDQBnayZ6X7hxKmhwH+Gvp5Eln3APyNeuZm2QqFKgmV2wcrDKw?=
 =?us-ascii?Q?w3KwyqXKIdF+omQOr3tVE9qgk6mLFO6TTviGqoJNFYSniJr5YR2tDLMDqGet?=
 =?us-ascii?Q?c1w5yzm3RJOo5PQQy+O+Zd0DJbp7n7kkCvpGq4G3iv6a53GiM/fCBVAdJk+W?=
 =?us-ascii?Q?xeo9kp/METcKHc1hLdGrr702fEZqhOs+VPvpIKfnFC10bKOpWjjGJ88ludMy?=
 =?us-ascii?Q?vcEvrAB+CvfwiZ5S8B1uiP3RDsp33b3jGCxeavg66XBstoKDzkb7LJuctMXb?=
 =?us-ascii?Q?HxYRtEPsS9jaOd4wUNFfSqylmDbdNOzV9qnfMbrExP9eetEBrISlwsAAlwFa?=
 =?us-ascii?Q?/u45ALeB0U6RU/Z2ywfUD2c7teF+2Eff4VvePvwYBq5MDik7rZxuU5F5G6PH?=
 =?us-ascii?Q?gJaf15eduvi4Su3AQWtGTI4HiijILkS9s6A8TOIxIFBj9XG1MEadKoYvYkNM?=
 =?us-ascii?Q?hqvCDi46i1OiR/T3nOazNKRW2LBVJqmyUr+z3r+KEELZCxd9VjIsxLZIIJv5?=
 =?us-ascii?Q?o0GQ0JGNf+NlC0ph9PI0frmxSOx2WIG3daB4Q/ziUJDxzhALjTt29Rx9pC+N?=
 =?us-ascii?Q?CY7cvsZDwPjxA2LhVrzKug1ScI5OJjFxGuamsAX7hg4aYBzG1d52eHC6PFaF?=
 =?us-ascii?Q?r24PG15kYuklf/kTDetv2ZWbGzkUTQpfExfG3sFRf7SkX/Ci+BfCdZDiBGDK?=
 =?us-ascii?Q?WOZSJKJDwlJfDdoBrT8noT8+N7LsMAyDbN7iWT7vklMWowsi2YC9JYcBkbB2?=
 =?us-ascii?Q?rgTO12eeJsw1zg49xO4vG8uD5ViIe1Ud+gcR+3uzNE3FZklRSZ+Fs6bd+biR?=
 =?us-ascii?Q?Ezc4NYoJ8ySXK0tI1Mr1n5zU?=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a231ff1-7e9d-4da6-f470-08d8e5911ea7
X-MS-Exchange-CrossTenant-AuthSource: BN6PR1001MB2228.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Mar 2021 19:57:52.1266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jdV8KklbHztc9oQkADHfeYu5HKe4JmV0oyZ8Khdl+VVOFYibbFVCDlFHT1D03xCnrLt1JdIERz7r2Sex/SSXrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4887
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9921
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 adultscore=0 suspectscore=0
 spamscore=0 mlxlogscore=999 phishscore=0 bulkscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103120145
X-Proofpoint-Virus-Version: vendor=nai engine=6200 definitions=9921
 signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 suspectscore=0
 clxscore=1015 phishscore=0 adultscore=0 mlxlogscore=999 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 mlxscore=0 impostorscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2009150000
 definitions=main-2103120145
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
X-List-Received-Date: Fri, 12 Mar 2021 20:02:00 -0000

--b7gfwtuut6kfrmed
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

The GRUB maintainers are proud to announce the GRUB 2.06~rc1 that has
been just released.

We would like to thank all the people who have contributed to the project.

The tarball is available at https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.xz
and its signature at https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.xz.sig

Release is signed with the following fingerprint:
  BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166

It's also available as a signed grub-2.06-rc1 tag in official git repository.

If you do not have xz support alternatively you may consider file
https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.gz and its signature at
https://alpha.gnu.org/gnu/grub/grub-2.06~rc1.tar.gz.sig

If you want a binary version for Windows (i386-pc, i386-efi and x86_64-efi
flavors) it is available under https://alpha.gnu.org/gnu/grub/grub-2.06~rc1-for-windows.zip
and its signature at https://alpha.gnu.org/gnu/grub/grub-2.06~rc1-for-windows.zip.sig

Translators can use http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot for translation.
The pot signature is available at http://alpha.gnu.org/pub/gnu/grub/grub-2.06~rc1.pot.sig

Please test this release candidate. If we do not spot major issues we are going
to release 2.06 in a month or so.

In the meantime we will be looking mostly at the patches fixing tests and
documentation posted on grub-devel up until now. If time allows we will also be
looking at the patches which introduces new interesting features which should be
merged after 2.06 official release.

Have a nice weekend,

Daniel

--b7gfwtuut6kfrmed
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEvlwjIJrN2s6yDbCijIGJ8ZiMIWYFAmBLx7gACgkQjIGJ8ZiM
IWb5gBAAlGYxWDHX1/9kh1MrlHRiEe7JVcu6KXHN9gwZ8R72Z063xDRGF/gIvNxo
oT1zEUHY555KcSoGzUDxOO+T5S4n5y5imeNUjqSYOuAfkYcIjwJtQI/llZ5Z0f98
s0xb56dIOPxXlyV7hcBUNTJ9iqI2mGgP4qXyw10YU7dvqhJfRZP6QCEgSbuFqoZt
5lj+aPmbrA5FDzb0zZb2mSd1CjUthjNNV8XuuhfTHy2I2BW1U7n+MCDXhJ/XySLY
poVsptcTb1LDnOtfR1xhPgEG5XWe5wDCqdB0vLuVFbGSBS7CacN/mcjOlOIr2ZY+
zCapzfy+vyNOOAodoOzErDxT2CAg0oSHwewvcqN/Jy4suDfeEKGhycvHC5wXdTVs
RoeTcgaxsK7WX2/O4dP5X1stuyDgMtBxNvRqLzoPTQ+kMRUA/v1UqiMu29Wj05Rq
QX1R2nQ5WnR9rZAZDaFEyvnarfMaRTs/QmWO8KpJUxM4c77KGTFjryUgVfWsld6m
ol/r5ysn0IpcP40llIlc02TZRBQjaz1x8PhDuwIZ9mhs3Q+x6Ixp3V/w4xXzjjGl
OKngNkONbtZEmTwlCSy7r00N1Hn4DdKMyFx7177FVo0L4k06UZidhAeIX3OFjyk0
pqRfr5YAdgE5aKlXRcmtz4URz3O18GcpzOdwJkWikGQV17ku690=
=tq4D
-----END PGP SIGNATURE-----

--b7gfwtuut6kfrmed--

