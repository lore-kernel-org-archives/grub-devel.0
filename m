Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItdtC-0004rh-0o
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 01:44:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Itdt9-0004rH-VN
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:44:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Itdt7-0004r5-Kc
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:44:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Itdt7-0004r2-Ey
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:44:13 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Itdt6-0004wY-VQ
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:44:13 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Itdt5-0005GE-NG
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:44:12 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Itdsp-0007ac-N8
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:43:55 +0100
Date: Sun, 18 Nov 2007 07:43:55 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118064355.GD20719@thorin>
References: <ca0f59980708030833x77a8b95avff6c3f7f98ea0371@mail.gmail.com>
	<877ikqdmqb.fsf@xs4all.nl>
	<ca0f59980711132231o69541060qf06cb460f0fdfd4b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980711132231o69541060qf06cb460f0fdfd4b@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: New command dump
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
X-List-Received-Date: Sun, 18 Nov 2007 06:44:16 -0000

On Wed, Nov 14, 2007 at 02:31:01PM +0800, Bean wrote:
> Hi,
> 
> > I think we should commit this soon!  Can you please add it to grub-emu
> 
> done.
> 
> > Can you please use another name, this is a not static.  Not being
> > static is not a problem to me, having access from other modules to
> > this one for debugging might be useful sometimes.
> 
> i change the command name to hexdump.

Very nice.  That'll come handy sometimes :-)

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


