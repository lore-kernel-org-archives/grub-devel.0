Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M18vK-0004F4-Vw
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 20:54:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M18vJ-0004Eq-Ab
	for grub-devel@gnu.org; Mon, 04 May 2009 20:54:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M18vH-0004Ee-Le
	for grub-devel@gnu.org; Mon, 04 May 2009 20:54:16 -0400
Received: from [199.232.76.173] (port=32829 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M18vH-0004Eb-Hr
	for grub-devel@gnu.org; Mon, 04 May 2009 20:54:15 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:50530)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1M18vH-0008TD-1K
	for grub-devel@gnu.org; Mon, 04 May 2009 20:54:15 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1255730fga.7
	for <grub-devel@gnu.org>; Mon, 04 May 2009 17:54:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=wvTvzsq/0JoqxGlAKj/jie2rCoFe1b8UPDwG20CdZPU=;
	b=N8c02rSXMfG8d8dl+MHvbJ5/Kq+q1dJVrmmtiwHs9GZlEpj3aFNrMH2uHdM/ojhsZL
	RPC3OHfa8vgPELWQNANQFcf+YBSCzcSrP2tUDM1Pjhix/Gs662tQi42gx2RXgE+5FFNa
	oUh2cowW9/XI4trToRJYVkB97F2EUZgESdQrs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=cIyE+FGvzNRwZWjnR/lT+JTBLIfmXJABrDlV0l4Nm2llwvF78lAdj+5Ezx05D1K2qe
	FACOZd0p43WbVShx2V1SbUteg66GMuQfJvXGwXmG0CURPewaEudDI5/KHlt1W45qhBSS
	drQ332vgRXsqFoVkoW1KNXj/75Ggx2LgV0hs0=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.90.2 with SMTP id n2mr6495544fgb.61.1241484850928; Mon, 04 
	May 2009 17:54:10 -0700 (PDT)
In-Reply-To: <20090504203911.GC6649@thorin>
References: <20090504192725.GA19518@thorin>
	<ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
	<20090504203911.GC6649@thorin>
Date: Tue, 5 May 2009 02:54:10 +0200
X-Google-Sender-Auth: 3ab220b00334c394
Message-ID: <acc911d90905041754s6c42d73ejc8bb8def0921569c@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-dumpbios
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
X-List-Received-Date: Tue, 05 May 2009 00:54:17 -0000

It is kinda documented on ubuntu-forums I think ... and maybe on the
list. (here) When ppl were either asked to test it or reported their
findings. I think the main use case is booting linux directly from
efi, without bios emulation mode/legacy mode. This primarily applies
to macs, though it might apply to non-mac efi machines too.
Concerning "Joe User": If someone really wants to install linux on
their mac/efi machine they're likely o.k. to run a shell script to get
a binary blob (if they want graphics accel that is)
As I see it the main reason to put this in a script is really that it
saves you unncessary trips to the wiki or other documentation sources,
where you'd end up copy n' pasting the command anyway.
So from an "end user" perspective, I'd think it'd be nice to keep it.
If/why it can't be read by grub directly I don't know. Most likely I
think because it needs a properly "initialized" video bios to work,
which is not present when grub is active.

>
> Is this use case documented somewhere (e.g. in the wiki)? =A0Then users w=
ho
> need it can learn about the procedure from the same place. =A0Also ...
>
> On Mon, May 04, 2009 at 10:28:52PM +0200, Stefan Reinauer wrote:
>> As a side note: On many machines dumping the VGA option rom like that
>> does not produce good option rom images. Many option roms are
>> self-modifying and the above method only dumps the modified variants of
>> the ROMs that are normally not good for "POSTing" a graphics card
>> anymore. They're still good for other purposes though I guess.
>
> ... as Stefan points out (thanks Stefan) this may not be so
> straightforwarded. =A0I don't think this kind of tweaking is suitable
> for a setup that "Joe user" will get by default.
>
> Btw, if the video rom can be obtained directly from memory, why doesn't
> GRUB read it in runtime instead?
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


