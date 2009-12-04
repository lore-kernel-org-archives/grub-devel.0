Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGf2C-0005F4-SX
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 15:45:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGf2A-0005DH-T6
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:45:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGf26-000575-CV
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:45:46 -0500
Received: from [199.232.76.173] (port=38117 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGf26-00056w-5S
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:45:42 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58317 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NGf25-0001rv-Q5
	for grub-devel@gnu.org; Fri, 04 Dec 2009 15:45:41 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGf21-0003gA-8W
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:45:37 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NGf20-0000Qf-Iw
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:45:36 +0100
Date: Fri, 4 Dec 2009 21:45:36 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091204204536.GA1528@thorin>
References: <20091129112802.GA3272@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091129112802.GA3272@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: install the *.mo files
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
X-List-Received-Date: Fri, 04 Dec 2009 20:45:47 -0000

On Sun, Nov 29, 2009 at 11:28:02AM +0000, Carles Pina i Estany wrote:
> 
> Hello,
> 
> Find attached a patch to install the *.mo files.
> 
> I've tested grub-mkrescue.in but not grub-install.in (yet)
> 
> Using for + if + cp and not cp with wildcards to really check that the
> files exists and so on (like other parts of the file).
> 
> Comments?

Looks fine, please go ahead.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


