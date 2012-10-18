Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TOufy-0006AM-UY
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2012 14:18:34 -0400
Received: from eggs.gnu.org ([208.118.235.92]:32870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TOufs-00066X-5r
	for grub-devel@gnu.org; Thu, 18 Oct 2012 14:18:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TOufq-0001dZ-Kd
	for grub-devel@gnu.org; Thu, 18 Oct 2012 14:18:28 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:53905)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TOufq-0001Zo-BC
	for grub-devel@gnu.org; Thu, 18 Oct 2012 14:18:26 -0400
Received: from localhost (10.83.71.240) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Thu, 18 Oct 2012 11:18:16 -0700
Date: Thu, 18 Oct 2012 11:17:56 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom.skyblue-technologies.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Signature verification in GRUB
In-Reply-To: <50804513.8010804@gmail.com>
Message-ID: <alpine.DEB.2.02.1210181117190.29940@salmon-of-wisdom.skyblue-technologies.com>
References: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
	<5079441B.6010809@gmail.com>
	<alpine.DEB.2.02.1210151408490.29940@salmon-of-wisdom.skyblue-technologies.com>
	<50804513.8010804@gmail.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="1393225799-115510013-1350584237=:29940"
X-detected-operating-system: by eggs.gnu.org: Windows XP/2000 (RFC1323+, w+,
	tstamp-)
X-Received-From: 38.99.58.15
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
X-List-Received-Date: Thu, 18 Oct 2012 18:18:33 -0000

--1393225799-115510013-1350584237=:29940
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Thu, 18 Oct 2012, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:

>> http://code.google.com/p/cryptsetup/wiki/DMVerity
>> is the official documentation.
>>
>> Briefly, you generate a salted hash tree of each block (and in turn of
>> the blocks containing the hashes) until you get a root hash. So with a
>> trusted way to get the root hash, the original device, and a device/file
>> containing the hashes, you can generate a new (read-only) device that
>> validates hashes up to the root, and throws an IO error if the data has
>> been tampered with.
>>
>
> Doesn't sound like best way. MAC-tree would be better cryptographically
> (third party would be unable to verify, which is of advantage) and would
> be easier to write to.

Sorry, I think I might have been unclear what the purpose of this is. This=
=20
is only for read-only filesystems, and is intended for the case where the=
=20
image should be publicly verifiable. For our use case (and in that of=20
Chromium OS, who developed verity, and some other embedded-device users),=
=20
we want to provide a system update as a new signed image, so we can=20
guarantee that the image has not been tampered with. This image is=20
generated and signed on our build servers, and the same on all systems, so=
=20
it's intended that third parties can verify it and cannot modify to it.=20
Read/write user data and configuration is on a separate partition, and=20
does not contain things like kernels or kernel modules or initscripts.

The most obvious way to do this would be to make a digital signature of=20
the entire disk image. But verifying about a gigabyte of data at once=20
would unnecessarily slow down the boot process.

There are other solutions for read/write images using HMAC and a secret=20
key, including dm-integrity ( https://lwn.net/Articles/517381/ ). That's=20
not the use case I'm interested in, although making dm-integrity available=
=20
to GRUB would probably also be useful to some people.

--=20
Geoffrey Thomas
gthomas@mokafive.com
--1393225799-115510013-1350584237=:29940--

