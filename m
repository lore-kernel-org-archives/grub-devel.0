Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6BFQ-0001A1-CE
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 16:14:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6BFO-00019V-Jf
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:14:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6BFN-000196-SF
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:14:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6BFN-00018y-L4
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:14:45 -0400
Received: from wr-out-0506.google.com ([64.233.184.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I6BFM-00006c-AE
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:14:44 -0400
Received: by wr-out-0506.google.com with SMTP id 55so1464367wri
	for <grub-devel@gnu.org>; Wed, 04 Jul 2007 13:14:43 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=e0I9Tx33WtkrTqD7jQWWSFMlsspyA7+oniOD2R2C0UZwxHhhdPyMxG1nCh69CEbH9ADfCFWSBFaLKKGEzGn+1Ti4qRjfjYzZt7S2yuvMxGEs7ymKGvL9mRdjEVfhdCQStZyWohuhMdWyWA/8Hn1Ip//EbV8yQcWhqNr9IICVK4c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UIer2LF3k9k7w6nZrXLFjAelVa24Yzl+55AmtqLOom1LlkXFcE39bcTlMaCM6+BG9G7mIPqW/beLGX6S9uw/fgmv4QepGeBrBk/HH5BGuxSY5R6DZZVPxhxNSpI+60iRqZYjeFkdAciGijTJFXiSH7kNTjREHWkC1GdrGHENabM=
Received: by 10.78.118.5 with SMTP id q5mr4331150huc.1183580081515;
	Wed, 04 Jul 2007 13:14:41 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Wed, 4 Jul 2007 13:14:41 -0700 (PDT)
Message-ID: <8c0c43de0707041314s55512959r99a6d1c0dcbe3776@mail.gmail.com>
Date: Wed, 4 Jul 2007 16:14:41 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070704194752.GP17746@greenwood>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
	<8c0c43de0706280704v2481f636kcec12debeafbbf55@mail.gmail.com>
	<8c0c43de0707032014k645ccb3ftfe9ab40637798481@mail.gmail.com>
	<20070704194752.GP17746@greenwood>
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
X-List-Received-Date: Wed, 04 Jul 2007 20:14:47 -0000

On 04/07/07, Uwe Hermann <uwe@hermann-uwe.de> wrote:
> On Tue, Jul 03, 2007 at 11:14:40PM -0400, Alex Roman wrote:
> > On 28/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> Does the code require a BIOS to work, i.e., do you rely on BIOS
> callbacks in the CDROM code? It would be great if you would _not_ do
> that, but instead use/write a small CDROM driver which directly accesses the
> hardware. This would make it possible to use grub2 with modern firmware
> implementations such as LinuxBIOS (www.linuxbios.org), which do not
> provide the legacy BIOS callbacks. Let the BIOS die it's well-deserved death.

Currently I rely on Int 13h functions to read data from the CD-ROM, so
yes, that would be a legacy BIOS call.

That will be the second stage of my Summer of Code project... Provided
people have no objections against my patch, and all is well, I will
soon start working on an ATA driver that will allow directly reading
from a CD-ROM drive.

-- 
Alex Roman <alex.roman@gmail.com>


