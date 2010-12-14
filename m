Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PSdyq-00057N-F9
	for mharc-grub-devel@gnu.org; Tue, 14 Dec 2010 18:08:24 -0500
Received: from [140.186.70.92] (port=51148 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PSdyo-00056X-BH
	for grub-devel@gnu.org; Tue, 14 Dec 2010 18:08:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan@tystent.net>) id 1PSdym-0002LL-5E
	for grub-devel@gnu.org; Tue, 14 Dec 2010 18:08:22 -0500
Received: from mail03.websecurestores.com ([209.147.121.136]:3528)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan@tystent.net>) id 1PSdym-0002KH-0k
	for grub-devel@gnu.org; Tue, 14 Dec 2010 18:08:20 -0500
Received: from c-75-70-110-173.hsd1.co.comcast.net [75.70.110.173] by
	mail03.websecurestores.com with SMTP; 
	Tue, 14 Dec 2010 15:07:25 -0800
From: "Jordan" <jordan@tystent.net>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
References: <ie8i2h$rar$1@dough.gmane.org>
Date: Tue, 14 Dec 2010 16:06:27 -0700
Message-ID: <000901cb9be3$89b36cf0$9902a8c0@tystent3>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Office Outlook 11
In-Reply-To: <ie8i2h$rar$1@dough.gmane.org>
Thread-Index: AcubyZ8Wok/X1c8DS3qzcW46H8THjAAGVecg
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3664
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Subject: RE: LPT
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Dec 2010 23:08:23 -0000

Kirill,

Creating a new module is the easy part.  As a newbie myself, recently I
found this blog helpful: http://blog.fpmurphy.com/2010/06/grub2-modules.html
.

As far as writing C or assembly code to talk to the LPT port, there are
plenty of articles out there (like this one:
http://logix4u.net/Legacy_Ports/Parallel_Port/A_tutorial_on_Parallel_port_In
terfacing.html ) that show what I/O addresses are generally used for what.

Jordan Strub

-----Original Message-----
From: grub-devel-bounces+jordan=tystent.net@gnu.org
[mailto:grub-devel-bounces+jordan=tystent.net@gnu.org] On Behalf Of Kirill
Kuprijanov
Sent: Tuesday, December 14, 2010 12:55 PM
To: grub-devel@gnu.org
Subject: LPT

Hello,

I have a motherboard with LCD indicator attached to it's LPT port. I would
like to make grub show 
some early splash screen on it. All the things regarding protocol and pin
assignments are ok, as I 
already have a programm to show stuff on LCD from OS (Debian). So the
question is "how to make a 
grub module that is capable of setting levels on LPT pins?" and a second one
is "how to make use of 
it during bootup procedure?

Thanks in advance,
Kirill


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



