Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcKTR-0000f6-U8
	for mharc-grub-devel@gnu.org; Mon, 01 Oct 2007 08:34:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IcKTQ-0000eH-P9
	for grub-devel@gnu.org; Mon, 01 Oct 2007 08:34:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IcKTP-0000bc-5v
	for grub-devel@gnu.org; Mon, 01 Oct 2007 08:34:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IcKTO-0000bK-Uw
	for grub-devel@gnu.org; Mon, 01 Oct 2007 08:34:06 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IcKTO-0003HL-JE
	for grub-devel@gnu.org; Mon, 01 Oct 2007 08:34:06 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IcKTN-0002oC-3I
	for grub-devel@gnu.org; Mon, 01 Oct 2007 14:34:05 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IcKT3-0005RU-Le
	for grub-devel@gnu.org; Mon, 01 Oct 2007 14:33:45 +0200
Date: Mon, 1 Oct 2007 14:33:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071001123345.GB20428@thorin>
References: <8a2a06bb0710010357u142f6ba4gb053afde829f0f39@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a2a06bb0710010357u142f6ba4gb053afde829f0f39@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: [PATCH] Fixed ieee1275 console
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
X-List-Received-Date: Mon, 01 Oct 2007 12:34:09 -0000

On Mon, Oct 01, 2007 at 12:57:35PM +0200, Marcin Kurek wrote:
> Hell[o]
> 
> Finaly I found a few free minutes to look at ofconsole as it never
> correctly work for me. There was 3 problems on my Pegasos:
> 
> 1) Backspace key not works with USB keyboard.
> 2) menu looks ugly like hell as it contains some random characters in
> place of borders.
> 3) Console works wrong (the cursor position was wrong after some
> commands eg. ls and it displays only a black hole when grub prints
> more than one screen of text)

Now that I look at it, it seems you attached 3 patches but they're not
addressed at each of the problems you describe.  Could you split up the
console patch in 3 for each of the problems, and start a separate thread
for the others?

Also, please include ChangeLog entries with your patches.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


