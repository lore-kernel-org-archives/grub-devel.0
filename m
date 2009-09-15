Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnMV8-0005zb-86
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 21:06:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnMV6-0005yr-Uu
	for grub-devel@gnu.org; Mon, 14 Sep 2009 21:06:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnMV2-0005yY-CO
	for grub-devel@gnu.org; Mon, 14 Sep 2009 21:06:32 -0400
Received: from [199.232.76.173] (port=42759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnMV2-0005yV-76
	for grub-devel@gnu.org; Mon, 14 Sep 2009 21:06:28 -0400
Received: from mail-yw0-f186.google.com ([209.85.211.186]:57574)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <btrotter@gmail.com>) id 1MnMV1-00066b-NP
	for grub-devel@gnu.org; Mon, 14 Sep 2009 21:06:27 -0400
Received: by ywh16 with SMTP id 16so5022038ywh.13
	for <grub-devel@gnu.org>; Mon, 14 Sep 2009 18:06:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=YfTHBRmuJGl+Sm8+62SBk4zsjzkd0fR7Iug/ElJ1V30=;
	b=on0f0sK+bQhp9VVHA0Lg7uOjS8TAD9IvSNFxEtqR/xWRZt304J3Emci8XbbKiCtRZ+
	GJCvDQUNe3KrkZ8ZNxaoAO+BTABE6scn32T+eah/gb3vxeXrqRJy9l8LVuHAfthziiKf
	Kyq9rBIoj/iza8TPO3zdHp8F97wTb4XVYavto=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=tZhNgKUizKAGDuyFBq0FOspGvOjlibrFAZPBJJIXGRGfpr0PMHAYusFWNAza8CmQfr
	aTWO6v+6+79GLQK/bnR7yqPbhTDuG4VzKtWEzTaBj+wS+eOZxu58+1MI01W+goXMsGsL
	3AMBAgTe3TzOaC3H6HrG7YNoDimifvHJZOzvY=
MIME-Version: 1.0
Received: by 10.151.87.1 with SMTP id p1mr11253548ybl.116.1252976786981; Mon, 
	14 Sep 2009 18:06:26 -0700 (PDT)
In-Reply-To: <20090915002838.GT13423@riva.ucam.org>
References: <20090912125452.GB11249@thorin> <20090914153226.GA25403@thorin>
	<b1ebdcad0909141157p5d4fb743o14b807f56b35b3d8@mail.gmail.com>
	<1252955497.4336.5.camel@mj>
	<b1ebdcad0909141312m1ed21f9agabf982660c6ede66@mail.gmail.com>
	<d7ead6de0909141349n68801d92v4c2bd319b0cde7ba@mail.gmail.com>
	<b1ebdcad0909141623n5a41d770t84b6b550b37b4bb9@mail.gmail.com>
	<20090914234355.GS13423@riva.ucam.org>
	<b1ebdcad0909141656n644355desb08991ebb117d6db@mail.gmail.com>
	<20090915002838.GT13423@riva.ucam.org>
Date: Tue, 15 Sep 2009 10:36:26 +0930
Message-ID: <b1ebdcad0909141806t728762bfp86f6bd4443d19688@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: About firmware facilities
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
X-List-Received-Date: Tue, 15 Sep 2009 01:06:33 -0000

Hi,

On Tue, Sep 15, 2009 at 9:58 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Tue, Sep 15, 2009 at 09:26:55AM +0930, Brendan Trotter wrote:
>> An OS could choose to use the information provided by GRUB, or choose
>> to ignore the information provided by GRUB.
>
> Sure, but the less code that needs to go in the boot loader the better.
>
>> Assuming GRUB implements something that isn't hopelessly inadequate,
>> I'd prefer to attempt to use the information provided by GRUB (and
>> then have a fall-back). However, I may be a little unusual, in that
>> I'm willing to do a lot of extra work to avoid a little unnecessary
>> end-user configuration.
>
> Don't get me wrong, I wasn't suggesting end-user configuration - I'd
> rather have it in grub-mkconfig than in the core, that's all.
>
>> With this in mind, as an OS installer developer, what form of language
>> identifier would you consider the 'least hopelessly inadequate"? What
>> if GRUB used the exact same language identifiers that (for e.g.)
>> Ubuntu already uses?
>
> You mean glibc locale identifiers with any territory and character set
> information stripped off, and the variant stripped off unless it's
> Portuguese or Chinese since those are the only currently significant
> cases where language variants have significant enough differences to be
> worth considering as essentially separate languages?
>
> Oh, and locale configuration tends to go together with keyboard
> configuration to some extent (at least for the purpose of setting
> defaults); since text entry is possible in GRUB it makes some sense to
> be able to configure the keymap, and you want to be able to pass that on
> to the operating system as well. Language-to-keymap mapping is a
> non-trivial problem often involving dispute resolution among local users
> to figure out the most appropriate default, and, for us, the keymaps
> themselves are maintained as part of the xkeyboard-config project and
> change quite frequently.
>
> Beyond the provision of some generic core facilities such as setting a
> keymap, this honestly doesn't seem suitable for the boot loader core,
> and nor does it seem likely to be particularly portable among anything
> other than quite closely related operating systems. Of course it does
> pretty much exactly what we need, but it's far too ad-hoc to live
> outside a scripting language, IMO.
>
> If GRUB made up its own set of identifiers, then somebody would have to
> maintain the list, and my expectation would be that churn would be
> substantial and frequent. If it used some kind of generic superset, I'd
> expect that we'd end up ignoring it and doing our own thing anyway.

If GRUB 2 supports internationalization for it's own menu, etc, then
they'll need to do something to track which language and which
keyboard mapping anyway. All I'm suggesting is that (in addition to
all the work needed anyway) the multi-boot information structure
(passed to the OS/kernel) include identifiers that indicate which
language (and keyboard mapping) that GRUB used. It's probably about 6
additional lines in the code that creates the multi-boot information
structure.

I honestly don't care where GRUB gets this information from (whether
it can be modified during boot using GRUB's menu, or if it's set when
GRUB is installed or compiled, or if it's specified by some sort of
script, or whatever). I only care about the header in a multi-boot
compliant OS image and the data passed by multi-boot compliant boot
loaders to the OS (where "multi-boot compliant" includes GRUB, but
doesn't exclude any other implementations of the multi-boot
specification).


Cheers,

Brendan


