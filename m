Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GpyVK-0004cJ-BI
	for mharc-grub-devel@gnu.org; Thu, 30 Nov 2006 21:51:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GpyVJ-0004c6-1k
	for grub-devel@gnu.org; Thu, 30 Nov 2006 21:51:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GpyVI-0004be-9l
	for grub-devel@gnu.org; Thu, 30 Nov 2006 21:51:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GpyVI-0004ba-1q
	for grub-devel@gnu.org; Thu, 30 Nov 2006 21:51:56 -0500
Received: from [207.69.195.66] (helo=pop-canoe.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GpyVI-0004jI-47
	for grub-devel@gnu.org; Thu, 30 Nov 2006 21:51:56 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-canoe.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GpyVE-0002A5-00
	for grub-devel@gnu.org; Thu, 30 Nov 2006 21:51:52 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <456F83DE.4080704@sun.com>
References: <456F83DE.4080704@sun.com>
Content-Type: text/plain
Date: Thu, 30 Nov 2006 20:51:49 -0600
Message-Id: <1164941509.4067.91.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: Booting MacOSX on powerpc?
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
X-List-Received-Date: Fri, 01 Dec 2006 02:51:57 -0000

On Fri, 2006-12-01 at 12:22 +1100, Aaron Kerr wrote:
> Heya,
> 
> To support the development grub2 for powerpc I am testing grub2 from cvs 
> two days ago) on my ibook (G4).
> 
> I have successfully installed grub2 and can boot into linux.
> 
> I have been unable to work-out  how to boot in to MacOSX. When trying to 
> use chainloader I get the following error message.
> 
> Booting 'MacOSX'
> error: unknown command `chainloader'
> Press any key to continue...

Hi Aaron, unfortunately grub2 does not yet support booting Mac OS X. I
was working on a loader for it a while back, but didn't get it working
and haven't touched it in a while. You can look for the patches in the
archives if you're interested in taking a look.

-Hollis



