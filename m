Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSFP0-0002pT-E5
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 15:16:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSFOx-0002nq-Cx
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:16:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSFOs-0002hc-PV
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:16:54 -0400
Received: from [199.232.76.173] (port=55262 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSFOs-0002hK-Jx
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:16:50 -0400
Received: from aybabtu.com ([69.60.117.155]:51568)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSFOs-0008Cu-8h
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:16:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSEJQ-0003Dx-Ru
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:07:10 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSFOQ-0003bP-EO
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:16:22 +0200
Date: Sat, 18 Jul 2009 21:16:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718191622.GL8867@thorin>
References: <20090716034703.29978.94862.stgit@ct.roinet.com>
	<20090716034715.29978.53910.stgit@ct.roinet.com>
	<d7ead6de0907180817m4f36e2c3oafb3f420f5c4f1b8@mail.gmail.com>
	<20090718182258.GD8867@thorin>
	<d7ead6de0907181134y7f5041ccgcde897995afe2ab8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907181134y7f5041ccgcde897995afe2ab8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH 2/2] RFT: Remove ABS macro from boot/i386/pc/boot.S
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
X-List-Received-Date: Sat, 18 Jul 2009 19:16:56 -0000

On Sat, Jul 18, 2009 at 08:34:41PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Haiku can be compiled and can use either gcc 4.x or gcc2.95. The main
> reason for them to keep gcc 2.95 possibility is the binary
> compatibility with BeOS. As François Revol explained me on IRC C++ ABI
> changed from gcc2 to gcc3 and as BeOS and Haiku heavily rely on C++
> it's impossible to launch BeOS apps under Haiku if it was compiled
> with gcc4.

Ok, but this doesn't seem to be related to GRUB, since we don't need to
link its utils with any proprietary code.  Can't they compile runtime
libraries intended for BeOS compatibility using gcc2 and use gcc4 for
GRUB (and, well, just about everything else)?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


