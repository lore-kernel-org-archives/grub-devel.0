Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXuEM-0000qm-OY
	for mharc-grub-devel@gnu.org; Mon, 03 Aug 2009 05:53:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXuEK-0000pH-0x
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:53:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXuEE-0000nV-Q9
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:53:18 -0400
Received: from [199.232.76.173] (port=52542 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXuEE-0000nO-5a
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:53:14 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:48317)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXuED-0002NU-NE
	for grub-devel@gnu.org; Mon, 03 Aug 2009 05:53:13 -0400
Received: by fxm26 with SMTP id 26so752559fxm.42
	for <grub-devel@gnu.org>; Mon, 03 Aug 2009 02:53:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=diLhsEMVxkSEFrb82johIINSrmVgnWqOPsnGRglaI9E=;
	b=AyDOyaQSBFeSwmxvp8wbqKjZQ6EigBeJC6l8i+QMiHLN7AG8HkqAN7QTPWT6UCuAMt
	hxiHyEJsx94Bs84BbHhnaRTOYgt8Ax231lQ1b9xjAskUXx2WBJZ8/38wzR26HCTHSQfp
	g9gDbIwnrERQNp6MVpBjf3aHZVhlUZdoyrprE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=W7jlI2KmQTL6Syx8n1PW7nrltbgMQLaJAdHZvLRC5BITQTzwybMm5w21A/+ohCV3rs
	BgUPwBoGvqFFvfZUQntECBd1l4ztG5lon+q6PnyjkNzMhjSEyLO7I4fbYhRaDHZRIDal
	szT8fR+ld7fvxwd5G0dT1fDEzoUdAm3iplbM8=
MIME-Version: 1.0
Received: by 10.204.116.15 with SMTP id k15mr3931101bkq.118.1249293189496; 
	Mon, 03 Aug 2009 02:53:09 -0700 (PDT)
In-Reply-To: <1MXtv1-0mkKXY0@fwd00.aul.t-online.de>
References: <20090731144632.GA14036@thorin> <4A7337AE.5020505@t-online.de>
	<20090801142523.GB22989@thorin> <4A745A06.4010604@t-online.de>
	<20090802213111.GB15139@thorin> <1MXtv1-0mkKXY0@fwd00.aul.t-online.de>
Date: Mon, 3 Aug 2009 11:53:09 +0200
Message-ID: <d7ead6de0908030253o60e752f5r63be4966a1905904@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-pe2elf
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
X-List-Received-Date: Mon, 03 Aug 2009 09:53:20 -0000

On Mon, Aug 3, 2009 at 11:33 AM, Christian
Franke<Christian.Franke@t-online.de> wrote:
> Robert Millan wrote:
>> On Sat, Aug 01, 2009 at 05:06:46PM +0200, Christian Franke wrote:
>> >
>> > Since ~r1584, util/grub-* could be build and run on Cygwin. Commit
>> > r1726 added support to build kernel and modules on Cygwin.
>> >
>>
>> There has to be more to it. =A0I know you were using GRUB on Cygwin
>> before that commit. =A0Was this kludge being used since the beginning?
>
> I'm using GRUB on Cygwin since 'somewhat' before I announced the first
> patch 2007-10-16:
> http://lists.gnu.org/archive/html/grub-devel/2007-10/msg00071.html
>
> This version used the hack in grub's ELF-loader already discussed. It
> also contained some non Cygwin related fixes found during testing.
>
> The grub2 package in the Cygwin distro from 2008-03-30 was based on this
> private branch merged to 1.96+epsilon.
>
>
>> What are the other options?
>>
>
> I don't know.
>
> Waiting until someone fixes BFD or maintains a Linux cross-compiler
> package for Cygwin (which cannot be build OOTB, it requires build steps
> on Linux) may last until time_t wraps around and is IMO not an option
> :-)
>
> Even the isolation of grub-pe2elf in a separate package would not help
> much, because the linker script and some support in the build system
> would be still needed in the grub2 tree.
>
I personally think this is a hassle for nothing: we already have a
working cygwin toolchain. While I acknowledge it's not perfect it
works. And I propose not to touch it until it gives any maintainance
or technical problem. When it does then we may consider dropping or
limiting cygwin support. Until then this discussion is a waste of time
(IMO)
> --
> Regards,
> Christian Franke
>
>
>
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


