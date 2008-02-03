Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLVmc-0002vS-Ce
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 22:44:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLVmb-0002vN-5E
	for grub-devel@gnu.org; Sat, 02 Feb 2008 22:44:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLVmY-0002vA-Mn
	for grub-devel@gnu.org; Sat, 02 Feb 2008 22:44:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLVmY-0002v5-Ia
	for grub-devel@gnu.org; Sat, 02 Feb 2008 22:44:38 -0500
Received: from qmta03.emeryville.ca.mail.comcast.net ([76.96.30.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lengel1@comcast.net>) id 1JLVmY-0005WR-0l
	for grub-devel@gnu.org; Sat, 02 Feb 2008 22:44:38 -0500
Received: from OMTA09.emeryville.ca.mail.comcast.net ([76.96.30.20])
	by QMTA03.emeryville.ca.mail.comcast.net with comcast
	id keXX1Y0040S2fkCA30eT00; Sun, 03 Feb 2008 03:44:30 +0000
Received: from [192.168.15.203] ([68.61.16.43])
	by OMTA09.emeryville.ca.mail.comcast.net with comcast
	id krkc1Y0010vkq988V00000; Sun, 03 Feb 2008 03:44:37 +0000
X-Authority-Analysis: v=1.0 c=1 a=UhUrQsxbYUUA:10 a=gd2oPaTIHeKMjCQaF04A:9
	a=gy_gD1F_YAFxtrITvsUA:7 a=C58uFO-jncEzxT47q9tTy2kmxPIA:4
	a=Dqp-bWOt5EsA:10
Message-ID: <47A538A3.50904@comcast.net>
Date: Sat, 02 Feb 2008 22:44:35 -0500
From: George Lengel <lengel1@comcast.net>
User-Agent: Mozilla-Thunderbird 2.0.0.6 (X11/20071009)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <47A4E372.2050000@comcast.net> <20080202223923.GA5661@thorin>
In-Reply-To: <20080202223923.GA5661@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: root seems to be incorrectly set after install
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
X-List-Received-Date: Sun, 03 Feb 2008 03:44:41 -0000

Robert Millan wrote:
>
>
> Sounds like grub_boot_drive not having the right info.  It works when received
> via multiboot, but not from boot.img.
>
> Does the attached patch fix your problem?  Just a guess ...
>   

Hello,

Thanks for the try. It did not appear to make a difference, though I 
cannot rule out I did not apply the patch and recompile correctly. I 
hope I did though and everything I checked indicated I was using my 
compiled version and not the original Debian package. Is there something 
I can check so we can be convinced I am using the patched version?

What you said in the comments of the patch actually makes sense. I 
remember many years ago I had an odd issue with OS/2 Boot Manager acting 
strange. Eventually, the culprit seemed to be something buggy with my 
BIOS and the way it booted drives. It has been a long time and I don't 
remember the specific details, but I am sure there was something similar 
to your idea.



