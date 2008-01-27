Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJDq5-0006sT-Aw
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 15:10:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJDq3-0006qA-GQ
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:10:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJDq1-0006nV-9W
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:10:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJDq1-0006nR-3o
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:10:45 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJDq1-0000Oq-0S
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:10:45 -0500
Received: by py-out-1112.google.com with SMTP id u52so1501758pyb.1
	for <grub-devel@gnu.org>; Sun, 27 Jan 2008 12:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=1fkOLQc2ArDpN9ppTT8yZ7mFFyNImVrb4EZptll5UR4=;
	b=g3ZMZRyEOIW2TQaT+XHqMx0S0yS8Xr81DXScXVovyp+DAPYAyJuusy7ZTVWONSeXHPtBu6DeiKIDpHm1aDFivSqfCBIjj8fLdtiYOgc27prCYD9+C1wwdrntlBazFJm32mSPBntL4wYZ9VAz/Y/8ZBoTniZK29OdZC9Jhd1kBqk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=iF5OSeThCWf7PEzQYzVOrLFYez6SBHHBkd5cVMM8Y0cCMS4+82B+X6YQOGfPC82shoORoRl/G2EqJ8O1pJyIFK+cQELHi5+rKy4NKb4/jBNTCPG6rcAAMrXJ7vfMD1Z1vZDX9+5MY/1qS1P4FspqWOZZjS5ya5tlmV24+6ECi3E=
Received: by 10.110.28.2 with SMTP id b2mr1730636tib.41.1201464642525;
	Sun, 27 Jan 2008 12:10:42 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sun, 27 Jan 2008 12:10:42 -0800 (PST)
Message-ID: <ca0f59980801271210o276831acs9ca4eca2badf4f8a@mail.gmail.com>
Date: Mon, 28 Jan 2008 04:10:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080127200634.GA8249@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801271053s49b8dfbes356e6e496687759b@mail.gmail.com>
	<20080127194135.GA7041@thorin>
	<ca0f59980801271155w1890348fr7c0ac3a0f0e7c60c@mail.gmail.com>
	<20080127200634.GA8249@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out kernel loader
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
X-List-Received-Date: Sun, 27 Jan 2008 20:10:47 -0000

On Jan 28, 2008 4:06 AM, Robert Millan <rmh@aybabtu.com> wrote:
>
> On Mon, Jan 28, 2008 at 03:55:19AM +0800, Bean wrote:
> > On Jan 28, 2008 3:41 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > > On Mon, Jan 28, 2008 at 02:53:14AM +0800, Bean wrote:
> > > > Hi,
> > > >
> > > > This patch add support for a.out kernel, which includes the 4th loader
> > > > of BSD system. For example, to start FreeBSD:
> > >
> > > Cool!
> > >
> > > How FreeBSD-specific is this?  Will the same module apply to other a.out
> > > binaries ?  (I ask since you gave it a generic name)
> >
> > it's an old format of the unix system:
> >
> > http://en.wikipedia.org/wiki/A.out
>
> I know.. I was referring to your loader.

it should be generic, but i only test it using the loader from freebsd.

-- 
Bean


