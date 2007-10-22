Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ik3ac-0001Ta-HE
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2007 16:09:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ik3ab-0001Sy-5a
	for grub-devel@gnu.org; Mon, 22 Oct 2007 16:09:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ik3aZ-0001SD-LY
	for grub-devel@gnu.org; Mon, 22 Oct 2007 16:09:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ik3aZ-0001S6-Gv
	for grub-devel@gnu.org; Mon, 22 Oct 2007 16:09:27 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ik3aY-0004Ur-PK
	for grub-devel@gnu.org; Mon, 22 Oct 2007 16:09:27 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Ik3aW-0003x9-Uc
	for grub-devel@gnu.org; Mon, 22 Oct 2007 22:09:25 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ik3aR-0004k8-9b
	for grub-devel@gnu.org; Mon, 22 Oct 2007 22:09:19 +0200
Date: Mon, 22 Oct 2007 22:09:19 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071022200919.GA11800@thorin>
References: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
	<20071010192711.GB26777@thorin>
	<8a2a06bb0710101435vc0da37o3600611bf223906c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a2a06bb0710101435vc0da37o3600611bf223906c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Workaround for grub_ofdisk_read()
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
X-List-Received-Date: Mon, 22 Oct 2007 20:09:29 -0000

On Wed, Oct 10, 2007 at 11:35:20PM +0200, Marcin Kurek wrote:
> Hell[o]
> 
> 
> > woops. actual is never != actual!! what is this supposed to do?  If it works
> > like grub_ieee1275_seek, I suppose what we want is to zero it and then compare
> > it with 0? (instead of with itself ;-)).
> 
> I must be completly blind to not notice this ;(

What do we need to do with this one?  Perhaps you could investigate and report?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


