Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLLOI-0003Jx-Qh
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 11:38:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLLOG-0003Hh-PW
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:38:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLLOB-0003Go-6D
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:38:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLLOB-0003Gd-3x
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:38:47 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JLLOA-0003I9-MJ
	for grub-devel@gnu.org; Sat, 02 Feb 2008 11:38:46 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JLLNt-0002Qx-Os
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:38:31 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JLLLT-0006UY-HR
	for grub-devel@gnu.org; Sat, 02 Feb 2008 17:35:59 +0100
Date: Sat, 2 Feb 2008 17:35:59 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080202163559.GB24700@thorin>
References: <20080201195424.GA28459@thorin> <877ihne89l.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <877ihne89l.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: hello command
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
X-List-Received-Date: Sat, 02 Feb 2008 16:38:53 -0000

On Sat, Feb 02, 2008 at 03:35:18PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > How useful is the `hello' command?  Is it more useful than `echo' ?  How
> > about getting rid of it?
> 
> It's a good and simple example of how to write a module.  So I think
> it serves its purpose.  `echo' has the purpose of being useful to end
> users.

If it's just an example, why not exclude it from the default builds?  It
clutters the command list and doesn't serve any purpose to end users.

I'd also suggest moving it to commands/.  It isn't that important to have
its own directory IMHO ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


