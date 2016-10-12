Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1buRYa-0002WZ-Ue
	for mharc-grub-devel@gnu.org; Wed, 12 Oct 2016 17:59:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46203)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bhupesh.sharma@nxp.com>) id 1buRYY-0002WE-4H
	for grub-devel@gnu.org; Wed, 12 Oct 2016 17:59:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bhupesh.sharma@nxp.com>) id 1buRYU-0006Dr-1C
	for grub-devel@gnu.org; Wed, 12 Oct 2016 17:59:21 -0400
Received: from mail-db5eur01on0089.outbound.protection.outlook.com
	([104.47.2.89]:45839
	helo=EUR01-DB5-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bhupesh.sharma@nxp.com>) id 1buRYT-0006DV-GQ
	for grub-devel@gnu.org; Wed, 12 Oct 2016 17:59:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=8X+aXuA5gqQqw80ODRGwNjZVKaCRxzF1iWQhIuWv/Mc=;
	b=hsxgP4s+Ua/9rD7chdHO3zToWWNoG2NyxLghPPQV8Kz4GiABo9XuOoQOTfmQyhCUqVHtHWDIR4UWAzGWeZXDlhTx0BjBobUTmilsLuiN+evUC+lr9rQNScDwu9zIpKEve/waPJeX+CoP4zmbPT9hXbQC45g3X5IAfiMRdzC2HiI=
Received: from AM4PR0401MB2289.eurprd04.prod.outlook.com (10.165.45.12) by
	VI1PR04MB2173.eurprd04.prod.outlook.com (10.166.43.147) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.659.8; Wed, 12 Oct 2016 11:25:58 +0000
Received: from AM4PR0401MB2289.eurprd04.prod.outlook.com ([10.165.45.12]) by
	AM4PR0401MB2289.eurprd04.prod.outlook.com ([10.165.45.12]) with mapi id
	15.01.0659.020; Wed, 12 Oct 2016 11:25:59 +0000
From: Bhupesh Sharma <bhupesh.sharma@nxp.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
CC: Sakar Arora <sakar.arora@nxp.com>, Sakar Arora <sakar.arora@nxp.com>
Subject: RE: [PATCH] net/ip: Fix limit_time calculation in freeing old
	fragments
Thread-Topic: [PATCH] net/ip: Fix limit_time calculation in freeing old
	fragments
Thread-Index: AQHSGKIq1/5B5qG490uM1CEY9Dd+baCkxVPQ
Date: Wed, 12 Oct 2016 11:25:58 +0000
Message-ID: <AM4PR0401MB22898304E7CCE355C3D7B51D88DD0@AM4PR0401MB2289.eurprd04.prod.outlook.com>
References: <1474989937-25559-1-git-send-email-sakar.arora@nxp.com>
In-Reply-To: <1474989937-25559-1-git-send-email-sakar.arora@nxp.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: spf=none (sender IP is )
	smtp.mailfrom=bhupesh.sharma@nxp.com; 
x-originating-ip: [192.88.169.1]
x-ms-office365-filtering-correlation-id: fdd03322-59d3-4710-e1ac-08d3f2928a66
x-microsoft-exchange-diagnostics: 1; VI1PR04MB2173;
	7:IwZYNk2Fm+SzL0iSedg8sVh078aqWn0VtENRCSYBfPxoTOa5VeEIzSZlPQHSDgyw6sa/Zy33+buDua7RH+3X7H2uK5esT874QLNMrXy4roSNyy4tpVgfZ4Lg7BSrxBltPyvYOYTJQVG0EbIymnqYYc7Asmw6GLquZKNyuJDgpt5eZhq3y37ehdW5yEZo6I1N4xPR0kKdHMNaCZJLkOJQpS7DZgDW25+IE5TJZUZLBFoG5byG4KyB/K5GP4rkr5eHjSLruPBjOkqcmaJdCno+shX6Dny7+Owk9JxkBd+eCIS9HLExDAlAyuKqbYPHMzknYyCwNm3ZgKZC7siNl8uPKe4QJ9QuEOFUSgb0E5ztaJ8=
x-microsoft-antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:VI1PR04MB2173;
x-microsoft-antispam-prvs: <VI1PR04MB21738F8465DFEF3FBC0EAA8688DD0@VI1PR04MB2173.eurprd04.prod.outlook.com>
x-exchange-antispam-report-test: UriScan:(22074186197030)(185117386973197);
x-exchange-antispam-report-cfa-test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6055026);
	SRVR:VI1PR04MB2173; BCL:0; PCL:0; RULEID:; SRVR:VI1PR04MB2173; 
x-forefront-prvs: 0093C80C01
x-forefront-antispam-report: SFV:NSPM;
	SFS:(10009020)(6009001)(7916002)(199003)(189002)(13464003)(377454003)(105586002)(8676002)(76576001)(3280700002)(87936001)(74316002)(81166006)(106116001)(2900100001)(3660700001)(106356001)(19580405001)(2351001)(7696004)(5002640100001)(2501003)(7846002)(19580395003)(33656002)(305945005)(6916009)(6116002)(102836003)(2950100002)(189998001)(68736007)(9686002)(3846002)(122556002)(2906002)(586003)(110136003)(5640700001)(86362001)(5660300001)(101416001)(81156014)(7736002)(450100001)(66066001)(97736004)(77096005)(92566002)(8936002)(4326007)(54356999)(76176999)(50986999)(10400500002);
	DIR:OUT; SFP:1101; SCL:1; SRVR:VI1PR04MB2173;
	H:AM4PR0401MB2289.eurprd04.prod.outlook.com; FPR:; SPF:None;
	PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
received-spf: None (protection.outlook.com: nxp.com does not designate
	permitted sender hosts)
spamdiagnosticoutput: 1:99
spamdiagnosticmetadata: NSPM
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Oct 2016 11:25:58.8165 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB2173
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.2.89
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
X-List-Received-Date: Wed, 12 Oct 2016 21:59:23 -0000

Hi Grub maintainers,

Ping.

> -----Original Message-----
> From: Sakar Arora [mailto:sakar.arora@nxp.com]
> Sent: Tuesday, September 27, 2016 8:56 PM
> To: grub-devel@gnu.org
> Cc: Bhupesh Sharma <bhupesh.sharma@nxp.com>; Sakar Arora
> <sakar.arora@nxp.com>
> Subject: [PATCH] net/ip: Fix limit_time calculation in freeing old
> fragments
>=20
> From: Sakar Arora <Sakar.Arora@nxp.com>
>=20
> limit_time underflows when current time is less than 90000ms.
> This causes packet fragments received during this time, i.e., till
> 90000ms pass since timer init, to be rejected.
>=20
> Hence, set it to 0 if its less than 90000.
>=20
> Signed-off-by: Sakar Arora <Sakar.Arora@nxp.com>
> ---
>  grub-core/net/ip.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/grub-core/net/ip.c b/grub-core/net/ip.c index
> 8c56baa..4dae207 100644
> --- a/grub-core/net/ip.c
> +++ b/grub-core/net/ip.c
> @@ -363,7 +363,9 @@ static void
>  free_old_fragments (void)
>  {
>    struct reassemble *rsm, **prev;
> -  grub_uint64_t limit_time =3D grub_get_time_ms () - 90000;
> +  grub_uint64_t limit_time =3D grub_get_time_ms ();
> +
> +  limit_time =3D (limit_time > 90000)?limit_time - 90000:0;
>=20
>    for (prev =3D &reassembles, rsm =3D *prev; rsm; rsm =3D *prev)
>      if (rsm->last_time < limit_time)
> --
> 1.9.1

Regards,
Bhupesh

