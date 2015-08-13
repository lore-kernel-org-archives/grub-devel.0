Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZPwft-0004a1-Ln
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2015 13:52:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44456)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1ZPwfr-0004YM-CG
	for grub-devel@gnu.org; Thu, 13 Aug 2015 13:52:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1ZPwfm-0007EI-BA
	for grub-devel@gnu.org; Thu, 13 Aug 2015 13:52:19 -0400
Received: from pv33p03im-asmtp001.me.com ([17.143.180.10]:51717)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1ZPwfl-0007E0-V4
	for grub-devel@gnu.org; Thu, 13 Aug 2015 13:52:14 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by pv33p03im-asmtp001.me.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Mar 31
	2015))
	with ESMTPSA id <0NT1004638ARAP00@pv33p03im-asmtp001.me.com> for
	grub-devel@gnu.org; Thu, 13 Aug 2015 17:52:06 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.14.151,1.0.33,0.0.0000
	definitions=2015-08-13_08:2015-08-13, 2015-08-13,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1508130266
Content-type: text/plain; charset=us-ascii
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2102\))
Subject: Re: Bug with the locale path
From: Toomas Soome <tsoome@me.com>
In-reply-to: <55CCD888.8040808@gmail.com>
Date: Thu, 13 Aug 2015 20:52:02 +0300
Content-transfer-encoding: quoted-printable
Message-id: <885369DA-FDEE-4FB7-8C00-6336C4C1734C@me.com>
References: <55CC3134.5020706@gmx.li> <55CCD888.8040808@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2102)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.143.180.10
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
X-List-Received-Date: Thu, 13 Aug 2015 17:52:20 -0000


it (was?) issue when translations were not imported before =
configure/build. if you have translations imported, then the locale path =
will be populated with messages files and therefore the directory is =
created.

rgds,
toomas


> On 13.08.2015, at 20:48, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
>=20
>=20
> On 13.08.2015 08:55, Goofy wrote:
>> Hello,
>>=20
>> i play around with the grub 2.02~Beta2 and i think there is a litte =
bug ?
>> i configure the paket with the following line
>> ./configure --prefix=3D  --datarootdir=3D/usr/share
>> --localedir=3D/usr/share/locale
>>=20
>> but if i want to install grub with
>>=20
>> # grub-install /dev/sda
>> Installing for i386-pc platform.
>> grub-install: warning: cannot open directory =
`/usr/local/share/locale':
>=20
> I can't reproduce it using current GIT master so I assume it is fixed =
in the meantime.
>=20
>> File or Directory not found
>>=20
>> but in the config.log is
>>=20
>> ....
>>   $ ./configure --prefix=3D --datarootdir=3D/usr/share
>> --localedir=3D/usr/share/locale
>>=20
>> ....
>>=20
>> localedir=3D'/usr/share/locale'
>> #define LOCALEDIR "/usr/share/locale"
>>=20
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


