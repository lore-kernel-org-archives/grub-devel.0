Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJK6V-0004RN-B7
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 23:24:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJK6T-0004RD-Le
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:24:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJK6S-0004Qg-Pw
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:24:25 -0400
Received: from [199.232.76.173] (port=37292 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJK6S-0004Qc-Mr
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:24:24 -0400
Received: from ag-out-0708.google.com ([72.14.246.245]:53289)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJK6S-0004f4-Ci
	for grub-devel@gnu.org; Wed, 16 Jul 2008 23:24:24 -0400
Received: by ag-out-0708.google.com with SMTP id 31so4651348agc.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 20:24:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=7MTZVpBaMfEM0uKgcG6R4MUu5D0f4z7cYTT+UwKMdAk=;
	b=JL+GSF2Z/HCRpmBS+spcyFjVMWjlAEUY4gJSuhgt4Sk5Knsq0VeyqeXvMvu0IIt9C+
	9e24CErwqLcizJUWbeOAP1825JyFY29i5q+bF3TwPD2Xr9lTAtc6aSMebQHWDoQXjnx6
	ojxX9vPQ4G8LMuQydSrVm+Jw0fdgsAreWpKuI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=UcyRM6N+Z4YfMyGetWeXBt0CZmV5SEj4N4W9AL9rIEymmWKHLEpus5O6z9+zgYq8Rq
	NYRF5sOHWM6V9fUV05hYThkjQ3pJOjhhNrN3ujO+914nVp1mlOAdN7ld/qXGSOmfx0w8
	C8+9qgp9nnNCRxsgiQst6TyF13aQWmfncltBY=
Received: by 10.110.57.6 with SMTP id f6mr686003tia.35.1216265063069;
	Wed, 16 Jul 2008 20:24:23 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 16 Jul 2008 20:24:23 -0700 (PDT)
Message-ID: <ca0f59980807162024l78d19d75r10732e049db34a30@mail.gmail.com>
Date: Thu, 17 Jul 2008 11:24:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807061729s1c0c0ea4se8558e1cac7f8ed6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807061729s1c0c0ea4se8558e1cac7f8ed6@mail.gmail.com>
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
X-List-Received-Date: Thu, 17 Jul 2008 03:24:25 -0000

On Mon, Jul 7, 2008 at 8:29 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> First of all, we can still keep rescue and normal command. But instead
> of depending on normal.mod, normal command depends on module arg,
> which is an option parser. Also, these two type of commands are of the
> same command set. In fact, module arg is implemented as a pre parser,
> which goes through the list of arguments and extract the options. In
> the case of rescue command, the pre parser field is null, which means
> it wants to parse options itself.
>
> Then, I think of a new structure to represent all configurable
> handlers of grub. Different types of handler have different fields,
> but they all share a command header:
>
> struct grub_handler
> {
>  .next,
>  .name,
>  .init,
>  .fini
> };
>
> Same type of handlers are linked together. We first define an enum to
> list all types. For example:
>
> enum {
>  GRUB_HANDLER_INPUT,
>  GRUB_HANDLER_OUTPUT,
>  GRUB_HANDLER_CONSOLE,
>  GRUB_HANDLER_MENU,
>  GRUB_HANDLER_SCRIPT,
>  GRUB_HANDLER_NUM
> };
>
> Then, we define an array to point to the head of handler linked list:
> grub_handler[GRUB_HANDLER_NUM];
>
> Head is the default selection. When we insert a new handler module, it
> would automatically become the new default, although we can switch
> back to old handler using a command.
>
> Here are more details about different handlers:
>
> input:
> This is the input component of terminal:
>
> struct grub_handler_input
> {
>  .next,
>  .name,
>  .init,
>  .fini,
>  .checkkey,
>  .getkey
>  .flags,
> };
>
> output:
> This is the output component of terminal:
>
> struct grub_handler_output
> {
>  .next,
>  .name,
>  .init,
>  .fini,
>  .putchar,
>  .getcharwidth,
>  .getxy,
>  .gotoxy,
>  .cls,
>  .setcolorstate,
>  .setcursor,
>  .flags,
> };
>
> console interface:
> It represent the grub console, users type commands and execute them
> line by line.
>
> struct grub_handler_console
> {
>  .next,
>  .name,
>  .init,
>  .fini,
>  .run
> };
>
> menu interface:
> It represent the menu, users select a menu item and execute it.
>
> struct grub_handler_menu
> {
>  .next,
>  .name,
>  .init,
>  .fini,
>  .run
> };
>
> script engine:
> It's responsible for parsing config file to get the menu list, and
> execution of commands.
>
> struct grub_handler_script
> {
>  .next,
>  .name,
>  .init,
>  .fini,
>  .readconfig
>  .getmenu
>  .execute
> };
>
> The handlers are independent of each other. When they need something,
> they called specific function of the default handler. For example, to
> read a key from the console, we can use
> grub_handler[GRUB_HANDLER_INPUT]->getkey. Also, to get the list of
> items to be displayed on screen, the menu handler can call
> grub_handler[GRUB_HANDLER_SCRIPT]->getmenu.

Any comment for this idea ?

-- 
Bean


