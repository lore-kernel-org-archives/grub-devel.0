Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VFKjV-0001at-32
	for mharc-grub-devel@gnu.org; Fri, 30 Aug 2013 05:11:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47158)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <J.Witvliet@mindef.nl>) id 1VFKjM-0001Wk-VF
	for grub-devel@gnu.org; Fri, 30 Aug 2013 05:11:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <J.Witvliet@mindef.nl>) id 1VFKjI-0006h2-OG
	for grub-devel@gnu.org; Fri, 30 Aug 2013 05:11:00 -0400
Received: from mx3-out.mindef.nl ([217.169.229.19]:59413)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <J.Witvliet@mindef.nl>) id 1VFKjI-0006fj-EZ
	for grub-devel@gnu.org; Fri, 30 Aug 2013 05:10:56 -0400
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
Received: from somewhere by someone
From: <J.Witvliet@mindef.nl>
To: <grub-devel@gnu.org>
Date: Fri, 30 Aug 2013 11:10:39 +0200
Subject: RE: LUKS Encryption and Fingerprint readers?
References: <520D06F7.5030900@iam.tj>
	<20130829141327.25173ac9@crass-Ideapad-Z570>
	<20130829202042.F058E193308@jmr5021.mindef.local>
In-Reply-To: <20130829202042.F058E193308@jmr5021.mindef.local>
Accept-Language: en-US, nl-NL
Content-Language: en-US
acceptlanguage: en-US, nl-NL
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Message-Id: <20130830091044.38CAE17CCB5@mx3-out.mindef.nl>
X-detected-operating-system: by eggs.gnu.org: Mac OS X 10.x
X-Received-From: 217.169.229.19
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
X-List-Received-Date: Fri, 30 Aug 2013 09:11:05 -0000

-----Original Message-----
From: grub-devel-bounces+j.witvliet=3Dmindef.nl@gnu.org [mailto:grub-devel-=
bounces+j.witvliet=3Dmindef.nl@gnu.org] On Behalf Of TJ
Sent: Thursday, August 29, 2013 10:20 PM
To: grub-devel@gnu.org
Subject: Re: LUKS Encryption and Fingerprint readers?

On 29/08/13 20:13, Glenn Washburn wrote:
> On Thu, 15 Aug 2013 17:51:03 +0100
> TJ <grub-devel@iam.tj> wrote:
>=20
>> So I'd like to know what support for key-files and/or fingerprint
>> reading is/could be as input for LUKS unlocking?
>>
>> My other thought, to keep things simple, is to encrypt the entire
>> hard drive and install GRUB and the /boot/ files on the removable USB
>> key. More clunky but maybe easier to achieve.
>=20
> Based on this comment I assume you currently have an unencrypted boot
> area on the harddrive and using an initrd.

I've been using a classical unencrypted boot-loader and kernel/initrd with =
LUKS key-file protected file-systems on the servers and desktops.

I've recently decided to standardise on a single model laptop, the Dell XPS=
 m1530, which includes a fingerprint reader. A primary reason for selecting=
 this model is its 3 mini-PCIe internal slots and
good range of external interfaces, coupled with 8GB RAM, VDPAU-supporting N=
vidia 8600M, 1920x1200 LCD, Blue-ray disc, proper MMC card reader, and Expr=
essCard/54. The laptops are easy to strip down and
repair and parts are cheap and easy to come-by.

The fingerprint reader is quite useful for trivial unlock and sudo authoris=
ation and that made me think maybe more use could be made of it. The points=
 about fingerprints being lifted from the keys to
unlock it hadn't occurred to me - that'd be silly so I'm now moving to whol=
e-disc encryption with the boot-loader, kernel, and initrd on a key-fob USB.

I'd still like GRUB to be able to read a key-file rather than a typed pass-=
phrase, and have the key-file hidden on a (second) small (1GB) randomised-d=
ata USB flash device (no file-system) so even the
operator can't be sure where to find the bytes that unlock it.

If we can figure it out we'd like to be able to configure/unlock different =
LVM volumes based on which LUKS slot is used to unlock, too, and log the LU=
KS attempts from GRUB.

Tall order I know, but the technology is there - we just have to join it up!

-----Original Message-----

Hi TJ,

Are you very sure wanting this?
Some time ago i=B4ve been experimenting with fingerprints, and the result w=
as not encouraging...
From security point of view no that many problems (besides all well known g=
eneral issue=B4s with fingerprints).
I mean no false positive=B4s, but the huge amount of false-negatives:  nine=
 times out of ten, I did not recognize correctly. Always glad I could still=
 use  username & pwd.
As I was testing on IBM-Lenovo laptops, I think (hope) that those readers w=
ere of decent quality...

So unless the quality of the readers has improved drastically last five yea=
rs, you better think twice before embarking on such trip...

Hw




______________________________________________________________________
Dit bericht kan informatie bevatten die niet voor u is bestemd. Indien u ni=
et de geadresseerde bent of dit bericht abusievelijk aan u is toegezonden, =
wordt u verzocht dat aan de afzender te melden en het bericht te verwijdere=
n. De Staat aanvaardt geen aansprakelijkheid voor schade, van welke aard oo=
k, die verband houdt met risico's verbonden aan het electronisch verzenden =
van berichten.

This message may contain information that is not intended for you. If you a=
re not the addressee or if this message was sent to you by mistake, you are=
 requested to inform the sender and delete the message. The State accepts n=
o liability for damage of any kind resulting from the risks inherent in the=
 electronic transmission of messages.

