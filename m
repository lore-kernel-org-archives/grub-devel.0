Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PjOd1-00012u-Rf
	for mharc-grub-devel@gnu.org; Sat, 29 Jan 2011 23:11:07 -0500
Received: from [140.186.70.92] (port=40979 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PjOcz-00012W-9u
	for grub-devel@gnu.org; Sat, 29 Jan 2011 23:11:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PjOcy-0007of-9I
	for grub-devel@gnu.org; Sat, 29 Jan 2011 23:11:05 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:58871)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PjOcy-0007oY-4D
	for grub-devel@gnu.org; Sat, 29 Jan 2011 23:11:04 -0500
Received: by wyj26 with SMTP id 26so4811413wyj.0
	for <grub-devel@gnu.org>; Sat, 29 Jan 2011 20:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=MNzuGnF+UMllr4oABtF3FnPw4ZgLaFxd2sQ8vZg+vNI=;
	b=p+S5ez2lVZ6Gjgy6DSpMkgpVOBIQtNGGnkKRahswP6C3M5bOSpFiOrMgFIeq0uCrPF
	m3a2DhxhaFi0IzX+yLVNl7v6l0UW2mQRvHww6htnMmOp9JFFn/L2jrBPNuwKa8eCjmEL
	ROJJifsWqRW7Rd3ielTm0tQcekl4eaU15Cmcc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Zf3KsnvLRA8uuBlEQN3fOdijtZtLgfF43N4M1niDWsdGs8o+19kJ1PnqN6c1JXxs9a
	zUa4O2DV73fDtIfs8pn7zaF9TDI7NCn6GN35i13RDukgFhpVMB0ndFPDdXgU+wXljiM/
	ortx+tCBC3uZR4Zq9JSDNKqT98xbbk1mngddY=
MIME-Version: 1.0
Received: by 10.216.47.19 with SMTP id s19mr9380732web.56.1296360662562; Sat,
	29 Jan 2011 20:11:02 -0800 (PST)
Received: by 10.216.16.40 with HTTP; Sat, 29 Jan 2011 20:11:02 -0800 (PST)
In-Reply-To: <4D43422B.60207@gmail.com>
References: <AANLkTi=RiLJ7QPGd84zrx8RK_CzqpMJ44VOG=OwYOqR=@mail.gmail.com>
	<4D43422B.60207@gmail.com>
Date: Sun, 30 Jan 2011 11:11:02 +0700
Message-ID: <AANLkTinAD_4Dc82uNNXf6Sxw0EYKgZW6RmJVPYUy0tpJ@mail.gmail.com>
From: hansbkk@gmail.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Subject: Re: Suggestion from a noob
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Jan 2011 04:11:06 -0000

2011/1/29 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:

>But the target usercase is
> that user assigns the names based on the description of the contents
> that makes sense to him.

> Just name the disks after whatever makes sense t you, not whatever makes
> sense to GRUB, it's your disks after all.

But when you've got 18+ multi-TB drives supporting LVM layered over 6
RAID arrays, there aren't any meaningful semantics to "hang your hat
on" for partition labels.

So my current convention is to use grub's ordering - and I realize
that isn't stable, it's just more stable than most of the OS's I'm
booting into for maintenance purposes (the only time I need to try to
figure out which physical disk is which).


>> So here's my suggestion - please allow users to actually SET the
>> labels right from the grub CLI! I realize the different filesystems have=
 different label structures,
>> but if you were able to handle say dos/ntfs plus the top four Linux
>> filesystems that should cover 99% of the needs out there.
>>
> Writing to a filesystem is always a potential risk. It has to be
> carefully evaluated to find out if it's justified. For some filesystems


Yes, I can see how the risks and dev time cost would outweigh the
benefits for most people/use cases.

So I guess I'll ask (anyone out there) again:

I currently use the following procedure to help figure out which disks
are which while in grub (for most of my servers all the disks have
identical partitioning):

Say I'm in SysRescCD - I create files in a parallel locations on each
drive with a name like "sda1-srcd" "sdb1-srcd" etc. Then when I'm in
Grml, if I notice that the ordering's different, I'll also create
"sda1-grml" "sdb1-grml"

Then I when I'm back in Grub, I use search -f on these names and jot
down the ordering, then label a series of partitions with "g201", g211
etc and use these from now on so each OS environment can have a set of
consistent mount points.

>if you've got a better suggestion than the above kludge for figuring out w=
hich disk is which please fill me in!

