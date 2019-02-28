Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzOcH-0004A7-Eu
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2019 11:33:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1gzOcF-000499-QO
	for grub-devel@gnu.org; Thu, 28 Feb 2019 11:33:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1gzOcD-0002fv-LQ
	for grub-devel@gnu.org; Thu, 28 Feb 2019 11:32:59 -0500
Received: from mx0a-002e3701.pphosted.com ([148.163.147.86]:41952)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <elliott@hpe.com>) id 1gzOc9-0002cn-RU
	for grub-devel@gnu.org; Thu, 28 Feb 2019 11:32:55 -0500
Received: from pps.filterd (m0150242.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.16.0.27/8.16.0.27) with SMTP id
	x1SGUZiW017154; Thu, 28 Feb 2019 16:32:47 GMT
Received: from g4t3425.houston.hpe.com (g4t3425.houston.hpe.com
	[15.241.140.78])
	by mx0a-002e3701.pphosted.com with ESMTP id 2qxhb0j7es-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NOT); Thu, 28 Feb 2019 16:32:47 +0000
Received: from G1W8106.americas.hpqcorp.net (g1w8106.austin.hp.com
	[16.193.72.61])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-SHA384 (256/256 bits))
	(No client certificate requested)
	by g4t3425.houston.hpe.com (Postfix) with ESMTPS id 2C0EEA9;
	Thu, 28 Feb 2019 16:32:46 +0000 (UTC)
Received: from G4W9326.americas.hpqcorp.net (16.208.32.96) by
	G1W8106.americas.hpqcorp.net (16.193.72.61) with Microsoft SMTP Server
	(TLS) id 15.0.1367.3; Thu, 28 Feb 2019 16:32:46 +0000
Received: from G4W10205.americas.hpqcorp.net (2002:10cf:520f::10cf:520f) by
	G4W9326.americas.hpqcorp.net (2002:10d0:2060::10d0:2060) with Microsoft
	SMTP Server (TLS) id 15.0.1367.3; Thu, 28 Feb 2019 16:32:45 +0000
Received: from NAM05-DM3-obe.outbound.protection.outlook.com (15.241.52.10) by
	G4W10205.americas.hpqcorp.net (16.207.82.15) with Microsoft SMTP
	Server (TLS)
	id 15.0.1367.3 via Frontend Transport; Thu, 28 Feb 2019 16:32:45 +0000
Received: from AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM (10.169.7.147) by
	AT5PR8401MB0690.NAMPRD84.PROD.OUTLOOK.COM (10.169.4.137) with Microsoft
	SMTP
	Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
	15.20.1665.16; Thu, 28 Feb 2019 16:32:44 +0000
Received: from AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM
	([fe80::4dc1:79a0:953b:2cc1]) by
	AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM
	([fe80::4dc1:79a0:953b:2cc1%3]) with mapi id 15.20.1665.015;
	Thu, 28 Feb 2019 16:32:44 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
CC: "922741-forwarded@bugs.debian.org" <922741-forwarded@bugs.debian.org>,
	George Caswell <tetsujin@scope-eye.net>
Subject: RE: [PATCH] util: Detect more I/O errors
Thread-Topic: [PATCH] util: Detect more I/O errors
Thread-Index: AQHUznw8rt7/WyJHXUmeSPhOjpfjrqX1aDKA
Date: Thu, 28 Feb 2019 16:32:44 +0000
Message-ID: <AT5PR8401MB1169AD85523DD7656ADA06DBAB750@AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM>
References: <155065044692.1778.10181739878482866355.reportbug@frontier>
	<20190227091008.ley2ngnc5lbvr4ox@riva.ucam.org>
In-Reply-To: <20190227091008.ley2ngnc5lbvr4ox@riva.ucam.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [2601:2c3:877f:e23c:a9aa:2113:d780:8676]
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: c995610b-a648-468d-b154-08d69d9a5dab
x-ms-office365-filtering-ht: Tenant
x-microsoft-antispam: BCL:0; PCL:0;
	RULEID:(2390118)(7020095)(4652040)(8989299)(4534185)(4627221)(201703031133081)(201702281549075)(8990200)(5600127)(711020)(4605104)(4618075)(2017052603328)(7153060)(7193020);
	SRVR:AT5PR8401MB0690; 
x-ms-traffictypediagnostic: AT5PR8401MB0690:
x-microsoft-exchange-diagnostics: =?us-ascii?Q?1; AT5PR8401MB0690;
	23:+Szhaxn+AqPGo60PqoVh+CH4K+IBXKmHZKbepFw?=
	=?us-ascii?Q?gTLmbK0q2vPxRkh+qNfHll72jBNaYU37654dk6RcvuXWwtH1TqA0rB9HnUH/?=
	=?us-ascii?Q?H69jh6BFXfVx4gm6a7zMTqwtIswTwrRfbNv+e2IP3NJc5M6wttXQX55/P7mh?=
	=?us-ascii?Q?wAEMtq9jZq5rGUdxhqeWi7GIZ/Qz8l0SbGaX8OxBUlM7gXg5xbFShcLaUtsL?=
	=?us-ascii?Q?nCRxML7xedDnDjd04icEFmm+CZfNA1OC88jfpuC1Xydze4mduesXcPntt5Zg?=
	=?us-ascii?Q?l6iGYCc13nd9dX2Tm0j6rz2W72r1FvFFsyLJ6oR1j5JcoYEC5NwiyrRDYSWa?=
	=?us-ascii?Q?TGYGLepXcnjjWP2y6Dxiq6ia9KGJiqmXGGP6vyJdlwa6OuUTvcPqUePpOCyk?=
	=?us-ascii?Q?81YyNYiFZm+1YvI1+xnleBGs4Y5d0EjzsqofMnsCg3pCkIHcdOyZkU3iUu0w?=
	=?us-ascii?Q?lQScmAosmHgmNWpZtMwOYIhBGfVPooNxEI1MOINYzw9/CY2A/MsrGaeJR6nA?=
	=?us-ascii?Q?oyTKLesecAGLgJqmEDovgCWoDgM3wWUDOumcagvH1fj8C+Owv3tBed3Qxqq7?=
	=?us-ascii?Q?IZqsVsFZhRdAGcHaiiFTqdc396LNlxsDV9YrkRoU6ZbjifYwcdbewGsXMg7W?=
	=?us-ascii?Q?okDkadZyezUPWvrWwKGooeV63/Isg+MevaCZv73kxl9NcDJ0qWeh+qfy5dk2?=
	=?us-ascii?Q?eevSQEWxmje758t2sRj2ZiBJmVpoUwUm/oQEJPQ7gORQ4mJKBoYAA/YtQwWJ?=
	=?us-ascii?Q?FZRV1vqnBjUr+FmB70wJPHkJa9rItSx7yhezmdqB+kNMCL7eFlaRpMnO4TZU?=
	=?us-ascii?Q?4m8Tz3XcPfN0TYzLWbjB85m2Jwb9SiWv1wztcDTElO63TMfuA5WzXBfUnAo0?=
	=?us-ascii?Q?dBB/RRoH16r7+W/mcBMEIcbVZt4+Fad8cCQo8aNisO9g8fKLcQ+aAXGRetje?=
	=?us-ascii?Q?4/L+TLpJ3ZdQoaT1rkyz5NUGM/yuQa+aR1iIxtOSWN4JJbGtjAFF8XQN/ncp?=
	=?us-ascii?Q?66JkF1dlH7xi6UECOpfla4d3sg5jgEpK8FiZfwSA9elkWNTA/UQlqs8z34nI?=
	=?us-ascii?Q?m/Wd3+IPW+O3LXRhwO4XzCeMcjKB114GgQsBoKe0qnrRvESjdiPSK89tnmcV?=
	=?us-ascii?Q?HqiQL4eEVm7ep8NQxq9iUZtQrYiVhVvjz8RLVl2o4moLjpCBZiNmz8lyst7+?=
	=?us-ascii?Q?e+r5dcfIQgVOyQtubAxlBO3FdaYE1oFs3n5om?=
x-microsoft-antispam-prvs: <AT5PR8401MB069046B0C4BA0D06CADCB632AB750@AT5PR8401MB0690.NAMPRD84.PROD.OUTLOOK.COM>
x-forefront-prvs: 0962D394D2
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10019020)(39860400002)(136003)(376002)(346002)(366004)(396003)(13464003)(189003)(199004)(478600001)(14454004)(486006)(68736007)(2906002)(6916009)(53936002)(46003)(186003)(86362001)(446003)(97736004)(5660300002)(11346002)(8936002)(476003)(229853002)(99286004)(256004)(25786009)(76176011)(6246003)(14444005)(316002)(102836004)(81166006)(53546011)(6506007)(4326008)(7696005)(6116002)(7736002)(55016002)(33656002)(8676002)(305945005)(6436002)(9686003)(71190400001)(106356001)(105586002)(54906003)(74316002)(81156014)(71200400001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:AT5PR8401MB0690;
	H:AT5PR8401MB1169.NAMPRD84.PROD.OUTLOOK.COM; FPR:; SPF:None;
	LANG:en; PTR:InfoNoRecords; MX:1; A:1; 
received-spf: None (protection.outlook.com: hpe.com does not designate
	permitted sender hosts)
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam-message-info: IFLuS0tVY/uN01HU/62o8pmW2u1b/iGnSEShWN7q2RuNfcecbyLdq1gHzxrksvecUfHISk/83ZKNLBTBMQBRWyosy67d6uI8JUmfLRiSlnF0y2LK84N8vuUDekiigQAh82et6XmVXWFdxR1pdCGdRTrLDfNJZaFjhKsvgmz2fKJTwXpJSc62uNnZM5GzDQZg2zym64so28r9mInL8wrx7ja1tzy8XNZR8YznFDVx0XbhgrtagSJ+y6FiMxhrcJDMYInEsZekRharHJvlRhBG2PogCdEP7nsZlPn+VVXP/HDajowZs+AHLFRJquxejCbQ4aOoSgYmhBjGdIQ4tDN3Hy4O5lYUU2i/luc0ZhXU2tlLAkpjMY5x4EvURtP1ul9X/wfHJJCV/XFmyfILHyvlOwa15v66bCnLJ8IpTs47LZQ=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-MS-Exchange-CrossTenant-Network-Message-Id: c995610b-a648-468d-b154-08d69d9a5dab
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Feb 2019 16:32:44.0720 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT5PR8401MB0690
X-OriginatorOrg: hpe.com
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
	definitions=2019-02-28_08:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 mlxscore=0 impostorscore=0
	mlxlogscore=951 adultscore=0 classifier=spam adjust=0 reason=mlx
	scancount=1 engine=8.0.1-1810050000 definitions=main-1902280113
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 148.163.147.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 28 Feb 2019 16:33:00 -0000



> -----Original Message-----
> From: Grub-devel <grub-devel-bounces+elliott=3Dhpe.com@gnu.org> On
> Behalf Of Colin Watson
> Sent: Wednesday, February 27, 2019 3:10 AM
> Subject: [PATCH] util: Detect more I/O errors
>=20
...
> -void
> +int
>  grub_util_file_sync (FILE *f)
>  {
> -  fflush (f);
> +  if (fflush (f) !=3D 0)
> +    return -1;
>    if (!allow_fd_syncs)
> -    return;
> -  fsync (fileno (f));
> +    return 0;
> +  return fsync (fileno (f));
>  }

Since that's just returning -1 for an error (both for fflush and fsync),
not errno which contains the reason for the error...

> diff --git a/util/editenv.c b/util/editenv.c
> index c6f8d2298..eb2d0c03a 100644
> --- a/util/editenv.c
> +++ b/util/editenv.c
> @@ -55,7 +55,8 @@ grub_util_create_envblk_file (const char *name)
>  		     strerror (errno));
>=20
>=20
> -  grub_util_file_sync (fp);
> +  if (grub_util_file_sync (fp) < 0)
> +    grub_util_error (_("cannot sync `%s': %s"), namenew, strerror
> (errno));

callers like this will interpret the -1 as EPERM, which isn't the
true reason.


---
Robert Elliott, HPE Persistent Memory



