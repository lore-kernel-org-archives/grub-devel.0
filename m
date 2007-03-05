Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HO32r-0004SD-EU
	for mharc-grub-devel@gnu.org; Sun, 04 Mar 2007 21:35:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HO32q-0004S5-9p
	for grub-devel@gnu.org; Sun, 04 Mar 2007 21:35:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HO32n-0004Rt-UH
	for grub-devel@gnu.org; Sun, 04 Mar 2007 21:35:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HO32n-0004Rq-P9
	for grub-devel@gnu.org; Sun, 04 Mar 2007 21:35:21 -0500
Received: from an-out-0708.google.com ([209.85.132.244])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HO32n-00071a-G6
	for grub-devel@gnu.org; Sun, 04 Mar 2007 21:35:21 -0500
Received: by an-out-0708.google.com with SMTP id b8so1163113ana
	for <grub-devel@gnu.org>; Sun, 04 Mar 2007 18:35:20 -0800 (PST)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=MY5IqmKm9FXfcnaIbKUNAJhGH85L8hC5ChjwHNcsGxD/++kJZMRExUky+nbUeFLlO8tweEJoTBiYD8zccIi/38/6HgyIE3jHF5hBiT4R5kPkj7DwrPKMZjBIk0RhJVFrwj1PpvYA/xSv2qa/fEnzX4VZZq46A0YmSeiapP3TqI0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=eFYWyd6Pnu+OtitZbS0lmKPJGlt22E5Hi65EEHC4E33GBfrnej24/efrCSdfIOsvxL6ByBs1kvd7v2XeW/jRkDuCi72BUGOrDKEL+BNRsY3hM98V8FTUMeVAiVajEcgSgeuOfeBQO/sggYzUWzysb/Gea7e9eVkvTXZ9i19udU0=
Received: by 10.100.13.12 with SMTP id 12mr2020613anm.1173062120804;
	Sun, 04 Mar 2007 18:35:20 -0800 (PST)
Received: by 10.100.43.5 with HTTP; Sun, 4 Mar 2007 18:35:20 -0800 (PST)
Message-ID: <9f50a7a00703041835o48a74d09g5347aa086c2d419b@mail.gmail.com>
Date: Sun, 4 Mar 2007 20:35:20 -0600
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>, okuji@enbug.org
In-Reply-To: <9f50a7a00702171439g3a741d1dm86e9a52f7221b55e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <9f50a7a00702112220u37d4a65bv24046be6e513ec76@mail.gmail.com>
	<200702142112.03511.okuji@enbug.org>
	<9f50a7a00702171439g3a741d1dm86e9a52f7221b55e@mail.gmail.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Cc: 
Subject: Re: [PATCH] [UPDATE 2] More enhanced GNU GRUB program name
	transformations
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
X-List-Received-Date: Mon, 05 Mar 2007 02:35:24 -0000

Are these patches ok? There does not seem to be much activity on the
list. Is anyone still actively maintaining grub2? Whould love to see
this and other patches I've sent to the list to be in cvs.

On 2/17/07, Jerone Young <jerone@gmail.com> wrote:
> I've created a ChangeLog entry and have attaced all the patches along
> with it in this email.
>
> On 2/14/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> > On Monday 12 February 2007 07:20, Jerone Young wrote:
> > > I accidentally sent the wrong changes in the last email. So please pay
> > > them no attention. The patches in this email are the right ones.
> >
> > Thank you for your contribution. I think your patches look good, but I would
> > like you to write ChangeLog as well.
> >
> > Okuji
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>


