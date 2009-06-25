Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJrHm-000313-J2
	for mharc-grub-devel@gnu.org; Thu, 25 Jun 2009 11:54:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJrHk-0002zk-RH
	for grub-devel@gnu.org; Thu, 25 Jun 2009 11:54:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJrHg-0002xo-04
	for grub-devel@gnu.org; Thu, 25 Jun 2009 11:54:48 -0400
Received: from [199.232.76.173] (port=35867 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJrHf-0002xd-Po
	for grub-devel@gnu.org; Thu, 25 Jun 2009 11:54:43 -0400
Received: from mail-px0-f176.google.com ([209.85.216.176]:43008)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MJrHf-0004uo-AW
	for grub-devel@gnu.org; Thu, 25 Jun 2009 11:54:43 -0400
Received: by pxi6 with SMTP id 6so1426318pxi.14
	for <grub-devel@gnu.org>; Thu, 25 Jun 2009 08:54:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=X/ahBSNtys2TDYZMW/xrrpO79viDLteSRUMLxraOEZU=;
	b=luPoWmW/hK34ctl8TFBZfh00DQrmR4MkLC0Dq8EIOnLNSUgOej5BWLedANlcu5S4O8
	S+TZ8NKq9AGyrHlYG8Ers3R0hqpGh2lBdVovb0H5u8ppblxPHYAsGdw0sbmC9lYZpubQ
	Tu9TCVngT1laq1o54RGKzInBHhEfDPah7Z754=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=n8HWlmFkgH3BEIc2QPNKCsgxaAJXCTXYFfAKdMBHaQ0xRB4jRJdJtbXEKDAYi5G/Aq
	FUqJrdloaNBgcQrVbk126X+Yd9Bk080ZdYjVovrM4+R3Hm1xv91Gl4Qu5iHu09Cus88y
	QnVoE5i3ZYdEWp4/wuBWMCJAHKEBr1A2r0RHk=
MIME-Version: 1.0
Received: by 10.115.19.16 with SMTP id w16mr4111070wai.73.1245945282044; Thu, 
	25 Jun 2009 08:54:42 -0700 (PDT)
In-Reply-To: <20090625142555.GB2457@thorin>
References: <ca0f59980906242107w87a858se27f5964547a70fd@mail.gmail.com>
	<20090625123659.GA6874@thorin> <200906250650.56025.colin@gibibit.com>
	<20090625142555.GB2457@thorin>
Date: Thu, 25 Jun 2009 23:54:42 +0800
Message-ID: <ca0f59980906250854s1b573c96nb686dc0598d0c110@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] New menu design based on MVC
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
X-List-Received-Date: Thu, 25 Jun 2009 15:54:49 -0000

On Thu, Jun 25, 2009 at 10:25 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Thu, Jun 25, 2009 at 06:50:55AM -0700, Colin D Bennett wrote:
>> > Isn't Colin already working on a redesign of the menu?
>>
>> Yes, but I haven't drastically changed the design of the core menu syste=
m
>
> In general, I'm not happy with this kind of drastical changes specially a=
t
> this time. =A0We're supposed to be replacing GRUB Legacy with GRUB 2, *th=
at*
> is the reason we rewrote GRUB almost from scratch.
>
> This gives us plenty of room for newer/fancier stuff. =A0For example GRUB=
 2 is
> portable, and it's being ported to a number of platforms. =A0But we haven=
't
> even finished exploiting the current design and we're already discussing
> major changes to the GRUB core. =A0Isn't this something for GRUB 3 ?
>
> Distributors want something which does the job and is first and foremost =
stable
> and robust.

Hi,

Actually, the changes are not so dramatic, my main points are:

Use xml to store data. With Colin's graphic menu path, we are already
introducing a new file format - the theme file. But the current
representation is a little awkward, for example, to write a label, it
uses:

+vbox{ +label{ text=3D"Hello" } +label{ text=3D"World" } }

I think it would be more natural to write it like this:

<vbox>
  <label text=3D"Hello" />
  <label text=3D"World" />
</vox>

Once the official version is out, people could start creating theme
files, which make it more difficult to change the format. I think it'd
be better if we can make it right the first time.

Implement the menu viewer in lua. Colin's patch already make extensive
use of lua, so perhaps we can just standardize the interface a little
bit, and make it easier to write components using either c or lua.

Event model. This reduce code duplication among viewers. For example,
instead of polling the keyboards, it just need to write a keyboard
handler that get called when the a key is pressed. This model also
make it easier to add new input device, such as mouse.

--=20
Bean


