Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLPcU-0007Gu-TJ
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 16:09:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLPcT-0007Fq-Hq
	for grub-devel@gnu.org; Sat, 02 Feb 2008 16:09:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLPcS-0007Fe-Ri
	for grub-devel@gnu.org; Sat, 02 Feb 2008 16:09:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLPcS-0007Fb-P5
	for grub-devel@gnu.org; Sat, 02 Feb 2008 16:09:48 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLPcS-0007GL-C8
	for grub-devel@gnu.org; Sat, 02 Feb 2008 16:09:48 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLPcE-0002zE-Eg
	for grub-devel@gnu.org; Sat, 02 Feb 2008 22:09:36 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLPZy-0002NF-BO
	for grub-devel@gnu.org; Sat, 02 Feb 2008 22:07:14 +0100
Date: Sat, 2 Feb 2008 22:07:14 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080202210714.GA7593@thorin>
References: <20080202204400.GA346@thorin> <87r6fvcbw2.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87r6fvcbw2.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.cfg parser still doesn't abort on error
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
X-List-Received-Date: Sat, 02 Feb 2008 21:09:49 -0000

On Sat, Feb 02, 2008 at 09:59:57PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > Try the following grub.cfg:
> >
> >   cat (memdisk)/non-existant-file
> >   echo this point should never be reached
> >   read
> >
> > You'll see that the echo is reached, even if cat returned an error.
> >
> > This becomes much worse when found in situations like:
> >
> >   font (xxx)/some-file.pff
> >   terminal gfxterm
> >
> > and the font wasn't loaded.
> 
> Urgh!  Bean committed a patch that zero'ed the error.  Perhaps it was
> wrong? ;-)
> 
> Can you try reverting it? :-)

Actually, it was wrong before that.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


