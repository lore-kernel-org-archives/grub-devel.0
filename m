Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWDgg-0000pN-3C
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 14:15:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWDge-0000nH-8B
	for grub-devel@gnu.org; Wed, 29 Jul 2009 14:15:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWDgY-0000jt-JH
	for grub-devel@gnu.org; Wed, 29 Jul 2009 14:15:35 -0400
Received: from [199.232.76.173] (port=39949 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWDgY-0000jo-F0
	for grub-devel@gnu.org; Wed, 29 Jul 2009 14:15:30 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:33813)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWDgY-0004vo-1D
	for grub-devel@gnu.org; Wed, 29 Jul 2009 14:15:30 -0400
Received: by fxm1 with SMTP id 1so146834fxm.31
	for <grub-devel@gnu.org>; Wed, 29 Jul 2009 11:15:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=PUL22pGy9dkIKzaEKj3wf0b++gi8oNoAXzc9QvD3dGY=;
	b=ay0LL7M9rpev0VLsvNbxyXfV/V2XkJG82q0pUESMF2gx403C8ES3z7xIzK2HYtaiaJ
	0uQNo1/PITUT0Tmix0BtfcngoPox+hKpkBQ1X8jMLuyQIm0Ott5Krb5UboNoQ/cIC5Ge
	9vxSbds/9m+FqzyrkM/KHRjvqWPJajCMJ7OyA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=SXffg8yob/mFq7+z7vDhYbzFhkUrb9NhQe2H8NI81PMLVJ5iC0zQqdFenALplZHPBT
	p9o2xYphuKOL+inK8b6wIcMw97s3L5a/LlsgtzSJyhGRnzcXuxPmFvGn6Cy0VQL83w0E
	WjaA94jmMMNvFYpsOXKZmdtLny1t1G8/Ppkpg=
MIME-Version: 1.0
Received: by 10.204.54.198 with SMTP id r6mr60954bkg.191.1248891328809; Wed, 
	29 Jul 2009 11:15:28 -0700 (PDT)
In-Reply-To: <d7ead6de0907281410y584535g9d8bfdc464b51701@mail.gmail.com>
References: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
	<20090728181657.GL32726@thorin>
	<d7ead6de0907281410y584535g9d8bfdc464b51701@mail.gmail.com>
Date: Wed, 29 Jul 2009 20:15:28 +0200
Message-ID: <d7ead6de0907291115w6e969850n24ede6a635d548b4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Support Apple partition map with sector size different 
	from 512 bytes.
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
X-List-Received-Date: Wed, 29 Jul 2009 18:15:36 -0000

On Tue, Jul 28, 2009 at 11:10 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Tue, Jul 28, 2009 at 8:16 PM, Robert Millan<rmh@aybabtu.com> wrote:
>> On Tue, Jul 28, 2009 at 12:40:32PM +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>>> --- a/partmap/apple.c
>>> +++ b/partmap/apple.c
>>> @@ -30,6 +30,7 @@ struct grub_apple_header
>>> =A0 =A0/* The magic number to identify the partition map, it should hav=
e
>>> =A0 =A0 =A0 the value `0x4552'. =A0*/
>>> =A0 =A0grub_uint16_t magic;
>>> + =A0grub_uint16_t blocksize;
>>> =A0};
>>
>> Did you confirm that the presence of this member is not version-dependan=
t?
>>
> I read about it in a pretty old document
> http://developer.apple.com/documentation/mac/Devices/Devices-121.html.

This document is from 3 JUL 1996. When I tried create anything older
in emulator I invariantly got an unpartioned image. This may however
be an emulator artifact. Additionally we don't support Old World ROM
and New World ROM was introduced around 1998
> I will do further research as time permits
>> --
>> Robert Millan
>>
>> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when=
 (and
>> =A0how) you may access your data; but nobody's threatening your freedom:=
 we
>> =A0still allow you to remove your data and not access it at all."
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


