Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVuqn-0005l2-S5
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 16:36:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVuql-0005km-NM
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:36:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVuql-0005ka-7X
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:36:31 -0500
Received: from [199.232.76.173] (port=58771 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVuql-0005kX-54
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:36:31 -0500
Received: from aybabtu.com ([69.60.117.155]:53836)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVuqk-0001U9-Oy
	for grub-devel@gnu.org; Sat, 07 Feb 2009 16:36:30 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVulY-0006AD-Mj
	for grub-devel@gnu.org; Sat, 07 Feb 2009 22:31:09 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVuqG-0001oE-Vr
	for grub-devel@gnu.org; Sat, 07 Feb 2009 22:36:00 +0100
Date: Sat, 7 Feb 2009 22:36:00 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090207213600.GE6343@thorin>
References: <20090124142357.GA27695@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090124142357.GA27695@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub/grub-mkconfig export LANG=C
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
X-List-Received-Date: Sat, 07 Feb 2009 21:36:32 -0000

On Sat, Jan 24, 2009 at 03:23:57PM +0100, Carles Pina i Estany wrote:
> case ${GRUB_TERMINAL_OUTPUT} in
>   gfxterm) ;;
>   *)
>     # make sure all our children behave in conformance with ascii..
>     export LANG=C
>   ;;
> esac
> ----------
> 
> Since it starts saying that maybe it's deprecated, do you think that now it's
> time to redo this part using another way?

Would be nice, but we can only do this when we start using unicode fonts by
default.  Otherwise the default setup would include lots of '?' characters.

(about switching to unicode fonts, see the mail I just sent about slowness)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


