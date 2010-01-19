Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXNM2-0002lb-Ky
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 18:19:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXNM1-0002km-Py
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:19:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXNLx-0002hz-BF
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:19:21 -0500
Received: from [199.232.76.173] (port=45555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXNLx-0002hw-4t
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:19:17 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38968 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NXNLw-0002o7-Cj
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:19:16 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXNLu-0000Fs-QB
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:19:15 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXNLr-0002Zk-4L
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:19:11 +0100
Date: Wed, 20 Jan 2010 00:19:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119231911.GL8599@thorin>
References: <20100118001016.GA12122@pina.cat> <4B54600A.4050904@gmail.com>
	<20100118135335.GA28365@pinux.info>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100118135335.GA28365@pinux.info>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: keyboard layout patches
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
X-List-Received-Date: Tue, 19 Jan 2010 23:19:22 -0000

On Mon, Jan 18, 2010 at 02:53:36PM +0100, Carles Pina i Estany wrote:
> > Can you think of a way to restoring keyboard map to English?
> 
> unloading the module restores the original keyboard (so, English one). I save
> the original one when the module is loaded.

Don't confuse keyboard layouts with languages!  You probably meant US
keyboard.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


