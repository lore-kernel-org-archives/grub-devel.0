Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GZ3Po-0002mW-6J
	for mharc-grub-devel@gnu.org; Sun, 15 Oct 2006 06:40:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GZ3Pf-0002j3-Ed
	for grub-devel@gnu.org; Sun, 15 Oct 2006 06:40:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GZ3Pb-0002ge-GK
	for grub-devel@gnu.org; Sun, 15 Oct 2006 06:40:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GZ3PY-0002eu-NL
	for grub-devel@gnu.org; Sun, 15 Oct 2006 06:40:05 -0400
Received: from [64.233.182.189] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GZ3YQ-0003uI-UQ
	for grub-devel@gnu.org; Sun, 15 Oct 2006 06:49:15 -0400
Received: by nf-out-0910.google.com with SMTP id q29so1492045nfc
	for <grub-devel@gnu.org>; Sun, 15 Oct 2006 03:40:03 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=PnO8ngShmQvs7RKrR/y31KucxMXKF/XKbCI5SG4sTVQIrGSwUWu2ScY581nHdXmPcCXJ+jWRZ1BacQ/63GkGLeNfZiUSGnh0nX7Y8+hu4bS3o6cc14JJ8F0BZqQ6abpgpwo7wN8pXImr9LExM397JaQtqYqr6PKnqy0CQkSLN6I=
Received: by 10.78.200.20 with SMTP id x20mr6251975huf;
	Sun, 15 Oct 2006 03:40:02 -0700 (PDT)
Received: by 10.78.173.5 with HTTP; Sun, 15 Oct 2006 03:40:02 -0700 (PDT)
Message-ID: <645a60e40610150340l2b1a4699q36ee942f0228cdc4@mail.gmail.com>
Date: Sun, 15 Oct 2006 11:40:02 +0100
From: "Declan Naughton" <piratepenguin@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20061015101842.GC4265@khazad.dyndns.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20061015101842.GC4265@khazad.dyndns.org>
Cc: jason@debian.org, otavio@debian.org, pkg-grub-devel@lists.alioth.debian.org
Subject: Re: update-grub2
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
X-List-Received-Date: Sun, 15 Oct 2006 10:40:14 -0000

Maybe this isn't the right place, but..

I've been pissed off a couple of times by my grub config being
overwritten after installing a new kernel on Ubuntu (presumably the
same happens on Debian) - I don't get why it doesn't simply add the
new kernel rather than regenerate the entire file?

If you think this is too off-topic then ignore if you will or email me
privately :)

On 10/15/06, Robert Millan <rmh@aybabtu.com> wrote:
>
> Hi there,
>
> This is my proposal for a new dessign in update-grub.  As you might know,
> update-grub is a script used in Debian to generate GRUB config file.  Over time,
> we've found that the monolithic dessign of that script made it difficult to
> maintain and extend, and it ultimately has become bloated.  I'm redessigning it
> to be simple, modular and easily extensible.
>
> With this work, we solve another problem: the copyright for original update-grub
> was held by several people and it was too difficult to attain the paperwork FSF
> projects require for submitting the script to you.
>
> The script I'm attaching is mostly meant as proof of concept to show the
> proposed framework for generating the config file and allowing third-party apps
> (memtest86, etc) to hook their stuff in.
>
> Please send me your feedback and tell wether you like it.  I think it'd be very
> good if a unified solution for this were provided from GRUB upstream, instead of
> each distributor cooking up their own.
>
> --
> Robert Millan
>
> My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
> spam harvesters.  Writing to it will get you added to my black list.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
>


-- 
Declan Naughton


