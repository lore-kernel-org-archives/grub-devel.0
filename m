Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHlAO-0008Vl-EL
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 14:21:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHlAN-0008Sz-0I
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:21:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHlAL-0008QP-CP
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:21:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHlAL-0008Q4-2I
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:21:41 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHlAK-0001Me-U9
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:21:41 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHlAJ-0005nR-Jm
	for grub-devel@gnu.org; Wed, 23 Jan 2008 20:21:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHl8t-0004HE-1i
	for grub-devel@gnu.org; Wed, 23 Jan 2008 20:20:11 +0100
Date: Wed, 23 Jan 2008 20:20:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080123192011.GC15742@thorin>
References: <20080123132318.GA29666@thorin> <87sl0oocwk.fsf@xs4all.nl>
	<20080123145349.GA32203@thorin> <87r6g8cra3.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87r6g8cra3.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] loader cleanup for i386-ieee1275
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
X-List-Received-Date: Wed, 23 Jan 2008 19:21:43 -0000

On Wed, Jan 23, 2008 at 07:48:04PM +0100, Marco Gerards wrote:
> >> You can make this conditional in the ChangeLog entry.
> >
> > What do you mean?
> 
> 	* include/grub/i386/pc/memory.h: Include `<grub/machine/machine.h>'.
>         [!GRUB_IEEE1275] (grub_lower_mem, grub_upper_mem): Disabled.
> 
> I didn't check if this is the name of the macro, so please do not
> blindly copy this.  But this is the right approach.

Ok, done.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


