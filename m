Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JB7az-0003gc-Qb
	for mharc-grub-devel@gnu.org; Sat, 05 Jan 2008 06:53:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JB7ay-0003fN-Hm
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:53:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JB7aw-0003dG-FU
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:53:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JB7aw-0003cy-4p
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:53:42 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JB7av-00078X-OV
	for grub-devel@gnu.org; Sat, 05 Jan 2008 06:53:41 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JB7au-0002sL-Lb
	for grub-devel@gnu.org; Sat, 05 Jan 2008 12:53:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JB7Zc-0005Cx-HQ
	for grub-devel@gnu.org; Sat, 05 Jan 2008 12:52:20 +0100
Date: Sat, 5 Jan 2008 12:52:20 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080105115220.GF19370@thorin>
References: <ca0f59980801020911q1d361171n935bc9352a77c6cb@mail.gmail.com>
	<20080104115318.GC3020@thorin>
	<ca0f59980801040408l55d88017kf0ef8ea336216b8b@mail.gmail.com>
	<ca0f59980801042337o6467b38dnab2df564e1afba89@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980801042337o6467b38dnab2df564e1afba89@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-fstest: debug tool for filesystem driver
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
X-List-Received-Date: Sat, 05 Jan 2008 11:53:44 -0000


Would be nice if you could include inline attachments without base64 encoding;
that'd make it easier for context-reply.  At least in mutt.

On Sat, Jan 05, 2008 at 03:37:23PM +0800, Bean wrote:
> On Jan 4, 2008 8:08 PM, Bean <bean123ch@gmail.com> wrote:
> > On Jan 4, 2008 7:53 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > > On Thu, Jan 03, 2008 at 01:11:32AM +0800, Bean wrote:
> > > > blst FILE
> > > > display the blocklist of FILE in the image file
> > >
> > > Is this `blst' analogous to the `blocklist' command we already have?  In
> > > that case, I'd suggest giving it the same name.
> >
> > yep, it's the same.
> 
> Change command names:
> 
> dump -> hex
> blst -> blocklist
> 
> Also replace grub_file_open with grub_file_open_ex from my latest
> filehook patch.
> 
> -- 
> Bean


> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


