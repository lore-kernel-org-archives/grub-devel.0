Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gr1G0-0003mf-F3
	for mharc-grub-devel@gnu.org; Sun, 03 Dec 2006 19:00:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gr1Fx-0003k4-TW
	for grub-devel@gnu.org; Sun, 03 Dec 2006 19:00:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gr1Fv-0003ii-83
	for grub-devel@gnu.org; Sun, 03 Dec 2006 19:00:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gr1Fv-0003ie-4U
	for grub-devel@gnu.org; Sun, 03 Dec 2006 19:00:23 -0500
Received: from [192.18.19.10] (helo=sineb-mail-3.sun.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Gr1Fu-0000tk-5i
	for grub-devel@gnu.org; Sun, 03 Dec 2006 19:00:22 -0500
Received: from fe-apac-06.sun.com (fe-apac-06.sun.com [192.18.19.177] (may be
	forged)) by sineb-mail-3.sun.com (8.13.6+Sun/8.12.9) with ESMTP id
	kB400EUE026197
	for <grub-devel@gnu.org>; Mon, 4 Dec 2006 08:00:19 +0800 (SGT)
Received: from conversion-daemon.mail-apac.sun.com by mail-apac.sun.com
	(Sun Java System Messaging Server 6.2-6.01 (built Apr  3 2006))
	id <0J9Q002012JHDA00@mail-apac.sun.com>
	(original mail from Aaron.Kerr@Sun.COM) for grub-devel@gnu.org; Mon,
	04 Dec 2006 08:00:14 +0800 (SGT)
Received: from [129.158.85.201] by mail-apac.sun.com
	(Sun Java System Messaging Server 6.2-6.01 (built Apr  3 2006))
	with ESMTPSA id <0J9Q005U62OCY0D0@mail-apac.sun.com> for
	grub-devel@gnu.org; Mon, 04 Dec 2006 08:00:13 +0800 (SGT)
Date: Mon, 04 Dec 2006 11:00:11 +1100
From: Aaron Kerr <Aaron.Kerr@Sun.COM>
In-reply-to: <1164941509.4067.91.camel@diesel>
Sender: Aaron.Kerr@Sun.COM
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <4573650B.10103@Sun.COM>
MIME-version: 1.0
Content-type: text/plain; format=flowed; charset=us-ascii
Content-transfer-encoding: 7BIT
X-Accept-Language: en-au, en-us, en
References: <456F83DE.4080704@sun.com> <1164941509.4067.91.camel@diesel>
User-Agent: Mozilla/5.0 (X11; U; SunOS sun4u; en-US; rv:1.7) Gecko/20060120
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
X-List-Received-Date: Mon, 04 Dec 2006 00:00:26 -0000


Ahhh......

Only being able to boot in to one of the two OSes I run is a deal 
breaker.  It's back to Yaboot for me.

Aaron


Hollis Blanchard wrote On 01/12/06 01:51 PM,:
> On Fri, 2006-12-01 at 12:22 +1100, Aaron Kerr wrote:
> 
>>Heya,
>>
>>To support the development grub2 for powerpc I am testing grub2 from cvs 
>>two days ago) on my ibook (G4).
>>
>>I have successfully installed grub2 and can boot into linux.
>>
>>I have been unable to work-out  how to boot in to MacOSX. When trying to 
>>use chainloader I get the following error message.
>>
>>Booting 'MacOSX'
>>error: unknown command `chainloader'
>>Press any key to continue...
> 
> 
> Hi Aaron, unfortunately grub2 does not yet support booting Mac OS X. I
> was working on a loader for it a while back, but didn't get it working
> and haven't touched it in a while. You can look for the patches in the
> archives if you're interested in taking a look.
> 
> -Hollis
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


