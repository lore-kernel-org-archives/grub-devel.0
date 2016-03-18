Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agr9C-0004oa-8V
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 05:56:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51202)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1agr99-0004oA-Nn
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:56:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1agr94-00084j-Ot
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:56:43 -0400
Received: from pv33p03im-asmtp001.me.com ([17.143.180.10]:59861)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1agr94-00082z-IJ
	for grub-devel@gnu.org; Fri, 18 Mar 2016 05:56:38 -0400
Received: from [88.196.10.172] (172-10-196-88.dyn.estpak.ee [88.196.10.172])
	by pv33p03im-asmtp001.me.com
	(Oracle Communications Messaging Server 7.0.5.36.0 64bit (built Sep 8
	2015))
	with ESMTPSA id <0O4800I94BL1II40@pv33p03im-asmtp001.me.com> for
	grub-devel@gnu.org; Fri, 18 Mar 2016 09:56:33 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-03-18_06:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1015 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1510270003 definitions=main-1603180140
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 9.2 \(3112\))
Subject: Re: sparc64 network autoconfiguration
From: Toomas Soome <tsoome@me.com>
In-reply-to: <56EBCF3E.3000104@oracle.com>
Date: Fri, 18 Mar 2016 11:55:48 +0200
Content-transfer-encoding: quoted-printable
Message-id: <B9286E3F-1A48-4DC6-B0B6-6C311324FE26@me.com>
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
	<CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
	<CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
	<56EBCF3E.3000104@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3112)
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
X-List-Received-Date: Fri, 18 Mar 2016 09:56:44 -0000


> On 18. m=C3=A4rts 2016, at 11:49, Stanislav Kholmanskikh =
<stanislav.kholmanskikh@oracle.com> wrote:
>=20
> Hi!
>=20
> On 03/18/2016 11:30 AM, Andrei Borzenkov wrote:
>> On Fri, Mar 18, 2016 at 11:07 AM, Vladimir 'phcoder' Serbinenko
>> <phcoder@gmail.com> wrote:
>>>=20
>>>=20
>>> Le ven. 18 mars 2016 08:30, Andrei Borzenkov <arvidjaar@gmail.com> a =
=C3=A9crit :
>>>>=20
>>>> Documentation says
>>>>=20
>>>> On sparc64 GRUB is unable to determine which server it was booted =
from.
>>>>=20
>>>> Could someone clarify what it means here? sparc64 is ieee1275 that
>>>> supports auto configuration for network boot - at least, it has =
code
>>>> to do it. So far the only platform where it is not possible seems =
to
>>>> be uboot (which is also missing from Platform limitations section).
>>>=20
>>> AFAIR sparc 64 doesn't provide fields code for ieee1275 depends on. =
Moreover
>>> sparc64 doesn't support booting via dhcp and works thorough rarp =
instead
>>=20
>>=20
>> Strictly speaking they boot via bootparams protocol, RARP is used for
>> initial IP auto-configuration. Sun/Oracle servers support DHCP boot
>> for quite some time; actually it is mandatory for Solaris 11 AI
>> (automated installer). I am not sure whether they export this
>> information in OBP though.
>>=20
>> Someone from Oracle listening here?
>=20
> I can't say for Oracle HW in general, but on T4, T5, T7 machines =
booting via DHCP/TFTP is supported, for example via 'boot net:dhcp'.
>=20
> In our group we do load grub2 via dhcp/tftp. There were some issues, =
but in general this scheme works fine. I hope patches for these issues =
will be sent here soon.
>=20
> Thanks.
>=20
>=20

basically all sun4u and sun4v support dhcp boot (assuming up to date =
firmware).

rgds,
toomas


