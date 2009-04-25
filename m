Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxrdT-0007nw-MR
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 19:50:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxrdR-0007nD-RT
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:50:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxrdM-0007lv-0Y
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:50:17 -0400
Received: from [199.232.76.173] (port=45085 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxrdL-0007ls-RS
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:50:11 -0400
Received: from wf-out-1314.google.com ([209.85.200.169]:50578)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LxrdL-0006IX-EP
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:50:11 -0400
Received: by wf-out-1314.google.com with SMTP id 23so1304882wfg.24
	for <grub-devel@gnu.org>; Sat, 25 Apr 2009 16:50:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=FnDRmxym56WWQ+wUa9mNxGDw1eRGnZqru9qtkJ2B+ds=;
	b=K5RTTb1TQ36avxvu0GEdZOQxNuCLOaeOqVvX6zRIf8g68SAS8ST12I7I3ctIh8ygvs
	1UxijHNaPpFF5ax0zLUy3G/R4SXHLFcpzrNBhfBwHCndS3SYtMUVU004xfQ1nwc8DOJb
	Frx99+YLrZQZQZ4NtbY20WgJbcGFmqORfJD9Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=EWdSvuZbf+yQ/G0QazE8AZ8oakGZ8AuAJnr9mkDBKl/n6q5HX/pRUsZnoXDDCGeJ9g
	aPCrmYraRUqDBaYGAwd3+r0pEu8uckl+854gLq1+stnEtYuci1dRZ2P+QBXtqSBMR+2O
	0qW/93Kx325fcb8MB6LIGa+PBkknu+WLAcQDI=
MIME-Version: 1.0
Received: by 10.142.230.11 with SMTP id c11mr1017284wfh.246.1240703409294; 
	Sat, 25 Apr 2009 16:50:09 -0700 (PDT)
In-Reply-To: <d7ead6de0904250914nbe4d29fx35f6a65e0fd4f0b2@mail.gmail.com>
References: <d7ead6de0904250914nbe4d29fx35f6a65e0fd4f0b2@mail.gmail.com>
Date: Sun, 26 Apr 2009 09:50:09 +1000
Message-ID: <7abf96460904251650m5c395dcy8a2b086a5827ef9e@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: zfs preview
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
X-List-Received-Date: Sat, 25 Apr 2009 23:50:18 -0000

Excellent, thanks.

Haven't had a chance to test it yet, but I'm sure phcoder will be interested!

He told me he's been making his own port, so maybe he can fix this one
up instead!

Good Luck

Panarchy

On Sun, Apr 26, 2009 at 2:14 AM, Vladimir Serbinenko <phcoder@gmail.com> wrote:
> hello, here is initial port of zfs from grub-solaris. It can only read file
> by its name. No ls or tab completition yet. Also identation and error
> handling in this patch is completely wrong. To choose the dataset set zfs
> variable. Here is an example of how I tested it:
> grub> zfs=grubz/grubzfs
> grub> cat (hd0)/hello
> hello, grub
> grub>
> Such syntax is temporary and heavily restricts what you can do with
> different zfs filesystems (e.g. you can't cmp files on different
> filesystems)
> I propose the following syntax for the future:
> (<one of vdevs>:<fs name>)
> E.g.
> (hd0:grubzfs)
> Any other porposition?
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


