Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfM7e-0003V2-F0
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 19:05:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfM7b-0003SN-Hm
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:05:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfM7W-0003Ks-Qi
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:05:11 -0400
Received: from [199.232.76.173] (port=48887 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfM7W-0003Ki-MP
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:05:06 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:49935)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfM7W-0002ij-Fq
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:05:06 -0400
Received: by ewy7 with SMTP id 7so1978824ewy.31
	for <grub-devel@gnu.org>; Sun, 23 Aug 2009 16:05:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZEDC4TAnoUxZXkKN6x7bV3JKZH/D3Y5TebwqwnCH2Io=;
	b=PpvS9KiEVFlrr2DU85miZUFt7Fx6xPPIEmUJH4XEQFv+UJgNWUxnfQOqGZACftMOd2
	Fquv7mi/JstE0o8VU9GZxd59qj8B823W5hcbqEp70HeIvO7EDj+vfFxIupUBC1rCmO+u
	4CIf6Sxg++7+Cr4/py6ONHHCE3LPFyXXlavcs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=QeLXWaEXH3nQWVxm574du0MuiCfMTGF4i7B9u+1IN1W7S/A/xKn2mlgYJI99TBwUci
	tlDy+FBWcPJD+N7rh5cLH4ohtmup1tN0IxZpPbBjXx8LLcPSyUFbTPKySY8FIqCaPss1
	ocqSTUvv5LTkztoSJrQVMFrTBOOGHC6t2+k9s=
MIME-Version: 1.0
Received: by 10.210.126.11 with SMTP id y11mr4103509ebc.42.1251068705270; Sun, 
	23 Aug 2009 16:05:05 -0700 (PDT)
In-Reply-To: <20090823230306.GB26040@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090823225623.GD25769@thorin>
	<d7ead6de0908231600i59ece12dse93e6b6160a2e4ef@mail.gmail.com>
	<20090823230306.GB26040@thorin>
Date: Mon, 24 Aug 2009 01:05:05 +0200
Message-ID: <d7ead6de0908231605w1d726f13rdc2c4c7add798471@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Sun, 23 Aug 2009 23:05:12 -0000

On Mon, Aug 24, 2009 at 1:03 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Mon, Aug 24, 2009 at 01:00:06AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> On Mon, Aug 24, 2009 at 12:56 AM, Robert Millan<rmh@aybabtu.com> wrote:
>> > On Mon, Aug 24, 2009 at 12:46:29AM +0200, Vladimir 'phcoder' Serbinenk=
o wrote:
>> >> Why is it still asm? It can be done easily in C.
>> >> Actually here we have 2 extremes: nice code (C, transform to nice
>> >> flags (only one shift or 2 conrols and alts)) or small code (asm,
>> >> crude value). Where we choose the compromise is a question for
>> >> maintainer, not me.
>> >
>> > Nice code, please. =A0We're pressed for space, but not *that* much.
>> >
>> > Besides, we can't use this asm code as-is, unless we get word from the
>> > people who wrote it (Colin wrote most of the patch, but not this).
>> >
>> In this case we don't need asm at all.
>
> I didn't look much into this. =A0I thought there was a new BIOS call bein=
g
> introduced?
>
In first version of patch yes but in the second version just checks a
value in memory


--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


