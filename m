Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LYcpN-0005Sa-2I
	for mharc-grub-devel@gnu.org; Sun, 15 Feb 2009 03:58:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LYcpL-0005SM-UC
	for grub-devel@gnu.org; Sun, 15 Feb 2009 03:58:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LYcpH-0005RQ-7N
	for grub-devel@gnu.org; Sun, 15 Feb 2009 03:58:14 -0500
Received: from [199.232.76.173] (port=32979 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LYcpH-0005RI-4A
	for grub-devel@gnu.org; Sun, 15 Feb 2009 03:58:11 -0500
Received: from mail-gx0-f167.google.com ([209.85.217.167]:34827)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LYcpG-0001QJ-L5
	for grub-devel@gnu.org; Sun, 15 Feb 2009 03:58:10 -0500
Received: by gxk11 with SMTP id 11so1028531gxk.18
	for <grub-devel@gnu.org>; Sun, 15 Feb 2009 00:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=IEwNQPpjDW/YxzlD8o9c5zAHLcmxkYacHYjyWDdM4D8=;
	b=v1l9SWsvydE2pi40DSqW+FSYUhdnd2jgq4+/idTL9IqKEtGGJ/J9h01ePtMxC4TFld
	cnSY/msc8PotumIM3cnXlN/cOl5zfCLietr+3vd8yonadVXleFs8jllYlHGPljM0J7Vs
	iMnQtXAYNOzFC+F8EJXdV9TAYkF/HAonYW//4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=xLhjZ6kHKiXp18QafZn6Z1Xtq57c5LlxaKpanD6AkTjXsqosMRxK6YRy9hT9dt6XUH
	k88nyfN+JuNWRIGLLk25nKgWCcUX/OBlnfaS0YWOkK04R5ufCKriEduUhGHmBZq2Mk6N
	pNnKO2q3iC0JGtChIk3koRexAs2bOSaPPEuCg=
MIME-Version: 1.0
Received: by 10.110.62.4 with SMTP id k4mr6332457tia.16.1234688288287; Sun, 15 
	Feb 2009 00:58:08 -0800 (PST)
In-Reply-To: <4997C512.8040808@nic.fi>
References: <ca0f59980902120401y1c4f0bd3ga60c9e0962c56d40@mail.gmail.com>
	<ca0f59980902140646n416175cbi3e1c6355948463d7@mail.gmail.com>
	<1234624271.3443.2.camel@fz.local>
	<ca0f59980902140728q1e3907c2m5f975519319499dd@mail.gmail.com>
	<4997C512.8040808@nic.fi>
Date: Sun, 15 Feb 2009 16:58:08 +0800
Message-ID: <ca0f59980902150058o7e830b37r3c9731f21e33f193@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Handler support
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
X-List-Received-Date: Sun, 15 Feb 2009 08:58:16 -0000

On Sun, Feb 15, 2009 at 3:32 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wro=
te:
> Bean wrote:
>> On Sat, Feb 14, 2009 at 11:11 PM, Felix Zielcke <fzielcke@z-51.de> wrote=
:
>>>     A. Am Samstag, den 14.02.2009, 22:46 +0800 schrieb Bean:
>>>
>>>> If there is no objection, I'd commit this patch in a few days.
>>> Hello Bean,
>>>
>>> if you want to drop termin_input and terminal_output command then pleas=
e
>>> don't forget to update util/grub.d/00_header.in
>>>
>>> +GRUB_MOD_INIT(handler)
>>> +{
>>> +  (void)mod;                   /* To stop warning. */
>>> +  grub_register_command ("handler", grub_cmd_handler,
>>> GRUB_COMMAND_FLAG_BOTH,
>>> +                        "handler [class [handler]]",
>>> +                        "List or select a handler", 0);
>>> +}
>>> +
>>> +GRUB_MOD_FINI(handler)
>>> +{
>>> +  grub_unregister_command ("hello");
>>> +}
>>>
>>> This should probable be grub_unregister_command ("handler").
>>
>> Hi,
>>
>> Thanks for pointing out, this new patch should fix the problem.
>
> Hi,
>
> Ok. I a way this functionality could be used. I just don't like how it
> is visible to the user.
>
>> +if handler output ${GRUB_TERMINAL_OUTPUT} ; then true ; else
>> +  # For backward compatibility with versions that uses terminal.mod ins=
tead
>> +  # of handler.mod
>> +  if terminal_output ${GRUB_TERMINAL_OUTPUT} ; then true ; else
>> +    # For backward compatibility with versions of terminal.mod that don=
't
>> +    # understand terminal_output
>> +    terminal ${GRUB_TERMINAL_OUTPUT}
>> +  fi
>
> If we look at this snippet, for me keyword handler doesn't say a thing.
> where it could be terminal for terminal handlers.
>
> So I would propose to change it in following ways:
>
> 1. Do not register handler command unless you need to enumerate those or
> allow more flexibility to configuration
> 2. Register command functions/alias to more understandable grub commands.
>
> So following could be:
>
> terminal output <whatever>
>
> or keep it what it is (I would prefer above line)
>
> terminal_output
>
> Good idea with this handler stuff would be that if someone writes followi=
ng:
>
> terminal console
>
> It would lookup if this console provides input and output service and
> would use them out of the box.
>
> Now if some-one writes something like:
>
> terminal --input usbkbd --input console --output console
>
> or:
>
> terminal --input usbkbd
> terminal --input console
> terminal --output console
>
> or
>
> terminal_input usbkbd
> terminal_input console
> terminal_output console
>
> or
>
> terminal_input usbkbd console
> terminal_output console
>
> or
>
> terminal_input console
> terminal_output console
> termianl_input --add usbkbd
>
> User would now get two input sources like ps2 keyboard and usb keyboard
> and then output to console.
>
> Anyway... my point being... handler does not say anything to me in a
> sens what does it logically give to user. It hinders the understanding
> of the user for grub 2 usage...

Hi,

Good point. However, currently this can't be implemented in a generic
way. The main obstacle is that the command function doesn't allow
custom parameter, so one function can only serve one command, it's not
possible to use a single function, such as grub_cmd_handler, to handle
multiple command with slightly different behavior.

One quick fix is to use more descriptive class name, such as
terminal_input and terminal_output, so the command looks like this:
handler terminal_input console

In a long term, it would be better to improve the command interface,
which is my next goal. I'm planning to merge the normal and rescue
command into one single command set, so that any command can be used
in both environment. This also eliminates commands like linux, chain,
etc, whose function is simply to call the underlying command _linux
and _chain.

--=20
Bean


