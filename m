Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag8Vl-0005fZ-1V
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 06:17:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48344)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1ag8Vi-0005cq-F5
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:17:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1ag8Vc-00085G-H7
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:17:02 -0400
Received: from pv33p03im-asmtp002.me.com ([17.143.180.11]:37550)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1ag8Vc-000836-BS
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:16:56 -0400
Received: from [88.196.10.186] (186-10-196-88.dyn.estpak.ee [88.196.10.186])
	by pv33p03im-asmtp002.me.com
	(Oracle Communications Messaging Server 7.0.5.36.0 64bit (built Sep 8
	2015))
	with ESMTPSA id <0O44003HLN4FQW40@pv33p03im-asmtp002.me.com> for
	grub-devel@gnu.org; Wed, 16 Mar 2016 10:16:42 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-03-16_03:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1011 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1510270003 definitions=main-1603160147
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 9.2 \(3112\))
Subject: Re: [GRUB2 PATCH v4 3/4 - FOR REVIEW ONLY] multiboot2: Do not pass
	memory maps to image if EFI boot services are enabled
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20160316100214.GF31771@olila.local.net-space.pl>
Date: Wed, 16 Mar 2016 12:14:37 +0200
Content-transfer-encoding: quoted-printable
Message-id: <D5F25A44-6157-46FB-B717-A7ED06FD01C8@me.com>
References: <1458055562-24950-1-git-send-email-daniel.kiper@oracle.com>
	<1458055562-24950-4-git-send-email-daniel.kiper@oracle.com>
	<20160315234646.GE29495@char.us.oracle.com>
	<20160316100214.GF31771@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3112)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 17.143.180.11
Cc: jgross@suse.com, eric.snowberg@oracle.com, stefano.stabellini@eu.citrix.com,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	andrew.cooper3@citrix.com, cardoe@cardoe.com,
	pgnet.dev@gmail.com, roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com,
	=?utf-8?Q?Vladimir_=27=CF=86-coder/phcoder=27_Serbinenko?=
	<phcoder@gmail.com>, xen-devel@lists.xenproject.org,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org, seth.goldberg@oracle.com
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
X-List-Received-Date: Wed, 16 Mar 2016 10:17:03 -0000


> On 16. m=C3=A4rts 2016, at 12:02, Daniel Kiper =
<daniel.kiper@oracle.com> wrote:
>=20
> On Tue, Mar 15, 2016 at 07:46:46PM -0400, Konrad Rzeszutek Wilk wrote:
>> On Tue, Mar 15, 2016 at 04:26:00PM +0100, Daniel Kiper wrote:
>>> Do not pass memory maps to image if it asked for EFI boot services.
>>=20
>> .. I would change this sentence a bit.
>>=20
>> If image requested EFI boot services then skip multiboot2 memory =
maps.
>>=20
>>> Main reason for not providing maps is because they will likely be
>>> invalid. We do a few allocations after filling them, e.g. for =
relocator
>>> needs. Usually we do not care as we would already finish boot =
services.
>>=20
>> s/would already finish/would have finished/ ?
>>=20
>>> If we keep boot services then it is easier to not provide maps. =
However,
>>=20
>> s/easier/safer?/
>>=20
>>> if image needs memory maps and they are not provided by bootloader =
then
>>> it should get them itself just before ExitBootServices() call.
>>=20
>> s/them// ?
>>=20
>> That is making an assumption that the user of Multiboot2 + EFI will
>> do this. Which is OK since only Xen is using it.. but is this
>> inline with the spec? Can you ignore not providing this information?
>=20
> AIUI, spec does not require that anything must be provided. Of course
> on every platform GRUB2 should provide minimal set of system =
information
> to properly boot loaded image. However, docs does not say which set =
make
> sense or not. This is role of image to know what it requires to =
properly
> run on a given platform. And I think that it make sense.
>=20
>> That aside - why not sync the multiboot memory map with what
>> the EFI one will be? Or is it too to complex to move the memory map
>> creation to a later phase of the bootup?
>=20
> IIRC, GRUB2 does some allocations after getting memory map and it is
> quite complicated to change that.
>=20
>> Wish there was some multboot memory map flag indicating =
'STALE-CHECK-EFI'..
>=20
> Why provide map which is invalid and must be verified with something =
else?
> Let's ignore (do not provide) invalid data and use correct one without
> any additional (unneeded) checks.
>=20

If you are *not* calling exit efi boot services from grub, there is no =
sense to provide EFI memory map at all, because to exit boot services =
[from OS], you *have to* fetch current memory map to get the map key to =
exit boot services.

basically it means, if BS is not disabled and grub is still providing =
EFI memory map, the OS has to assume this map is not valid - which is =
bad and better not to provide (potentially) invalid data in first place.

rgds,=20
toomas=

