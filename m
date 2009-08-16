Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MclW5-0000Le-QJ
	for mharc-grub-devel@gnu.org; Sun, 16 Aug 2009 15:35:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MclW3-0000JV-UE
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:35:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MclVz-0000Ez-5V
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:35:43 -0400
Received: from [199.232.76.173] (port=34070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MclVy-0000Ee-Tx
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:35:38 -0400
Received: from mail-fx0-f219.google.com ([209.85.220.219]:45955)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MclVy-0003JJ-DM
	for grub-devel@gnu.org; Sun, 16 Aug 2009 15:35:38 -0400
Received: by fxm19 with SMTP id 19so2085688fxm.2
	for <grub-devel@gnu.org>; Sun, 16 Aug 2009 12:35:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uKEVRlEWzf20EfSH9gnh1yoFYpbBKspc+2f8PDhC2Qk=;
	b=rfylv8a79Y0oxaEVpRdxJmyf4dbY1nqJNe4ca1ejJCG7lAdKYYQ0F6bKKIgYBhaPWs
	zA4gcMHHKwM/A/nJY2PHROjwYCbc0KtkdfRpagb4GTSMWJ5WVV9MHppc3QB1xlEGGo3n
	IJrjn1GRxmG2k6t0hPMQIOsSZ5R+wsJHlmdCY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=NpU62cwmW0XMOCNCpOltdVcTCEAklpQ1Gn5H4qIvphEdtsSsV8OYswmSWsD0RjEjsZ
	eyYsy45qp8W4MSEBk37rPT47iRYRYTT0rLMD+4vuPZ2dZsMwOK+3kXAdOdhg4iFYKQBm
	UAdImk97dZgrdAeF7ioiWlg8+GgcpK1l5aNaM=
MIME-Version: 1.0
Received: by 10.204.8.151 with SMTP id h23mr2256246bkh.194.1250451337282; Sun, 
	16 Aug 2009 12:35:37 -0700 (PDT)
In-Reply-To: <d7ead6de0908131401w6d83f7ccyc35e5b803db98680@mail.gmail.com>
References: <d7ead6de0908120545ma1e2035if4248641efc6381e@mail.gmail.com>
	<20090813204844.GL22130@thorin>
	<d7ead6de0908131401w6d83f7ccyc35e5b803db98680@mail.gmail.com>
Date: Sun, 16 Aug 2009 21:35:37 +0200
Message-ID: <d7ead6de0908161235l4603af13iddffb535df0f5a4c@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFT] Re: Policy-based memory allocations (was Re: RFC: 1.97
	roadmap)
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
X-List-Received-Date: Sun, 16 Aug 2009 19:35:44 -0000

I have this "thingie" available at my git branches mm and mm+move but
it needs more testing. Unless it's tested enough it should be
postponed and not included in 1.97.
Actually I don't understand why it was proposed to include it in 1.97
at all - it changes memory management, bugs in it are likely to be
critical and benefit is only smaller core. If it was up to me I would
just postpone it. But it's possible to put it in 1.97 if someone tests
it enough.
Personally I think nested partition patch should go in 1.97 since it's
more tested and provides useful feature namely: (together with 2
smaller patches) ability to boot solaris.

On Thu, Aug 13, 2009 at 11:01 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>> But available memory is several orders of magnitude bigger than the larg=
est
>> block a loader will need. =A0So is this really an issue?
> It's not always the case. Two examples
> 1) Solaris. At least some distributions of solaris use a big (70 MiB
> compressed, around 200 MiB compressed) initrd which has to be loaded
> as multiboot module in a single chunk. This puts biggest needed chunk
> in the same order of magnitude as RAM available on some smaller
> systems.
> 2) XNU hibernating. It requires booter to load hibernating image in a
> single chunk. Even though it's compressed it can easily be 50% of
> total RAM or more
>>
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


