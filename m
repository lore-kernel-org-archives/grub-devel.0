Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6Eva-0006iv-7U
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 20:10:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6EvY-0006h2-IZ
	for grub-devel@gnu.org; Wed, 04 Jul 2007 20:10:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6EvW-0006eg-R6
	for grub-devel@gnu.org; Wed, 04 Jul 2007 20:10:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6EvW-0006eZ-Nt
	for grub-devel@gnu.org; Wed, 04 Jul 2007 20:10:30 -0400
Received: from ug-out-1314.google.com ([66.249.92.170])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I6EvW-0006SH-BL
	for grub-devel@gnu.org; Wed, 04 Jul 2007 20:10:30 -0400
Received: by ug-out-1314.google.com with SMTP id 34so446344ugf
	for <grub-devel@gnu.org>; Wed, 04 Jul 2007 17:10:29 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=HeCy9PSqwwC9LGzNzCtmDvIm0K1VHN+wLmAAKrPMVAm5Jvcoji8ke5fFOGJQWmvwfLP52Bre43pASTl4OL2GWlqucJ0gyP18kutcw53iA44Lz2qiXtWbHNE4m9n0Q+Ho3YE1FnHqq+jVz2KdGjFIQy3JGmz+2ix5+2kjKFzrWZU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=hG2wDWWs/gfZx1ZJ0ifsj46AXPNVUSs+PRWv2mvcck36egAv4UK7rkTPTR03kXNQ0viACoe4qTsxrqOEtqKk+G8poE+59nHTtmdFG9eQGq/tf1T6t31E2eAbLGA0d68FaURzGd2t3RLiPz3Vta1URdC+Oss+eZ2teCROkJWZv00=
Received: by 10.78.168.1 with SMTP id q1mr4424840hue.1183594229130;
	Wed, 04 Jul 2007 17:10:29 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Wed, 4 Jul 2007 17:10:29 -0700 (PDT)
Message-ID: <8c0c43de0707041710i1096d438k4a75dd7613d0b0f8@mail.gmail.com>
Date: Wed, 4 Jul 2007 20:10:29 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0707041314s55512959r99a6d1c0dcbe3776@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
	<8c0c43de0706280704v2481f636kcec12debeafbbf55@mail.gmail.com>
	<8c0c43de0707032014k645ccb3ftfe9ab40637798481@mail.gmail.com>
	<20070704194752.GP17746@greenwood>
	<8c0c43de0707041314s55512959r99a6d1c0dcbe3776@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: CD-ROM booting staus update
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
X-List-Received-Date: Thu, 05 Jul 2007 00:10:32 -0000

On 04/07/07, Alex Roman <alex.roman@gmail.com> wrote:
> On 04/07/07, Uwe Hermann <uwe@hermann-uwe.de> wrote:
> > On Tue, Jul 03, 2007 at 11:14:40PM -0400, Alex Roman wrote:
> That will be the second stage of my Summer of Code project... Provided
> people have no objections against my patch, and all is well, I will
> soon start working on an ATA driver that will allow directly reading
> from a CD-ROM drive.

Bear in mind, though, that current CD-ROM boot sectors (e.g. ISOLINUX)
rely on Int 13h calls to continue the boot process. This means that,
even though writing an ATA driver will allow GRUB to boot a CD on a
platform which doesn't provide legacy interrupts, the loaded boot
sector won't work properly after being booted.

A possible solution to this is to write a rudimentary Int 13h handler
which will make use of the ATA driver...

-- 
Alex Roman <alex.roman@gmail.com>


