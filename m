Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTk8z-0003zj-J6
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 18:18:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTk8w-0003wN-MO
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:18:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTk8s-0003pm-19
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:18:34 -0400
Received: from [199.232.76.173] (port=49403 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTk8r-0003pj-V2
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:18:29 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:37603)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTk8r-00009x-Jv
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:18:29 -0400
Received: by bwz5 with SMTP id 5so49049bwz.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 15:18:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=NUBl+nLj8OCay8afKzIK6A2YNM9YLuoPl/sIsogcLbU=;
	b=STcOAskcgBIiI+YalniEnlhQ2HJLNKYRhlZdjTXiNL96nHLvE+shoLELFVCnFWPph7
	FCEbJjt0Tqa8ZtXQLMOJNsljz1cM8flNveAESgVN0lu3Ic03IZcR/npF1sYymeqNIe8+
	9FgnkVH9SXLHxjUpc6oTOTjySE3PrfUoBq0IE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=o9B1m6fo+XfWDPtVLbNmbg0MNMx4V9FWw6AbU2+VxsuQ/WWDIT6Bz9VQMgOHBJtUzd
	8KIdweZqRXU0mAofqu6PKrhNY7eV6robbCX2PKX6vUoORkH+UzsTYGrN09ZBdZHNC4Hs
	aChUzDjPRG3XargsnfLxo7FNWMgPtX6vcZhIY=
MIME-Version: 1.0
Received: by 10.204.52.2 with SMTP id f2mr1316870bkg.90.1248301107721; Wed, 22 
	Jul 2009 15:18:27 -0700 (PDT)
In-Reply-To: <d013d84b0907221511s4171c418w7aeaa88f8e724ed2@mail.gmail.com>
References: <d013d84b0907221500h690d263g4cd1b9949c53c4b8@mail.gmail.com>
	<d013d84b0907221511s4171c418w7aeaa88f8e724ed2@mail.gmail.com>
Date: Thu, 23 Jul 2009 00:18:27 +0200
Message-ID: <d7ead6de0907221518p7a735eb1kd9f44ab694e8f58c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Wed, 22 Jul 2009 22:18:34 -0000

On Thu, Jul 23, 2009 at 12:11 AM, Jean-Pierre Flori<jpflori@gmail.com> wrote:
> As already mentioned in this mailing list
> (http://lists.gnu.org/archive/html/grub-devel/2008-07/msg00192.html)n I
> can't chainload Syslinux from Grub2 on a disk with a pc partition table
> (Syslinux is installed on a primary partition).
> I just get "Boot error" (from Syslinux i guess).
> However it does work from Grub Legacy.
> I also couldn't chainload Syslinux from Grub2 if the disk used a GPT
> partition table.
> The patch provided in the previous thread and adapted to current Debian
> unstable Grub2 package (1.96+20090721-3, patch attached) fixes the problem.
> Have any decision been made to include that patch in a future release (or a
> "better" one just providing enough information for Syslinux to boot as it
> was mentioned that this one copies more than necessary) ?
>
There is strictly no need to do this restructuration. The real bug is
different fix would be setting dev->disk->partition to 0 before
calling grub_disk_read and restoring it afterwards. This part of code
is changed anyway with my nested partition patch and I was hoping it
could be applied quickly. Could you test nestpart branch of my
repository?
> Thanks.
>
> --
> Jean-Pierre Flori
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


