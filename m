Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTgHV-0008PI-G8
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 14:11:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTgHR-0008M1-T4
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:11:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTgHN-0008IK-4N
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:11:05 -0400
Received: from [199.232.76.173] (port=58915 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTgHM-0008I6-RB
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:11:00 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:65116)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MTgHM-0003AR-Bf
	for grub-devel@gnu.org; Wed, 22 Jul 2009 14:11:00 -0400
Received: from [85.180.36.146] (e180036146.adsl.alicedsl.de [85.180.36.146])
	by mrelayeu.kundenserver.de (node=mrbap2) with ESMTP (Nemesis)
	id 0MKt72-1MTgHK3b6t-0008w7; Wed, 22 Jul 2009 20:10:59 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090722.110523.193703852.davem@davemloft.net>
References: <1248277541.3517.25.camel@fz.local> <20090722175749.GO8706@thorin>
	<20090722.110523.193703852.davem@davemloft.net>
Content-Type: text/plain
Date: Wed, 22 Jul 2009 20:11:44 +0200
Message-Id: <1248286304.3517.30.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+PwkjhPYj6y/+gexLoLuQRDv7FUtfUUU7vPDB
	wfgTcWkMLf6xDFHtbQPOuU4Dq2H7kdOt0EP16XTCcJUVULPeyq
	mfXSN21zLhN79YKWOAxnVZTKoP1+lLn
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: sparc: [Fwd: Bug#538030: grub-ieee1275 fails to install
 bootblock]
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
X-List-Received-Date: Wed, 22 Jul 2009 18:11:06 -0000

Am Mittwoch, den 22.07.2009, 11:05 -0700 schrieb David Miller:
> From: Robert Millan <rmh@aybabtu.com>
> Date: Wed, 22 Jul 2009 19:57:49 +0200
> 
> > On Wed, Jul 22, 2009 at 05:45:41PM +0200, Felix Zielcke wrote:
> >> > grub-mkdevicemap: error: Cannot open SAS PHY ID 
> >> > '/sys/devices/root/f0063e50/pci0000:02/0000:02:00.0/0000:03:09.0/0000:0a:00.0/0000:0b:01.0/host0/port-0:0/end_device-0:0/sas_device:end_device-0:0/phy_identifier'
> >> > ---
> > 
> > I think we should make GRUB tollerant to broken device.map on sparc, like
> > we did for i386-pc.  But I'm not sure if this is possible.
> 
> I'll look into this when I can next month.
> 
> But for the initial bug this user has, can we find out what lives
> inside of this directory:
> 
> /sys/devices/root/f0063e50/pci0000:02/0000:02:00.0/0000:03:09.0/0000:0a:00.0/0000:0b:01.0/host0/port-0:0/end_device-0:0/sas_device:end_device-0:0/
> 
> and if that directory doesn't exit, can they go back one directory node
> at a time until something appears?

Just mail him: Alexander Vlasov <Alexander.Vlasov@Sun.COM>
but then please also CC the bug report: 538030@bugs.debian.org
You could ask then also if he wants to subscribe to grub-devel but if
not then please CC him + the bug report for everything which is
relevant.

-- 
Felix Zielcke



