Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEnnX-0005HZ-0E
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 10:33:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEnnV-0005Fj-F0
	for grub-devel@gnu.org; Tue, 15 Jan 2008 10:33:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEnnT-0005Dt-Oz
	for grub-devel@gnu.org; Tue, 15 Jan 2008 10:33:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEnnT-0005Dh-LP
	for grub-devel@gnu.org; Tue, 15 Jan 2008 10:33:51 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JEnnT-0002et-AD
	for grub-devel@gnu.org; Tue, 15 Jan 2008 10:33:51 -0500
Received: by py-out-1112.google.com with SMTP id u52so2829924pyb.1
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 07:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=MJ8O1LMoZkO2+QcrQT1urh2WUASqqOkzA2daObYwfd0=;
	b=q7rKHKoI8ZQsLXxMveGcXyMt4y1HpuVw9xdBmM1AzYzkg7DPN5I2Jj4inHTQyeUvxW8/ss1E0zjX4VieSfAjdnTiLPlNCNhXYBuODvPLe5SQM1wYwyy6Jdou5qfss9LTaGzLegcbNbEsMHH2StJAG4iMQxmjCsPlPJ3G7rKBwqw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=OiBloQ4glaKNNA9ltw4XGAN91lhrXMuau1JdF/t3zwsBMBZSvsfGe5RWWDb3dgadrRdCK5Nd8NGYrsoqV2DasrnaeoyPVQKJjgHKjG1yObaHZ1j0KNngjOYpyKQbF+O8kegas0S/nQSnR+dnHuQWyXCqa9bfbRztYxqt5DYR9+g=
Received: by 10.35.84.9 with SMTP id m9mr9345654pyl.6.1200411230572;
	Tue, 15 Jan 2008 07:33:50 -0800 (PST)
Received: by 10.35.110.12 with HTTP; Tue, 15 Jan 2008 07:33:50 -0800 (PST)
Message-ID: <ca0f59980801150733x7aa53128wa65cb49f7a7d0e39@mail.gmail.com>
Date: Tue, 15 Jan 2008 23:33:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87fxwzyx9a.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712310751h3e5af8cet9a729310b008cf0b@mail.gmail.com>
	<87ir1xftyi.fsf@xs4all.nl>
	<ca0f59980801131118p636fa8d1t4c24a32972957d7c@mail.gmail.com>
	<8763xv4a7t.fsf@xs4all.nl>
	<ca0f59980801150430y2cd8b1b2l37076e2d0c670fcf@mail.gmail.com>
	<87abn71ct0.fsf@xs4all.nl>
	<ca0f59980801150557n5ac870f0ve10db27c7588d782@mail.gmail.com>
	<87fxwzyx9a.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for parser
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
X-List-Received-Date: Tue, 15 Jan 2008 15:33:53 -0000

On Jan 15, 2008 10:33 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
>
> > On Jan 15, 2008 8:41 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> >> Right.  I am completely unhappy with the lexer as it is now... :-/
> >> The main reason for writing it manually is that flex depends on all
> >> kinds of stuff I do not want in GRUB.  Like reading files, etc.
> >>
> >> Thanks a lot for fixing bugs related to scripting.  Lately I am rather
> >> busy and I was the only person who worked on it.  More testing, better
> >> error handling, etc is appriciated.
> >>
> >> I still have an unfinished "test" command on my HD.
> >
> > thanks, if there is no problem, i would commit this now.
>
> If you mean your patch, that's fine for me.  Please do not forget to
> rename script_1.  Are there any other issues I brought up?

ok, commited.

-- 
Bean


