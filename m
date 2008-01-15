Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEqQi-0001S1-Bb
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 13:22:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEqQf-0001PM-QP
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:22:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEqQd-0001O2-4g
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:22:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEqQc-0001Ns-U3
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:22:26 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEqQc-00033Q-6r
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:22:26 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEqQX-0005Qw-0K
	for grub-devel@gnu.org; Tue, 15 Jan 2008 19:22:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEqOn-0008A4-Ud
	for grub-devel@gnu.org; Tue, 15 Jan 2008 19:20:33 +0100
Date: Tue, 15 Jan 2008 19:20:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115182033.GB31246@thorin>
References: <20080115175926.GA21483@thorin> <1200420531.17542.15.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1200420531.17542.15.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Initial i386-ieee1275 support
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
X-List-Received-Date: Tue, 15 Jan 2008 18:22:30 -0000

On Tue, Jan 15, 2008 at 01:08:51PM -0500, Pavel Roskin wrote:
> 
> What hardware is it for?  XO?

Yes.  Although I did the port on qemu (but it's known to work on XO).

> How is it different from i386-linuxbios?  Doesn't LinuxBIOS imply
> OpenBIOS, which is (or strives to be) ieee1275 compliant?

LinuxBIOS (now CoreBoot) is just the low level initialization.  OpenBIOS
is an implementation of IEEE-1275 that can be run on top of CoreBoot as
payload.

Our i386-linuxbios port makes GRUB run as payload directly, where it has
to access hardware by itself, etc.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


