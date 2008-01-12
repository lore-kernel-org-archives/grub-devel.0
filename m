Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDW3n-0001bP-TG
	for mharc-grub-devel@gnu.org; Fri, 11 Jan 2008 21:25:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDW3m-0001b0-4a
	for grub-devel@gnu.org; Fri, 11 Jan 2008 21:25:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDW3j-0001aF-MQ
	for grub-devel@gnu.org; Fri, 11 Jan 2008 21:25:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDW3j-0001aC-GL
	for grub-devel@gnu.org; Fri, 11 Jan 2008 21:25:19 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JDW3j-0004eY-Hm
	for grub-devel@gnu.org; Fri, 11 Jan 2008 21:25:19 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JDW1C-0002jw-RG; Sat, 12 Jan 2008 03:22:44 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JDVy6-0006MK-MV; Sat, 12 Jan 2008 03:19:30 +0100
Date: Sat, 12 Jan 2008 03:19:30 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080112021930.GA24292@thorin>
References: <94a0ccbc0801080808t3cca167bg6ceea43e791ef56e@mail.gmail.com>
	<20080108202645.GB22878@thorin> <20080111164940.GC20696@greenwood>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080111164940.GC20696@greenwood>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Oleg Strikov <oleg.strikov@gmail.com>
Subject: Re: Grub Security Modules :)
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
X-List-Received-Date: Sat, 12 Jan 2008 02:25:22 -0000

On Fri, Jan 11, 2008 at 05:49:40PM +0100, Uwe Hermann wrote:
> On Tue, Jan 08, 2008 at 09:26:45PM +0100, Robert Millan wrote:
> > On Tue, Jan 08, 2008 at 04:08:35PM +0000, Oleg Strikov wrote:
> > > Good Day!
> > > I'm gonna create some grub2 security extensions to make fully functional High
> > > Assurance Bootloader. Now a have some pre-alpha code, but it seems to be
> > > functional in short time.
> > > I'm exporting some code from gnupg (gpl v.3) project (RSA and MD5 impl). Is
> > > it correct?
> > > 
> > > Will it be usable for grub2 development?
> > 
> > Hi Oleg!
> > 
> > What is a High Assurance Bootloader ?
> 
> Yep, good question.
> 
> Is this related to TPMs and stuff?

I hope not.. but then again, I don't like making myself an opinion on something
before I hear what it is.

Oleg, please can you clarify what you intend to do?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


