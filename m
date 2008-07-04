Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEjTf-0001g7-MK
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 07:29:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEjTd-0001f7-FL
	for grub-devel@gnu.org; Fri, 04 Jul 2008 07:29:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEjTZ-0001dI-KK
	for grub-devel@gnu.org; Fri, 04 Jul 2008 07:29:20 -0400
Received: from [199.232.76.173] (port=36279 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEjTZ-0001dB-EO
	for grub-devel@gnu.org; Fri, 04 Jul 2008 07:29:17 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:26401)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KEjTY-0002cv-R9
	for grub-devel@gnu.org; Fri, 04 Jul 2008 07:29:17 -0400
Received: by ti-out-0910.google.com with SMTP id u5so93628tia.10
	for <grub-devel@gnu.org>; Fri, 04 Jul 2008 04:29:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Z41z5YgLwIydMCDAVd+FL3m13iVYRmCXzvMCwkigxyk=;
	b=bW0pvgatIUx2cS2bBF4U68o8nK9sk14Dc9/IyD9bRm5lps2XUGCJpUzvefr2N6SdUP
	XRgTq5ayL2N1b7jc8fj9mMVyVyF+goB3rIG5REPz3sh29mvw/ftKWbvJtksjeab3R5Ih
	kAwlqhTU+uDHM0qBaLZ/CdTCk+xTMMzndT9tE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=BblKoh5WtbE3g1O0wgvaQ/xvRPDFemlnAQnVc37agjJOaDjXw53QOfSBMR0R1QtD+f
	20/nArPcNGEAgFVn7MKj7VPPrg3mTJvI/VL7o0lKrEtKtXy5OJwZTq5+XP2+zTg3wHJK
	pBERevzlNpJ0YmMB507DLNN3UYezZgDOIfWZk=
Received: by 10.110.95.15 with SMTP id s15mr157076tib.45.1215170954485;
	Fri, 04 Jul 2008 04:29:14 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 4 Jul 2008 04:29:14 -0700 (PDT)
Message-ID: <ca0f59980807040429m4ff58badta90063f22737097b@mail.gmail.com>
Date: Fri, 4 Jul 2008 19:29:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1215167690.26019.78.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<1214954927.9353.91.camel@localhost> <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost>
	<ca0f59980807032349w600fba75ncf58f8302d0052cd@mail.gmail.com>
	<1215167690.26019.78.camel@localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Fri, 04 Jul 2008 11:29:22 -0000

On Fri, Jul 4, 2008 at 6:34 PM, Javier Mart=EDn <lordhabbit@gmail.com> wrot=
e:
> I know I promised not to keep posting but... I just cannot xD
>
> El vie, 04-07-2008 a las 14:49 +0800, Bean escribi=F3:
>> Hi,
>>
>> This is an example of good practice,  which check the driver
>> by function, not by flags.
> This will find and check core.img. As my previous post showed, one file
> being readable in a partition with an incompatible flag does not
> guarantee that every file will be. Thus, the conservative policy for
> grub-probe would be to also check that the FS is "theoretically"
> accesible (i.e. the ext2/whatever driver is fine with its flags) in
> addition to the current "practical" check.

Yes, one file can't guarantee the whole fs is accessible, but it's a
good indicator. Nothing can guarantee 100% success. Even without
structure change, grub can still fail if the underlying fs is dirty.

>>
>> The  flags are a little vague, for example,
>> if they change btree structure in the future, this would introduce
>> another flag, but we don't need to worry about it, because we don't
>> use it at all.
> The btree flag (and any of its modifications) is ROCOMPAT, which indeed
> allows us not to worry about it at all, because our driver is read only.
> The proposed patch addresses only INCOMPAT flags, and it even adds a
> mechanism to ignore some of them because we deem them not to create real
> incompatibilities (like needs-recovery).

It's just an example. We only use part of ext's structure, there is
every chance that some part of it has been changed and we're not
affected.

>>
>> If we can ensure the boot partition can be accessed, then the problem
>> is solved. Yes, there may be other partition using ext4 that we can't
>> access, but remember that linux loader will check for signatures as
>> well, a corrupted kernel would not be loaded. So the difference is
>> merely the error message users sees, unknown filesystem or invalid
>> kernel.
> I didn't know the "linux" loader checked signatures. Do the "multiboot",
> "multiboot2" and "bsd" loaders do the same? In the platforms where it is
> able to load a file, does the "chainloader" loader perform any checks?
> So in that cases difference would be between "unknown filesystem" and
> "the FSM knows what".
>

Yes, they all check for signatures. In fact, commands that deal with
input file should always check for it first. If not, we need to fix
that command.

>>
>> And, grub WILL follow the evolution the extN, because it's the primary
>> boot loader for linux. The only reason we don't have ext4 support at
>> present is because it's not stable. If major distro starts to use it
>> as default, we would have to support it as well.
> Please... ReiserFS was used for long in many distros and GRUB2 didn't
> support it until 1.96 - even with GRUB Legacy having implemented it long
> ago. I literally waited years for it to be included! Besides, as I
> already said, we cannot win in a race against the future: new features,
> some of them incompatible, are introduced ""constantly"" (every few
> years) in extN, and until we get to know about them and at least decide
> whether they can be safely ignored, the sane behavior is to obey them
> and reject access (except if the user override is enabled). Yes, we can
> implement ext4 and possibly even before it's released as stable, but
> could you please start implementing ext7 so that we don't have to worry
> about its incompatibilities when it comes?

It's an ongoing process for grub. Besides, compatibility goes both
ways. The developer of extN file system would also consider existing
driver, significant change to the fs structure would not be as
frequent.

--=20
Bean


