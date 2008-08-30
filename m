Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZRr9-0001CA-SA
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 10:55:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZRr7-0001AI-Dl
	for grub-devel@gnu.org; Sat, 30 Aug 2008 10:55:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZRr6-00019Z-5q
	for grub-devel@gnu.org; Sat, 30 Aug 2008 10:55:12 -0400
Received: from [199.232.76.173] (port=38337 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZRr5-00019N-PT
	for grub-devel@gnu.org; Sat, 30 Aug 2008 10:55:11 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:35047 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KZRr5-0002MR-7I
	for grub-devel@gnu.org; Sat, 30 Aug 2008 10:55:11 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni2.inet.fi (8.5.014)
	id 489066C50167E1D0 for grub-devel@gnu.org;
	Sat, 30 Aug 2008 17:55:09 +0300
Message-ID: <48B95F57.2010907@nic.fi>
Date: Sat, 30 Aug 2008 17:55:19 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87d4jsgfpz.fsf@xs4all.nl>
	<48B80E7E.1070300@nic.fi>	<878wufj1qm.fsf@xs4all.nl>
	<48B85151.3030408@nic.fi> <87sksngumr.fsf@xs4all.nl>
In-Reply-To: <87sksngumr.fsf@xs4all.nl>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Handlers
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
X-List-Received-Date: Sat, 30 Aug 2008 14:55:13 -0000

Marco Gerards wrote:
> Vesa J=E4=E4skel=E4inen <chaac@nic.fi> writes:
>=20
>> Marco Gerards wrote:
>>> If I knew a better way, I would have used it.  I think the
>>> alternatives will all end up in either code duplication or a loss of
>>> type safety that now is at least present through warnings.  But pleas=
e
>>> understand that you only have to use the macros, not change them :-)
>>>
>>> Suggestions are welcome.
>> Hi,
>>
>> Well... How about something like this?
>=20
> This code does not describe structs with function pointers but structs
> with data.  Furthermore, you made it very generic while you do need
> casts.  For example, you have a generic iterate function.  Except for
> the macros, this code is not too different.  But I used the macros to
> glue the list code to the other code of GRUB, which is what you left
> out.  But this is the essence of the discussion.
>=20
>> It only requires one cast and no macros at all.
>=20
> My code also contained generic code in kern/handler.c like your code.
> I have added the macros to avoid casts.  This code will not work
> directly in GRUB 2 for filesystems or whatever.  You need to cast at
> some points, or even quite often.  And that is *exactly* what I would
> like to avoid.

Hi,

But your code does the cast too :)... its just hidden inside macro
magic... Or did you lost track of it already as it was hidden ;) ;)

If you just paste code for GRUB_HANDLER_CREATE_C inside .c file we are
pretty much in the same functionality.

If we want to nitpick somewhere, your code assumes iterate makes a call
to int (*hook) (const grub_handler_t handler) where as actual function
pointer is something else.

Anyway... my point is. Do not hide code behind macros :). It just makes
life much harder when you are debugging or reading the code as you do
not see what is happening (and can even confuse debugger). You can do
generic register / unregister / iterate handling but keep it simple
stupid in code to make it easier to use in the end.

Thats my 2 cents on the issue.

Thanks,
Vesa J=E4=E4skel=E4inen



