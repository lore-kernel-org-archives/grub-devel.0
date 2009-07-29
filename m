Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWBrm-0004lh-PD
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 12:18:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWBrk-0004kO-9d
	for grub-devel@gnu.org; Wed, 29 Jul 2009 12:18:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWBrf-0004gY-QU
	for grub-devel@gnu.org; Wed, 29 Jul 2009 12:18:55 -0400
Received: from [199.232.76.173] (port=56301 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWBrf-0004gU-FS
	for grub-devel@gnu.org; Wed, 29 Jul 2009 12:18:51 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:49007)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWBrf-0005Lj-45
	for grub-devel@gnu.org; Wed, 29 Jul 2009 12:18:51 -0400
Received: by fxm1 with SMTP id 1so77499fxm.31
	for <grub-devel@gnu.org>; Wed, 29 Jul 2009 09:18:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=V3wA00fL2B7oyxhs1HS4lZDIoEkUOZ1J7H8SDbXL7iw=;
	b=RVPsqqVrQhmb/2sQQ452lj1YTw0zlJGYmm60DzpK0q1ft6lUBZi2OBGwjbv3s+52V6
	wa1Z1lFZWsvwFyAynHUc9W3++HQX7Xb3UD49mgrecCpFmXugEEfCk0Yjcz2lNMwaj9WE
	O7pD2KkdiFODwcyKApHf5G2YW5cyV/uDFXmZQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=hhdoENJLpLH43RT1U6rXSe9YswjP+HYQUSh50G2FBVnYVlg0E3rt/y0f7XVBUmVq7o
	YyM9XCVgjIGuucG8Id4/zr1jWoLJTu/82Enk6p89Yn+UGa6E5lo3yKSsGyfKA+QkilM0
	e7W5zjMuOutSh2hh9/LDbUgLFjBlIJQ3FqWwQ=
MIME-Version: 1.0
Received: by 10.204.115.130 with SMTP id i2mr5400958bkq.162.1248884330074; 
	Wed, 29 Jul 2009 09:18:50 -0700 (PDT)
In-Reply-To: <d7ead6de0907290902q89e36bci950f0d56ed3fda3a@mail.gmail.com>
References: <4A6FB303.8020504@gmail.com>
	<d7ead6de0907290330m5ee2176al93da31434bedfbf2@mail.gmail.com>
	<4A70519F.20906@gmail.com>
	<d7ead6de0907290902q89e36bci950f0d56ed3fda3a@mail.gmail.com>
Date: Wed, 29 Jul 2009 18:18:50 +0200
Message-ID: <d7ead6de0907290918u1238134eme81d2f0d6d81a8b7@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: =?ISO-8859-1?Q?Ren=E9_Herman?= <rene.herman@gmail.com>
Subject: Re: GRUB overwriting partition tables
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
X-List-Received-Date: Wed, 29 Jul 2009 16:18:56 -0000

> Thanks for the answer, and good to know that you see the problem.
>
> But, well. Both LILO and old GRUB support this configuration and it's
> a valid configuration as far as the tables themselves are concerned.
> If GRUB2 cannot support this, I consider that a regression. I know
> LILO a bit, but not old GRUB. Cannot GRUB2 handle this in whatever way
> GRUB does/did?
The way you refer to is called blocklists. Basically LILO saves a list
of sectors where its files are. This approach was an error from the
begining since filesystem has a complete right to move files to
another sectors. At first it was manageable because filesystems tended
to let files in place but there were a lot of situations where this
would lead to weird effect. E.g.
1) install grub-legacy
2) rm -rf /boot/grub/stage2
3) Reboot
It will boot even though stage2 was deleted because blocks still
contain stage2.
4) put stage2 to /boot/grub/stage2
Now your system looks completely ok but new stage2 is probably
residing in another blocks and after random amount of time it will
stop booting.
Now with advent of advanced filesystems blocklists may fail even if
you don't do anything because new filesystem use their right to move
files to other blocks
This is actually  situation of "pay now or pay later". We try not to
break configurations used in major distributions if possible and not
too much work to support them reliably. But you have used tools in a
way to force them to create a bad configuration. Don't expect us to
support this. Additionally your configuration has no benefit over
standard one. You say that it's easy to remember to recover after
failure. If you use sane configuration you'll have no failures. And
first partition starting at sector number  e.g. 1000 or 2000 isn't
more difficult to remember than it starting at sector 1. 1000 sectors
is only 500 KiB you probably won't miss them much but it gives grub2
enough space for a lot of things.
>
> Regards,
> Rene
>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


