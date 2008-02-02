Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLM8x-0001hM-9d
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 12:27:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLM8v-0001e8-7m
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:27:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLM8t-0001bK-NF
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:27:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLM8t-0001b0-8c
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:27:03 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLM8s-0002ck-Vh
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:27:03 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLM8b-0002W8-7V
	for grub-devel@gnu.org; Sat, 02 Feb 2008 18:26:45 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLM6U-0003YS-BN
	for grub-devel@gnu.org; Sat, 02 Feb 2008 18:24:34 +0100
Date: Sat, 2 Feb 2008 18:24:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080202172434.GA13635@thorin>
References: <ca0f59980801291122i70412c03u2dd4982b1b9c97ac@mail.gmail.com>
	<ca0f59980801310038w61dc3815t1521f023cb822bc@mail.gmail.com>
	<20080131110906.GC12043@thorin>
	<200801311236.44594.okuji@enbug.org>
	<ca0f59980801310443q1f39145bu4a41d0c592313480@mail.gmail.com>
	<ca0f59980802020619l7099e0bdm6ded748df07a9e1f@mail.gmail.com>
	<20080202163353.GA24700@thorin>
	<ca0f59980802020916m33f11bd2qd4d3f97b5fa014e9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980802020916m33f11bd2qd4d3f97b5fa014e9@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] eltorito cdrom boot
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
X-List-Received-Date: Sat, 02 Feb 2008 17:27:05 -0000

On Sun, Feb 03, 2008 at 01:16:50AM +0800, Bean wrote:
> On Feb 3, 2008 12:33 AM, Robert Millan <rmh@aybabtu.com> wrote:
> > On Sat, Feb 02, 2008 at 10:19:55PM +0800, Bean wrote:
> > >
> > > any objection for this patch ? i would like to commit it soon.
> >
> > Looks fine to me.  Just a minor comment:
> >
> > > +#define GRUB_BIOSDISK_MACHINE_CDROM_START 0xe0
> > > +#define GRUB_BIOSDISK_MACHINE_CDROM_END 0xf0
> >
> > could you make this tab-indented?
> 
> no problem.
> 
> >
> > Also, I notice that GRUB_BIOSDISK_MACHINE_CDROM_END is not used.  Did you plan
> > to add a sanity check in init.c using this macro ?
> 
> it's used in GRUB_MOD_INIT(biosdisk) as the end drive letter to scan for cds.

Ah, sorry I got confused.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


