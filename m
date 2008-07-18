Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJhsF-0000yD-9Z
	for mharc-grub-devel@gnu.org; Fri, 18 Jul 2008 00:47:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJhsD-0000y1-Be
	for grub-devel@gnu.org; Fri, 18 Jul 2008 00:47:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJhsB-0000xp-13
	for grub-devel@gnu.org; Fri, 18 Jul 2008 00:47:16 -0400
Received: from [199.232.76.173] (port=56456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJhsA-0000xm-PF
	for grub-devel@gnu.org; Fri, 18 Jul 2008 00:47:14 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:40242)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJhsA-0001fT-3C
	for grub-devel@gnu.org; Fri, 18 Jul 2008 00:47:14 -0400
Received: by ti-out-0910.google.com with SMTP id u5so155359tia.10
	for <grub-devel@gnu.org>; Thu, 17 Jul 2008 21:47:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=xNNPPiRaS0ph0Nq9ut0C6Umiuw/1Ln2bCCJUJ0FEXBs=;
	b=DvkUjw6tyAPKegp7lZVGQx57KS5xxfu/uZHyU8780XoqYJlaKG9DcOmuVChGtItj0S
	KXAfULLpL/swGJAG2o5nbyG5PiMq+A1d1A3CPbb6NPX/1bo0lFpsG/pgoqr1g7P0b/oV
	wMdegOyiKlTWMYCbui9JYqDNS/c3gdPKBzIsM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=sVheaAxe3DyrupHZqlxJhdYKFYOHZu7VKio02dAHc6Ei8qWrwq/mZPfmxIDIZM9Hc2
	4c4ZeY8EIusmgvHxGt88A26nO3VZ2rowfasumBSeZ7Rv9vfKBESnb5GiMbc1fYxvTw8d
	keSN1f5LoG9OWA2SFdKOPhgcEkMB9WhYW/IJI=
Received: by 10.110.105.10 with SMTP id d10mr2133452tic.52.1216356430604;
	Thu, 17 Jul 2008 21:47:10 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 17 Jul 2008 21:47:10 -0700 (PDT)
Message-ID: <ca0f59980807172147j277d0d10k2b6c553afb00cfee@mail.gmail.com>
Date: Fri, 18 Jul 2008 12:47:10 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1216321109.2285.1.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807061729s1c0c0ea4se8558e1cac7f8ed6@mail.gmail.com>
	<ca0f59980807162024l78d19d75r10732e049db34a30@mail.gmail.com>
	<1216321109.2285.1.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Idea: elimination of the normal mode (revised version)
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
X-List-Received-Date: Fri, 18 Jul 2008 04:47:17 -0000

On Fri, Jul 18, 2008 at 2:58 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2008-07-17 at 11:24 +0800, Bean wrote:
>
>> Any comment for this idea ?
>
> Maybe you could describe was it will give us and what the drawbacks may
> be?  It's hard to comment on the implementation ideas without seeing the
> bigger picture.

Hi,

In the previous thread "Idea: elimination of the normal mode", I have
listed some of the reasons. Here are the advantages of this scheme:

1. One command set

One of the annoying thing of current implementation is that it has two
command set, rescue command and normal command. Some command that can
be called in both rescue mode and normal mode have two modules, like
linux.mod and _linux.mod. What's more, normal mode command depend on
normal.mod, so if we want to include search.mod in grub-mkimage,
normal.mod will be included as well, which make the image quite big.

But if we take a look at the two command sets, one major different is
that rescue command pass argument directly to command, while normal
mode command parse it first to get options, then pass it and the rest
of argument to the command.

Therefore, normal command is essentially rescue command plus argument
parser, we can unify them into one command set. Also, normal command
would only depend on argument parser, which is a lot smaller than
normal.mod.

2. Separation of script engine and interface

Another thing about normal.mod is that it bundles script engine and
interface handler together, which makes it more difficult to extend
its function. We can split the two components:

Script engine is responsible for parsing config file, getting menu
list, and execution of commands, etc.

Interface is responsible for drawing the menu, handling user input, etc.

These two component are independent. For example, when interface
module want to know the menu list to draw on screen, it asks script
engine for it, instead of calling a fixed function.

Rescue mode and normal mode uses different script engine and interface.

Rescue mode:

The script engine is a basic line based scanner, which splits the
command line using space.

The interface is the rescue shell, which accept user input, then calls
the script engine to execute it.

Normal mode:

The script engine is a bash-like parser, it can return menu list as well.

The console interface is a little advanced than the rescue shell, it
has auto completion and history.

The menu interface is the normal menu, it calls script engine to get
the menu list, and uses it to execute commands when user select a menu
item.

Other possible interface:

simple menu:

Some terminal doesn't support arbitrary cursor position, so we could
implement a simple menu interface where the available items are
displayed line by line, with a number indicator. User can choose them
using the indicator.

graphic menu:

It's difficult to merge graphic menu with text menu, as graphic mode
provide more features. Graphic menu can use a style config file to
control the drawing of windows, while in text menu, there is really
not much option available, so we just hard-coded the drawing in the
module.

3. Highly configurable

After we seperate the above function from normal.mod, we have a highly
configurable system. We can select the component we wanted in
grub-mkimage. What's more, as there is a basic line based scanner, we
can use it to setup the initial environment, like locating root using
uuid, setup parameter for serial console, and so on. This feature
looks like the preset menu in grub legacy.

It also works well in embedded environment. For example, if we want to
use grub2 to boot directly, there is no need to include the interface
components. Also, if we have included advanced console in core.img,
there is no need for basic console.

-- 
Bean


