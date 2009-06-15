Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGLZA-0004TG-Vt
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGLZ9-0004Si-A6
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGLZ4-0004Pw-Lr
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:14 -0400
Received: from [199.232.76.173] (port=46759 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGLZ4-0004Ph-FM
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:10 -0400
Received: from mail-fx0-f216.google.com ([209.85.220.216]:46111)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGLZ4-0001ws-4K
	for grub-devel@gnu.org; Mon, 15 Jun 2009 19:26:10 -0400
Received: by fxm12 with SMTP id 12so1884346fxm.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 16:26:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=dQtu7uxbLJqCGdzmSPsAYU2c/3QgjnUyL3BONS610Gk=;
	b=oP5RDRgu1Eut9iOlL10ygFky1DcmcQxPNrLrWg+TayROrFpsVyneMNtSwJDSNeFRbK
	LdWasxgrqqfkZGH8r6gGey6Rubey6UJTTrJ2HTh5v2Q/bYrUGTJgd5tauSnmvNBnft35
	pqSmM3ks6sRJRL/wGjzqnOBwIAw9KyE7RPgOk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=QB7CYRPXzxQgc6FZHSZ1Rh3RK6GuMikM9p3Lpm7MWR1HkZe8aVZkKk/TF/zApipd3r
	uT8t0HkTMqFePWrqydBPF3QncQUctN+DwWTGYER4Okdc//T7tuucj1sDSKY8fS620mSM
	rTHl1q96sJBSed2ktK9MP66CtLVZ4rXOmztek=
MIME-Version: 1.0
Received: by 10.204.100.10 with SMTP id w10mr7586602bkn.211.1245108369264; 
	Mon, 15 Jun 2009 16:26:09 -0700 (PDT)
In-Reply-To: <d7ead6de0906100111l1ac7854an72b3f5ab9ce03cdc@mail.gmail.com>
References: <d7ead6de0906091123j5a1269b4h395cd212e5e2213a@mail.gmail.com>
	<1244575428.4408.26.camel@mj>
	<d7ead6de0906091355u30034578g1fa5e14df27e035@mail.gmail.com>
	<1244584096.3467.4.camel@mj>
	<d7ead6de0906100111l1ac7854an72b3f5ab9ce03cdc@mail.gmail.com>
Date: Tue, 16 Jun 2009 01:26:09 +0200
Message-ID: <d7ead6de0906151626m2184b6e1x5a8f9a6bca533010@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] probe command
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
X-List-Received-Date: Mon, 15 Jun 2009 23:26:15 -0000

Comitted

On Wed, Jun 10, 2009 at 10:11 AM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Tue, Jun 9, 2009 at 11:48 PM, Pavel Roskin<proski@gnu.org> wrote:
>> On Tue, 2009-06-09 at 22:55 +0200, Vladimir 'phcoder' Serbinenko wrote:
>>
>>> > --target=3Dpartmap doesn't work on whole disks.
>>> It was the intent. I'm norking on nested partitions and consider the
>>> following situation:
>>> hd0 is subdivided by pc partmap into
>>> hd0,1 - linux
>>> hd0,2 - solaris which is subdivided by sun partmap into
>>> hd0,2,1 - root
>>> hd0,2,2 - swap
>>> Then
>>> probe -p hd0 gives "none"
>>> probe -p hd0,2 gives "pc"
>>> probe -p hd0,2,2 gives "sun"
>>> another possibility would be
>>> probe -p hd0 gives "pc"
>>> probe -p hd0,2 gives "sun"
>>> probe -p hd0,2,2 gives "none"
>>> I don't have strong preference for one or other option but it can't
>>> say "pc" on both hd0 and hd0,1
>>
>> I think it the concept is not obvious to the user, maybe we could omit
>> that functionality? =A0Are you going to use it anywhere?
> The idea was to give the scriptwriters more possibilities for
> autoconfig. There is normally no reason for an end user to use this
> functionality at all but it may be useful in writing automated scripts
> for usage on e.g. rescue CD
>>
>>> P.S. could you improve & commit your target libc patch?
>>
>> I'm looking at it now, but it will take some time. =A0I've just noticed
>> that I didn't post another patch that is required for correct
>> implementation (AC_CHECK_FUNCS doesn't work if the target headers are
>> missing). =A0Also, I want to eliminate GRUB_SOURCE, at least from the
>> configuration scripts.
>>
>> --
>> Regards,
>> Pavel Roskin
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



--=20
Regards
Vladimir 'phcoder' Serbinenko


