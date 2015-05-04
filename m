Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YpARS-0006E3-Tg
	for mharc-grub-devel@gnu.org; Mon, 04 May 2015 03:05:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YpARL-0005yJ-NS
	for grub-devel@gnu.org; Mon, 04 May 2015 03:05:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YpACH-0004W8-Qd
	for grub-devel@gnu.org; Mon, 04 May 2015 02:49:49 -0400
Received: from nk11p03mm-asmtp002.mac.com ([17.158.232.237]:33913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1YpACH-0004W3-KO
	for grub-devel@gnu.org; Mon, 04 May 2015 02:49:45 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp002.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NNT00695CAS7N10@nk11p03mm-asmtp002.mac.com> for
	grub-devel@gnu.org; Mon, 04 May 2015 06:49:44 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-05-04_01:2015-05-04, 2015-05-03,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1505040081
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH 5/5] zfs extensible_dataset and large_blocks feature
	support
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150504073237.34f1952a@opensuse.site>
Date: Mon, 04 May 2015 09:49:39 +0300
Content-transfer-encoding: quoted-printable
Message-id: <2D9FA5E8-9271-4A70-975C-7453D5588F48@me.com>
References: <D4DEDCE6-A44A-4EBE-8ECB-DC5BA807D103@me.com>
	<20150419224040.44ec3e70@opensuse.site>
	<9505B405-2124-4FCC-9527-41C5BE5B045A@me.com>
	<20150420064023.277228f2@opensuse.site>
	<E00F830D-925C-4922-A569-F343C4AF38FF@me.com>
	<20150503222358.2431549d@opensuse.site>
	<44E34C2C-8A51-46C1-9BAF-6F36AFE04181@me.com>
	<20150504073237.34f1952a@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.237
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 04 May 2015 07:05:24 -0000


> On 04.05.2015, at 7:32, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Sun, 03 May 2015 22:47:40 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>>=20
>>> On 03.05.2015, at 22:23, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>>=20
>>>>>=20
>>>>=20
>>>> they do implement read support extensible dataset=E2=80=A6 instead =
of fixed DMU types they dont specify type, making it possible to use fat =
zap objects from bonus area.=20
>>>>=20
>>>> reference commit:
>>>> =
https://github.com/illumos/illumos-gate/commit/2acef22db7808606888f8f92715=
629ff3ba555b9
>>>>=20
>>>=20
>>> OK; just to be sure - there are several remaining uses of
>>> DMU_OT_DSL_DATASET and DMU_OT_DSL_DIR; are these intentional?
>>=20
>>=20
>> they *should* be ok. at least browsing and loading files from =
datasets haven=E2=80=99t revealed other instances over the test time. =
but problem is, the cases of zapify (when =E2=80=9Cnormal=E2=80=9D =
structure is wrapped as zap object) I have seen, have been related to =
datasets using >128k recordsize, and its possible some cases may have =
been missed - the grub zfs code and real zfs code are not exactly easy =
to compare. at least so far I haven=E2=80=99t seen bugs related to this =
nor received any reports. the basic symptom can be either message about =
wrong type or =E2=80=9Cmissing=E2=80=9D directory entry in listing.
>>=20
>=20
>=20
> Can https://savannah.gnu.org/bugs/?44448 be somehow related?

without grub debug=3Dzfs its impossible to say - guessing there is not =
really helpful:) altho in general, feature check for label should =
generate error message if pool has enabled features not supported by =
version of grub used there.

basically, my first suggestion to cases like that is to set debug=3Dzfs =
in grub and ask user to provide that debug output.

rgds,
toomas



