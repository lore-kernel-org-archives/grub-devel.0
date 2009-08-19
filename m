Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdrXo-0004sw-Vy
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:14:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdrXl-0004rs-Si
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:14:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdrXh-0004q0-3n
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:14:01 -0400
Received: from [199.232.76.173] (port=57236 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdrXg-0004pq-Sh
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:56 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:53408)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdrXf-0006Sj-Pb
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:13:56 -0400
Received: by fxm26 with SMTP id 26so3727350fxm.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:13:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=k0ES50ah0EMTR07mP606/rdIhDZwnx391gif2mUz0x0=;
	b=ZWpMihnyLK0Oe8OvUOi67AOkSKZBQ5uZ0td/pgrUUSXrn27Wpaa1Dx5pnnbN+nETzu
	lq8DW2IVV7vUEXiujhP839xG821ADU0RVznPkVovLEahe5uPwhu9EpKAuiEkiwKyrNUW
	TWE+BxR2tL17i4q+1SkDneXWJ+ApvkSpc6QXU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=p2zvGbdekGgfxk1sTzQBVk6V2pCfITWa75bgiC+YYaPVi2QzhuOGyqFdLC69EWFmnb
	2mNFN98HfVcxlwOY/Rn5K2JrzEvPvJgI9+Hax+/+qt/YqoLfKRP8dwWEB+BmcmkSnHR5
	m6nOfljuEQl3pzKAZeEsM27Sp19RTG3Sm1shU=
MIME-Version: 1.0
Received: by 10.204.10.135 with SMTP id p7mr5312318bkp.69.1250712831638; Wed, 
	19 Aug 2009 13:13:51 -0700 (PDT)
In-Reply-To: <20090819194950.GD3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<d7ead6de0908190648r43c8f234qca5e1422fae93755@mail.gmail.com>
	<20090819194950.GD3561@mammon.mene.za.net>
Date: Wed, 19 Aug 2009 22:13:51 +0200
Message-ID: <d7ead6de0908191313r55d25cbbo8acf573a70de9c9e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:14:02 -0000

>>>> Coreboot can make this too. And firmware doesn't need TPM to do such
>>>> checks.
>>>
>>> Yes, except coreboot isn't widely supported.
>>
>> It's not a reason to obey BIOS manufacturers.
>
> You're not obeying them.
Yeah?
>> If you don't trust a location, change it. They have physical access
>> and can execute a wide range of attacks.
>
> So you're saying that you can't solve my use case, right? TPM provides
> significantly more security against a physical attack.
For me additional $15 (actually even less, perhaps $5) on attack
aren't "significant increase in security"
>
>>> or you're guarding against data loss if your laptop gets
>>> stolen without having to enter decryption passwords on boot, or a whole
>>> lot
>>> of other situation where *you* are putting *your* computer in an
>>> untrusted
>>> environment.
>>
>> If there is no interractive authentication key is stolen together with
>> laptop. If you have data worth more than a laptop itself you can't
>> assume your attacker to be short on resources. If you don't most
>> thieves will just wipe the harddrive.
>
> Yes, but the key can only be used if the system is booted with the current
> trusted parts which would then enforce proper access control.
>
Watch this: http://www.youtube.com/watch?v=JDaicPIgn9U
> All security is a trade off. Yes, TPM doesn't make it impossible, it just
> makes it a heck of a lot harder and raises the bar significantly.
Again cold boot attack is easy to execute.
>> And the freedom.
>
> If you don't want to use it then don't. I'd like the freedom to make my
> system more secure.
If DRM-TPM is implemented they can e.g. say "your freedom: use TPM or
don't use .doc format" then it may practically boil down to "use TPM
or have no possibility to find any job" or "use TPM or your computer
is useless". If you apply this logic a choice "obey or die" is
freedom.
>> using GPT instead of pc-style would also increase security with this
>> idea since you need an OS supporting it.
>
> That doesn't provide any security whatsoever.
>
Neither does TPM
>> Why is remote attestation an important part of specification then? Why
>> don't they want to give you the key burned in TPM on a piece of paper?
>> Why do options to reset TPM are "optional"?
>
> Okay, fair enough, there are parts of TPM which can and are possibly
> intended to screw over the user. That doesn't make the whole thing worthless
> however.
It makes it dangerous, too dangerous.



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


