Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDtpc-0003qw-Se
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 00:20:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDtpa-0003pn-8s
	for grub-devel@gnu.org; Wed, 02 Jul 2008 00:20:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDtpZ-0003oZ-72
	for grub-devel@gnu.org; Wed, 02 Jul 2008 00:20:33 -0400
Received: from [199.232.76.173] (port=37146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDtpZ-0003oN-1s
	for grub-devel@gnu.org; Wed, 02 Jul 2008 00:20:33 -0400
Received: from c60.cesmail.net ([216.154.195.49]:61695)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KDtpZ-0007za-2k
	for grub-devel@gnu.org; Wed, 02 Jul 2008 00:20:33 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 02 Jul 2008 00:20:31 -0400
Received: from pool-71-175-118-78.phlapa.east.verizon.net
	(pool-71-175-118-78.phlapa.east.verizon.net [71.175.118.78]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 02 Jul 2008
	00:20:31 -0400
Message-ID: <20080702002031.7gkuoel14wg80c0k-cebfxv@webmail.spamcop.net>
Date: Wed, 02 Jul 2008 00:20:31 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Javier
	=?iso-8859-1?b?TWFydO1u?= <lordhabbit@gmail.com>
References: <1214964880.7362.17.camel@dv> <1214966028.9353.95.camel@localhost>
In-Reply-To: <1214966028.9353.95.camel@localhost>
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
Cc: 
Subject: Re: Eliminating grub_size_t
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
X-List-Received-Date: Wed, 02 Jul 2008 04:20:34 -0000

Quoting Javier Mart=EDn <lordhabbit@gmail.com>:

> El mar, 01-07-2008 a las 22:14 -0400, Pavel Roskin escribi=F3:
>> Hello!
>>
>> I wonder if we would be better off without grub_size_t.  I cannot think
>> of any code that could use it legitimately.
>>
>> The ordinary size_t is used to represent the result of sizeof, i.e. size
>> of a structure.  There is no need for grub to support data structures
>> exceeding 4 gigabytes.  If we want to support more memory, that's fine,
>> but that would involve other types that can hold the pointer values,
>> such as long.
> I'm not sure if I'm getting you right. Are you suggesting that we "undo"
> the someinteger->size_t conversion that caused so many headaches in many
> 32->64 bit ports? Machine-dependant types like size_t and ptrdiff_t are
> here to help us, not to haunt us. What is the exact problem with size_t
> in GRUB right now? I agree that grub_size_t is redundant, though.

No real problem.  There are some warnings in fs/reiserfs.c about it.  =20
But I think removing or redefining grub_size_t would be the cleanest =20
solution.

>> size_t has different size on 32-bit and 64-bit systems, but we should
>> strive to make the userspace utilities work like the bootloader, so that
>> possible problems can be detected early and debugged easily.
> I didn't understand this. What do you mean with "US working like the
> bootloader?"

I mean that if, say, GRUB fails to read reiserfs, I'd like to be able =20
to reproduce the problem in grub-fstest even if I'm compiling it on =20
x86_64.

>> Besides, we cannot even print size_t in grub_printf(), and I don't think
>> we should.
> 1. that can be worked out
> 2. why not?

We want to save space, not to add code just for a good feeling that =20
out printf is a s good as the one in glibc.

--=20
Regards,
Pavel Roskin


