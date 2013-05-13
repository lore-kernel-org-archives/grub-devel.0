Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ubl4h-0005Bs-Cx
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 01:13:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56779)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Ubl4e-0005AL-Ib
	for grub-devel@gnu.org; Mon, 13 May 2013 01:13:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Ubl4d-000294-HY
	for grub-devel@gnu.org; Mon, 13 May 2013 01:13:24 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:39660)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Ubl4d-00028T-AY
	for grub-devel@gnu.org; Mon, 13 May 2013 01:13:23 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by userp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r4D5DJ2Y011198
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 13 May 2013 05:13:20 GMT
Received: from userz7022.oracle.com (userz7022.oracle.com [156.151.31.86])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r4D5DJqM004805
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Mon, 13 May 2013 05:13:20 GMT
Received: from abhmt118.oracle.com (abhmt118.oracle.com [141.146.116.70])
	by userz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r4D5DJTp013505
	for <grub-devel@gnu.org>; Mon, 13 May 2013 05:13:19 GMT
Received: from [192.168.2.13] (/24.5.177.108)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 12 May 2013 22:13:18 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Apple Message framework v1085)
Subject: Re: New command eval.
From: Seth Goldberg <seth.goldberg@oracle.com>
In-Reply-To: <20130512093959.675ec380@opensuse.site>
Date: Sun, 12 May 2013 22:13:17 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <76CE7FE8-63C7-4BFA-B87C-1CE884160C77@oracle.com>
References: <1367240132.58582.YahooMailNeo@web120204.mail.ne1.yahoo.com>
	<20130501185934.3f2b9c28@opensuse.site>
	<518578B3.5040003@gmail.com>
	<20130511203534.52499628@opensuse.site>
	<C3847223-4789-44E8-9345-5CF9FF370BE2@oracle.com>
	<20130512093959.675ec380@opensuse.site>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1085)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 May 2013 05:13:25 -0000


On May 11, 2013, at 10:39 PM, Andrey Borzenkov wrote:

> =D0=92 Sat, 11 May 2013 17:07:19 -0700
> Seth Goldberg <seth.goldberg@oracle.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:=

>=20
>> Hi,
>>=20
>>  What about the feature environment variable to allow dynamic =
detection of this enhancement?
>>=20
>=20
> That really does not scale. Commands come and go. What about single
> command "has" (or probably better "implements") as in

  That's what we've had thus far, which is why I'm referring to it.  =
Existing script that has to run regardless of the version of GRUB will =
continue to need to refer to the existing feature vars.  Going forward, =
I'm OK with your scheme.

 --S

>=20
> implements --command eval|testspeed|...
> implements --crypto_algorithm sha256|...
> implements --network_protocol http|tftp|ipv6|...
>=20
> Command "implements" itself may be instantiated under
> fetature_201_final (or whatever next version is).
>=20
> It probably could even be extended to feature test of single commands,
> like
>=20
> implements --command menuentry --feature id
>=20
>=20
> Note that in this specific case (eval) this probably is not useful at
> all. If you want to test whether this command is present, you
> presumably are going to write alternative implementation without eval.
> In this case why bother to test in the first place?
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


