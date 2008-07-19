Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKIaC-0002rl-D7
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 15:59:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKIaB-0002ql-2E
	for grub-devel@gnu.org; Sat, 19 Jul 2008 15:59:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKIaA-0002qN-LM
	for grub-devel@gnu.org; Sat, 19 Jul 2008 15:59:06 -0400
Received: from [199.232.76.173] (port=32770 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKIaA-0002qE-8F
	for grub-devel@gnu.org; Sat, 19 Jul 2008 15:59:06 -0400
Received: from aybabtu.com ([69.60.117.155]:43687)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KKIa9-0006JK-Pz
	for grub-devel@gnu.org; Sat, 19 Jul 2008 15:59:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KKIUZ-0004lV-S0; Sat, 19 Jul 2008 21:53:20 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KKIZF-0002t4-5J; Sat, 19 Jul 2008 21:58:09 +0200
Date: Sat, 19 Jul 2008 21:58:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Colin D Bennett <colin@gibibit.com>
Message-ID: <20080719195809.GB10533@thorin>
References: <20080717212227.GA11725@pina.cat> <20080719154043.GG23778@thorin>
	<20080719103446.047a33e6@gibibit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080719103446.047a33e6@gibibit.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: menu loop (patch)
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
X-List-Received-Date: Sat, 19 Jul 2008 19:59:07 -0000

On Sat, Jul 19, 2008 at 10:34:46AM -0700, Colin D Bennett wrote:
> 
> [...]  We could support a setting such as "set menuwrap=1" which
> would enable this feature for users who care about it.

Isn't this a bit overkill?  The time spent adding this config option vastly
exceeds any time that could be saved by having or not having menu wrap.

> Actually my graphical menu currently *does* wrap around, I guess it
> seemed logical to me at the time I wrote the code!  8-)  As you can
> tell, I am not firmly set on either wrapping or not wrapping.

Same here..  my concern with taking arbitrary decisions is, when someone comes
later and asks to have it reverted, do we accept the request, and otherwise
what rationale do we give her? :-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


