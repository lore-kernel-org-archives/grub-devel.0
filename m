Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh3aM-0003fl-Bs
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 11:41:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh3aK-0003dH-Hq
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:41:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh3aF-0003Vl-As
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:41:51 -0400
Received: from [199.232.76.173] (port=45389 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh3aF-0003VK-4n
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:41:47 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:35191)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh3aE-0008Ph-Ii
	for grub-devel@gnu.org; Fri, 28 Aug 2009 11:41:46 -0400
Received: by bwz22 with SMTP id 22so1981570bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 08:41:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=LoPsFWzu9qlR0ZdmJvOzzj0n79iRkPP6Qe+rnnrUGKw=;
	b=aDslQG5uxj+Dl/dPOIyUsFxBdySJUQoCeolDcKytISAQu2T5WNNK1FejG8mGIF1Ls4
	x/tSR7WMxo16YlhQa82FXUseEz9Eu4BUbP8Xc9yk/U9mC9ypNLIWsEL+GmGmYWQLPr39
	M+0w2fFaYdeYHCu7CewoVXB8ltoqAgdZhJgec=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mHmEaWLYZpqMSfYd2/LntJtY7yU9apcOFWkHLJoPVMOoR8I2JvrtWQZoxYaH+yzBO3
	vl/aFhuW2G/eB3sy+NSjkrvz87042vtUPoM+2dJ2xrZGMkYx3D063anTEpQ1DrGH0qgf
	LbtvlNOlFcmApIPCYh92l/eOUb2xJVAUVoGsw=
MIME-Version: 1.0
Received: by 10.204.153.13 with SMTP id i13mr1023503bkw.161.1251474105094; 
	Fri, 28 Aug 2009 08:41:45 -0700 (PDT)
In-Reply-To: <20090828124803.GC15030@thorin>
References: <20090825211317.GA23440@thorin>
	<793523500908262120t65a88100y25f6c5e75a4979e0@mail.gmail.com>
	<20090828124803.GC15030@thorin>
Date: Fri, 28 Aug 2009 17:41:45 +0200
Message-ID: <d7ead6de0908280841m29e4640bn5d8100856370f324@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove framework for external modules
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
X-List-Received-Date: Fri, 28 Aug 2009 15:41:52 -0000

On Fri, Aug 28, 2009 at 2:48 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Aug 26, 2009 at 09:20:58PM -0700, Joe Auricchio wrote:
>> On Tue, Aug 25, 2009 at 14:13, Robert Millan<rmh@aybabtu.com> wrote:
>> >
>> > My bad...
>> >
>> > When I proposed adding a framework for building GRUB modules externall=
y, I
>> > was expecting it would end up being used. =A0I had grub-extras in mind=
.
>> >
>> > But it became much simpler and straightforwarded to build grub-extras =
by
>> > overlaiing it into GRUB tree and doing a one-line change in GRUB Makef=
ile.in.
>> >
>> > So I wonder if there's anyone reliing on this. =A0I believe there isn'=
t, and I
>>
>> I'm using it.
>>
>> I am (my employer is) writing a set of modules to make grub do
>> something it doesn't do yet. My employer prefers that I not discuss
>> details at this time.
>>
>> I really like keeping the module code completely separate from the
>> common grub code. If the external build stuff goes away, I can work
>> around it, but it's not preferred.
>>
>>
>> > noticed that it's a nuissance because it installs headers in /usr/incl=
ude which
>> > may later be dragged in to a newer version of GRUB, causing breakage.
>>
>> I don't need headers in /usr/include. In fact I am happy with an -I
>> flag pointing to the grub source dir. I vote we stop installing the
>> headers.
>>
>> > So I admit having a bad idea and propose to undo it. =A0Maintaining fe=
atures is
>> > costly, we should only maintain features that are useful.
>>
>> I understand this and I agree completely. But it doesn't seem to cost
>> us anything *right now* to keep build_env.mk and the 'idea' of
>> external modules. Can we leave this code alone until a real problem
>> appears? I don't think it's hurting anyone right now?
>
> Only the headers are problematic.
>
> As for the rest, I suggest you look at how grub-extras does this now, but
> if you still need this I don't mind keeping it around.
>
> Do you mind if we stop installing headers then?
>
What about installing headers in a non-standard directory? And what do
we do with multiboot.h and multiboot2.h?
>> (footnote) We are applying GPL license to these modules, but they'll
>> never end up in the grub tree. Our requirements are too weird. You
>> won't want to merge this code, believe me.
>
> I understand. =A0Good luck with it!
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


