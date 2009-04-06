Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LqsPn-0003HR-RN
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 13:15:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LqsPm-0003Gr-Dz
	for grub-devel@gnu.org; Mon, 06 Apr 2009 13:15:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqsPh-0003Ez-QI
	for grub-devel@gnu.org; Mon, 06 Apr 2009 13:15:18 -0400
Received: from [199.232.76.173] (port=44519 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqsPh-0003El-Fz
	for grub-devel@gnu.org; Mon, 06 Apr 2009 13:15:13 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:9104)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LqsPg-0002K7-VH
	for grub-devel@gnu.org; Mon, 06 Apr 2009 13:15:13 -0400
Received: by ti-out-0910.google.com with SMTP id y8so1860048tia.10
	for <grub-devel@gnu.org>; Mon, 06 Apr 2009 10:15:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7o1jgt6wgdu5mX6WWUW3dR3rED8vGcDyOyl/8CnuLrQ=;
	b=Yjr2D84hfS001yLhFyMMNf7pHmxLFHW60rmu7lj5XHB5ea6Ejpy/mRJ3PhtaCADnkt
	hvJWcvLi1vMnP8QB17evurh1cbaFXfb6h79Bbnz3oPp6W2lHBNUhDvWYmEB/1I2KRjHx
	hioWct0OQPab4dD7ZnTKc+WaVVm3u1wg9I1Ag=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=T40NunZ+C8xbINJwKJVUuOyISJgSYanVLHfUtGMS1dppWPp7qDhrRhXVmshyK1727k
	dJeqwHUMjFPtdsmHHhHFSA8aPn3v2QlkGfpOJ9j6Bsh6To8EH8DfIce+/5S3zpjzdPLJ
	aJiFnSxI+PkUmDXS57PfMh/+eija1pKvwstzI=
MIME-Version: 1.0
Received: by 10.110.84.7 with SMTP id h7mr6724809tib.59.1239038111183; Mon, 06 
	Apr 2009 10:15:11 -0700 (PDT)
In-Reply-To: <200904060255.46816.okuji@enbug.org>
References: <200904060255.46816.okuji@enbug.org>
Date: Tue, 7 Apr 2009 01:15:11 +0800
Message-ID: <ca0f59980904061015p3230d610qe1dc7dbc50936193@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: on splitting modules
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
X-List-Received-Date: Mon, 06 Apr 2009 17:15:18 -0000

On Mon, Apr 6, 2009 at 1:55 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> Hello,
>
> I have written an article on the wiki right now:
>
> http://grub.enbug.org/OnSplittingModules
>
> This article is based on our discussion on the IRC. I think the disagreement
> between Bean and me derived from that I didn't know his ultimate goal, and
> actually I investigated the same idea as him a long time ago.
>
> Now, I am very excited with his work, and I hope he will succeed.

Hi,

Right, my goal is to provide smooth transition from rescue mode to
normal mode, you can fine tune the process using modules.

1, Command
Now commands are unified, no distinction between rescue and normal
mode. Commands has a priority value. For example, we can have two ls
commands, one in kernel, the other in ls.mod. After normal.mod starts,
command.lst is loaded so that it will choose the highest priority
command automatically.

Basic command don't use extra feature, their support is in the kernel.
Extended command need to parse argument, for example, to translate
--file to grub_arg_list structure. Extended command depends on
extcmd.mod.
Occasionally, command needs to use extra function. They can depend on
misc.mod. misc.mod can be viewed as an extension to kern/misc.c, which
provides common used function not suitable to be placed in kernel.

2. Reader
Kernel contains rescue reader. After switching to normal reader, we
has command history and auto completion.

3. Parser
Kernel contains rescue parser. After switching to sh parser, we can
parse sh-like scripts.

4. Menu viewer
Kernel don't have menu viewer. After loading a menu viewer, we can
display menu items.

5. normal.mod
normal.mod runs the following process to switch to normal mode:

loads dynamic commands from commands.lst
loads auto fs modules from fs.lst
register handler commands from handler.lst
switch to normal reader
execute parser.sh to start sh parser
execute menu_viewer.text to start text menu viewer
parse grub.cfg

-- 
Bean


