Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdAZB-0001sT-8v
	for mharc-grub-devel@gnu.org; Sun, 03 Nov 2013 22:11:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47046)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VdAZ7-0001on-CQ
	for grub-devel@gnu.org; Sun, 03 Nov 2013 22:10:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VdAZ1-0003Az-7K
	for grub-devel@gnu.org; Sun, 03 Nov 2013 22:10:57 -0500
Received: from mail-ob0-x22f.google.com ([2607:f8b0:4003:c01::22f]:44909)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hamo.by@gmail.com>) id 1VdAZ1-0003Ap-0l
	for grub-devel@gnu.org; Sun, 03 Nov 2013 22:10:51 -0500
Received: by mail-ob0-f175.google.com with SMTP id wm4so6544203obc.6
	for <grub-devel@gnu.org>; Sun, 03 Nov 2013 19:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type:content-transfer-encoding;
	bh=37Obe/VVs0XTkdDgC7qXcKCQr3Cyoj6LrZHbEccMjdI=;
	b=crHiMXtrb00RgmwiIXGg9SzaLOO4IrmGcnyL9YbT+u6hFcqxgUQxxhMiua16IPSuMX
	+1/y9pWgRhQhZigiQ9Ln2hfY/UP7HjXZaIcsAfoiycHu4Eou3v63/bXueCeIv+LLX6Ff
	qWRkxCygljbseeMEIqzGIAHc76814vzOe3sqa5Rs4e7I8JAcAlSzhkhsplK/tyYogqFF
	PouwatAMuqniN4jKIU91UOZb/cbHbu44sMnfc7rHu2ySfhS4ch/se59sjgUvpdxpZCkL
	KqUd3A8MJp2vqgZw1FI4ZH2QTbZGorA9EvDcq0wNpXW2RnwRqcQkAmENdshBT75omIix
	tXgg==
X-Received: by 10.182.72.234 with SMTP id g10mr12569998obv.21.1383534650124;
	Sun, 03 Nov 2013 19:10:50 -0800 (PST)
MIME-Version: 1.0
Received: by 10.76.81.101 with HTTP; Sun, 3 Nov 2013 19:10:30 -0800 (PST)
In-Reply-To: <CACtxs8oYSbV-w=k_kLFWLZwVpPb8M3NhHcrW1OUrkTTZsM72ig@mail.gmail.com>
References: <20130911131804.GA10979@riva.ucam.org>
	<20130911133129.GB10979@riva.ucam.org>
	<CACtxs8r+hzwrBS9Oe8a7V+J83sroz3KhX7A9D_NZ30HsUP7cWA@mail.gmail.com>
	<CACtxs8pWwedHjgwRsShkAVPiYuAq=gyREq--AfUqVEsJHUJhEg@mail.gmail.com>
	<CACtxs8pzFhEAxjFG3B3ZDY2Y3V=KpsC=sbG_1RHkTTThnowmew@mail.gmail.com>
	<CACtxs8oYSbV-w=k_kLFWLZwVpPb8M3NhHcrW1OUrkTTZsM72ig@mail.gmail.com>
From: Yang Bai <hamo.by@gmail.com>
Date: Mon, 4 Nov 2013 11:10:30 +0800
Message-ID: <CAO_0yfNTz3um6yjpY-WJdC+wEMq62SvB=XiaPXz-r4bc3isxDA@mail.gmail.com>
Subject: Re: [RFC][PATCH] Allow hotkeys to interrupt hidden menu
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22f
Cc: phcoder@gmail.com
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 Nov 2013 03:10:59 -0000

Ping. Any updates?

On Mon, Oct 21, 2013 at 2:45 PM, Franz Hsieh <franz.hsieh@canonical.com> wr=
ote:
> Hi Vladimir,
>   I don't know if l lose any update from you. Would you give me comments
> about
>   the latest hotkey patch?
>
>   Summary of the patch:
>   * allow function keys / delete / backspace to interrupt sleep and set
> 'hotkey' variable.
>   * remove key aliases structure.
>   * using grub_xasprintf instead of grub_snprintf
>   * unset the 'hotkey' variable quickly when it is unneeded in
> grub_menu_get_hotkey
>
>   Many thanks!
>
> Franz Hsieh
>
> On Mon, Oct 14, 2013 at 2:02 PM, Franz Hsieh <franz.hsieh@canonical.com>
> wrote:
>>
>> On 02.10.2013 10:50, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>> >> Hi, there
>> >>
>> >>   I had merged the patch for enabling hotkey in grub silent mode to
>> >> grub-trunk.
>> >>   The --function-key now has been removed from sleep.mod, now sleep.m=
od
>> >> will
>> >>   monitor all function keys, delete, tab and backspace.
>> >>
>> > Have you missed on-going opposition, discussion and improvement
>> > proposals from me?
>> > I was going to revert the patch but found out that you didn't actually
>> > commit it, please see my comments to make it acceptable and don't push
>> > it.
>>
>> Sorry I did not say it clearly, I downloaded sources from grub-trunk, ad=
d
>> my changes,
>> and finished the patch file. I haven't committed the patch to trunk yet.
>>
>> I looked at the codes, there is no ungetkey function to do like ungetc. =
So
>> currently
>> I made it to read all keys but only accept function keys / delete /
>> backspace and Esc
>> keys to interrupt the sleep thread.
>>
>> Only function keys / delete key / backspace key are allowed for hotkey
>>
>>
>>
>> and will be saved to the hotkey environment variable.
>>
>>
>>
>> On Wed, Oct 2, 2013 at 4:03 PM, Franz Hsieh <franz.hsieh@canonical.com>
>> wrote:
>>>
>>> Hi, there
>>>
>>>   I had merged the patch for enabling hotkey in grub silent mode to
>>> grub-trunk.
>>>   The --function-key now has been removed from sleep.mod, now sleep.mod
>>> will
>>>   monitor all function keys, delete, tab and backspace.
>>>
>>> Thanks!
>>>
>>> Franz Hsieh
>>>
>>>
>>> On Fri, Sep 13, 2013 at 5:18 PM, Franz Hsieh <franz.hsieh@canonical.com=
>
>>> wrote:
>>>>
>>>>
>>>>
>>>>
>>>> On Wed, Sep 11, 2013 at 9:31 PM, Colin Watson <cjwatson@ubuntu.com>
>>>> wrote:
>>>>>
>>>>> Hi Franz,
>>>>>
>>>>> Throughout this patch, please take care to adhere to the GRUB coding
>>>>> style.  This is definitely an improvement over previous versions I've
>>>>> reviewed, but it still has a number of places where functions are
>>>>> called
>>>>> or declared with no space before the opening parenthesis.  That is,
>>>>> "function()" should become "function ()".  I know it's a minor point,
>>>>> but it makes code much easier to read when it's all in the same style=
.
>>>>>
>>>>> On Wed, Sep 11, 2013 at 02:18:04PM +0100, Franz Hsieh (via Colin
>>>>> Watson)
>>>>> wrote:
>>>>> > +static struct
>>>>> > +{
>>>>> > +  char *name;
>>>>> > +  int key;
>>>>> > +} function_key_aliases[] =3D
>>>>> > +  {
>>>>> > +    {"f1", GRUB_TERM_KEY_F1},
>>>>> > +    {"f2", GRUB_TERM_KEY_F2},
>>>>> > +    {"f3", GRUB_TERM_KEY_F3},
>>>>> > +    {"f4", GRUB_TERM_KEY_F4},
>>>>> > +    {"f5", GRUB_TERM_KEY_F5},
>>>>> > +    {"f6", GRUB_TERM_KEY_F6},
>>>>> > +    {"f7", GRUB_TERM_KEY_F7},
>>>>> > +    {"f8", GRUB_TERM_KEY_F8},
>>>>> > +    {"f9", GRUB_TERM_KEY_F9},
>>>>> > +    {"f10", GRUB_TERM_KEY_F10},
>>>>> > +    {"f11", GRUB_TERM_KEY_F11},
>>>>> > +    {"f12", GRUB_TERM_KEY_F12},
>>>>> > +  };
>>>>> > +
>>>>>
>>>>> This is essentially a copy of hotkey_aliases from
>>>>> grub-core/commands/menuentry.c, and there's duplicated lookup code as
>>>>> well.  Can you find any way to share it?  Since we certainly don't wa=
nt
>>>>> to put this in the kernel, and neither the sleep module nor the norma=
l
>>>>> module really ought to depend on the other, I suspect that doing so
>>>>> would require a new module for shared menu code, which may well be
>>>>> overkill for this, but it's worth a look.
>>>>
>>>>
>>>> I also agree to remove duplicate code, but seems not easy to do it
>>>> unless
>>>> we have a shared module, right? Well it would take me some time to
>>>> evaluate.
>>>>
>>>>> At the very least it would be a good idea to bring the contents of th=
is
>>>>> structure into sync with hotkey_aliases and add comments to encourage
>>>>> developers to keep them that way.
>>>>>
>>>>> I think we should also call this kind of thing simply "hotkey"
>>>>> consistently across the code, rather than it sometimes being
>>>>> "function_key" or "fnkey".
>>>>
>>>>
>>>>>
>>>>>
>>>>> > +      if (key =3D=3D fnkey)
>>>>> > +     {
>>>>> > +       char hotkey[32] =3D {0};
>>>>> > +       grub_snprintf(hotkey, 32, "%d", key);
>>>>> > +       grub_env_set("hotkey", (char*)&hotkey);
>>>>> > +       return 1;
>>>>> > +     }
>>>>>
>>>>> We've generally tried to get rid of this kind of static allocation.
>>>>> Use
>>>>> grub_xasprintf instead:
>>>>>
>>>>>   if (key =3D=3D fnkey)
>>>>>     {
>>>>>       char *hotkey =3D grub_xasprintf ("%d", key);
>>>>>       grub_env_set ("hotkey", hotkey);
>>>>>       grub_free (hotkey);
>>>>>       return 1;
>>>>>     }
>>>>>
>>>>> > +int
>>>>> > +grub_menu_get_hotkey (void)
>>>>>
>>>>> This function is only used in this file, so it should be static.
>>>>
>>>>
>>>> These idea are good and I will do these changes in my patch.
>>>>
>>>>> Rather than having to configure this explicitly, I have an alternativ=
e
>>>>> suggestion, which ties into my earlier suggestion of making the hotke=
y
>>>>> code a bit more shared.  Why not have sleep --interruptible look up t=
he
>>>>> hotkeys configured in the menu and automatically honour any of those?
>>>>> That way you wouldn't have to configure hotkeys in two places (grub.c=
fg
>>>>> and /etc/default/grub).  Plus, I'm always more comfortable with patch=
es
>>>>> that don't require adding configuration options.
>>>>
>>>>
>>>> Agree with Colin's points and I will update the patch.
>>>> By the way I would like to combine --function-key and --interruptible.=
 I
>>>> think
>>>> it is a simple way that sleep.mod always checks ESC for interrupt and
>>>> f1~f12 for the
>>>> hotkey.
>>>>
>>>> Thanks for your reviews and if there is any good suggestion, please fe=
el
>>>> free to tell me.
>>>>
>>>> Regards,
>>>> Franz Hsieh
>>>>
>>>
>>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

