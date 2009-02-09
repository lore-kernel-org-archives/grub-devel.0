Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWWsm-0003r1-Ex
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 09:13:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWWsk-0003qO-M2
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:13:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWWsj-0003pd-5f
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:13:06 -0500
Received: from [199.232.76.173] (port=36053 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWWsi-0003pa-UW
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:13:04 -0500
Received: from aybabtu.com ([69.60.117.155]:55888)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LWWsi-0000ny-KZ
	for grub-devel@gnu.org; Mon, 09 Feb 2009 09:13:04 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LWWnM-0001Tv-GD
	for grub-devel@gnu.org; Mon, 09 Feb 2009 15:07:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LWWsE-0001EI-7Y
	for grub-devel@gnu.org; Mon, 09 Feb 2009 15:12:34 +0100
Date: Mon, 9 Feb 2009 15:12:34 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090209141234.GE4394@thorin>
References: <48f46e890902090424sc91d00eycceea4244d27a3b7@mail.gmail.com>
	<acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <acc911d90902090438l4b7d5822s6ea051c4d81da131@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub.efi x86_64 on Apple 64bit efi models - status of testing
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
X-List-Received-Date: Mon, 09 Feb 2009 14:13:07 -0000

On Mon, Feb 09, 2009 at 01:38:49PM +0100, step21 wrote:
> Keyboard and usb in general is already an issue. For example the
> keyboard in the air, and probably in all macs is connected through
> usb, which so far seems to mean it for example does not work with a
> new module calle "at_keyboard" which should support keymaps and other
> nice stuff in the future.

Note at_keyboard is for PC/AT keyboards.  But what you said applies to
usb_keyboard too.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


