Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NOWtZ-0007St-HB
	for mharc-grub-devel@gnu.org; Sat, 26 Dec 2009 08:41:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NOWtX-0007Rd-Sy
	for grub-devel@gnu.org; Sat, 26 Dec 2009 08:41:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NOWtT-0007NU-5n
	for grub-devel@gnu.org; Sat, 26 Dec 2009 08:41:23 -0500
Received: from [199.232.76.173] (port=49025 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NOWtT-0007NM-0l
	for grub-devel@gnu.org; Sat, 26 Dec 2009 08:41:19 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:40566 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NOWtS-0006UG-N0
	for grub-devel@gnu.org; Sat, 26 Dec 2009 08:41:18 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NOWtR-0005fR-3t
	for grub-devel@gnu.org; Sat, 26 Dec 2009 14:41:17 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NOWtQ-0005QW-7w
	for grub-devel@gnu.org; Sat, 26 Dec 2009 14:41:16 +0100
Date: Sat, 26 Dec 2009 14:41:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091226134116.GC20730@thorin>
References: <20091226102027.GA12549@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091226102027.GA12549@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: user messages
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
X-List-Received-Date: Sat, 26 Dec 2009 13:41:24 -0000

On Sat, Dec 26, 2009 at 11:20:27AM +0100, Carles Pina i Estany wrote:
>    cmd_linux = grub_register_command ("linux", grub_cmd_linux,
> -				     0, "Load linux.");
> +				     0, "Load a Linux kernel.");

The construct "Linux kernel" is very ambigous because it's not clear if
it means "the kernel known as Linux" or "the kernel of Linux".  Some
people missinterpret it as "the kernel of Linux", leading to the
long-standing confusion you probably heard about (but I'll paste
a link anyway, for the sake of everyone else ;-)):

  http://www.gnu.org/gnu/linux-and-gnu.html

But I agree it should be capitalized.  Please make that "Load Linux.".

>    cmd_kernel = grub_register_command ("xnu_kernel", grub_cmd_xnu_kernel, 0,
> -				      "Load a xnu kernel.");
> +				      "Load a XNU kernel.");
>    cmd_kernel64 = grub_register_command ("xnu_kernel64", grub_cmd_xnu_kernel64,
> -					0, "Load a 64-bit xnu kernel.");
> +					0, "Load a 64-bit XNU kernel.");

For consistency, these could read "Load XNU.".  If that's too confusing,
maybe "Load XNU (kernel of Darwin)" or something like that.  Vladimir what
do you think?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


