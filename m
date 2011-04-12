Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9p3A-0002WL-No
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 21:39:20 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Q9p36-0003wW-Ev
	for grub-devel@gnu.org; Tue, 12 Apr 2011 21:39:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Q9nDo-0005l7-OY
	for grub-devel@gnu.org; Tue, 12 Apr 2011 19:42:13 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:59656)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1Q9nDo-0005fQ-Ja
	for grub-devel@gnu.org; Tue, 12 Apr 2011 19:42:12 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	p3CNg8Iq005178
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 23:42:09 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	p3CNg7xh006388
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 23:42:07 GMT
Received: from abhmt002.oracle.com (abhmt002.oracle.com [141.146.116.11])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p3CNg7Rl012815
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 18:42:07 -0500
Received: from [10.45.108.211] (/166.205.138.79)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 12 Apr 2011 16:42:07 -0700
References: <BANLkTikRZbvY6BNWGj=gT=qPQUP9ywu+dw@mail.gmail.com>
	<4DA3F9B4.8020001@gmail.com>
In-Reply-To: <4DA3F9B4.8020001@gmail.com>
Mime-Version: 1.0 (iPhone Mail 8G4)
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8
Message-Id: <564F3238-231E-4F24-B186-FF4FABEDED0C@oracle.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
X-Mailer: iPhone Mail (8G4)
From: Seth Goldberg <seth.goldberg@oracle.com>
Subject: Re: Issues with grub.cfg
Date: Tue, 12 Apr 2011 13:41:58 -1000
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Source-IP: acsmt356.oracle.com [141.146.40.156]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090206.4DA4E350.0040:SCFSTAT5015188,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 148.87.113.121
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Apr 2011 01:39:19 -0000

It has been fixed and should boot fine with the latest opensolaris release.

On Apr 11, 2011, at 9:05 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko<phco=
der@gmail.com> wrote:

> On 12.04.2011 08:48, Harshit Jain wrote:
>>=20
>> 1) GRUB shell is able to detect the label 'rpool' for booting
>> Openindiana. However, on selecting menuentry named 'Solaris' computer
>> reboots without giving any output.
> This one is because of the bug in 32-bit Opensolaris kernel. I thought
> they already fixed it. Following patch will ignore bogus values in
> multiboot header:
>=20
> =3D=3D=3D modified file 'grub-core/loader/i386/multiboot_mbi.c'
> --- grub-core/loader/i386/multiboot_mbi.c       2010-09-29 21:51:12 +0000
> +++ grub-core/loader/i386/multiboot_mbi.c       2010-12-18 13:31:58 +0000
> @@ -101,7 +101,7 @@
>                         "unsupported flag: 0x%x", header->flags);
>     }
>=20
> -  if (header->flags & MULTIBOOT_AOUT_KLUDGE)
> +  if (0)//(header->flags & MULTIBOOT_AOUT_KLUDGE)
>     {
>       int offset =3D ((char *) header - buffer -
>                    (header->header_addr - header->load_addr));
>=20
>=20
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

