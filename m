Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KyVeL-0001WB-JF
	for mharc-grub-devel@gnu.org; Fri, 07 Nov 2008 13:01:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KyVeI-0001VU-VX
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:01:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KyVeG-0001Uv-Uc
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:01:34 -0500
Received: from [199.232.76.173] (port=45173 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KyVeG-0001Us-PM
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:01:32 -0500
Received: from fed1rmmtao107.cox.net ([68.230.241.39]:56362)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1KyVeG-0002s5-AQ
	for grub-devel@gnu.org; Fri, 07 Nov 2008 13:01:32 -0500
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao107.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20081107180131.HFHN29505.fed1rmmtao107.cox.net@fed1rmimpo03.cox.net>
	for <grub-devel@gnu.org>; Fri, 7 Nov 2008 13:01:31 -0500
Received: from mail.phx1.kidfixit.com ([70.190.5.138])
	by fed1rmimpo03.cox.net with bizsmtp
	id cJ1W1a00P2ygX9y04J1WGi; Fri, 07 Nov 2008 13:01:31 -0500
X-Authority-Analysis: v=1.0 c=1 a=BQr3jVhZtDXCl4pcItAA:9
	a=i-kqo8ZNc0EjBLbGg-vJTjJMW7wA:4 a=BI31Azdvs5oA:10
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 772EE80704BA
	for <grub-devel@gnu.org>; Fri,  7 Nov 2008 18:01:30 +0000 (UTC)
Message-ID: <cone.1226080890.188194.4079.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: grub-devel@gnu.org
Date: Fri, 07 Nov 2008 11:01:30 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: perceived bug: no serial/vga simuldisplay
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
X-List-Received-Date: Fri, 07 Nov 2008 18:01:35 -0000


When migrating my Grub1 pxegrub setup to grub2 for testing, some of the new 
quirks in the serial system have bothered me...

Unlike Grub Legacy, where I can specifiy 
the serial console, and have the menu simul-displayed on both vga and serial 
(if port actually exists); Grub2 can't simul-display.

As a workaround, I have it display a timeout on vga and display 
the menu on serial if no vga input was received. Serial access is 
more important in my environment, hence why it has primacy.

 This stinks for the occasional vga user whose machine doesn't even 
have a serial port (tested on Laptop hardware and with Xen HVM). Grub2 is 
just unrecoverrably hung on a phantom port and the box must be 
physically rebooted (the default choice from the now-invisible menu does NOT 
auto-boot!).

Grub Legacy:
serial --unit=0 --speed=9600 --word=8 --parity=no --stop=1
terminal --timeout=10 serial console

Grub2: 
terminal console
#you have to light the console first before going to serial!

echo -n "Press ESC to bypass serial console and enter the menu via VGA console... "
if sleep --verbose --interruptible 3 ; then
  set grubconsole=serial
# serial --unit=0 --speed=9600 --word=8 --parity=no --stop=1
  serial
#I assume that this parameter autodetection is what this thread was actually about...
  terminal serial
else                                                                                                                                                 
  set grubconsole=vga                                                                                                                                  
fi


Best regards to the Grub2 crew,
Joey




