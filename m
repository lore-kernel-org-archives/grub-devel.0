Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YhiEb-0006G2-4w
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2015 13:33:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40026)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YhiEY-0006Fn-Lb
	for grub-devel@gnu.org; Mon, 13 Apr 2015 13:33:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YhiEV-0004xE-Az
	for grub-devel@gnu.org; Mon, 13 Apr 2015 13:33:18 -0400
Received: from nk11p03mm-asmtp001.mac.com ([17.158.232.236]:35960)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YhiEV-0004x5-55
	for grub-devel@gnu.org; Mon, 13 Apr 2015 13:33:15 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMR000DQA2UUP20@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Mon, 13 Apr 2015 17:32:58 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-13_04:2015-04-10, 2015-04-13,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504130148
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH] grub-core/lib/libgcrypt/cipher/rijndael.c 2 warnings.
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150413195658.4f27ea42@opensuse.site>
Date: Mon, 13 Apr 2015 20:32:53 +0300
Content-transfer-encoding: quoted-printable
Message-id: <D3FEC588-7151-409B-930B-CDE275003B7B@me.com>
References: <7D74EDB8-7B51-4E03-BD9C-61F77B5E064C@me.com>
	<20150413195658.4f27ea42@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 13 Apr 2015 17:33:19 -0000

hi!

just checked the  git://git.gnupg.org/libgcrypt.git - apparently it has =
been changed compared to one included in grub; the int i versus unsigned =
keylen is still there (visual inspection), the { }  were inserted to if =
(0) ; statement.=20

so second half is already fixed.  I did report the signed/unsigned =
compare issue to gcrypt-devel, but then the question is about updating =
libcgrypt in grub; the reason I have posted this fix is to get warnings =
cleared to make illumos build system happy with as little local fixes as =
possible=E2=80=A6 well, of course i can just keep this commit in my =
local branch anyhow.

btw, I also have rather large update in queue, zfs module rework. I =
suppose its not good idea directly to list, are there alternative ways?

rgds,
toomas


> On 13.04.2015, at 19:56, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Mon, 13 Apr 2015 13:47:11 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>> hi!
>>=20
>> first warning is about comparing signed int with unsigned (int i, =
unsigned keylen), second warning is suggesting to use { } around the =
block.
>>=20
>> after this update, the grub-core/lib/libgcrypt-grub needs to be =
re-populated.
>>=20
>> rgds,
>> toomas
>>=20
>=20
> well, this is is external project and policy is normally to fix such
> issues upstream. Could you check if this is fixed in current =
libgcrypt?
> If not could you report it there?


