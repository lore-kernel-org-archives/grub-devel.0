Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHdkc-0003LD-LF
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 06:26:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHdka-0003HB-IA
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:26:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHdkZ-0003Dc-L8
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:26:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHdkY-0003DB-OI
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:26:34 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHdkY-0007CG-8n
	for grub-devel@gnu.org; Wed, 23 Jan 2008 06:26:34 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHdkW-00054D-W4
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:26:33 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHdj7-0006tv-46
	for grub-devel@gnu.org; Wed, 23 Jan 2008 12:25:05 +0100
Date: Wed, 23 Jan 2008 12:25:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080123112505.GE25594@thorin>
References: <20080121165209.GA2557@thorin> <871w88stvk.fsf@xs4all.nl>
	<20080123110158.GA25594@thorin> <87k5m0rdoe.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87k5m0rdoe.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Wed, 23 Jan 2008 11:26:37 -0000

On Wed, Jan 23, 2008 at 12:20:33PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> [...]
> 
> >> Overlay means that I can add a grub.cfg easily?
> >
> > It means you can do:
> >
> > mkdir -p boot/grub
> > zile boot/grub/grub.cfg
> > grub-mkrescue --overlay=boot
> >
> > Of course, it'd be easier if you could just add it directly, but I really
> > think having this in a separate directory is a good idea (in case user wants
> > to add random stuff to her memdisk).
> >
> > So I'm not sure if it can be improved.  Does it seem fine as-is ?
> 
> Seems good to me :-)

Ok, committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


