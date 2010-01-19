Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXFZ1-0003km-Ra
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 10:00:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXFYz-0003kY-NR
	for grub-devel@gnu.org; Tue, 19 Jan 2010 10:00:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXFYt-0003jp-6K
	for grub-devel@gnu.org; Tue, 19 Jan 2010 10:00:11 -0500
Received: from [199.232.76.173] (port=54504 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXFYs-0003jm-Ut
	for grub-devel@gnu.org; Tue, 19 Jan 2010 10:00:06 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:55086)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NXFYq-0005K9-3u
	for grub-devel@gnu.org; Tue, 19 Jan 2010 10:00:05 -0500
Received: by bwz19 with SMTP id 19so2421401bwz.8
	for <grub-devel@gnu.org>; Tue, 19 Jan 2010 07:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=KQq9eXhun/qi8gmUesCybdTKTgJFNDBgRN/pfvB+ijo=;
	b=UPz2Ih4NkfpzSeSLbFsJXBNWE5QorQFjGnwYaDmZS6Spj4VQmt2Acpz+fxp5p8mhtb
	T1IFmYx8YFw30rwlJ8K8tXUxzgDARVmUsXZSwCnisNx2a9p0uWNtJ+u/3edKZsF7cTF+
	/0t81lMKE+FcQgbEHby+uvZ7J4+v8kUoR93Jw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=f+1pHeLAGDwlybuHPSDOgsR/O8Mp5De4xg6gdkfUn5NLerL6WaDIXJiZJ7tS4TevRT
	5JRKosnlHhDrJOPAZEkAISNdtc/lPPuEvTS+WxAHOeNlsAF5aJ36mZIIl8lirhw21ulQ
	lyxBhF5F1s37KAbHTdUod59zO8CjNsZQk8YVY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.153.133 with SMTP id z5mr843130hbb.88.1263913200143; Tue, 
	19 Jan 2010 07:00:00 -0800 (PST)
In-Reply-To: <20100119064959.315b5c14@svelte>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com> 
	<20100118094915.342a0469@svelte>
	<d019d53c1001182021s71dc9688v9fb34b84e0fd0e1b@mail.gmail.com> 
	<a5d587fb1001190252g466c5d11xb9069dfac394207b@mail.gmail.com> 
	<20100119064959.315b5c14@svelte>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Tue, 19 Jan 2010 15:59:40 +0100
X-Google-Sender-Auth: 23c99f70064316b2
Message-ID: <a5d587fb1001190659r6016f8f6gddf6621bd2b22643@mail.gmail.com>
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
X-List-Received-Date: Tue, 19 Jan 2010 15:00:14 -0000

2010/1/19 Colin D Bennett <colin@gibibit.com>:
> On Tue, 19 Jan 2010 11:52:27 +0100
> Michal Suchanek <hramrach@centrum.cz> wrote:
>
>> 2010/1/19 BVK Chaitanya <bvk.groups@gmail.com>:
>> > On Mon, Jan 18, 2010 at 11:19 PM, Colin D Bennett
>> > <colin@gibibit.com> wrote:
>>
>> >>>
>> >>> # create a patch and send to mailing list
>> >>> grub$ bzr diff -r submit: > ~/my-issue-fix.diff
>> >>
>> >> Why not use =E2=80=9Cbzr send -o ~/my-issue-fix.patch=E2=80=9D to cre=
ate a merge
>> >> directive+patch+revision bundle? =C2=A0The benefit of bzr send over
>> >> plain bzr diff is that individual revisions within the change are
>> >> preserved, which can provide richer history. =C2=A0Merge directives c=
an
>> >> simply be applied with =E2=80=9Cbzr merge my-issue-fix.patch=E2=80=9D=
.
>> >>
>> >
>> > I haven't seen anybody sending "bzr send" patches in the ML, so I
>>
>> Perhaps they did not know or did not need to. AFAICT there isn't any
>> rebase feature in bzr so sending these is the only option for longer
>> lasting local branches.
>
> There is actually a =E2=80=98rebase=E2=80=99 plugin for bzr (=E2=80=9Cbzr=
 branch lp:bzr-rebase
> $HOME/.bazaar/plugins/rebase=E2=80=9D to install for a user). =C2=A0I'm n=
ot sure how
> =E2=80=98bzr send=E2=80=99 is in some way more useful if a rebase operati=
on was not
> available, however.

It contains the revision bundle.

With rebase you can send a series of patches which apply on the latest
trunk and each have their own description.

Failing to rebase you get only one huge merged patch and have to rely
on the revision bundle to provide the description and separation of
the changesets.

Thanks

Michal


