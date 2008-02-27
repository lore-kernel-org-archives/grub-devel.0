Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUGpG-0002Rb-I5
	for mharc-grub-devel@gnu.org; Wed, 27 Feb 2008 02:35:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUGpE-0002RT-7P
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:35:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUGpD-0002R0-BE
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:35:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUGpC-0002Qu-UB
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:35:35 -0500
Received: from rv-out-0910.google.com ([209.85.198.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vegard.nossum@gmail.com>) id 1JUGpC-0000KL-8c
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:35:34 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3037424rvf.6
	for <grub-devel@gnu.org>; Tue, 26 Feb 2008 23:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=6lU+/azJ7dGwz67RpT1mMLsFTFPN0Zt8nd8AR/vMr38=;
	b=ctnWb7GeMaYHvePmrUP17X4ni1EPGfM8U71eWG+YEa8bz+2kjzXEHeVgb9BdhWZfvzYpYYPqjEK9MbMvmgejXJDMbJqybbqZ2VZ2nlvul6gXF9UMr5p+fj9OGuYs56IzX0o0nQ/OLDir77HhE0MVeDXXIjGIsSVhLg85+yc6F0Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Q1qQRa3Pl5xyUGSj+XRj9EXd1A31B3EC8N4Rxhoe74vInvuNQAkLyzqZ6ZuneJUSKARWADHROUwnz5iPK23i6xEvg1qWgy1k95vN6D+l59rt1tlrkR2ivl7m0prUtuAZftCiqAQyYZVgrHAhrHA+2ZgcA0WVweHksVOdy4svu08=
Received: by 10.141.19.16 with SMTP id w16mr4206367rvi.8.1204097732015;
	Tue, 26 Feb 2008 23:35:32 -0800 (PST)
Received: by 10.140.178.6 with HTTP; Tue, 26 Feb 2008 23:35:31 -0800 (PST)
Message-ID: <19f34abd0802262335v3a79916fi8b747737dfe5bd75@mail.gmail.com>
Date: Wed, 27 Feb 2008 08:35:31 +0100
From: "Vegard Nossum" <vegard.nossum@gmail.com>
To: "Yoshinori K. Okuji" <okuji@enbug.org>, 
	"The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <19f34abd0802262329t5004f57ew143beb7ee572757@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <19f34abd0802240401m29b95768tb0d69b8f1af6a1f9@mail.gmail.com>
	<200802262331.20313.okuji@enbug.org>
	<19f34abd0802262329t5004f57ew143beb7ee572757@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Multiboot Specification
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
X-List-Received-Date: Wed, 27 Feb 2008 07:35:36 -0000

Oops, pressed the send button accidentally. The rest of the message follows :-)

On Wed, Feb 27, 2008 at 8:29 AM, Vegard Nossum <vegard.nossum@gmail.com> wrote:
> Hello,
>
>  Thank you for your answer.
>
>
>  On Tue, Feb 26, 2008 at 11:31 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
>  > On Sunday 24 February 2008 13:01, Vegard Nossum wrote:
>  >  > I have a question/comment regarding the Multiboot Specification. Since
>  >  > loaders need to read/load an object file anyway, wouldn't it be more
>  >  > appropriate to look for the multiboot header by looking up either a
>  >  > symbol name or a section name, rather than searching for a magic
>  >  > number within the first 8K bytes of the image?
>  >
>  >  No, because of the so-called a.out kludge. Since there are many (minor)
>  >  executable formats in this world, it is crucial to provide a
>  >  format-independent way in the Multiboot Speicification.
>  >
>  >
>  >  > This shouldn't be very difficult to implement for loaders, it would
>  >  > make loading safer (more reliable), and it would remove an otherwise
>  >  > artificial limitation. (It wouldn't have to be a requirement, but it
>  >  > could be a supplement to the magic number solution.)
>  >  >
>  >  > How would I proceed to suggest this change? :-)
>  >
>  >  Unless you have a convincing argument for the change, I wouldn't accept it.
>
>  My rationale is that it may be difficult to ensure that the header in
>  fact resides within the first 8 KB of the kernel image. Why was 8K
>  chosen? It seems like a completely arbitrary number. Even if the
>  multiboot header is explicitly placed close to the start of the
>  address space (by means of, say, link order or a linker script), is
>  this a guarantee that it will appear close to the start of the file?
>
>  Now, my knowledge of object file formats is rather limited, but I
>  don't think it's unreasonable to expect that an object file may have a
>  header of its own that is larger than 8K, thus pushing the multiboot
>  header and magic number outside the magic 8K boundary.
>
>  What I am trying to say is that there should be a fool-proof method of
>  getting your kernel image loaded and executed. A method which makes it
>  easy to rule out things like the wrong link order, etc. when your
>  image doesn't load.

So how about removing the 8K limit and simply search the whole image?
What is the purpose of this limit?

Thanks.


Kind regards,
Vegard Nossum


