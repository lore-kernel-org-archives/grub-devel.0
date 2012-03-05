Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S4ZO7-0000Th-4X
	for mharc-grub-devel@gnu.org; Mon, 05 Mar 2012 09:59:47 -0500
Received: from eggs.gnu.org ([208.118.235.92]:59077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4ZNr-0000Sl-Ki
	for grub-devel@gnu.org; Mon, 05 Mar 2012 09:59:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4ZNl-0005PF-9r
	for grub-devel@gnu.org; Mon, 05 Mar 2012 09:59:31 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:54337)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1S4ZNl-0005Ox-5c
	for grub-devel@gnu.org; Mon, 05 Mar 2012 09:59:25 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 84BA710C8; Mon,  5 Mar 2012 09:59:23 -0500 (EST)
Date: Mon, 5 Mar 2012 09:59:23 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: hey all
Message-ID: <20120305145923.GC14853@caffeine.csclub.uwaterloo.ca>
References: <20120304141652.3ca9870b@f1r31c3r.f1r3b0x.f1r3w0rk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120304141652.3ca9870b@f1r31c3r.f1r3b0x.f1r3w0rk>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 05 Mar 2012 14:59:46 -0000

On Sun, Mar 04, 2012 at 02:16:52PM +0000, Chris C wrote:
> I is new here and thought it would be a good idea to contribute to the
> project seen as i been using grub for so long.
> 
> Not sure what the current status or idea is for setting the install
> environment, eg qemu, multiboot, pc etc. There is lots of junk info
> floating around the net concerning Bios GPT partitions. Some say the
> bios ef02 partition needs be setup at sector 1 or it wont work, some
> soy there should be a space around this partition. Others say that
> gparted blats the gpt table so it wont work with bios gpt boot. 

Given GPT goes from sector 1 to 33, clearly that's wrong.  No partition
could start before sector 34 typically.

I have not personally had any restrictions on where the ef02 partition
is placed.

> I have tested it on a 2tb drive in every way shape or form and as long
> as the partition is made and set to ef02 grub works on it. 

That is my experience too.

> Major problem for grub >=V1.99 is setting the platform its to be
> installed on. I dont think it can be done automatically. I set it as a
> parameter, moded the grub2-install script and made it so i add
> grub2-install --platform=pcgpt --no-floppy /dev/xxx
> 
> Not sure if thats the best way to do it. Unfortunately i only did it
> for my platform so its the only option it works for, i was just
> testing it really.
> 
> I see that grub2.0beta has the platform specified under the
> transform="s,grub,grub2," 
> so that sends my idea out the window lol. 
> 
> There is no user output telling the user in anyway that there
> installing in i386-qemu platform etc.
> 
> I find most aspect generally very stable indeed. Some very good work on
> this version of grub. Good job

-- 
Len Sorensen

