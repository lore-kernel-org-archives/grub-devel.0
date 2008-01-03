Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAZPm-0002Ut-Ex
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 18:23:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAZPk-0002Sv-R2
	for grub-devel@gnu.org; Thu, 03 Jan 2008 18:23:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAZPi-0002QM-EW
	for grub-devel@gnu.org; Thu, 03 Jan 2008 18:23:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAZPi-0002QJ-8v
	for grub-devel@gnu.org; Thu, 03 Jan 2008 18:23:50 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JAZPi-0002zu-39
	for grub-devel@gnu.org; Thu, 03 Jan 2008 18:23:50 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JAZNW-0007nx-C1
	for grub-devel@gnu.org; Fri, 04 Jan 2008 00:21:37 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JAZKs-0001eh-EH
	for grub-devel@gnu.org; Fri, 04 Jan 2008 00:18:50 +0100
Date: Fri, 4 Jan 2008 00:18:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080103231850.GA32235@thorin>
References: <94a0ccbc0801030855i3e66ecb3w55484543429b72e2@mail.gmail.com>
	<1199382544.9480.3.camel@dv> <20080103202221.GA1300@thorin>
	<1199392557.20690.5.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199392557.20690.5.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Using UTF-8 in grub2 env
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
X-List-Received-Date: Thu, 03 Jan 2008 23:23:53 -0000

On Thu, Jan 03, 2008 at 03:35:57PM -0500, Pavel Roskin wrote:
> 
> On Thu, 2008-01-03 at 21:22 +0100, Robert Millan wrote:
> > On Thu, Jan 03, 2008 at 12:49:04PM -0500, Pavel Roskin wrote:
> > > 
> > > The menu doesn't work in gfxterm yet.
> > 
> > It works for me.  What problem did you find?
> 
> When in qemu, "configfile (ata2)/grub.cfg" switches to the text mode and
> then shows the menu.  Subsequent "c" shows the prompt in the text mode.

I can't reproduce this.  What's in your grub.cfg ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


