Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ld7bG-0005m8-MZ
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2009 13:38:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ld7bE-0005jX-Tu
	for grub-devel@gnu.org; Fri, 27 Feb 2009 13:38:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ld7bD-0005hh-TB
	for grub-devel@gnu.org; Fri, 27 Feb 2009 13:38:16 -0500
Received: from [199.232.76.173] (port=39902 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ld7bD-0005hJ-Jw
	for grub-devel@gnu.org; Fri, 27 Feb 2009 13:38:15 -0500
Received: from c60.cesmail.net ([216.154.195.49]:8542)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Ld7bD-0002xf-7j
	for grub-devel@gnu.org; Fri, 27 Feb 2009 13:38:15 -0500
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 27 Feb 2009 13:38:13 -0500
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id DB90034C6A
	for <grub-devel@gnu.org>; Fri, 27 Feb 2009 13:37:17 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <b741c2440902270928w6e0f5b12n4fc94b313dacc397@mail.gmail.com>
References: <b741c2440902270928w6e0f5b12n4fc94b313dacc397@mail.gmail.com>
Content-Type: text/plain
Date: Fri, 27 Feb 2009 13:38:12 -0500
Message-Id: <1235759892.24836.17.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.4 (2.24.4-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: How to getting normal mode?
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
X-List-Received-Date: Fri, 27 Feb 2009 18:38:17 -0000

On Sat, 2009-02-28 at 01:28 +0800, liu Aleaxander wrote:
> Hi, all.
> 
> I'm reading the grub source code. and found  i got no idea how the
> grub getting into the normal mode.
> 
> in file kern/main.c
> /* Load the normal mode module.  */
>   grub_load_normal_mode ();
>   
>   /* Enter the rescue mode.  */
>   grub_enter_rescue_mode ();
> 
> I think the grub_load_normal_mode() function just will load the
> normal.mod if find. but i have no idea how to execute it even though
> the function's comment said execute the normal mode if possible.

When a module is loaded, a function declared with GRUB_MOD_INIT will be
executed.  In case of normal.mod, the init function can be found in
normal/main.c.  That would register the "normal" command.  It would not
enter the normal mode by itself.

> As i excepted, the above function will not lead the grub getting into
> normal mode, so it execute the next function grub_enter_rescue_mode.
> Yeah, i have no doubt it wouldn't go there.
>
> Then, we are in rescue mode. and in the function's entry, it also will
> try to getting into normal mode by invoke the function
> attemp_normal_mode. 

Yes, if the "normal" command is registered, it would be executed.  That
would activate the normal mode.

> while this function is simple too.  it just found the normal mode from
> the rescue command list, if found, execute it's cmd function. Yeah,
> that's clear, but the things are, there are no such normal cmd in the
> rescue command list, then how can the grub get into the normal mode?

It means that loading normal.mod failed, so the "normal" command wasn't
registered.  You can try loading the "normal" module manually by running
"insmod normal".  Then you can run "normal" manually.  The list of the
registered commands in the rescue mode can be viewed by running "help".

I suggest that you run "set" and look at the "prefix" variable.  It
should point to the directory where the modules are located.  "ls" will
show the filesystems as seen by GRUB, so you can check if the modules
are indeed there and you have the necessary filesystem drivers.

-- 
Regards,
Pavel Roskin


