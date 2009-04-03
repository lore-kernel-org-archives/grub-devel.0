Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LppOe-00021h-CP
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 15:49:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LppOa-00020p-In
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:49:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LppOW-0001w6-Sw
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:49:44 -0400
Received: from [199.232.76.173] (port=35039 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LppOW-0001vm-M3
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:49:40 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:25927)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LppOV-0006V9-TH
	for grub-devel@gnu.org; Fri, 03 Apr 2009 15:49:40 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1044041tia.10
	for <grub-devel@gnu.org>; Fri, 03 Apr 2009 12:49:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=0grgV+BuyUImQQUz6dGejEzygX/GsddE2IFnSCLbqZg=;
	b=AUTOApxQkyT1mjDeUmPRSyWOs1UCxh4pHZrBUQfYNmYnXf0v3lrKpHuCgazyR8oDU2
	C+iYdzTQgY0HIWx6iA/UbwI1qXF1nRK3lfUNKNbvPDcgeQiGgAUfvdj7LLdbj3DhnNWf
	2Odhx6/ooMq59yca4zS6OwnJDI0E4ucXtCYIM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=GOSG12nf3pbYdkM5ZgUWbCHI8uCAdY4Zs0aZ8Z/ajMC21rwsvTm7OjEwyNPq5ejnsd
	endTpQm/1EFrgga2a/YPIiTWfNj8sZ90crT3NaKLWm2S6AsbPmOZGiHZHVCYG6aYZl4c
	bQXJ2nKHC+ATvYav+NgE85rAqYh+m9kguvV3k=
MIME-Version: 1.0
Received: by 10.110.84.7 with SMTP id h7mr2174590tib.59.1238788176646; Fri, 03 
	Apr 2009 12:49:36 -0700 (PDT)
In-Reply-To: <200904040340.33570.okuji@enbug.org>
References: <ca0f59980903301041w3348c1bfw28403535258a4116@mail.gmail.com>
	<200904040340.33570.okuji@enbug.org>
Date: Sat, 4 Apr 2009 03:49:36 +0800
Message-ID: <ca0f59980904031249u15d82fc5mbe8b7e39d5d48cbf@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of normal mode (version 2)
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
X-List-Received-Date: Fri, 03 Apr 2009 19:49:45 -0000

On Sat, Apr 4, 2009 at 2:40 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Tuesday 31 March 2009 02:41:14 Bean wrote:
>> Hi,
>>
>> This new patch make some changes based on the discussion of previous patch.
>>
>> 1, Move script engine to script/sh (sh.mod)
>> 2, Move generic menu code to menu (menu.mod)
>> 3, Move text menu viewer to menu/text (textmenu.mod)
>> 4, Move misc function to lib (misc.mod)
>> 5, Move setjmp to lib (setjmp.mod)
>
> I don't agree on the last two. Also, I don't like that you have just removed
> the rescue command.

Hi,

The reason for a separate misc.mod is that it contains pure function
and has no side effect, so other modules can use them freely. In the
other hand, normal.mod does a lot of tasks in the init function, it's
not a good place for common function. Besides, there are already
helper function in the lib directory, like crc and hexdump, it's not
piratical to put each one in a new module, we might just merge them
into one helper module.

The problem with setjmp is that it's platform dependent, so if we keep
it in normal.mod, we must define it in very platform rmk file. But now
setjmp is not used in normal.mod anymore, we could move it out, and
thus make normal.mod platform independent.

>> Now normal.mod only contains the reader code. To configure script
>> engine and viewer, you should add these lines at the beginning of
>> grub.cfg:
>>
>> insmod sh
>> handler parser sh
>> insmod textmenu
>
> I prefer a more sophisticated approach (note: I hate manual loading).
>
> For example, we can allow a config file to have a shebang, like "#!sh". If not
> specified, GRUB can assume that "sh" is used, and load it automatically. This
> kind of technique could even allow for using different languages in one
> setup.
>
> For textmenu, I think it makes sense to have a command "textmenu". Just
> like "boot", GRUB can execute "textmenu" implicitly if a config file defines
> any menu entry but does not execute any menu command. This way, textmenu is
> automatically loaded.

I'm thinking about using environment variable to set handler, for
example, we could set it like this:

set parser=sh
set menu=textmenu
set terminal_output=gfxterm

We could use variable hooks to load the modules on demand.

For textmenu, we could add some test in normal.mod. After the main
config file is parsed, if it still doesn't contain a menu viewer, we
load textmenu automatically.

-- 
Bean


