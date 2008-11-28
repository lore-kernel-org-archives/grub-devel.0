Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L69BK-0007X9-SO
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 14:39:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L69BJ-0007Ws-3D
	for grub-devel@gnu.org; Fri, 28 Nov 2008 14:39:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L69BI-0007Wc-37
	for grub-devel@gnu.org; Fri, 28 Nov 2008 14:39:12 -0500
Received: from [199.232.76.173] (port=38303 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L69BH-0007WZ-SZ
	for grub-devel@gnu.org; Fri, 28 Nov 2008 14:39:11 -0500
Received: from aybabtu.com ([69.60.117.155]:53302)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L69BH-00071k-G6
	for grub-devel@gnu.org; Fri, 28 Nov 2008 14:39:11 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1L698I-00081B-FF
	for grub-devel@gnu.org; Fri, 28 Nov 2008 20:36:07 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1L69Af-00027C-Jd
	for grub-devel@gnu.org; Fri, 28 Nov 2008 20:38:33 +0100
Date: Fri, 28 Nov 2008 20:38:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081128193833.GB7980@thorin>
References: <30AC019EF05045F0AD1A52918F8BFC7A@who8>
	<20081112075726.GA24075@thorin>
	<18d205ed0811121705g3375f1f5i9d1884ff3b47bc38@mail.gmail.com>
	<20081122195819.GC7779@thorin>
	<18d205ed0811221833v5c4ef19sc350e9ac9abaf2a7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18d205ed0811221833v5c4ef19sc350e9ac9abaf2a7@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.elf? As in "How do I create that?"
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
X-List-Received-Date: Fri, 28 Nov 2008 19:39:13 -0000

On Sat, Nov 22, 2008 at 09:33:11PM -0500, Gregg Levine wrote:
> On Sat, Nov 22, 2008 at 2:58 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Wed, Nov 12, 2008 at 08:05:24PM -0500, Gregg Levine wrote:
> >>
> >> Hello!
> >> You did reply on the coreboot list, however I am still working out how
> >> to build the grub.elf kernel.
> >>
> >> First I need to know how to translate the kernel.img file into
> >> kernel.elf since there is a kernel.img file but not a kernel.elf one.
> >
> > Did you pass --with-platform=coreboot to configure?
> >
> > --
> > Robert Millan
> 
> Hello!
> And that did work. Is this selection part of a wiki page some place?
> If not it should be.

It is.  See http://grub.enbug.org/CoreBoot

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


