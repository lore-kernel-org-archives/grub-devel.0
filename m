Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXBhg-0006Fj-GJ
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 05:52:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXBhd-0006FC-MT
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:52:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXBhY-0006F0-V4
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:52:53 -0500
Received: from [199.232.76.173] (port=57666 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXBhY-0006Ex-N6
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:52:48 -0500
Received: from mail-fx0-f228.google.com ([209.85.220.228]:36418)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NXBhY-0006o1-9A
	for grub-devel@gnu.org; Tue, 19 Jan 2010 05:52:48 -0500
Received: by fxm28 with SMTP id 28so1862989fxm.26
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 02:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=hYnijCYqs1Pe4v8MVIqDnCJB6iFMg6C/VAQErAWoKd4=;
	b=oRBw+Ao971m/Q+E1ITuca9ww0PIFywXSkc8tpg8I7wbZRLt6wiTm/OCm2Z4xVAKcp6
	Anwy13MzwzNX8xiR4OIm9iBqHiSMPPIMKDQfEWMBB9LfymifWrRXBcx1CXPV2MVN7zWy
	maHDgCdW04UrrfO9xIu/e/FFHvJJa4rrD8LmQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=mz+n+MtijqJp9SUA4b1yVq66h3d9+kIQDHVv6CiQEXK1XYsasx8SyMi/vviBW3Hugg
	CZ6UxftR7kE6cp9674vuWqxfFLwMhdgUxPU+AHHH/2uyV1oKtwo0oBpHZW+FSWI4UUbk
	SLre7XJfObYaVg6NrTVVzGT1LXRybTxdngYLw=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.132.145 with SMTP id 17mr758054hbr.170.1263898367123; Tue, 
	19 Jan 2010 02:52:47 -0800 (PST)
In-Reply-To: <d019d53c1001182021s71dc9688v9fb34b84e0fd0e1b@mail.gmail.com>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com> 
	<20100118094915.342a0469@svelte>
	<d019d53c1001182021s71dc9688v9fb34b84e0fd0e1b@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 19 Jan 2010 11:52:27 +0100
X-Google-Sender-Auth: 5c33cfcaa9399045
Message-ID: <a5d587fb1001190252g466c5d11xb9069dfac394207b@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 19 Jan 2010 10:52:54 -0000

2010/1/19 BVK Chaitanya <bvk.groups@gmail.com>:
> On Mon, Jan 18, 2010 at 11:19 PM, Colin D Bennett <colin@gibibit.com> wro=
te:

>>>
>>> # create a patch and send to mailing list
>>> grub$ bzr diff -r submit: > ~/my-issue-fix.diff
>>
>> Why not use =E2=80=9Cbzr send -o ~/my-issue-fix.patch=E2=80=9D to create=
 a merge
>> directive+patch+revision bundle? =C2=A0The benefit of bzr send over plai=
n bzr
>> diff is that individual revisions within the change are preserved,
>> which can provide richer history. =C2=A0Merge directives can simply be
>> applied with =E2=80=9Cbzr merge my-issue-fix.patch=E2=80=9D.
>>
>
> I haven't seen anybody sending "bzr send" patches in the ML, so I

Perhaps they did not know or did not need to. AFAICT there isn't any
rebase feature in bzr so sending these is the only option for longer
lasting local branches.

> didn't want to introduce something new. =C2=A0Is its format compatible wi=
th
> regular patch tool?

Yes, they do include something that looks like a regular patch.
Did not try applying it, though.

Thanks

Michal


