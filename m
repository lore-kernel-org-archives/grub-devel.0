Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh8GM-00005w-I4
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 16:41:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh8GK-0008W2-JR
	for grub-devel@gnu.org; Fri, 28 Aug 2009 16:41:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh8GG-0008Sc-RC
	for grub-devel@gnu.org; Fri, 28 Aug 2009 16:41:32 -0400
Received: from [199.232.76.173] (port=34272 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh8GG-0008ST-Kx
	for grub-devel@gnu.org; Fri, 28 Aug 2009 16:41:28 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:54449)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh8GG-0007DJ-5b
	for grub-devel@gnu.org; Fri, 28 Aug 2009 16:41:28 -0400
Received: by bwz22 with SMTP id 22so2153903bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 13:41:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Epa0w8X8R+on2Ke1GdCXnl352zbFAKg2yWZ9ttc6EKU=;
	b=LTqk2FIqd+Jjg0gpjsxH9gzi8WI82rLHvNB6djuf3NGTBlOBZJttBJNNBJnLmJZzBQ
	wYg1QKT/0FF7kjZFjM8U/yZw+YtSDqJbGomHthIFFEM55CKL7Z5fwcyC+yGotnT7GlCy
	eYcHKrVwOzhfieksoAmWDxqmRMfrbOEyNyGac=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=WpNGf15dPOpUQKPeaWrKXbogow/Px+Ddguaey7ZIKFcljZjPV2NoUPNiEZD4qxriwD
	eHx9xbl/50e4Fd1NhqHvCs2BQ78Fjd4SvJ4YnSh/vhXB/XPVFvLbcHAkNPu5+judQ/RY
	+2X7kuwQZTlqH5G4TjoEJoVjx3FEZ7+67w5fA=
MIME-Version: 1.0
Received: by 10.204.11.9 with SMTP id r9mr1319288bkr.34.1251492087041; Fri, 28 
	Aug 2009 13:41:27 -0700 (PDT)
In-Reply-To: <20090716155631.GE6771@thorin>
References: <d7ead6de0907151351y302c59c3xed2c4aaf6bc9c75f@mail.gmail.com>
	<20090716155631.GE6771@thorin>
Date: Fri, 28 Aug 2009 22:41:27 +0200
Message-ID: <d7ead6de0908281341q24625c95g26cc2f6748f5356b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] reset USB controller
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
X-List-Received-Date: Fri, 28 Aug 2009 20:41:32 -0000

On Thu, Jul 16, 2009 at 5:56 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Jul 15, 2009 at 10:51:55PM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Hello, some BIOSes don't conform semaphore specification about handing
>> over the control on UHCI and/or EHCI controller. Most OS cope with it
>> by taking ownership regardless after some timeout. This however
>> increases booting time. Also some OSes don't cope with this quirk
>> correctly and are unable to access some devices. Here is a module to
>> forcibly remove BIOS ownership without timeout. It adds 2 commands:
>> ehcireste and uhcireset. I choose to name both functions analogously
>> even if actually only UHCI is really reset
>
> Is there some way we can make this simpler without compromising on boot
> speed? =A0Adding more setup burden to the user should be the last ressort
> IMO.
>
The only way I can think of is to have a quirk list. Most OS deal with
this situation properly and increased boot time by one up to few
seconds because of buggy BIOS is an acceptable compromise. This patch
is mainly as a optimisation trick if user knows about the problem.
Another usage is if OS doesn't deal with situation correctly. With
such OSes (I'm aware about some kinds of Darwin unless USB drivers are
corrected and not official from Apple) normal reaction would be to do
the long reset procedure but experience with USB drivers show that
fixing one thing may bring another bug. Once we have reliable USB
drivers we could just use their (long) ownership acquire function and
have an environment variable to do it hard and fast way.
If you consider this patch too hackish it can stay in my repo and
people who really need can be said to use my repo or external module.
If you consider this tweak possibility reasonable we can merge it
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


