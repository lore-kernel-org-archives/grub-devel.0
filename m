Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LYbUd-0004B7-Tv
	for mharc-grub-devel@gnu.org; Sun, 15 Feb 2009 02:32:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LYbUb-00049R-Lc
	for grub-devel@gnu.org; Sun, 15 Feb 2009 02:32:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LYbUa-00049F-5g
	for grub-devel@gnu.org; Sun, 15 Feb 2009 02:32:45 -0500
Received: from [199.232.76.173] (port=58076 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LYbUa-00049C-2W
	for grub-devel@gnu.org; Sun, 15 Feb 2009 02:32:44 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:60454 helo=kirsi2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LYbUZ-00072J-DQ
	for grub-devel@gnu.org; Sun, 15 Feb 2009 02:32:43 -0500
Received: from [192.168.1.102] (84.248.105.254) by kirsi2.inet.fi (8.5.014)
	id 48FC5B890518C876 for grub-devel@gnu.org;
	Sun, 15 Feb 2009 09:32:39 +0200
Message-ID: <4997C512.8040808@nic.fi>
Date: Sun, 15 Feb 2009 09:32:34 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980902120401y1c4f0bd3ga60c9e0962c56d40@mail.gmail.com>	<ca0f59980902140646n416175cbi3e1c6355948463d7@mail.gmail.com>	<1234624271.3443.2.camel@fz.local>
	<ca0f59980902140728q1e3907c2m5f975519319499dd@mail.gmail.com>
In-Reply-To: <ca0f59980902140728q1e3907c2m5f975519319499dd@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Sun, 15 Feb 2009 07:32:46 -0000

Bean wrote:
> On Sat, Feb 14, 2009 at 11:11 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
>>     A. Am Samstag, den 14.02.2009, 22:46 +0800 schrieb Bean:
>>
>>> If there is no objection, I'd commit this patch in a few days.
>> Hello Bean,
>>
>> if you want to drop termin_input and terminal_output command then please
>> don't forget to update util/grub.d/00_header.in
>>
>> +GRUB_MOD_INIT(handler)
>> +{
>> +  (void)mod;                   /* To stop warning. */
>> +  grub_register_command ("handler", grub_cmd_handler,
>> GRUB_COMMAND_FLAG_BOTH,
>> +                        "handler [class [handler]]",
>> +                        "List or select a handler", 0);
>> +}
>> +
>> +GRUB_MOD_FINI(handler)
>> +{
>> +  grub_unregister_command ("hello");
>> +}
>>
>> This should probable be grub_unregister_command ("handler").
> 
> Hi,
> 
> Thanks for pointing out, this new patch should fix the problem.

Hi,

Ok. I a way this functionality could be used. I just don't like how it
is visible to the user.

> +if handler output ${GRUB_TERMINAL_OUTPUT} ; then true ; else
> +  # For backward compatibility with versions that uses terminal.mod instead
> +  # of handler.mod
> +  if terminal_output ${GRUB_TERMINAL_OUTPUT} ; then true ; else
> +    # For backward compatibility with versions of terminal.mod that don't
> +    # understand terminal_output
> +    terminal ${GRUB_TERMINAL_OUTPUT}
> +  fi

If we look at this snippet, for me keyword handler doesn't say a thing.
where it could be terminal for terminal handlers.

So I would propose to change it in following ways:

1. Do not register handler command unless you need to enumerate those or
allow more flexibility to configuration
2. Register command functions/alias to more understandable grub commands.

So following could be:

terminal output <whatever>

or keep it what it is (I would prefer above line)

terminal_output

Good idea with this handler stuff would be that if someone writes following:

terminal console

It would lookup if this console provides input and output service and
would use them out of the box.

Now if some-one writes something like:

terminal --input usbkbd --input console --output console

or:

terminal --input usbkbd
terminal --input console
terminal --output console

or

terminal_input usbkbd
terminal_input console
terminal_output console

or

terminal_input usbkbd console
terminal_output console

or

terminal_input console
terminal_output console
termianl_input --add usbkbd

User would now get two input sources like ps2 keyboard and usb keyboard
and then output to console.

Anyway... my point being... handler does not say anything to me in a
sens what does it logically give to user. It hinders the understanding
of the user for grub 2 usage...



