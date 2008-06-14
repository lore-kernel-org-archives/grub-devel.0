Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7bKn-0000jx-AL
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 15:22:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7bKl-0000jU-Op
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:22:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7bKl-0000jB-1h
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:22:43 -0400
Received: from [199.232.76.173] (port=58340 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7bKk-0000j5-RM
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:22:42 -0400
Received: from po-out-1718.google.com ([72.14.252.156]:17839)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K7bKk-0007yg-GI
	for grub-devel@gnu.org; Sat, 14 Jun 2008 15:22:42 -0400
Received: by po-out-1718.google.com with SMTP id c31so8654537poi.1
	for <grub-devel@gnu.org>; Sat, 14 Jun 2008 12:22:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=QOAQR/ZNFkqybFas+c6sVLoag7PLipKNOjrk6pAPHmA=;
	b=u82dmTuObS5WncXQVDabnmnVdooBrrSLs+FQWGtTNUWOPEbb8+A454GPmwzaXSspos
	WITzqmkQ0zdUYNV30NSBoRkHPj2EwoBfQZjoW9YrVjONkChJzrF7PDIm3+plQccL+MKO
	aypAdmDywEk3bqqZ6qVgCIJRSba0B6Lg05f5c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ezs906YJqmwAC3xdWjDem5IH+7NwAcYUEgG0q9NdylNIJ0K5wG0NOx6FY7pzLEI+Q4
	FZbtVHOMpGr1xbwpzgsF0WZsVYYQ57aNjT7pllxSGO9vb5MEMTlAJqt5VaJybdnsxpPn
	Vf6bX8E0cVaFcyBCaGWz/cauw8W/cgqoTmrBA=
Received: by 10.141.86.14 with SMTP id o14mr2263820rvl.227.1213471361466;
	Sat, 14 Jun 2008 12:22:41 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Sat, 14 Jun 2008 12:22:41 -0700 (PDT)
Message-ID: <ca0f59980806141222t7941482cm650d33ee0d13e6c6@mail.gmail.com>
Date: Sun, 15 Jun 2008 03:22:41 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080614183257.GG5636@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<20080531152125.GA14263@thorin> <200806140048.45062.okuji@enbug.org>
	<ca0f59980806132041v4bd62e6ch9feb69672bcbbe50@mail.gmail.com>
	<20080614183257.GG5636@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Environment block support for grub2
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
X-List-Received-Date: Sat, 14 Jun 2008 19:22:44 -0000

On Sun, Jun 15, 2008 at 2:32 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jun 14, 2008 at 11:41:18AM +0800, Bean wrote:
>>
>> Hi,
>>
>> No problem, I can find another name.
>
> Sorry, my mistake.  I complained about $root being inappropiate for early
> stage use, but after that I noticed that $root is used in every stage to
> refer to "whatever drive we're currently accessing";  even before $prefix
> is initialised!
>
> I'm fine with $root if nobody objects.
>
>> BTW, there are now two schemes for locating device at boot, the
>> environment block and robert's uuid device, which one do you favor, or
>> is there other scheme you prefer ?
>
> I think there's no problem with having two schemes as long as they don't
> take extra core.img space (except for the rare use cases they're intended
> to) and don't conflict with each other.

Yes, they can coexist easily. The environment block can overwrite root
variable, so to use uuid fs, just set the root variable, and to use
findroot, set uuid/lable/idfile.

>
> As for the "findroot" approach, I have two comments/ideas:
>
>  - Since findroot.mod is basicaly an heuristic, and it's possible we may
>    want different kinds of methods that work similarly, how about
>    calling it "findroot_by_file" or something like that?  Then we could
>    have a separate module for "findroot_by_uuid", etc.

Seems fine to me.

>
>  - I think your idea has the potential of obsoleting some parts of our
>    init routines, maybe (if we're lucky) making kernel.img smaller.  For
>    example, we currently make grub_prefix a static length string (could it
>    be dynamic? -> less space); then try to extract $root from it, since we
>    embedded it in the same place (if we had a scheme to specify it
>    separately -> less code to parse it).

I think it can be dynamic, we can store it right after the modules.
Although the area is compressed, so we can't use grub-editenv to
change it easily.

-- 
Bean


