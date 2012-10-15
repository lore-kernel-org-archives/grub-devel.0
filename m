Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TNsHw-0006L5-7j
	for mharc-grub-devel@gnu.org; Mon, 15 Oct 2012 17:33:28 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37917)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TNsHt-0006Kf-6T
	for grub-devel@gnu.org; Mon, 15 Oct 2012 17:33:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TNsHr-00039w-Bx
	for grub-devel@gnu.org; Mon, 15 Oct 2012 17:33:24 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:29337)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TNsHr-00039Z-3R
	for grub-devel@gnu.org; Mon, 15 Oct 2012 17:33:23 -0400
Received: from localhost (10.83.71.240) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Mon, 15 Oct 2012 14:33:20 -0700
Date: Mon, 15 Oct 2012 14:33:03 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom.skyblue-technologies.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Signature verification in GRUB
In-Reply-To: <5079441B.6010809@gmail.com>
Message-ID: <alpine.DEB.2.02.1210151408490.29940@salmon-of-wisdom.skyblue-technologies.com>
References: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
	<5079441B.6010809@gmail.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="1393225799-196186100-1350336783=:29940"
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
X-List-Received-Date: Mon, 15 Oct 2012 21:33:26 -0000

--1393225799-196186100-1350336783=:29940
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sat, 13 Oct 2012, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:

>> First, does GRUB has a mechanism for me to validate a digitally-signed
>> file of some sort? This could be e.g. a PGP-signed file or something
>> from `openssl dgst -sign`. I see that GRUB has all the relevant crypto
>> primitives to do this, but I can't find a command to invoke them. (As
>> far as I can tell, gcrypt is only used for PBKDF2 and cryptodisk support=
?)
>>
>
> I have some code dating from about a year ago but because of my current
> personal situation it's put on hold for some time.

Do you have something I can start from that you could drop somewhere? I=20
haven't begun implementing this yet, and I suspect that starting from your=
=20
code would be helpful for getting this done faster and also doing it in a=
=20
style compatible with upstream.

Also, a slightly more generic question -- what's a reasonable format here?=
=20
I'm kind of surprised to find that openssl has no generic command to sign=
=20
a file or verify it's signatures. I could use PGP, but we're already using=
=20
SSL-style certificates for Authenticode, so I'd prefer not generate=20
another key with a completely different format. That said, if more people=
=20
will find PGP verification useful, I can implement that.

> Is there some doc on dm-verify? It may be interesting.

http://code.google.com/p/cryptsetup/wiki/DMVerity
is the official documentation.

Briefly, you generate a salted hash tree of each block (and in turn of the=
=20
blocks containing the hashes) until you get a root hash. So with a trusted=
=20
way to get the root hash, the original device, and a device/file=20
containing the hashes, you can generate a new (read-only) device that=20
validates hashes up to the root, and throws an IO error if the data has=20
been tampered with.

The "veritysetup" command in sbin in recent cryptsetup versions can=20
generate the hash tree and print out the root hash.

--=20
Geoffrey Thomas
gthomas@mokafive.com
--1393225799-196186100-1350336783=:29940--

