Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBGYW-0001RQ-Tw
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 18:00:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBGYV-0001RC-1h
	for grub-devel@gnu.org; Tue, 24 Jun 2008 18:00:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBGYQ-0001Q9-BY
	for grub-devel@gnu.org; Tue, 24 Jun 2008 18:00:02 -0400
Received: from [199.232.76.173] (port=37839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBGYQ-0001Pz-75
	for grub-devel@gnu.org; Tue, 24 Jun 2008 17:59:58 -0400
Received: from mta31.charter.net ([216.33.127.82]:46380)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KBGYO-00029o-Tl
	for grub-devel@gnu.org; Tue, 24 Jun 2008 17:59:57 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080624215927.EIMP2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 17:59:27 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080624215927.ZBHQ3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 17:59:27 -0400
Message-ID: <48616E3E.5010508@isaac.cedarswampstudios.org>
Date: Tue, 24 Jun 2008 17:59:26 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>	<4860EE1F.7000207@isaac.cedarswampstudios.org>	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>	<48612762.1090808@isaac.cedarswampstudios.org>
	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
In-Reply-To: <ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Tue, 24 Jun 2008 22:00:03 -0000

Bean wrote:
>>> Also, you can try adding video=efifb to the command line, does it show
>>> kernel message ?
>> I'll try that soon, does it need any special customization of the kernel?
> 
> You can try the kernel I extract from Fedora's efidisk:
> 
> http://grub4dos.sourceforge.net/grub2/efi.rar
> 
> It's 2.6.25. But there is a small problem with this kernel, the screen
> would scramble after some kernel output. This is caused by the agp
> driver, not grub's fault.

Results:
Whatever linux kernel I pick, adding video=efifb to its commandline 
causes grub to output a couple extra lines in response to `linux`:
Video mode: 1280x800-32@59
Video framebuffer: 80000000

Even with video=efifb, the Ubuntu kernel works no better.  But that 
Fedora kernel you mentioned, does work:
- with video=efifb, the penguin and kernel messages flash onto the 
screen for a moment before the screen turns into gibberish.
- without, the screen just turns into different gibberish, which is 
still an improvement over the GRUB screen remaining there :-)

Of course, that Linux kernel doesn't bring me to anything *usable*... 
but it shows that we're loading Linux and it's probably possible to work 
in practice by compiling a new enough Linux with the right configs (and 
maybe patches)


>>>> - appleloader always tells me "Model : Core Duo/Solo" and nothing else
>>>> (no
>>>> matter whether I give it a parameter or not).  If I say "boot" nothing
>>>> happens, it just stays in GRUB prompt and I can enter more commands.
>>>>  (admittedly, I think I didn't *have* anything to boot in my CD drive,
>>>> USB
>>>> or MBR)
>>> The model is quite old, it's possible that it uses xom. Is there a
>>> /System/Library/CoreServices/xom.efi in the OSX partition ?
>> only one year old :)))
> 
> Interesting, according to refit, this should be an early 2006 model.
> Refit does work, doesn't it ?

refit doesn't tell *me* anything about the model when I'm in refit.  In 
case what your appleloader says was confusing you, I actually have a 
2.16 GHz Intel Core 2 Duo CPU (yes, 64-bit capable, I've just never used 
it in that way).  I'm still running refit 0.9 though since I never yet 
bothered to upgrade to 0.10 or 0.11, and since it works fine for me.

-Isaac


