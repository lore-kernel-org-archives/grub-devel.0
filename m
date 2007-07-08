Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I7XBw-0006jw-N0
	for mharc-grub-devel@gnu.org; Sun, 08 Jul 2007 09:52:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I7XBv-0006iE-3k
	for grub-devel@gnu.org; Sun, 08 Jul 2007 09:52:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I7XBt-0006em-1I
	for grub-devel@gnu.org; Sun, 08 Jul 2007 09:52:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I7XBs-0006ej-SA
	for grub-devel@gnu.org; Sun, 08 Jul 2007 09:52:44 -0400
Received: from ug-out-1314.google.com ([66.249.92.170])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I7XBs-0007fK-C7
	for grub-devel@gnu.org; Sun, 08 Jul 2007 09:52:44 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1183603ugf
	for <grub-devel@gnu.org>; Sun, 08 Jul 2007 06:52:42 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=H57KectkFvNfRC8/sMCNbEcV8Q2eGBDLdFSV0n/TtQ8FifvTWFOYyJhOnACA4yZbliOamphcVAiwPCCwGRO4mICIa+5fBKmvk2wRKtv4PqzAMeKLR6y+KcpTV5AJKHhpCrY8hcvT4FHCvh6ID0mqnuV3pwD4au9T8vabVMpOdWU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Z6aQsYmUSczClp7B9N73d/utV93iNoYKYINx6EGm7arJ5FJgcS+xjvfZ+XQHKSuPY3qayRYQCoXP2N3kazjfgwI2F34k/OIySSKgXtM3BITo/9JTZ60oz1aiuneDCiZMZSGO184KTSPl86s7LKKrRFg25S+REt7qtSTUIojSlPY=
Received: by 10.78.204.7 with SMTP id b7mr1086731hug.1183902762463;
	Sun, 08 Jul 2007 06:52:42 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sun, 8 Jul 2007 06:52:42 -0700 (PDT)
Message-ID: <8c0c43de0707080652l50d89dc2g492eab462b3c1ff8@mail.gmail.com>
Date: Sun, 8 Jul 2007 09:52:42 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070707185715.GA18381@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706261836j84bdc88q59d166036741e3f5@mail.gmail.com>
	<8c0c43de0706280704v2481f636kcec12debeafbbf55@mail.gmail.com>
	<8c0c43de0707032014k645ccb3ftfe9ab40637798481@mail.gmail.com>
	<20070704194752.GP17746@greenwood>
	<8c0c43de0707041314s55512959r99a6d1c0dcbe3776@mail.gmail.com>
	<8c0c43de0707041710i1096d438k4a75dd7613d0b0f8@mail.gmail.com>
	<20070707185715.GA18381@aragorn>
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
X-List-Received-Date: Sun, 08 Jul 2007 13:52:47 -0000

On 07/07/07, Robert Millan <rmh@aybabtu.com> wrote:
> Since we're on free software, we can do better.  Instead of sticking to an
> obsolete interface, we can define our own in both sides.  E.g. define how
> a CD layout has to be to be bootable by BIOS-less GRUB.

Well, the ElTorito standard is used all throughout the world as *the*
standard for bootable CDs. A really good thing about it is that it
does not break a CD's compatibility with the ISO9660 standard.

Another great thing about it is that it is very flexible: you can
specify all sorts of parameters to your boot image, such as computer
architecture, load address, size and you can have more than one boot
image, among other things that are outlined in the spec.

Writing our own means that only our CDs will be bootable on our
interface... I personally don't think there is a need to move away
from the ElTorito standard. It's been proven by years of usage without
much complaint, from what I can gather.

However, we could work on defining a new interface to accessing the
CD-ROM drive that doesn't rely on old constructs. However, like I've
said, current software relies on the Int 13h interface to continue
booting. So, although we would use a "nice" interface to read the boot
image, load it in memory and boot it, the boot image itself wouldn't
work until we provided the Int 13h interface.

Just my opinion...

-- 
Alex Roman <alex.roman@gmail.com>


