Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hzusg-00008o-Qk
	for mharc-grub-devel@gnu.org; Sun, 17 Jun 2007 09:33:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hzusf-00008a-8K
	for grub-devel@gnu.org; Sun, 17 Jun 2007 09:33:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hzusc-00008L-4t
	for grub-devel@gnu.org; Sun, 17 Jun 2007 09:33:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hzusb-00008I-V1
	for grub-devel@gnu.org; Sun, 17 Jun 2007 09:33:21 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Hzusb-000819-Ig
	for grub-devel@gnu.org; Sun, 17 Jun 2007 09:33:21 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HzusZ-0008Op-EL; Sun, 17 Jun 2007 15:33:20 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1Hzutl-0003xZ-Qh; Sun, 17 Jun 2007 15:34:33 +0200
Date: Sun, 17 Jun 2007 15:34:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070617133433.GA14998@aragorn>
References: <46752D5B.1000001@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <46752D5B.1000001@nic.fi>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: jordi@debian.org
Subject: Re: status update for grub 2 developments?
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
X-List-Received-Date: Sun, 17 Jun 2007 13:33:25 -0000

On Sun, Jun 17, 2007 at 03:47:23PM +0300, Vesa Jääskeläinen wrote:
> 
> Anyway. First of all I would like to hear if you are developing
> something above or something else, reply this e-mail and tell us about
> it, there is no reason that work should be duplicated. Especially if you
> are already developing a feature your words would be good to be heard.
> If you are just reporting back list of stuff you are working on, please
> keep list as simple and clean as we want only big picture :). You could
> also describe how are you progressing with the feature.

This site summarises what my GRUB 2 agenda is:

  http://wiki.debian.org/GrubTransition

Things I plan to work on in the near future (days/weeks):

  - Fix OF support (I'm told there was a regression recently).
  - A gettext module (this will wait untill gettext support for util/ is
  implemented, which Jordi Mallach said he would).

Other, more mid-term stuff I might try (weeks/months):

  - Finish EFI grub-install, integration with debian-installer.
  - Commands "splash" and "color".

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


