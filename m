Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cBOjL-0000AG-Ji
	for mharc-grub-devel@gnu.org; Mon, 28 Nov 2016 11:24:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54503)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1cBOjJ-0000A4-OK
	for grub-devel@gnu.org; Mon, 28 Nov 2016 11:24:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1cBOjE-0004LB-Th
	for grub-devel@gnu.org; Mon, 28 Nov 2016 11:24:33 -0500
Received: from st13p35im-asmtp004.me.com ([17.164.199.67]:38893)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <tsoome@me.com>) id 1cBOjE-0004KJ-ME
	for grub-devel@gnu.org; Mon, 28 Nov 2016 11:24:28 -0500
Received: from process-dkim-sign-daemon.st13p35im-asmtp004.me.com by
	st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	id <0OHD003001GNC400@st13p35im-asmtp004.me.com> for grub-devel@gnu.org;
	Mon, 28 Nov 2016 16:24:27 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=me.com; s=4d515a;
	t=1480350267; bh=ien3RRHcQpaOH6L/pnaNumYBU0q4JZaFVCz3+OIpkao=;
	h=Content-type:MIME-version:Subject:From:Date:Message-id:To;
	b=rjdJOGUeu8UhMptEHrjZXW7lS+ytkXgiR5F8S2BGdNfalLV7y4ot+rIpcWv7tD+IU
	Fea091KHIpgJHa5/Kf1/xCWx9qWhLSDEhfPQmqHNQkdXxt1MT5BzieECxrMIEP4GN+
	MfRHTptWmHbP9II/uWWcvgDId2Rkb+5qWszV3GAPU5KOjGk/BZLctLR1LFMaNcLYyn
	tBBSnbp8GfstGKS/h/mnrvrW7xeqgD390lCpypOaHflEqYxAsRx2b02B/4s+gO56DZ
	/K63FFpO1/BX9TPTt1RQz/GNOpspCtL6SRy42XJUez7KCksX5MXzGQvi38T146rGnt
	/HqPRw0eJD/zA==
Received: from nazgul.lan (220-90-235-80.dyn.estpak.ee [80.235.90.220])
	by st13p35im-asmtp004.me.com
	(Oracle Communications Messaging Server 7.0.5.38.0 64bit (built Feb 26
	2016))
	with ESMTPSA id <0OHD00NE31KMMM50@st13p35im-asmtp004.me.com>; Mon,
	28 Nov 2016 16:24:26 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:,,
	definitions=2016-11-28_04:,, signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	clxscore=1034 suspectscore=2 malwarescore=0 phishscore=0 adultscore=0
	bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1603290000 definitions=main-1611280270
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 10.1 \(3251\))
Subject: Re: [MULTIBOOT2 DOC PATCH v2 05/11] multiboot2: Add description of
	support for EFI boot services
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20161128154657.GA1485@router-fw-old.local.net-space.pl>
Date: Mon, 28 Nov 2016 18:24:22 +0200
Cc: The development of GNU GRUB <grub-devel@gnu.org>, jgross@suse.com,
	eric.snowberg@oracle.com, Andrei Borzenkov <arvidjaar@gmail.com>,
	andrew.cooper3@citrix.com, seth.goldberg@oracle.com,
	=?utf-8?Q?Vladimir_=27=CF=86-coder/phcoder=27_Serbinenko?=
	<phcoder@gmail.com>, xen-devel@lists.xenproject.org
Content-transfer-encoding: quoted-printable
Message-id: <9C86839A-AEED-413F-AA3C-8B10AD666BC8@me.com>
References: <1480020010-18421-1-git-send-email-daniel.kiper@oracle.com>
	<1480020010-18421-6-git-send-email-daniel.kiper@oracle.com>
	<BAA7C4EA-0E4D-4466-B9A0-2743D898DBE7@me.com>
	<20161128154657.GA1485@router-fw-old.local.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3251)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 17.164.199.67
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Nov 2016 16:24:34 -0000


> On 28. nov 2016, at 17:46, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> Hi Toomas,
>=20
> Thank you for comments.
>=20
> On Thu, Nov 24, 2016 at 11:47:48PM +0200, Toomas Soome wrote:
>> There is still the same confusion as with entry address tag 7; the =
diagram has
>=20
> I suppose that you thought about tag type 3.
>=20

Yes, sorry:)

>> u_virt, yet the text does claim it is physical address. Sure, it is =
assumed the
>> identity mapping, but still those names are creating confusion.
>=20
> If yes then I agree that u_virt should be changed to u_phys. Though =
maybe in
> longterm we should define tags for every architecture separately with =
types
> specific for a given architecture. Then we should avoid most of such =
confusions.
> I hope=E2=80=A6
>=20
>> Moreover, the EFI32 and EFI64 have different address sizes (32 versus =
64 bit),
>> yet there is the same type: u_virt - so it hints the upper part of =
the 64bit
>> address is ignored, but its not really clear from the text???
>=20
> It is clear that it should be u_phys or u32 for EFI i386. Though I am =
not sure
> about EFI amd64 right now. Potentially it could be u64. However, I =
assume (at
> least right now; and current GRUB implementation works in that way) =
that the boot
> loader cannot put any part of an image higher than 4 GiB - 1 (well, I =
agree that
> it should be mentioned in spec). Even on EFI amd64 platform. This is =
because still
> some of the image boot code can be executed in 32-bit mode. We have =
such situation
> in Xen. So, from this point of view 32-bit entry_addr in tag type 9 is =
sufficient.
> Though I can agree that we should anticipate support for full 64-bit =
images.
> I think that it is possible (but not implemented yet). We should add =
to spec tag
> which says: yes, I am 64-bit image. Then the image may provide =
relevant 64-bit
> equivalent tags (defined properly in spec). So, in this case we should =
have in spec
> another EFI amd64 tag which has 64-bit entry_addr. This way various =
boot code types
> (32-bit and 64-bit) may coexist without any issue in one image and =
boot loader may
> choose supported one. Does it make sense?
>=20
> Daniel


Well, yes, I know about 4GB practical limit, and thats why I think =
it=E2=80=99s ok to use 32bit address there - just I wanted to point out =
that it may be good idea to have it explicitly noted.

rgds,
toomas=

