Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K71Oo-0007ew-Bt
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 01:00:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K71On-0007dY-4m
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:00:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K71Om-0007dA-IE
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:00:28 -0400
Received: from [199.232.76.173] (port=51064 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K71Om-0007d7-Gb
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:00:28 -0400
Received: from c60.cesmail.net ([216.154.195.49]:37312)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K71Om-0006BN-6z
	for grub-devel@gnu.org; Fri, 13 Jun 2008 01:00:28 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 13 Jun 2008 01:00:27 -0400
Received: from pool-96-227-17-117.phlapa.east.verizon.net
	(pool-96-227-17-117.phlapa.east.verizon.net [96.227.17.117]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 13 Jun 2008
	01:00:27 -0400
Message-ID: <20080613010027.9d9kem7y80gowow4-cebfxv@webmail.spamcop.net>
Date: Fri, 13 Jun 2008 01:00:27 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20080604233536.GA21711@thorin> <1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
	<20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
	<ca0f59980806120251m7d3ef9cbq8c073079c983718f@mail.gmail.com>
	<1213287918.20094.4.camel@dv>
	<ca0f59980806122048n799ef52eue7af82888e0f0fee@mail.gmail.com>
	<20080613003101.fwx0nb86ckk08cgk-cebfxv@webmail.spamcop.net>
	<ca0f59980806122139j6588ce36p3ce5197f3ee5380b@mail.gmail.com>
In-Reply-To: <ca0f59980806122139j6588ce36p3ce5197f3ee5380b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Jun 2008 05:00:29 -0000

Quoting Bean <bean123ch@gmail.com>:

> On Fri, Jun 13, 2008 at 12:31 PM, Pavel Roskin <proski@gnu.org> wrote:
>> Quoting Bean <bean123ch@gmail.com>:
>>
>>> After more thoughts, I think the current method still have problem.
>>> grub_disk_read reads up to 8192 bytes at a time, which can be larger
>>> than the block size.
>>
>> But we never ask grub_disk_read() to read across the block boundary in
>> grub_fshelp_read().  The code takes care of it.  I assume grub_disk_read(=
)
>> would not write more than requested to the buffer.
>
> grub_disk_read would attempt to read up to GRUB_DISK_CACHE_SIZE and
> put the result in a cache, then copy the necessary part to output.

Then I don't see any problem with it.  Maybe you could give an example?

>>> Unless all or none of the sectors in the same
>>> block is mapped, we end up reading the wrong sector. So we need to do
>>> the mapping inside grub_disk_read.
>>
>> But mapping is done for blocks, not for sectors.  grub_fshelp_map_block()
>> clearly assumes that for every filesystem.
>
> block size is fs related, but most are less than 8192 bytes.

I don't understand why caching would have any effect.  It should be =20
transparent for higher layers, like caching inside the hard drive.  If =20
caching is not transparent, then it's broken.

--=20
Regards,
Pavel Roskin


