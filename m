Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NX5aq-0001ZW-M7
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 23:21:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NX5ao-0001ZQ-Tk
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:21:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NX5ak-0001ZE-CG
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:21:26 -0500
Received: from [199.232.76.173] (port=50247 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NX5ak-0001ZB-5x
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:21:22 -0500
Received: from mail-qy0-f201.google.com ([209.85.221.201]:35506)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NX5aj-00023T-Tl
	for grub-devel@gnu.org; Mon, 18 Jan 2010 23:21:22 -0500
Received: by qyk39 with SMTP id 39so2127024qyk.27
	for <grub-devel@gnu.org>; Mon, 18 Jan 2010 20:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=lNCOkMOFy8xxmkOCUk8EroRCCNEge/Vco7/azP8XBUA=;
	b=SGLG3Urzs+0ZGfXPFEKVxxukBf3X4QuJkwnmPsKqFxdUcmJJHypHjQ7XPpNBFurWRv
	zuKq6r7GRS+mrz51F2qndzNG1pcXahi3gO+FhBEgniGjeC2i3QVOJSTykcxMFwZ2hSdo
	4hhWjmvE7OvRecjXoJxxOrUNAQ2dVoghyt1XQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=NxFvI8bdjp/tXGqvLKmSCYn5PsTrsYP70rB6EkDzOmvA6eCVSnhLKcM6tmjfrMhwRB
	VSdUB7x5O6RsZ/3zQHsmO8GlMbT0SvVfXDUvVMRXw8h7U5WQPvL4wnqTdS54niJut1gy
	L0yYPtMyp7XJWisZULcL8Aj7uIwXneAj5yHys=
MIME-Version: 1.0
Received: by 10.220.48.17 with SMTP id p17mr2350558vcf.42.1263874881131; Mon, 
	18 Jan 2010 20:21:21 -0800 (PST)
In-Reply-To: <20100118094915.342a0469@svelte>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com>
	<20100118094915.342a0469@svelte>
Date: Tue, 19 Jan 2010 09:51:21 +0530
Message-ID: <d019d53c1001182021s71dc9688v9fb34b84e0fd0e1b@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: Colin D Bennett <colin@gibibit.com>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org
Subject: Re: Bazaar workflow for GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jan 2010 04:21:27 -0000

On Mon, Jan 18, 2010 at 11:19 PM, Colin D Bennett <colin@gibibit.com> wrote=
:
>>
>> * For Occasional Contributors
>>
>> This workflow is recommended for users/developers who want to fix
>> just-one GRUB issue. =A0This involves a trunk checkout, some local
>> commits (as necessary for fixing the issue) and sending the patch to
>> [[http://lists.gnu.org/archive/html/grub-devel][grub-devel]] mailing
>> list. =A0GRUB maintainers would take care of committing it to the trunk.
>
> I would avoid using the word =93checkout=94 except when an actual Bazaar
> checkout (heavyweight or lightweight) is being used. =A0I think the
> workflow you describe (avoiding checkouts) keeps things simpler since
> checkouts behave differently than branches in some cases, and branches
> with the =93pull=94 command can do everything that a regular checkout can=
.


Yes, I will replace checkout with "copy" or something.

Yes, I wanted to keep it simple so I suggested bzr branch (instead of
bzr checkout) everywhere.  GRUB branch is small (about 15MB), so IMO
there is not much to gain in checkout than a branch.


>>
>> # create a patch and send to mailing list
>> grub$ bzr diff -r submit: > ~/my-issue-fix.diff
>
> Why not use =93bzr send -o ~/my-issue-fix.patch=94 to create a merge
> directive+patch+revision bundle? =A0The benefit of bzr send over plain bz=
r
> diff is that individual revisions within the change are preserved,
> which can provide richer history. =A0Merge directives can simply be
> applied with =93bzr merge my-issue-fix.patch=94.
>

I haven't seen anybody sending "bzr send" patches in the ML, so I
didn't want to introduce something new.  Is its format compatible with
regular patch tool?

>
> It is also easy to discard sub-revisions when merging a revision bundle
> into mainline, if for some reason the committer so desires.


bzr revert --forget-merges?


>
> I would recommend or at least mention the option of creating a shared
> repository before branching the remote branch. =A0Whenever a branch is
> downloaded to a directory underneath a shared repository in the
> directory hierarchy, its revisions are stored in the shared repository
> instead of directly in the branch directory. =A0This means the you can
> cheaply clone the branch (or download other remote branches related to
> it, for instance) and the common revisions will not be duplicated on
> your hard disk or re-transferred across the network.
>
> Before executing the =93bzr branch=94 command, run =93bzr init-repo .=94 =
in a
> directory under which you wish to put your branches. =A0After this, all
> other commands will be the same whether a shared repository is in use
> or not.


I will add an entry for this.


>
> Do you want to mention how GRUB committers should merge features to the
> official trunk branch?


Yeah, I completely forgot about this one.  I need to add a new section.


thanks,
--=20
bvk.chaitanya


