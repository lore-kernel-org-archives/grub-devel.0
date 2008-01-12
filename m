Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDn6s-0003Nd-NN
	for mharc-grub-devel@gnu.org; Sat, 12 Jan 2008 15:37:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDn6q-0003LH-Ou
	for grub-devel@gnu.org; Sat, 12 Jan 2008 15:37:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDn6p-0003Jv-D4
	for grub-devel@gnu.org; Sat, 12 Jan 2008 15:37:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDn6p-0003Jb-5g
	for grub-devel@gnu.org; Sat, 12 Jan 2008 15:37:39 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JDn6p-0007HG-2y
	for grub-devel@gnu.org; Sat, 12 Jan 2008 15:37:39 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JDn3w-0004Yq-0B; Sat, 12 Jan 2008 21:34:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JDmzn-00047v-Iw; Sat, 12 Jan 2008 21:30:23 +0100
Date: Sat, 12 Jan 2008 21:30:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Mitch Bradley <wmb@laptop.org>
Message-ID: <20080112203023.GA15723@thorin>
References: <20080112134230.GA30139@thorin> <20080112140020.GB30139@thorin>
	<4789009B.8030403@laptop.org> <20080112185843.GA12074@thorin>
	<47891639.7070500@laptop.org> <47891889.5020402@laptop.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <47891889.5020402@laptop.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: grub-devel@gnu.org, devel@lists.laptop.org
Subject: Re: GRUB on OLPC / XO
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
X-List-Received-Date: Sat, 12 Jan 2008 20:37:41 -0000

On Sat, Jan 12, 2008 at 09:44:09AM -1000, Mitch Bradley wrote:
> 
> I was wrong about the mmu thing.
> 
> I just checked the patch instructions at 
> http://openbios.org/Open_Firmware and noticed that the patch comments 
> out "create virtual-mode".  So if you build with that patch, you get 
> physical addressing.
> 
> I don't know what is "right", because this build configuration is not 
> for a real product, so the requirements are unclear.

Ok, so for XO it is enabled?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


