Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kG8h5-0002lQ-0r
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2020 18:35:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51606)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amakhalov@vmware.com>)
 id 1kG8N2-0007Mo-Jn
 for grub-devel@gnu.org; Wed, 09 Sep 2020 18:15:16 -0400
Received: from mail-eopbgr680085.outbound.protection.outlook.com
 ([40.107.68.85]:25438 helo=NAM04-BN3-obe.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <amakhalov@vmware.com>)
 id 1kG8Mz-0001Jh-Al
 for grub-devel@gnu.org; Wed, 09 Sep 2020 18:15:15 -0400
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Vr/h5+pVe5+U+qDQqTCM8DiRL8ALmN/r2hb3zFOkMOdag8LzCbe/GB8b5KVCH8Z1Er2zoGlJuwjLJZwaMEI+h3xFYAAgacbVvvXwXJGYeK42olkIAeCtQrGQpmjs4e1s3TWwJWjmY/SdteXSKXa4WYqvimUPiKLj1lPKnzvQ1+k1ByhECmZ8mg+3/DUTDazaBQRuc3XfzdHUMcQ3F4XOm7cODFrrHdzNm8jDd+bn8E5aRViR9eco/y0Z9qoZi8HlYyzylLK8uFcMxHwkDruL4bTQ0kF18qkrSJvZNSZ9nICYUXEV0z4mbz5353V1VLNvFac16vvZ65aCxeLOpbQxZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XA5x3F3NK1g8Q5qmS+HDE9ULr973ghoql4pYDY4CS1A=;
 b=PDR9aYLLF3xFnpgsoNm1PjquumcHj2PdGLTYJ7Y+V8GZmyROL9+iKmyTNk0mHlh6Uux0FNf8kVh7qwhZKTQ6jijHqKWS23YfSYLLPg86JCKuShnvGMa7wCXE8Utr08D/1TebOJU8BWpqwUwvYyUhX3+RMOviFprmDHPS8y7IPRlLhlNcKrcswx6Yc3Bsp3Wl9a3/CTuGWQr5prr9ojJQChNGEO4a904CU2VPaEW5Pl7ZDUSDfpufAjYxGo5XSu/d0oiPqMCp/fS0MBcQkfSs5TNnoL3h3uB02Ny3JAkz81cy3DStIfaVP2JVZ5IUItSEe3zK2mANdphmvzxz1PszCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vmware.com; dmarc=pass action=none header.from=vmware.com;
 dkim=pass header.d=vmware.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vmware.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XA5x3F3NK1g8Q5qmS+HDE9ULr973ghoql4pYDY4CS1A=;
 b=2Qrig93fM/TE3uUDSc1WvxWbaqtRBxrqaBLmHX9FNBUMM7GI22s9smkSTvotwLJ3qB/N4V/aIqS1RMKBwP4+eyZws0HOQ1NzS62uc1iWzHQT0C5Y3J5I6P9JfUHhNMz9ZV/pncwJ47apveEZjkVbwkx3cE0ztZo/2y9AZ27YjHw=
Authentication-Results: oracle.com; dkim=none (message not signed)
 header.d=none;oracle.com; dmarc=none action=none header.from=vmware.com;
Received: from BYAPR05MB5975.namprd05.prod.outlook.com (2603:10b6:a03:da::10)
 by BYAPR05MB4918.namprd05.prod.outlook.com (2603:10b6:a03:41::33)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3370.7; Wed, 9 Sep
 2020 22:00:07 +0000
Received: from BYAPR05MB5975.namprd05.prod.outlook.com
 ([fe80::10e3:ec17:f7f5:236a]) by BYAPR05MB5975.namprd05.prod.outlook.com
 ([fe80::10e3:ec17:f7f5:236a%7]) with mapi id 15.20.3370.016; Wed, 9 Sep 2020
 22:00:07 +0000
From: Alexey Makhalov <amakhalov@vmware.com>
Message-Id: <CD1C24C4-3C51-45D0-90AC-4466F6774723@vmware.com>
Content-Type: multipart/signed;
 boundary="Apple-Mail=_B50BD581-6507-4068-A2B7-0E0CE53B44DC";
 protocol="application/pgp-signature"; micalg=pgp-sha256
Subject: Re: [PATCH] tftp: roll-over block counter to prevent data packets
 timeouts
Date: Wed, 9 Sep 2020 15:00:06 -0700
In-Reply-To: <20200909111213.tkrcstuyg42dq3k2@tomti.i.net-space.pl>
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Peter Jones <pjones@redhat.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
References: <20200901123035.1048013-1-javierm@redhat.com>
 <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
 <0d1ae251-dc6b-11b8-d82f-0104663a9acc@redhat.com>
 <20200909111213.tkrcstuyg42dq3k2@tomti.i.net-space.pl>
X-Mailer: Apple Mail (2.3608.120.23.2.1)
X-ClientProxiedBy: BYAPR07CA0090.namprd07.prod.outlook.com
 (2603:10b6:a03:12b::31) To BYAPR05MB5975.namprd05.prod.outlook.com
 (2603:10b6:a03:da::10)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from [192.168.1.8] (50.47.113.249) by
 BYAPR07CA0090.namprd07.prod.outlook.com (2603:10b6:a03:12b::31) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.3370.16 via Frontend
 Transport; Wed, 9 Sep 2020 22:00:07 +0000
X-Mailer: Apple Mail (2.3608.120.23.2.1)
X-Originating-IP: [50.47.113.249]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: ce06fef5-6685-413e-ad97-08d8550bb6bf
X-MS-TrafficTypeDiagnostic: BYAPR05MB4918:
X-Microsoft-Antispam-PRVS: <BYAPR05MB49185585714162AAEE3C7972D5260@BYAPR05MB4918.namprd05.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:1468;
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: ffuRmvgq9WgxTXVjXpTqeISic9QititGRkQ7m1hG4zFoGRKdG6c+O8a5zj4ODmU0KdECGtaknp6RV3csFB0Hz0G3N+iHpPZymWctWR90RYJcZ3YfvLTx0L0uNAFLR9H9Y5RI3dVQxELayb8Ql+YMGQoQmj68l5gKLvdofbNHZwhEB1r3LqcD04t8TdXuVsvLSS2Zu2AHVaRMttAHjFrRCfFNHFXL+DYPgDi45e8jnZiEP3FumChBMzBi7PD9pYoTpu1nJvXQyAee8IQwwFj2iZl3t8NRde+w9hGIxCvS6P0dCCoiv/5afn4xnPkRj8z6oLIJHRXRQdPYBLyj/baeQw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BYAPR05MB5975.namprd05.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(4636009)(366004)(136003)(39860400002)(396003)(376002)(346002)(83380400001)(6916009)(2616005)(86362001)(16576012)(316002)(956004)(8936002)(6486002)(54906003)(2906002)(8676002)(36756003)(26005)(53546011)(16526019)(186003)(478600001)(52116002)(33964004)(33656002)(235185007)(5660300002)(66476007)(4326008)(66556008)(66946007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData: ndc1PR/DHlDcLa6imck966YiNM8QqxsFt9fjzTJIMHHJDHIkSqzNABXTU9v+cMoudifzPKO2qBCYM2jroBoxdAHX8j/fsCp2XKmzYfzOjy9J7K/rl39Gf1pWxBx4f7GN2a78pRwZwtqVJoyrNTSKIQh1EnftLk9iYSfI1VyF7EuVQ+9DimdBatBOmEhh8cT6q122K8XTqfVDUo1CgKZ9PJbqi13+T+xOSsob3a939eBMXd24mgjxrGhOLjaR2SZg4odd8Umt06FAnwbT0otHuqh+4a9Ze29p1DVzUm2gVI2ED8DdL+QOdoBUGoa3FsB3AvPtH7nmVO3PTa6iGXdalsrDuWstg1L0f2CocVY/U0gVfDHiCz+Wh3/a2vgLqmSce2BF0lsCf6los2aHngTk314eyEDxYkOoHPXadc2ZPTI68v1IM8MjF8xqKQcBFthXtYNd068RpLsJuMBo19osi9slAGAlCcivE2j6Xdx7wl6VkDie12qPZ1pJa2EyEBGCF7TQ5uc329qxtsK9pUBoTrF81Z6lQ4tmNluzRvMRlTknA0PLs7eEcba/gdbcHoNb5+P5UyT3yeHsFbNybFbnFRZy3PqZFulFUlcdrP59+8uswtgdbq4NkVvEbuUidNiTJWYNaZhYV2cWd9Kl4bq3sA==
X-OriginatorOrg: vmware.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce06fef5-6685-413e-ad97-08d8550bb6bf
X-MS-Exchange-CrossTenant-AuthSource: BYAPR05MB5975.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Sep 2020 22:00:07.4749 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b39138ca-3cee-4b4a-a4d6-cd83d9dd62f0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +klrVN3N9dCa+EjvApwzLjjzjw4Y5q57dC29uoahXGr8YO6w35ns555SLrY+wS6gyMhFjfeQ/NSmy4Nv/dBpMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR05MB4918
Received-SPF: pass client-ip=40.107.68.85; envelope-from=amakhalov@vmware.com;
 helo=NAM04-BN3-obe.outbound.protection.outlook.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/09 18:15:11
X-ACL-Warn: Detected OS   = Windows NT kernel [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 MSGID_FROM_MTA_HEADER=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 09 Sep 2020 18:35:58 -0400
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
X-List-Received-Date: Wed, 09 Sep 2020 22:15:17 -0000

--Apple-Mail=_B50BD581-6507-4068-A2B7-0E0CE53B44DC
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On Sep 9, 2020, at 4:12 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> Hey Javier,
>=20
> On Wed, Sep 09, 2020 at 12:47:20PM +0200, Javier Martinez Canillas =
wrote:
>> Hello Daniel,
>>=20
>> Thanks for the review.
>>=20
>> On 9/7/20 9:36 PM, Daniel Kiper wrote:
>>> On Tue, Sep 01, 2020 at 02:30:35PM +0200, Javier Martinez Canillas =
wrote:
>>>> Commit 781b3e5efc3 ("tftp: Do not use priority queue") caused a =
regression
>>>=20
>>> Please drop the quotes.
>>>=20
>>=20
>> Sure, I can do that but I wonder why you don't want the quotes.
>> That's the convention used in many other projects.
>=20
> I think quotes are superfluous if you have parentheses.
>=20
>> [snip]
>>=20
>>>>=20
>>>> Fixes: 781b3e5efc3 ("tftp: Do not use priority queue")
>>>=20
>>> Please drop this line.
>>>=20
>>=20
>> Same question here. I think is important information, specially for
>> downstream since they could allow people to decide whether they need
>> to backport this patch or not.
>=20
> You duplicate the information which is above. Additionally, IMO =
"Fixes:"
> should contain bug number, CVE number, link to the bug, etc. not the
> commit id.

I think =E2=80=9CFixes: commit id=E2=80=9D should remain in place. It =
provides direct information
from what commit the bug existed in case of regression.

=E2=80=94Alexey


--Apple-Mail=_B50BD581-6507-4068-A2B7-0E0CE53B44DC
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEEQe6bu7hIFElmsM7CGW4w8WwwaSUFAl9ZUGYACgkQGW4w8Www
aSVy1Q//RglmKbujBkuw+SpE4Ef2FAiQGiNUxwAQ+j8FL0okCRHS0gahdWyu1K9K
fgWLgJOrkzqzGe5jTQxOepdazwb558NvBu2BO8/OFFsOtNF2Ze853LEVQklWte2i
E3FXuzS83/0GWBTdKO9ytU0/iaXWSihagUBDCX7kTLXK326kryr7T9TUZqXemK0k
8rJmAAGc7ONXq1rR9/dpStCMddCM9ejV3j7qaC7ZenWeOFFhYKOaQdSuuLLYN07/
QoA8NJ86z0SZOPyTw6z9bIhr6KpXc7mT3TENuH7JJ16j0eDuvfrKrmSkuadOVAPp
u+Rse/DBdKtho5BOpc8opUJuNCtYRqSFxpBcf5gPq/d2OMKN0Hl2oaGV9ZzQCHUB
K/9uW4sJiah/G56uiN+UchYuPAJqI1kq1xMeyXTm/5Hr++FneDYHATsjTsx/T3q7
4CSRl2WEtk/mWYtZtFOUn7/oK+giGrThVNe9mPpV7KsNZOReZ8IXAeAQczwQMJaL
SqC3muzqso5QrKhx90SSvhmMK8rRiddUSkA+paUOXaWuyLSoJXVpGgELRFEXswOx
6yrBJZp1y5HsQSs1IxGyjvCUQEIKfYRrNmfMhCMWSFyrtFBXIQb9pKP4aA3O3bKQ
LSBl/8vW2aWMkjZmMOkGdcUPvS4bW06Zdnwj6iXmeLrtSIYxtic=
=1sz6
-----END PGP SIGNATURE-----

--Apple-Mail=_B50BD581-6507-4068-A2B7-0E0CE53B44DC--

