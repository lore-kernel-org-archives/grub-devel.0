Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUGjN-0006Lu-1i
	for mharc-grub-devel@gnu.org; Wed, 27 Feb 2008 02:29:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUGjM-0006Lp-2v
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:29:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUGjK-0006Ld-JQ
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:29:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUGjK-0006La-Bg
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:29:30 -0500
Received: from rv-out-0910.google.com ([209.85.198.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vegard.nossum@gmail.com>) id 1JUGjJ-0007ZP-Rk
	for grub-devel@gnu.org; Wed, 27 Feb 2008 02:29:30 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3035280rvf.6
	for <grub-devel@gnu.org>; Tue, 26 Feb 2008 23:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zPwBwLSyJl85PKpunufF3nAX7ox8juAQ7NpqqsojRZU=;
	b=jsCWd5qsAhYXUxHTJpxflXHCd64PeXjK4RWGrlcQyraJXovQr+11VwOxxw1SeoTwfGXwfiolppKyi/IgquCNhAPxUsSxdjw1VLHoHWveHBVAQb9FeuslfSVXvZYvtpSCZ14IGUi4pzhgWHotA9lhgaLOw1+sBb6gv1jpAApKFYU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=kcPIhfeuQ8adXgmmPxJ7qzbEqEUOhm1V/2kZj/0QfMwyjALCuadZMcde9+CIEWUzoLQWZ5mNtFQigOJAmTCivEC65aRj10VOljW3nm5mldULrVJry+AKXAk5OPCVANYMPsW5CUMEjSWxqIxpvtVWXYQoF5twbDsvo3XG7zBTw6E=
Received: by 10.141.14.14 with SMTP id r14mr4182763rvi.267.1204097368336;
	Tue, 26 Feb 2008 23:29:28 -0800 (PST)
Received: by 10.140.178.6 with HTTP; Tue, 26 Feb 2008 23:29:28 -0800 (PST)
Message-ID: <19f34abd0802262329t5004f57ew143beb7ee572757@mail.gmail.com>
Date: Wed, 27 Feb 2008 08:29:28 +0100
From: "Vegard Nossum" <vegard.nossum@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200802262331.20313.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <19f34abd0802240401m29b95768tb0d69b8f1af6a1f9@mail.gmail.com>
	<200802262331.20313.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 27 Feb 2008 07:29:32 -0000

Hello,

Thank you for your answer.

On Tue, Feb 26, 2008 at 11:31 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Sunday 24 February 2008 13:01, Vegard Nossum wrote:
>  > I have a question/comment regarding the Multiboot Specification. Since
>  > loaders need to read/load an object file anyway, wouldn't it be more
>  > appropriate to look for the multiboot header by looking up either a
>  > symbol name or a section name, rather than searching for a magic
>  > number within the first 8K bytes of the image?
>
>  No, because of the so-called a.out kludge. Since there are many (minor)
>  executable formats in this world, it is crucial to provide a
>  format-independent way in the Multiboot Speicification.
>
>
>  > This shouldn't be very difficult to implement for loaders, it would
>  > make loading safer (more reliable), and it would remove an otherwise
>  > artificial limitation. (It wouldn't have to be a requirement, but it
>  > could be a supplement to the magic number solution.)
>  >
>  > How would I proceed to suggest this change? :-)
>
>  Unless you have a convincing argument for the change, I wouldn't accept it.

My rationale is that it may be difficult to ensure that the header in
fact resides within the first 8 KB of the kernel image. Why was 8K
chosen? It seems like a completely arbitrary number. Even if the
multiboot header is explicitly placed close to the start of the
address space (by means of, say, link order or a linker script), is
this a guarantee that it will appear close to the start of the file?

Now, my knowledge of object file formats is rather limited, but I
don't think it's unreasonable to expect that an object file may have a
header of its own that is larger than 8K, thus pushing the multiboot
header and magic number outside the magic 8K boundary.

What I am trying to say is that there should be a fool-proof method of
getting your kernel image loaded and executed. A method which makes it
easy to rule out things like the wrong link order, etc. when your
image doesn't load.

>  All I can think of is about how to support IA-64. But my knowledge on IA-64 is
>  too limited, so I cannot make a good decision about it by myself.
>
>  Okuji
>
>
>
>
>  _______________________________________________
>  Grub-devel mailing list
>  Grub-devel@gnu.org
>  http://lists.gnu.org/mailman/listinfo/grub-devel
>


