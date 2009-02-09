Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWWlZ-0008FS-E2
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 09:05:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWWlW-0008DI-Gg
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:05:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWWlT-0008AQ-SR
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:05:38 -0500
Received: from [199.232.76.173] (port=38888 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWWlT-0008AN-NC
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:05:35 -0500
Received: from aybabtu.com ([69.60.117.155]:40013)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LWWlT-0008I9-9k
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:05:35 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LWWg2-0001TC-Mb
	for grub-devel@gnu.org; Mon, 09 Feb 2009 14:59:59 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LWWku-00019b-9b
	for grub-devel@gnu.org; Mon, 09 Feb 2009 15:05:00 +0100
Date: Mon, 9 Feb 2009 15:05:00 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090209140500.GA4394@thorin>
References: <4988B758.5060408@gmail.com> <1233698760.17258.5.camel@dv>
	<49894A2C.7040509@gmail.com> <20090207223437.GP6343@thorin>
	<acc911d90902080902p572ed0d5vfd416a99cc3a9141@mail.gmail.com>
	<20090208180059.GA22127@thorin>
	<acc911d90902081052k5ebd28d5wa2c334f27bff96cb@mail.gmail.com>
	<20090208195556.GA3579@thorin>
	<acc911d90902081746y3473176do598cf0b8fef42677@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <acc911d90902081746y3473176do598cf0b8fef42677@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Bugfix] Hang on new mac laptops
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
X-List-Received-Date: Mon, 09 Feb 2009 14:05:39 -0000

On Mon, Feb 09, 2009 at 02:46:01AM +0100, step21 wrote:
> Ok, confirmed that keyboard is attached with usb. lsusb wans't very helpful
> cause apart from wireless and bluetooth it only mentioned "apple devices"
> and "linux foundation devices" however os x has a similiar command line tool
> ioreg which with -p IOUSB can be restricted to usb. Output
> http://pastebin.com/m4d3e9c83
> I then updated to the usb patch with rev 1985, and compiled etc. debug still
> seemed to do nothing and as previously terminal_input at_keyboard forces to
> manually swithc the machine off.

Use the following:

  insmod uhci ; insmod usb_keyboard ; terminal_input usb_keyboard

It is important to use semicolons, since after "insmod uhci" your keyboard
will stop working (and hopefully be restored with "terminal_input usb_keyboard")

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


