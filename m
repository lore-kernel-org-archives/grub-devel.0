Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YiG8s-00060H-Ou
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2015 01:45:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YiG8q-00060A-Rc
	for grub-devel@gnu.org; Wed, 15 Apr 2015 01:45:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YiG8n-0000vj-LW
	for grub-devel@gnu.org; Wed, 15 Apr 2015 01:45:40 -0400
Received: from nk11p03mm-asmtpout001.mac.com ([17.158.232.236]:53444
	helo=nk11p03mm-asmtp001.mac.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YiG8n-0000q4-CT
	for grub-devel@gnu.org; Wed, 15 Apr 2015 01:45:37 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMU00AET2MUP800@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Wed, 15 Apr 2015 05:44:58 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-15_02:2015-04-14, 2015-04-15,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504150052
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH] grub-core/lib/libgcrypt/cipher/rijndael.c 2 warnings.
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150415081624.6014914d@opensuse.site>
Date: Wed, 15 Apr 2015 08:44:54 +0300
Content-transfer-encoding: quoted-printable
Message-id: <9EB42EC0-450F-4AFB-87A8-BB99BEDA2BCA@me.com>
References: <7D74EDB8-7B51-4E03-BD9C-61F77B5E064C@me.com>
	<20150413195658.4f27ea42@opensuse.site>
	<D3FEC588-7151-409B-930B-CDE275003B7B@me.com>
	<20150415081624.6014914d@opensuse.site>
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
X-List-Received-Date: Wed, 15 Apr 2015 05:45:41 -0000


> On 15.04.2015, at 8:16, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Mon, 13 Apr 2015 20:32:53 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> hi!
>>=20
>> just checked the  git://git.gnupg.org/libgcrypt.git - apparently it =
has been changed compared to one included in grub; the int i versus =
unsigned keylen is still there (visual inspection), the { }  were =
inserted to if (0) ; statement.=20
>>=20
>> so second half is already fixed.  I did report the signed/unsigned =
compare issue to gcrypt-devel, but then the question is about updating =
libcgrypt in grub;=20
>=20
> It gets updated every now and then. "Upstream first" makes sure that =
if
> we add local patch it won't be lost next time library is pulled in.
>=20
> Just to be sure - these are just warnings, right? They do not cause
> build failure or any regression?


they are just warnings, yes, and *can* cause problems if the -Werror is =
used. which is the case in some build environments.

anyhow, as I wrote, I did report signed vs unsigned issue to upstream, I =
haven=E2=80=99t seen any responses yet.

rgds,
toomas=

