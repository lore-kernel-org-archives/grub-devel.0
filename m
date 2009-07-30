Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWSOe-0007oN-E6
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2009 05:58:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWSOb-0007mH-RK
	for grub-devel@gnu.org; Thu, 30 Jul 2009 05:57:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWSOW-0007gs-P0
	for grub-devel@gnu.org; Thu, 30 Jul 2009 05:57:57 -0400
Received: from [199.232.76.173] (port=36411 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWSOW-0007gP-Fi
	for grub-devel@gnu.org; Thu, 30 Jul 2009 05:57:52 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:42419)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MWSOW-0006HP-0w
	for grub-devel@gnu.org; Thu, 30 Jul 2009 05:57:52 -0400
Received: by bwz22 with SMTP id 22so610485bwz.42
	for <grub-devel@gnu.org>; Thu, 30 Jul 2009 02:57:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=C5IVxTckS1PY3ovvU7KSqSR8dfbj/ubrwKZzOSK4sa8=;
	b=IA3r/y5LtCTkCJ0vP1aojRK/MpdjoP7uo+tLr3obeHb//LggIP3ENSoXdpjNNmS9aZ
	JDFCBcdPvQ6mMegqFbzloQ3Zzg8r1riBGZOrif/+SXhgB8n341ljjP5QPJ1J7nGD3sKZ
	7lsXw96IKsCK9GhzZVDrbEJ9XOQ3fvmmsoaDE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MrSUy5SCVKvg0ebOCNPxkbCLySIJbuhmkTVnivKq2TSOky0iqKMAsj4KOjjQ8NcONE
	n7EZQcUOTIBPVbFb7cVUWvEdipZ9+myF/tof/vRI+ycc7CHmT2MSe3fC4v06PLUtblYK
	DJUOvb5Z+U6NL1A2mIouTwfIjRgqvTiIMvRdk=
MIME-Version: 1.0
Received: by 10.204.114.194 with SMTP id f2mr985214bkq.17.1248947871016; Thu, 
	30 Jul 2009 02:57:51 -0700 (PDT)
In-Reply-To: <1248932253.19712.20.camel@ct>
References: <CC8519A0-7C50-49A5-8682-5046A23F0689@zetam.org>
	<1248932253.19712.20.camel@ct>
Date: Thu, 30 Jul 2009 11:57:51 +0200
Message-ID: <d7ead6de0907300257q70e102edufc70d1db61f7fb56@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Patch to compile boot.img properly on OSX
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
X-List-Received-Date: Thu, 30 Jul 2009 09:57:58 -0000

On Thu, Jul 30, 2009 at 7:37 AM, Pavel Roskin<proski@gnu.org> wrote:
> On Wed, 2009-07-29 at 11:14 +0200, Yves Blusseau wrote:
>> Hi,
>>
>> Pavel, is it ok to commit the patch so we can generate boot.img from
>> OSX ? (using L_ label as far as i remember).
>
> In response to that patch, I was requested to create a private grub
> repository with separate branches for every patch.
>
> I'll need to do that or write an explanation why I won't do it. =A0At the
> moment, I don't have time for either of that.
>
This wasn't specific for the patch. Neither was it a requirement, but
more an idea. It's your work and you can choose to do it the way you
like.
> I don't think it would be a good idea to commit a patch if there is a
> pending request for action and no approvals, especially since it was a
> request for testing.
>
> Besides, this patch only fixes one file. =A0We have several images that
> need the same treatment.
Since Yves is interested perhaps he could do the "dirty job" of
applying repetitive fixes and testing different images? And submit a
patch then?
>=A0Also, the problem with lnxboot.S spilled into
> the build system. =A0This will need to be cleaned up as well.
>
> --
> Regards,
> Pavel Roskin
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


