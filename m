Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NT08F-0000CI-CP
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 16:43:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NT08D-00007d-8h
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:43:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NT088-0008OI-I6
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:43:00 -0500
Received: from [199.232.76.173] (port=56234 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NT088-0008O3-8W
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:42:56 -0500
Received: from mx20.gnu.org ([199.232.41.8]:26013)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NT087-0003gk-Tk
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:42:56 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT085-0000xb-SV
	for grub-devel@gnu.org; Thu, 07 Jan 2010 16:42:54 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT085-0001UP-7H
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:42:53 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NT084-0006xp-NO
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:42:52 +0100
Date: Thu, 7 Jan 2010 22:42:52 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107214252.GG26340@thorin>
References: <20100106232311.GA32626@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100106232311.GA32626@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: error message
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 21:43:01 -0000

On Wed, Jan 06, 2010 at 11:23:11PM +0000, Carles Pina i Estany wrote:
> 
> (any problem to use the gcc macros to know the filename/line number? I
> remember something and I cannot find it now)

__FILE__ yields a significant code size increase.  We have an outstanding
problem with this.  See:

  https://savannah.gnu.org/task/?10024

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


