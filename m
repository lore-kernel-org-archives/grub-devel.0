Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfEhH-00040F-Q8
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 11:09:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfEhF-0003y4-MH
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:09:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfEhA-0003p8-Qv
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:09:28 -0400
Received: from [199.232.76.173] (port=49062 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfEhA-0003ok-G1
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:09:24 -0400
Received: from moutng.kundenserver.de ([212.227.17.9]:61438)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MfEh9-0006Tx-Is
	for grub-devel@gnu.org; Sun, 23 Aug 2009 11:09:23 -0400
Received: from [85.180.2.245] (e180002245.adsl.alicedsl.de [85.180.2.245])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MfEh82VY9-000m6w; Sun, 23 Aug 2009 17:09:22 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090823143119.GZ11691@riva.ucam.org>
References: <20090708153823.GA7367@riva.ucam.org>
	<20090823125951.GC22272@thorin> <1251033761.3612.12.camel@fz.local>
	<20090823143119.GZ11691@riva.ucam.org>
Content-Type: text/plain
Date: Sun, 23 Aug 2009 17:09:20 +0200
Message-Id: <1251040160.3612.13.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.90 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19quu34m/k17qW4qbIaVeG4HXehjJgGGNPQa2y
	jhOW4FBhqZdQTbgzLA/SG0h2BZ70QtqOqhGG2Ay0jr0h9azZYt
	dr84IxHalfwf5BmSuAfPMNEuKlphU81
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Configuration option to disable os-prober?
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
X-List-Received-Date: Sun, 23 Aug 2009 15:09:30 -0000

Am Sonntag, den 23.08.2009, 15:31 +0100 schrieb Colin Watson:
> On Sun, Aug 23, 2009 at 03:22:41PM +0200, Felix Zielcke wrote:
> > Doestn't grub-mkconfig need to export it so it's actually usable
> > in /etc/default/grub?
> 
> Yes, that seems likely. Sorry about that.
> 

Commited.

-- 
Felix Zielcke
Proud Debian Maintainer



