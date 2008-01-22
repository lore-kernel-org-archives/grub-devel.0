Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHAhw-0001WL-TS
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 23:25:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHAhv-0001Uh-CE
	for grub-devel@gnu.org; Mon, 21 Jan 2008 23:25:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHAht-0001UV-0s
	for grub-devel@gnu.org; Mon, 21 Jan 2008 23:25:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHAhs-0001US-P9
	for grub-devel@gnu.org; Mon, 21 Jan 2008 23:25:52 -0500
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHAhs-0007mW-Rr
	for grub-devel@gnu.org; Mon, 21 Jan 2008 23:25:52 -0500
Received: by py-out-1112.google.com with SMTP id u52so2711884pyb.1
	for <grub-devel@gnu.org>; Mon, 21 Jan 2008 20:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=FJGBIsNhxL0A8cPclGdr7rNShKas1K5+Rg5H6iLkoas=;
	b=jbiRgsiADmUVaz7A5x5H6WLviL+MRMAmTA94ziBZz0l9onKa3epZ5/8j5z88O0A6sIaaUV+NN/zvygNBF7FtsNcyzi9N73LRg8QE5zNlzxXiWWwPwvK30RauoSoU7bGWyZ/Ok9Fqd3yBspp22oNlrdmn7aNSL9R+txXKjULs/es=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=v/fjlZT8DIh/N4n7oTIO13JR1upf+Blunh/YO6se2yriNb+Y463c4Hd4CqhQcGVKrPXp12BP8rfMTuIYlG/6OA2uMRTWhgC70EqVVy+cP27HhNTwHSYJOiwx6smq9/DlrtIIJlQCasqo3xF5AhdidgYjXA0VQWCR/a2Iq5E0zqU=
Received: by 10.110.52.5 with SMTP id z5mr3246451tiz.17.1200975949123;
	Mon, 21 Jan 2008 20:25:49 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Mon, 21 Jan 2008 20:25:49 -0800 (PST)
Message-ID: <ca0f59980801212025l719a6f00rff20417ba3022328@mail.gmail.com>
Date: Tue, 22 Jan 2008 12:25:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080120232435.GB16365@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20071230134824.GB21397@thorin> <20080120232435.GB16365@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Tue, 22 Jan 2008 04:25:56 -0000

On Jan 21, 2008 7:24 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Dec 30, 2007 at 02:48:24PM +0100, Robert Millan wrote:
> > On Sat, Dec 29, 2007 at 05:05:16PM +0800, Bean wrote:
> > > Hi,
> > >
> > > This patch is based on robert's memdisk patch. I also modify lnxboot
> > > so that it can load the memdisk using initrd. Changes:
> >
> > I'd really like to keep this separate, and get memdisk merged first.
> >
> > I recall Marco had some objections to memdisk, so I'd like to get that sorted
> > out before we start building on it.
>
> memdisk is merged now, but as for supporting an initrd hack to load it, I'm not
> sure if that's a good idea.
>
> Currently, you can do:
>
>   grub-mkimage -m filesystem -o core.img
>   cat lnxboot.img core.img > linux_image
>
> what you propose would be:
>
>   grub-mkimage -o core.img
>   cat lnxboot.img core.img > linux_image
>   [ use filesystem as initrd ]
>
> but, what is the advantage in that?  Is there any use case in which the first
> option is not good but the second is?

Some advantages of using external initrd:

1, Resolve size limit for core.img
core.img can't be too large, otherwise it doesn't fit inside
conventional memory. external initrd doesn't have this problem.

2. Easy to modify
users may not know how to create core.img, but modifying files in a,
say, tar or cpio archive is very easy. They can do simple tasks like
replacing splash image without too much knowledge of grub2.

3. Multiple configuration
We can use the same core.img, but different initrd to start grub2 with
different configuration.

-- 
Bean


