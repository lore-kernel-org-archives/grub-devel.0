Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTmo3-0007HA-At
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 21:09:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTmo0-0007Gx-VM
	for grub-devel@gnu.org; Wed, 22 Jul 2009 21:09:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTmnw-0007Gl-94
	for grub-devel@gnu.org; Wed, 22 Jul 2009 21:09:08 -0400
Received: from [199.232.76.173] (port=54455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTmnw-0007Gi-6j
	for grub-devel@gnu.org; Wed, 22 Jul 2009 21:09:04 -0400
Received: from c60.cesmail.net ([216.154.195.49]:54658)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MTmnv-000269-K0
	for grub-devel@gnu.org; Wed, 22 Jul 2009 21:09:03 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 22 Jul 2009 21:09:02 -0400
Received: from [192.168.1.151] (c-69-141-194-35.hsd1.pa.comcast.net
	[69.141.194.35])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id B2AA534C6A
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 21:19:37 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1248289850.10302.57.camel@accesodirecto.casa>
References: <1248289850.10302.57.camel@accesodirecto.casa>
Content-Type: text/plain; charset="ISO-8859-1"
Date: Wed, 22 Jul 2009 21:08:55 -0400
Message-Id: <1248311335.14755.26.camel@ct>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC,PATCH] C99 format specifiers for fixed-length integer types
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
X-List-Received-Date: Thu, 23 Jul 2009 01:09:09 -0000

On Wed, 2009-07-22 at 21:10 +0200, Javier Martín wrote:
> This patch modifies the global types.h header to define a number of
> macros used for the formatted output of fixed-length integers like
> grub_uint64_t. Currently we use the traditional "%llu" format
> specifiers, adding casts as required to assuage the loud GCC.
> 
> However, casts to shut the compiler up are generally a bad idea, and the
> fact that this kind of output occurs mostly in debug code (printing an
> inode number, for example) which is dispersed about the GRUB codebase
> makes it very likely that the eventual breakage of one of these
> assumptions will result in either a stream of warnings/errors or, given
> that we are using casts to shut the compiler up, runtime weirdness.

I doubt about "runtime weirdness".  gcc is good at catching such
problems at the compile time.

> Using these C99-like format specifiers will allow us to have the
> relevant assumptions centralized in a single file, namely
> <grub/types.h>. Thus, if and when one is broken - for example, when
> sizeof(void*)!=sizeof(long), as it happens in mingw64 - the fix will be
> way simpler to develop and deploy.

It would be a good idea to use standard modifiers if they were not so
hard on the eye.

Also, the strictness it not increased by such change.  It's still
possible to use wrong modifiers and see nothing unless compiling for an
architecture where the size of the argument is different from the
expected size.

> For example, using a fictional MyFS:
> 
> typedef struct {
>     grub_uint64_t ino_num;
>     grub_uint16_t perm_flags;
> } myfs_ino_t;
> myfs_ino_t *cur = ...
> 
> The patch will turn something like this:
> 
>     grub_dprintf("myfs", "Inode number %llu has permissions %03o",
>                  (unsigned long) grub_be_to_cpu64(cur->ino_num),
>                  grub_be_to_cpu16(cur->perm_flags));
> 
> Into this:
> 
>     grub_dprintf("myfs", "Inode number %"GRUB_PRI64u" has permissions "
>                  "%03"GRUB_PRI16o, grub_be_to_cpu64(cur->ino_num),
>                  grub_be_to_cpu16(cur->perm_flags));

That's a biased example where the size of the arguments is obvious.  And
even then, it's hard to read.  And if you put GRUB_PRI32o instead of
GRUB_PRI16o there, the compiler won't tell you anything.

The patch includes the easy part, namely adding the macros.  But I
doesn't think it would be so pretty with the ugly part, that is,
"fixing" every almost every *printf call.  It will be very hard to
review.

> -#if GRUB_CPU_SIZEOF_VOID_P == 8
> +#if GRUB_CPU_SIZEOF_LONG == 8

This belongs to a separate patch.

-- 
Regards,
Pavel Roskin


