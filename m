Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfkA8-0002QB-2i
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 20:45:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfkA6-0002N2-BO
	for grub-devel@gnu.org; Mon, 24 Aug 2009 20:45:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfkA1-0002Cf-DV
	for grub-devel@gnu.org; Mon, 24 Aug 2009 20:45:21 -0400
Received: from [199.232.76.173] (port=39189 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfkA1-0002CN-66
	for grub-devel@gnu.org; Mon, 24 Aug 2009 20:45:17 -0400
Received: from mail-iw0-f185.google.com ([209.85.223.185]:52912)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MfkA0-0003gn-Na
	for grub-devel@gnu.org; Mon, 24 Aug 2009 20:45:16 -0400
Received: by iwn15 with SMTP id 15so1048355iwn.14
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 17:45:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to:cc
	:content-type:content-transfer-encoding;
	bh=ZSwgrkrwYFoOXj3ZGUIPhq2wQlkqG3HHRQ13214TpN4=;
	b=vnoA7PHLEkliPDkOhSDWAmkutGb/eLmJV7C328JxkkLpPgb3RSDTLPDehJ+JytAeLC
	rAi1JAEvKc9HZ2DIucRb0jbCyhApXNObRv50iZ8RXERrmm/i06Z021QdQOLMAL0lGPec
	DPs/+npNs9d7W/o+E/FwX+qVIeBAkiXHJDqzc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	b=eprMFA/DYKcygb7D/W1cEyZkePd9RIgU5d8QxHqQDaXmo+qmd3fuwKwwQZfu1MSGTK
	02InVcGwRNQKnpXevPyXNV36Yy7AX189kQdLCwleytG4R+FTBUGX3u1uZNUfmXxTTWhx
	wofbtVRzLoem96xbyjleQyIgwTa1I4BY+TVBg=
MIME-Version: 1.0
Sender: j.auricchio@gmail.com
Received: by 10.231.19.10 with SMTP id y10mr2498689iba.32.1251161115452; Mon, 
	24 Aug 2009 17:45:15 -0700 (PDT)
In-Reply-To: <20090823130713.GD22272@thorin>
References: <8FB98151-B0A2-4308-A065-15607AE9E8D8@gmail.com>
	<20090718185800.GJ8867@thorin>
	<0CC61931-97E9-4B53-8B86-37129AE84218@gmail.com>
	<20090722172709.GF8706@thorin>
	<1F7F9766-ABCD-4190-AA2D-C028D6348094@gmail.com>
	<20090823130713.GD22272@thorin>
Date: Mon, 24 Aug 2009 17:45:15 -0700
X-Google-Sender-Auth: 8669bd97f1af7332
Message-ID: <793523500908241745t63969e94gf54a3b285ceea253@mail.gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: Robert Millan <rmh@aybabtu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Clear out gfxterm's virtual text_buffer - fixes junk at
	end of lines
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
X-List-Received-Date: Tue, 25 Aug 2009 00:45:22 -0000

On Sun, Aug 23, 2009 at 06:07, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Jul 22, 2009 at 10:42:54AM -0700, Joe Auricchio wrote:
>>>
>>> So perhaps this can be solved simpler by replacing grub_malloc with
>>> grub_zalloc ?
>>
>> I saw the zalloc commit and thought the same thing! :D I'll test it. But
>> fg_color and bg_color must be set to the screen's current colors, which
>> may not be zero.
>>
>> I just discovered that
>> - this patch to grub_virtual_screen_setup()
>> - scroll_up() line 579 /* Clear last line in text buffer. */, and
>> - grub_virtual_screen_cls()
>> do the same thing.
>>
>> An opportunity to refactor? I'll look into this.
>
> Hi,
>
> Note that the initial patch was committed due to lack of coordination (th=
ere's
> been a period in which we've been sloppy due to lack of leadership, but t=
his
> won't happen again).
>
> Nevertheless, the initial approach is probably not correct; =C2=A0my impr=
ession
> is that it should be using grub_zalloc() instead. =C2=A0If you're still i=
nterested,
> I'd appreciate if you could fix that.

Using zalloc only makes sense in grub_virtual_screen_setup, when the
buffer is allocated. But the clear_chars loop is used thrice: in
_setup, in grub_virtual_screen_cls, and in scroll_up.

Freeing and allocating a new buffer for each cls or scroll is clearly
insane. So the zalloc can't be in the common function.

The goal of this refactor was to centralize the code for visually
clearing the text buffer. So it doesn't make sense to have _setup use
zalloc but have _cls and scroll_up use a loop without zalloc: then
what has been refactored?

It seemed like a nice idea to use zalloc, but this code isn't the
right nail for that hammer. :)

Let me know how you want to proceed. If you'd still like to use zalloc
I can adjust the patch.


