Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U5L4s-0001O4-BK
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2013 13:59:38 -0500
Received: from eggs.gnu.org ([208.118.235.92]:44034)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1U5L4p-0001L1-BT
	for grub-devel@gnu.org; Tue, 12 Feb 2013 13:59:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1U5L4n-0005Nd-7S
	for grub-devel@gnu.org; Tue, 12 Feb 2013 13:59:35 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:36119)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1U5L4m-0005ND-WE
	for grub-devel@gnu.org; Tue, 12 Feb 2013 13:59:33 -0500
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by userp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r1CIxUan020058
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 12 Feb 2013 18:59:31 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r1CIxU4e024458
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 12 Feb 2013 18:59:30 GMT
Received: from abhmt111.oracle.com (abhmt111.oracle.com [141.146.116.63])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	r1CIxTm9029409
	for <grub-devel@gnu.org>; Tue, 12 Feb 2013 12:59:29 -0600
Received: from [10.113.166.176] (/166.137.187.25)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 12 Feb 2013 10:59:29 -0800
Subject: Re: USB3 3TB HDD boot
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (10B143)
In-Reply-To: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
Message-Id: <3EC45F3E-ADBB-4ECF-97AB-ED9B665C1140@oracle.com>
Date: Tue, 12 Feb 2013 10:59:28 -0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (1.0)
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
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
X-List-Received-Date: Tue, 12 Feb 2013 18:59:37 -0000

Hi,

  Is this a 4k native drive? (4k physical AND logical sector size) or is it a=
 512e drive?

 In any case, if your system's BIOS does not present it as a boot option, yo=
u could try GRUB's USB support, but it is a bit flaky (and doesn't directly s=
upport usb3, so depending on how your USB controller is wired, you may not e=
ven be able to do that.)

  --S

On Feb 12, 2013, at 7:36 AM, Bob Lemar <forega17@gmail.com> wrote:

> Hi, guys
>=20
> I got new SEAGATE Expansion USB 3.0 and want to boot linux from it.
>=20
> I have successfully booted various linuxes before with different
> loaders from USB thumb flashes. But I cannot do it with this external
> drive.
>=20
> There are three problems: USB3, 4K sectors and >2TB.
>=20
> I try grub2 (fedora 17). Grub2 doesn't power on external USB drive.
> The drive is spinning up only after some OS is starting to load after
> grub2. So grub2 and BIOS don't see external HDD.
>=20
>=20
> Can someone point me out:
>=20
> 1. either how to turn on external USB3 driver while computer is in grub2?
>=20
> 2. or how to load OS with kexec from external USB3 4K sector drive
> (from OS which is located at internal HDD)?
>=20
> --
> Best regards, Bob
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

