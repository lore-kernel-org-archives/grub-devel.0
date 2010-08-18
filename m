Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Olml1-0006ot-6B
	for mharc-grub-devel@gnu.org; Wed, 18 Aug 2010 13:48:59 -0400
Received: from [140.186.70.92] (port=40318 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Olmky-0006nu-CH
	for grub-devel@gnu.org; Wed, 18 Aug 2010 13:48:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1Olmkw-0008B3-Sj
	for grub-devel@gnu.org; Wed, 18 Aug 2010 13:48:56 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:50665)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1Olmkw-0008Au-Hg
	for grub-devel@gnu.org; Wed, 18 Aug 2010 13:48:54 -0400
Received: by eyg7 with SMTP id 7so593263eyg.0
	for <grub-devel@gnu.org>; Wed, 18 Aug 2010 10:48:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ONLde4RMCiefY5JTD7H2hAX4SCiXL1wzVwYznWe4R9E=;
	b=bD3wi/n4ZNM9qgrE87I4GcU+ODocHrNrMxfYcpVYGL3O8aU0usqqn9UNg6j2dILJ5S
	43ptWaG/8GorG92pMjEohMQDHM2QEJyrjbb0Si2rA3mIxAHWcLDzErd55k6npHRkJWCl
	L4ovSw3gT5fzQhCaqxDvORqDJyflJ+Ek7Grvo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=myVucLTnsYiAzRevvd74R6t9detfMsoFiuJnkq/hWP4c4qPkHqDQR4N4hQDtKXCtVs
	/3s6CJOTa1x0GX0zcaeEYMcodDoi7D8s2Acby6QRzfq3iodwT4ULcNtEySZQM4qlGSi5
	d00rZy+ms/b67HNOrKGzKAHuHM7t2BiTLdPBo=
MIME-Version: 1.0
Received: by 10.213.33.1 with SMTP id f1mr2230582ebd.62.1282153733500; Wed, 18
	Aug 2010 10:48:53 -0700 (PDT)
Received: by 10.213.34.9 with HTTP; Wed, 18 Aug 2010 10:48:53 -0700 (PDT)
In-Reply-To: <20100818144402.GD2632@caffeine.csclub.uwaterloo.ca>
References: <4C698F9F.1080609@post.cz>
	<AANLkTin8fYqFLm7A4J_jSYxa5tsFhGKR99wE8LjVNZ9r@mail.gmail.com>
	<AANLkTikQNgE+ARrja6npqrRVO_DY9m2nquxF+Q92G5YE@mail.gmail.com>
	<20100818144402.GD2632@caffeine.csclub.uwaterloo.ca>
Date: Thu, 19 Aug 2010 03:18:53 +0930
Message-ID: <AANLkTinCd9o7iJT+f9QPB2sQ+KapX2L5SQ7EsP-Rp3xb@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: my thoughts about grub 2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Aug 2010 17:48:58 -0000

Hi,

On Thu, Aug 19, 2010 at 12:14 AM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> On Wed, Aug 18, 2010 at 04:42:20PM +0930, Brendan Trotter wrote:
>> On Wed, Aug 18, 2010 at 12:35 PM, BVK Chaitanya <bvk.groups@gmail.com> w=
rote:
>> > If you could list out specific instances of what you felt is
>> > difficult, then it would be a lot helpful. =A0A general comment like,
>> > "its not good or difficult" does not give any chance for improvements.
>>
>> If the English language was radically changed, almost everyone that
>> became accustomed to the current/old version of English would become
>> confused and frustrated when they're confronted with the new English.
>> This is relatively easy to understand - radical change means
>> confusion, relearning/retraining and lost productivity.
>>
>> The syntax used for GRUB's configuration (and the structure and
>> location of GRUB's configuration files) isn't really any different -
>> it's like a special language people use to tell GRUB what they want.
>> Not only was it radically changed, it became a lot more complex too.
>>
>> Here's some selected excerpts from the "Configuration" section of the
>> (draft?) GRUB2 documentation (from
>> http://grub.enbug.org/Manual#head-8bd9ce00a71835c5e4a44b1ae459a8de023e55=
cd
>> ):
>>
>> - "Before you edit some file/entry in /boot/grub that mysteriously disap=
pears"
>> - "Configuration for GRUB 2 is much different than the original GRUB."
>> - "A multistep configuration creation process (i.e. a configuration
>> for creating the configuration) might seem convoluted."
>> - "Certain items embed configuration information in a non-obvious way"
>> - "Users must depend on the configurations fed to the utilities that
>> generate these images to infer what they will try to do on reboot."
>>
>> Of course this is an intentionally biased and misleading selection of
>> excerpts intended to illustrate a point of view; but can you imagine
>> what normal users are thinking when they try to understand GRUB2
>> configuration for the first time?
>>
>> To make thing even worse, (if Ubuntu is a reasonable indication)
>> different OS distributions will add their own non-standard extras to
>> GRUB2 configuration (and probably add their own non-standard patches
>> to GRUB2's code too). This will mean that if someone learn to
>> configure GRUB2 on one OS distribution (with one set of extra
>> features) then they'll be confused if/when they shift to a different
>> OS distribution (with a different set of extra features); and if
>> anyone is silly enough to attempt to install 2 different OS
>> distributions on the same computer (e.g. dual boot) they'll need to be
>> extremely careful that the distributions don't fight over the GRUB
>> configuration (and screw each other up).
>
> That was certainly the case with grub1 as well. =A0Debian had a patch to
> add 'save default' to grub1, which upstream did not have. =A0This
> certainly puzzled some people who wondered why it didn't work on other
> distributions.
>
>> In my honest opinion, the design of GRUB2 should have began with the
>> question "What do normal users expect?". As far as I can tell, most
>> users expect a boot manager to be self contained (e.g. doesn't depend
>> on any OS for installation or configuration) and includes built-in
>> configuration tools that are easy to use (e.g. menu driven).
>
> No, that's not a good design method. =A0Starting with 'what should it be
> able to do' is much better (and appears to be what happened).
>
> grub2 is multi architecture, modular, extendible, and much more robust
> than grub1. =A0The fact it no longer depends on any block maps to work is
> a great thing. =A0The fact it uses modules to build the required features
> in and loads any others needed on demand means it can support a lot more
> filesystems than grub1 since grub1 would have gotten too big adding all
> those features.
>
> Sure grub1's config was simple and the syntax had a lot less in it, but i=
t
> was also limiting the ability to add new features. =A0Now for debian user=
s,
> they already had an update-grub command that generated the grub config
> file for them, so going to grub2 really doesn't change anything from the
> users point of view, unless they happen to want to custize something.
> Now those customizations happen in /etc not /boot/grub/menu.lst. =A0That'=
s
> actually a good thing, since all config SHOULD be in /etc, not /boot.
> So grub1 was actually the one that was doing the wrong thing before.

Um, what?

Imagine you've got 3 OSs: Hiaku, FreeDOS and ReactOS. Given that none
of these OSs normally have an "/etc" directory, which "/etc" should be
used to store GRUB's configuration?

Perhaps you're saying that GRUB should be useless for anything that
isn't a Unix clone. In that case, imagine you've got 3 Unix clones. Of
course all of them want to automatically update their boot loader's
configuration when their kernel is updated, and they can't all share
the same "/etc". Does the user nominate one Unix clone as "working"
and let the other 2 OSs fail?

Using a separate partition for "/boot" that contains GRUB's
configuration for all OSs worked (at least in theory) because all OSs
that are installed could mount that partition without conflicts (as
long as you use a file system that all OSs understand).

> Remember it took years for lilo users to finally accept that grub1 was a
> much better choice (lilo being entirely blockmap based, even for kernel
> images, which made it very fragile and inflexible). =A0It will take time
> for people to get used to grub2 (it certainly has for me), but the fact
> it is more robust and flexible, and works on things other than x86 PCs
> (I am very happy using it instead of yaboot on an IBM powerpc server now)
> means grub2 will soon be the de facto linux boot loader. =A0It might even
> hit version 2.x (unlike grub1 which never got there). =A0Now the complete
> conversion of everything in the code has certainly meant some things
> broke over time and got fixed again, but in general it has worked great.
> Isn't native mdraid, lvm, dmraid, piles of filesystems and multi
> architecture support worth it? =A0How about multiple partition table type=
s
> (disks or raids over 2GB don't work with msdos partition tables after all=
,
> and grub2 supports EFI style GPT partition tables.)
>
>> To confirm my suspicions I spent an hour or 2 doing a survey. I
>> started with a Google search for "boot manager", and selected each
>> entry in the search results for the first page and a half (before
>> deciding I'd spent enough time) and tried to find out about the
>> installation and configuration of each different boot manager.
>>
>> For the following list of boot managers they all have 2 things in
>> common - they don't require any OS for installation, and all
>> configuration is done inside the boot manager itself (typically with a
>> simple menu driven interface):
>
> So how does installing a new kernel update the boot loader then if it
> is only configured by itself?

I was talking about boot managers, not boot loaders.

Conceptually you have a boot manager (to select which OS to boot) that
doesn't really need to care about any of the details for any
particular OS; plus a boot loader for each OS which is designed
specifically for that OS (and doesn't really need to care about other
file systems, etc). The difference between them often gets blurred
because feature creep is tempting (for example, a lot of the boot
managers I looked at earlier had features for creating/removing
partitions, even though this is normally done using separate utilities
designed for the purpose, like fdisk, parted, etc; and a lot of boot
loaders are probably able to chainload).

GRUB is different in that it's intended to be a boot manager and a
boot loader for many OSs (and isn't primarily intended for a single
role); and I'd guess that is the reason it has to be too complex to be
"user friendly" for any specific role.


Cheers,

Brendan

