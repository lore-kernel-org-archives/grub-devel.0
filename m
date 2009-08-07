Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNS7-0005T0-6U
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNS5-0005Sd-UK
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNS2-0005R7-2W
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:37 -0400
Received: from [199.232.76.173] (port=44812 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNS1-0005Qx-Kp
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:33 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:58843)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MZNS1-0001i4-5h
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:17:33 -0400
Received: by fxm1 with SMTP id 1so1065797fxm.31
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 04:17:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=f85qppf4PinPsFM4grzVhPVVJWBvhbI+TSGlyZIRNoQ=;
	b=CeZkC5X8+kj3jHhPDbipgb0HamRdYocukc3a7PUCfrElh/rDWrJR3Ln9mKzr1+i4hT
	q9i+59lDFTBGFZNJSCVLQEyBSVKZsoyOuyeKx882i+jdJBPyTsDPv+KPKS1muWVO/rct
	cuiXBg22+pGnBPWTozs6je/6FWHhQoIToXFNg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=L0OT+pyb9YUZmnl3I+tcZr5w1ZLs1lFh2d9I6ekbTvae+hY4DRb6lIp0PgvWn+7LuI
	1siGvQ1ySeheF84rCR0iY7sNK4xhG2EInLtNzIvqqwcGh/Auac8F0bT4RbMX7ZYx2tqH
	gCUYm2Uc/eAVWqzs6hIeB8P314zu7+iS5x8GA=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.54.1 with SMTP id c1mr870545fga.23.1249643850853; Fri, 07 
	Aug 2009 04:17:30 -0700 (PDT)
In-Reply-To: <20090807105810.GB6695@thorin>
References: <20090802232422.GA23320@thorin> <20090804192715.GA14820@thorin>
	<d7ead6de0908041309v888c2ael39c9e51906a1083@mail.gmail.com>
	<4A791A24.8050602@t-online.de> <20090807105810.GB6695@thorin>
Date: Fri, 7 Aug 2009 13:17:30 +0200
X-Google-Sender-Auth: 454e2960afb6293e
Message-ID: <a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Fri, 07 Aug 2009 11:17:38 -0000

2009/8/7 Robert Millan <rmh@aybabtu.com>:
> On Wed, Aug 05, 2009 at 07:35:32AM +0200, Christian Franke wrote:
>> Vladimir 'phcoder' Serbinenko wrote:
>>> On Tue, Aug 4, 2009 at 9:27 PM, Robert Millan<...> wrote:
>>>
>>>> After thinking a bit about this, I don't think we want this command in
>>>> its current form.
>>>>
>>>> The problem is it is misleading. =C2=A0It leads the user to think it c=
an load
>>>> ntldr as a standalone file, but in fact it is reading the PBR behind t=
he
>>>> scenes.
>>>>
>>>>
>>> I don't think it's of any problem since ntldr uses this PBR only as
>>> superblock to identify the partition. As such I would rather consider
>>> this loading as a special case of passing $root, just the form of it
>>> is a bit weird
>>>
>>>
>>
>> Agree.
>>
>> A 'ntldr' or 'chainloader --ntldr' command is not mandatory. But it is
>> 'nice to have' because it allows to boot even if the boot code (6
>> sectors) in the area behind the PBR is not present for whatever reason.
>> See my previsions mail with the test case.
>
> Ok. =C2=A0Should we settle with 'ntldr' or 'chainloader --ntldr'? =C2=A0I=
n either case,
> we should try making them share the code (with ifdef trick if necessary),=
 but
> I'm not completely sure. =C2=A0Will users be confused if they put ntldr i=
n an
> unrelated partition and try to boot their Windows using it? =C2=A0If ntld=
r may
> hang or crash because of it, then I would go for 'chainloader --ntldr' an=
d
> if it fails with a nice error then 'ntldr'.
>
> Thoughts?
>

ntldr is a boot loader like any other and it needs its configuration
and support files to work. Without them it fails (not sure how) but
that is not unexpected.

The Microsoft code for loading ntldr is broken wrt disk geometry so
replacing the MS loader with a grub chainloader option might allow
booting a disk taken from a system where the BIOS interprets the disk
geometry differently. This needs some testing, though.

Thanks

Michal


