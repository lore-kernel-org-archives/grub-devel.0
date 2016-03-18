Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agvFp-0007kH-DD
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 10:19:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1agvFk-0007is-Fm
	for grub-devel@gnu.org; Fri, 18 Mar 2016 10:19:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1agvFe-0006WT-5f
	for grub-devel@gnu.org; Fri, 18 Mar 2016 10:19:48 -0400
Received: from pv33p03im-asmtp002.me.com ([17.143.180.11]:49745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1agvFd-0006WM-Vv
	for grub-devel@gnu.org; Fri, 18 Mar 2016 10:19:42 -0400
Received: from [172.20.10.3] (220-47-71-217.dyn.estpak.ee [217.71.47.220])
	by pv33p03im-asmtp002.me.com
	(Oracle Communications Messaging Server 7.0.5.36.0 64bit (built Sep 8
	2015))
	with ESMTPSA id <0O48007PBNS2KT00@pv33p03im-asmtp002.me.com> for
	grub-devel@gnu.org; Fri, 18 Mar 2016 14:19:26 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-03-18_07:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1015 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1510270003 definitions=main-1603180198
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 9.2 \(3112\))
Subject: Re: sparc64 network autoconfiguration
From: Toomas Soome <tsoome@me.com>
In-reply-to: <CAA91j0UcX-3GsSHBnzw5-mL-EVgG9Am7mJoWTP898EMfD35D6w@mail.gmail.com>
Date: Fri, 18 Mar 2016 16:19:13 +0200
Content-transfer-encoding: quoted-printable
Message-id: <2D2BAA40-DC1B-4984-BDA2-763994C87206@me.com>
References: <CAA91j0UDbSvAcgdNGPw==cptWuQkhb63RtGB7v2mXbLpgy1aLQ@mail.gmail.com>
	<CAEaD8JO33mKRn0NA-JgrLS6g7_oP9DnVvt-BV9_w8+Dei8XXfw@mail.gmail.com>
	<CAA91j0UZ12ORQi4A-uqBtsZgL6O2d_RAdmhk0WkjtHNuZuFxXw@mail.gmail.com>
	<56EBCF3E.3000104@oracle.com>
	<CAA91j0VLQF_XVVL2krKxxqF+T42HMNSDBSNTy_dA0z3ZAQsdcQ@mail.gmail.com>
	<EBE0D03A-663B-4448-B9A2-D403587130B5@me.com>
	<CAA91j0UcX-3GsSHBnzw5-mL-EVgG9Am7mJoWTP898EMfD35D6w@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3112)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.143.180.11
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
X-List-Received-Date: Fri, 18 Mar 2016 14:19:52 -0000


> On 18. m=C3=A4rts 2016, at 13:25, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
>=20
> On Fri, Mar 18, 2016 at 1:14 PM, Toomas Soome <tsoome@me.com> wrote:
>>=20
>>> On 18. m=C3=A4rts 2016, at 11:54, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
>>>=20
>>> On Fri, Mar 18, 2016 at 12:49 PM, Stanislav Kholmanskikh
>>> <stanislav.kholmanskikh@oracle.com> wrote:
>>>> Hi!
>>>>=20
>>>>=20
>>>> On 03/18/2016 11:30 AM, Andrei Borzenkov wrote:
>>>>>=20
>>>>> On Fri, Mar 18, 2016 at 11:07 AM, Vladimir 'phcoder' Serbinenko
>>>>> <phcoder@gmail.com> wrote:
>>>>>>=20
>>>>>>=20
>>>>>>=20
>>>>>> Le ven. 18 mars 2016 08:30, Andrei Borzenkov =
<arvidjaar@gmail.com> a
>>>>>> =C3=A9crit :
>>>>>>>=20
>>>>>>>=20
>>>>>>> Documentation says
>>>>>>>=20
>>>>>>> On sparc64 GRUB is unable to determine which server it was =
booted from.
>>>>>>>=20
>>>>>>> Could someone clarify what it means here? sparc64 is ieee1275 =
that
>>>>>>> supports auto configuration for network boot - at least, it has =
code
>>>>>>> to do it. So far the only platform where it is not possible =
seems to
>>>>>>> be uboot (which is also missing from Platform limitations =
section).
>>>>>>=20
>>>>>>=20
>>>>>> AFAIR sparc 64 doesn't provide fields code for ieee1275 depends =
on.
>>>>>> Moreover
>>>>>> sparc64 doesn't support booting via dhcp and works thorough rarp =
instead
>>>>>=20
>>>>>=20
>>>>>=20
>>>>> Strictly speaking they boot via bootparams protocol, RARP is used =
for
>>>>> initial IP auto-configuration. Sun/Oracle servers support DHCP =
boot
>>>>> for quite some time; actually it is mandatory for Solaris 11 AI
>>>>> (automated installer). I am not sure whether they export this
>>>>> information in OBP though.
>>>>>=20
>>>>> Someone from Oracle listening here?
>>>>=20
>>>>=20
>>>> I can't say for Oracle HW in general, but on T4, T5, T7 machines =
booting via
>>>> DHCP/TFTP is supported, for example via 'boot net:dhcp'.
>>>>=20
>>>=20
>>> Sure, but is content of DHCP ACK available to GRUB (see
>>> =
grub-core/net/drivers/ieee1275/ofnet.c:grub_ieee1275_net_config_real())
>>> - i.e. can GRUB do autoconfiguration of network interface used to =
load
>>> it based on information from firmware?
>>>=20
>>=20
>> the ack is saved in /chosen-bootreply in forth code. (google =
/chosen-bootreply openboot does some hints in openboot source in =
coreboot.org).
>>=20
>=20
> We are currently looking for the following properties on =
/chosen/bootpath
>=20
> bootp_response_properties[] =3D
>  {
>    { .name =3D "bootp-response", .offset =3D 0},
>    { .name =3D "dhcp-response", .offset =3D 0},
>    { .name =3D "bootpreply-packet", .offset =3D 0x2a},
>  };
>=20
>=20
> As I understand this does not cover sparc, it need additional code to
> parse different node, right?
>=20

To be sure one really has to just verify what/how different it is. The =
thing is, much of the code around is based on opensourced T1/T2 sources =
and obviously have started to live life of its own but the core logic =
should be similar still. Also the T2 sources are still downloadable, =
even as searching out the actual download link may be a bit of the =
issue.=20

rgds,
toomas



