Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pa9la-0002MY-FR
	for mharc-grub-devel@gnu.org; Thu, 09 Mar 2023 01:28:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pa9lY-0002MO-Pa
 for grub-devel@gnu.org; Thu, 09 Mar 2023 01:28:40 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1pa9lV-0000fq-RQ
 for grub-devel@gnu.org; Thu, 09 Mar 2023 01:28:40 -0500
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 32964i9C000380; Thu, 9 Mar 2023 06:28:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : references : in-reply-to : content-type :
 content-id : content-transfer-encoding : mime-version; s=corp-2022-7-12;
 bh=Md3akZq4kqXuXsXMESZgP/1G+EecJLN5DDMXjEJ+KCE=;
 b=GrhuE4zqiyqriIlXsFuPx/BoapzsxjzU4rsnJ75gfshzj7FKqABl5UkdlIV/AxIHlEPs
 0IswAUxw7i43kRHsJRmDbclIDuSyffL0HImn2XmHN2k3yfJit43bWWRRX9xmTYszx1Fr
 UAB7fXcYH4/rn9tuLbSYHiDk+Cml5ZuJ4sQ97aakX32byKcKYnB7Bc6PuMqoOGN1um2f
 5usBZbCxNyQXFTyIXg1zHamO5ggAcwvWR//1zU5CWe56A2zLPIwUt1/D0T/NRIUo0cJg
 vtUWv8JPhh5szToGxul9Dm3MV+6L8InXDdvw33AQoO8FLFX34nyx8y/eci5Kg0/7tziZ jQ== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3p41621tqs-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 09 Mar 2023 06:28:29 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 3295qp2P007156; Thu, 9 Mar 2023 06:28:28 GMT
Received: from nam11-dm6-obe.outbound.protection.outlook.com
 (mail-dm6nam11lp2177.outbound.protection.outlook.com [104.47.57.177])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3p6g4gtk73-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 09 Mar 2023 06:28:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IPL2kXkm792ScpU0HI36pQedCZ9M4qwvrKRH/++Syak5dtEnkkIe1s0ylZznDbnkpADEV6JmyX+Wx6hXNv884dokwuPTsIhZXZnGCDEvAynLmjHa8hWxFXwAOxJF1IsSfYSeChwqp2qdMDE6K2B59/JXwibUt9hCuOHXcrjEcLtBnGNYXNTlh9E7PFVquvR/o0cAMYzlDCBtS6QanJdTZxHVCJMZdi2WgIp165KMBZQMtGYJILiNzrM2lAGOFS70pX3/ZbE+rNmwpS+Wv9NspnYbXGslS8Wt4MJmQdAaD9SuMAXbJGWf3SJkeOmBjYJIPW5K3keS4Qzp+o0gkBo//A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Md3akZq4kqXuXsXMESZgP/1G+EecJLN5DDMXjEJ+KCE=;
 b=KCswoSreGW3BnKhGi9MloNSxyUA5BvnEb88A8eL8lFVtMAhVCGzaUB60rbaHXbvl+mKbRQoGzwbhlclnkOJxRO99/Du2O6F6VvzBWD+5HXNR1b2aT2cCt2Lc9+YLr/wmepxUauHG9soixCfWedkKaRZEK5/+zFXoJJ3UmRhBh/kwe5SD+WKLo0R2jykrGqj54W+2bpqDHew6A0ad7n/uMW4M4psXmGqbdrQMXewKQ5AHc8BUQzIKa0seUALI3EYl4aCIyIk+bLBKx6ZeEZ6Ij51ckn+qzaxHny/s3Vnan8cExhOpNHbWs289Q28MHbJIHiKCkb6FQDJs8ato4YjqmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Md3akZq4kqXuXsXMESZgP/1G+EecJLN5DDMXjEJ+KCE=;
 b=n8e80h5ZhBSoygLdl15afGODs0VoHbV8Ee5HR2f1IYSVaFmy13ktG1s00Z/9o7khLRZgqmClolIlB6fuOW+kvx0tqg4XKaTPltk/9jnpjYRnhnHHfIcdlqImAo1kIhfwn/22oSJ0S2PzbMdlYrtya9tFcckjFPJNrpA9G2eeYhg=
Received: from DM6PR10MB2860.namprd10.prod.outlook.com (2603:10b6:5:66::32) by
 SJ0PR10MB4606.namprd10.prod.outlook.com (2603:10b6:a03:2da::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.6178.18; Thu, 9 Mar
 2023 06:28:05 +0000
Received: from DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::6841:3192:bb7e:ba59]) by DM6PR10MB2860.namprd10.prod.outlook.com
 ([fe80::6841:3192:bb7e:ba59%7]) with mapi id 15.20.6156.031; Thu, 9 Mar 2023
 06:28:05 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: Thomas Schmitt <scdbackup@gmx.net>
CC: "grub-devel@gnu.org" <grub-devel@gnu.org>, "development@efficientek.com"
 <development@efficientek.com>
Subject: Re: [PATCH 0/2] fs/iso9660: Delay CE hop until end of current SUSP
 area
Thread-Topic: [PATCH 0/2] fs/iso9660: Delay CE hop until end of current SUSP
 area
Thread-Index: AQHZURXcVj0hYbMYQkGXZhw2iq9wuK7x/m8A
Date: Thu, 9 Mar 2023 06:28:05 +0000
Message-ID: <D5D37685-7C89-4854-8275-167C6846E340@ORACLE.COM>
References: <20230307165651.733429-1-scdbackup@gmx.net>
In-Reply-To: <20230307165651.733429-1-scdbackup@gmx.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-mailer: Apple Mail (2.3696.120.41.1.2)
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR10MB2860:EE_|SJ0PR10MB4606:EE_
x-ms-office365-filtering-correlation-id: f3e839a2-6385-4e25-6af6-08db206770f2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
x-microsoft-antispam-message-info: 3YeZCEwfMD0Em9RRJ9VX8PJVxEiJhlJj4n6vAfiY1Qqhnksd8tdbGc3dcu9BgzQ9vpJ3kCR2aLecwlwtjE9nz6ZsTJIInDua20VNTLso1YuQAXOixsarZ8AYzuaF1eBQCeYVYVaZxcFUg907ZkmOBqFX4/kmwxPEgbY+VRUfKk+v24cs3vbEgdsfnUDOjdXixSsf78rEHK5AlBeu2d8x2GM5hkS/iQthQ9cu6t9+4nbZS1AxnY4qTW/+CddOHsMvFZHnTfHuNLscozraBbxEFMLHtK9v/8wichkj90avWBReNgSeJEoFOiBJYcnIbDVtFWI13IqkCfNXPW84gfdnodr5FwrxQWCXEyaBTJ6FkQxW5Z7n3gxe/UNTwL8+lV6ADj2ykXdzkLbFyQrjrcK7n9TFUMxyrARQ6qXyvn4gj+DSp2WLohmvH0Xa8KjJL1LWEez16ksuRM68myoPAkQqKcI7bHcg6dt93hrP84ogA9SYIajrf6ap6I5m6ev/MLV8t+zOTWzPWKroPVz7njokQCAi1AUyq/p8JIb/+E78biy4Xfn+MLwYJiZ0ifpWir5DjmvSy6q6LnmbF3Kkn7xt3yZ3prOd8zyzlWHA2dr4YfG/Ns2f2969SEV61Rypetu/O6ARl/uLPi0MRkLCRPZhKqyHBiVKconIbGrb8k9eLzQlomBPThuhkZXHnnaWSU+EgBUWjLu8NFqX1X8hLy4P2GvnM0QHFVEAaxhrYpyZWro=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR10MB2860.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230025)(376002)(346002)(396003)(136003)(39860400002)(366004)(451199018)(83380400001)(33656002)(36756003)(478600001)(54906003)(122000001)(38070700005)(91956017)(316002)(38100700002)(6486002)(2616005)(53546011)(71200400001)(6512007)(186003)(6506007)(5660300002)(44832011)(41300700001)(66476007)(76116006)(8936002)(6916009)(66946007)(64756008)(66446008)(2906002)(86362001)(66556008)(8676002)(4326008)(45980500001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?DPjDZYNtdh03RIb4NQwsc85eIxOsABDYhfZKII20Bn6ds7P/gMfgxMiqFJOh?=
 =?us-ascii?Q?ss26uAWCkC1mMizXYB3wy4WK/4Jl+pBIF2n0w5+kNrbWeqBe8i+Zwy2zEb9T?=
 =?us-ascii?Q?XnHAiDQvxyvY72fu6fQVQBhy9aD2I66+t8B6dwKqUvitSZ+LgCr85ThDUwvD?=
 =?us-ascii?Q?PCkQZU/+Bof1HJY7MSsLE0oCebVJCNUlkZYtKYjSdUp4AgfaqfDvE5FSzov+?=
 =?us-ascii?Q?GcS0gVfHS13bIvjZkgDLIKYAn8PYHb6s8oqvMDKnvbEkax/rv5ax76fAzWLM?=
 =?us-ascii?Q?CuNMfFEYuWFhvpvi7AhCgEd8Ue7Vg8Bcam6Ng1YtR7RadmmMZepSBm56KI0p?=
 =?us-ascii?Q?im50iZ+/EBQFg/CO6n4ennXvaZbd+er2PSRm8usHWbgt/+mQ+ZPtwFx9mSeD?=
 =?us-ascii?Q?v94ISMGhQSFA/3T3VU2znGcDyhLueRw3XlrhbgTz2fcqQJUvf0vWk3YulhGi?=
 =?us-ascii?Q?BWxT8a2hUR6YEkZSis+DXV7gQAM8cPTn9CRocT3WAR4pf7nTdAhHmqL8+YBr?=
 =?us-ascii?Q?LgbGh1jjgc3vGb9JhWoJ2ODGbjLO1q2elOCs9vSfeR5TeP8vI3ps7g9oqe9x?=
 =?us-ascii?Q?JYuQhPOb+uX+lJ2DMT4F7N+p2nIgPxmTudgt8zJF2TyNkDgiX3Hj8aOjU7+k?=
 =?us-ascii?Q?eAIeLZWIsSBCPGndy1cjEQU+z5c4n3pxx2Ip5q8D6znixeatgTeHT3sHkh+5?=
 =?us-ascii?Q?wzTsxgrEYK5omwO25eqCV82wSgTHpCj+F1eYdEkFav9har8aZwBCk6zpC7vu?=
 =?us-ascii?Q?WmBw4zeb3xJwpuhdvXONluNwFZRiqVmpZV3VM/HB/ct+GhUzFzcxrTYky8Q3?=
 =?us-ascii?Q?0RvhhtZhBLDfDRXHRJV/5VJOuILfaFPNCIVReUk03clQl1rFqYiPzlMPIDkf?=
 =?us-ascii?Q?clpFMGJSlSzbTsjUBru9F7/tgccNuqnrmYkXyOG46W3FpT7IpPGnGbFM490j?=
 =?us-ascii?Q?g8dl3MKINkx/l90I3UcFPPc6fG1Arzq1k09+cWN9S9ierX2nGu81baGd05a6?=
 =?us-ascii?Q?EWl3t1yHCQSO8Eeuzcnp2nGRBYdY40vyjLNapfF/nyvZS/OsOTj3DkE8Wk0z?=
 =?us-ascii?Q?dmwZj6LxJ5iBYJTEEt5lQ2MkPCyZyFgaWeT+8DddD72M/cuSyWFRsPGUWbtX?=
 =?us-ascii?Q?bccHpuzMizGpLJls7W4N/bx2jX+HHvqneUrjELkGwKtaeM9ady1KMm0/cOti?=
 =?us-ascii?Q?67H1+84IP3GsdCFhikGK4Wjg0g8pYCKXcSs9bOPtIyYJAwKpNlLpfyxhWAAm?=
 =?us-ascii?Q?1tU8+tORgftY1O6H8zinu2H+AFnELX6tBr/fukU1ZMMEKN/IcAalSBA6ZAgo?=
 =?us-ascii?Q?ooiszYgzFcEjRET0a1BAZ8ORhaaYuat6dqqlDwsGPt5DeXEKWJ3jNwQCQPBE?=
 =?us-ascii?Q?AG/+OEX+H6LfTi2dUxqEw/XqT2Uco+7DtJd2eNDA5EAwdD1g3bbU3g+2ePbk?=
 =?us-ascii?Q?wCn3uX7W9vk15zAvyIHIJPVBw+fjfxW5zVwvJnSwVLuhyUBJ6rh3XEYNxJLo?=
 =?us-ascii?Q?qVavmqJxvpognQQQt4QzdjDc7AuDhGElnY8VGrCv1/nIOoQYxBbZWMogQ1JX?=
 =?us-ascii?Q?nFt/cuQKRCCdTKc6hkjZSmlTazXWJcS3uHNjeSzvlRdG8a0PkUDsePUk5J+c?=
 =?us-ascii?Q?2LlwJqzmUsO8HpTBewHTPpR/ewNGDAe4aoGQRYXmv4SowgLKG4xPzg34Anjn?=
 =?us-ascii?Q?wWVEcQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <BBB77969971A0240A0F42D05FB02D4D6@namprd10.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: 5Qhe/boBYpLjqn/ulY75XJzYm41CEmJnFbjF5A9cXp9IFSbv0KBFz3wilYbvaedxVssmPkr3q7x9HGVFsY5yzocP62NsC65NDwNQMZyT7rlyU2NSmAKsinxgaq1+dt0BODZpGhk+e/7NQxfq53zl6NNxOAGhQwNuknAtu5g6n53OAlKGlzuewdCm4+j7yzQhA9S/uzgFXVYqvUjLeNWALEo9ItbazsBkZvl4bmOmJvRHIHgs+RYCctNHbCPvvktnftoFS+/NNjUf9jY09HK2zgti8XDTYol/TsR42+SBjzxdSAyoFr8y7epj0HcchE776grD24hLhYm7kRQYmjE/fz/Fi0Eo/lmZPk8C77sH0oFlUJT3njZ16FkUWASWW9++YBckCYkunirS2Zbb2lQyIk5aWzPgqFwtFIIYdbV26Qf1mhShjQ3sAT6QTaAE49ZGEQGUf8XUVxAZhwcBfF0+1GSRzoYtC3ziI83lTrEJAxXuTEaEmRYWP1TcLt0MqmRh62AtDL5PRI/32ftuu347m9IlkiPPHaWClVbDRy4AECiIaEvtsVW09dfeIcrYSkrQeEW2qXIRsTSAchbPBEqoevb5T/LDRxLkL+O7Dqu9ZZDBwfX2rgoSsxibkNEhfFRF8RLCJNKb3G/zV1fUofMrfsV9EfOZYAMHCl6sYx3p6PTDp+FTGT+9yTpxisV5V13YzpptHVI+z+FZNa78JjtcltQt/gORcTybx+mNCemOXMo/3Z3mF9R8VI/XJF1k8YXvZAkvjWN1SJcVjj6vPSyu+sCBT8XAsJX81bfeNSZzh7E=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR10MB2860.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3e839a2-6385-4e25-6af6-08db206770f2
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Mar 2023 06:28:05.1087 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xBHUa6zZ34kvAJqjf67QbeLrkTEPe7EF7fuiE8vr+cmsgVI5Sp0nis0EPnwksn6A7WzOsfbA8lJor8a0nslqeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4606
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-03-09_03,2023-03-08_03,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 spamscore=0 mlxscore=0
 mlxlogscore=999 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2303090050
X-Proofpoint-GUID: 7nddRFmNm-Lwfx7fD2pkCAhjTVH3CDcx
X-Proofpoint-ORIG-GUID: 7nddRFmNm-Lwfx7fD2pkCAhjTVH3CDcx
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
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
X-List-Received-Date: Thu, 09 Mar 2023 06:28:41 -0000

Hi,

Thanks for the detailed instruction for running the test!=20
The patches look good to me. I ran the tests with and without the patches, =
I got the expected result.

Thanks,
Lidong=20


> On Mar 7, 2023, at 8:56 AM, Thomas Schmitt <scdbackup@gmx.net> wrote:
>=20
> Hi,
>=20
> SUSP 1.12 says:
>=20
>  The "CE" System Use Entry indicates a Continuation Area that shall be
>  processed after the current System Use field or Continuation Area is
>  processed.
>=20
> But GRUB rather takes an encountered CE entry as reason to immediately
> switch reading to the location that is given by the CE entry.
> This can skip over important information.
>=20
> The usual ISO 9660 producers on GNU/Linux write the CE entry as last
> entry of System Use field or Continuation Area. So the problem does not
> show up with their output. Nevertheless, Linux and libisofs obey the
> specs whereas GRUB does not.
>=20
> As demonstration i crafted a small ISO, where the CE entry comes before
> the NM entry which tells the Rock Ridge file name "RockRidgeName:x".
> Linux shows the NM name, nevertheless:
>  $ sudo mount iso9660_early_ce.iso /mnt/iso
>  mount: /mnt/iso: WARNING: source write-protected, mounted read-only.
>  $ ls /mnt/iso
>  RockRidgeName:x
>  $
>=20
> GRUB does not see the NM entry and thus shows the dull ISO 9660 name
> (which is actually "ROCKRIDG.;1"):
>  $ ./grub-fstest iso9660_early_ce.iso ls /
>  rockridg
>  $
>=20
> After the code change of my patch, i get:
>  $ ./grub-fstest iso9660_early_ce.iso ls /
>  RockRidgeName:x
>  $
>=20
> A new code block in tests/iso9660_test.in verifies that the patched code
> is in effect:
>  make check TESTS=3Diso9660_test
> detects the old code state and shows that the new code still has the
> capability to cope with endless CE loops.
>=20
> -------------------------------------------------------------------------
> How to create an ISO 9660 filesystem where CE is not the last SUSP entry
> of a file's directory record:
>=20
>   # Deliberately chosen names
>   iso=3Diso9660_early_ce.iso
>   # rr_path is longer than 8, mixed-case, with non-ISO-9660 character
>   rr_path=3D/RockRidgeName:x
>=20
>   # A dummy file as payload
>   echo x >x
>=20
>   # 250 fattr characters to surely exceed the size of a directory record
>   long_string=3D012345678901234567890123456789012345678901234567890123456=
789012345678901234567890123456789012345678901234567890123456789012345678901=
234567890123456789012345678901234567890123456789012345678901234567890123456=
7890123456789012345678901234567890123456789
>=20
>   # Create ISO with the payload file and attached fattr named user.dummy =
.
>   # Make it small with the most restrictive ISO 9660 file name rules.
>   test -e "$iso" && rm "$iso"
>   xorriso -compliance no_emul_toc:iso_9660_level=3D1 \
>           -padding 0 \
>           -outdev "$iso" \
>           -xattr on \
>           -map x "$rr_path" \
>           -setfattr user.dummy "$long_string" "$rr_path" --
>=20
>   # Cut out the NM field and the CE field from the directory record
>   # of $rr_path. The numbers were determined by looking at a hex dump.
>   dd if=3D"$iso" bs=3D1 skip=3D37198 count=3D20 of=3Dnm_field
>   dd if=3D"$iso" bs=3D1 skip=3D37218 count=3D28 of=3Dce_field
>=20
>   # Put them back in reverse sequence
>   dd conv=3Dnotrunc if=3Dce_field bs=3D1 seek=3D37198 of=3D"$iso"
>   dd conv=3Dnotrunc if=3Dnm_field bs=3D1 seek=3D37226 of=3D"$iso"
>=20
> -------------------------------------------------------------------------
>=20
> Have a nice day :)
>=20
> Thomas
>=20
> Thomas Schmitt (2):
>  fs/iso9660: Delay CE hop until end of current SUSP area
>  tests: Add test for iso9660 delayed CE hop
>=20
> grub-core/fs/iso9660.c        |  84 ++++++++++++++++++----------------
> tests/iso9660_early_ce.iso.gz | Bin 0 -> 709 bytes
> tests/iso9660_test.in         |  24 ++++++++++
> 3 files changed, 68 insertions(+), 40 deletions(-)
> create mode 100644 tests/iso9660_early_ce.iso.gz
>=20
> --
> 2.30.2
>=20


