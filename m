Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSDoN-0000tS-Uk
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2010 13:07:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSDoM-0000sT-Ar
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:07:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSDoH-0000s2-Kh
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:07:18 -0500
Received: from [199.232.76.173] (port=50620 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSDoH-0000rz-FE
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:07:13 -0500
Received: from qsmtp3.america.net ([69.60.160.246]:49392)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <hwpeters@jamadots.com>)
	id 1NSDoH-0005JJ-2m
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:07:13 -0500
Received: from [74.221.55.209] (helo=[192.168.1.64])
	by qsmtp3.america.net with esmtp (Exim 4.69)
	(envelope-from <hwpeters@jamadots.com>) id 1NSDoE-0001yl-OV
	for grub-devel@gnu.org; Tue, 05 Jan 2010 13:07:10 -0500
Message-ID: <4B437FCD.4040609@jamadots.com>
Date: Tue, 05 Jan 2010 13:07:09 -0500
From: "Henry W. Peters" <hwpeters@jamadots.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090706)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <321078.3571.qm@web88205.mail.re2.yahoo.com>
In-Reply-To: <321078.3571.qm@web88205.mail.re2.yahoo.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: GRUB update problems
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
X-List-Received-Date: Tue, 05 Jan 2010 18:07:18 -0000

I run Debian Lenny sid/squeeze, the updater this morning just "updated" 
my GRUB2 version... (not sure of the version).

Anyway, I have a Dell S1909 WX monitor at resolution 1440 x 900 
(analogue) at 60 Hz. (the recommended resolution). I do dual boot with 
Windows XP (sp3) & besides a GNOME desktop, I have xfce installed. So I 
use GRUB bootloader.

Since I got this monitor (I previously used Ubuntu distro), I have had a 
problem with it & Linux... (i.e., not in Windows). I discovered that I 
needed to change the display resolution via the 'Startup-Manager.' This 
apparently changes the resolution in GRUB. With the last two versions of 
GRUB, this worked fairly well, the  vertical lines (like a double 
shifted image) almost completely disappeared. This "newest" version of 
GRUB, the lines are back full force, & no parameter that I set in the 
'Startup-Manager' helps... (though, as a side note...  when set to so 
work with working monitor res. the text in the startup routine was too 
tiny for words (to be read)). It appears to be two display drivers 
conflicting... (????)

I probably need to get the display resolution in GRUB to correspond to 
my ACTUAL desktop resolution... I'm guessing; so, until GRUB  works out 
what appears to me, to be a 'bug' (?), or I can know what to do to 
remedy... perhaps there is a workaround someone can suggest?

& one more note, I also had a problem with GRUB (or what ever...) when I 
hit the restart/shut down routine... it would sometimes only do a log 
off, & then I would have to do a restart from the log on screen, well... 
it's back with this recent version of GRUB.

Any helpful help appreciated.

Henry


