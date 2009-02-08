Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWDyJ-0000AC-Kh
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 13:01:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWDyH-00009a-Jp
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:01:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWDyG-00008v-1k
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:01:33 -0500
Received: from [199.232.76.173] (port=33264 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWDyF-00008p-Oy
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:01:31 -0500
Received: from aybabtu.com ([69.60.117.155]:35048)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LWDyF-0008VU-8k
	for grub-devel@gnu.org; Sun, 08 Feb 2009 13:01:31 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LWDsx-0005QV-Ot
	for grub-devel@gnu.org; Sun, 08 Feb 2009 18:56:04 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LWDxk-0005mY-2N
	for grub-devel@gnu.org; Sun, 08 Feb 2009 19:01:00 +0100
Date: Sun, 8 Feb 2009 19:00:59 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090208180059.GA22127@thorin>
References: <4988B758.5060408@gmail.com> <1233698760.17258.5.camel@dv>
	<49894A2C.7040509@gmail.com> <20090207223437.GP6343@thorin>
	<acc911d90902080902p572ed0d5vfd416a99cc3a9141@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <acc911d90902080902p572ed0d5vfd416a99cc3a9141@mail.gmail.com>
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
X-List-Received-Date: Sun, 08 Feb 2009 18:01:34 -0000

On Sun, Feb 08, 2009 at 06:02:27PM +0100, step21 wrote:
> I made an *.efi with a few modules (for convenience and cause the minimal
> build somehow didn't want to load anything, but that could have been me)
> Then I loaded at_keyboard with "insmod at_keyboard" that worked. Then when I
> do "terminal_input at_keyboard" it doesn't give me a new prompt and seems to
> "hang".
> How to further debug this?

Before insmod:

  set debug=at_keyboard

and check the output (of both commands)

> What is expected behaviour?

Expected behaviour is that your prompt doesn't hang like you described,
but lets you continue typing instead.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


