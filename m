Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MwIm9-0003zF-2R
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2009 12:57:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MwIm7-0003ya-P7
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:57:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MwIm3-0003wA-7m
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:57:03 -0400
Received: from [199.232.76.173] (port=57893 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MwIm3-0003w6-3N
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:56:59 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:44122)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1MwIm2-0000kn-M4
	for grub-devel@gnu.org; Fri, 09 Oct 2009 12:56:58 -0400
Received: by bwz20 with SMTP id 20so6836640bwz.42
	for <grub-devel@gnu.org>; Fri, 09 Oct 2009 09:56:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=QKp64z+OBxPOVjFkPgU9c0noyu3u+wO64FF0ZTK4Uq4=;
	b=PZjt6v0krNRs5o7d/kQT+faDY2nqhEFxRyuvgTl78Xyu6FqlY5c9h/sx9rKva6bsaC
	YQfRMfNTCcrHfqhdOZk83+IeexhycU0Wje70eIXFYkBtJwVbIFitq1tM8VrWBZ8E02m8
	Oj8epwgaVK/ux7gSTOH3yqWQWaFGEO0bmlE78=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gF7g5SwzXc1pT7Qu5q2vPHn4tyysIvX3b1DobC/5OJ9NcrwdHAtaLCTWwSRSsaR3jC
	mhygyisUKw2XyInSuNmKryffvEKmmyKIFPaWL7S/Sk7og6pKmG88Kg8vZwLllHBXC3mE
	dgEKKWkUdaCej1KaFS2BrduOIkBKDBuImxx8g=
MIME-Version: 1.0
Received: by 10.239.145.135 with SMTP id s7mr155201hba.143.1255107416596; Fri, 
	09 Oct 2009 09:56:56 -0700 (PDT)
In-Reply-To: <a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910080426x767345cdtdc4d6ec37e0a9ae9@mail.gmail.com>
	<ca0f59980910080626o30578ba8v319344963107dbfb@mail.gmail.com>
	<a5d587fb0910081434s17144c62p258e1aa5cb1b06ee@mail.gmail.com>
	<ca0f59980910082045y5d955d28j7b0088bc23b119a1@mail.gmail.com>
	<a5d587fb0910090452s436070bamae9da3f8afdbcf3b@mail.gmail.com>
	<ca0f59980910090548o16dd337cjf6b50212fa1e36e@mail.gmail.com>
	<a5d587fb0910090720p51839490j69145593a02e55d2@mail.gmail.com>
	<ca0f59980910090754n5dee715cxc6fa90c483ce49bb@mail.gmail.com>
	<a5d587fb0910090857n3c3fe936jb83d2b4549896c3b@mail.gmail.com>
Date: Fri, 9 Oct 2009 11:56:56 -0500
Message-ID: <2e59e6970910090956n5da80ef3s48b7227e77dfbc50@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Fri, 09 Oct 2009 16:57:04 -0000

> I am suggesting an interface that allows style commands like
>
> style {
>
> (class=3D=3Dbutton).(text=3D=3DOK) { <style> }
>
> (class=3D=3Ddialog).<nothing here>.(class=3Dbutton) { <style> }
>
> (class=3D=3Dbuttonbar) { direction =3D right_to_left }
>
> (class=3D=3Dbutton) {
> =C2=A0border_top =3D button_top
> =C2=A0border_left =3D button_left
> =C2=A0...
> }
>
> }

I don't like this.  It's a unit testing nightmare. Matter of fact, so
is auto-layout.  I don't want my bootloader to be a web browser.  I
want it to be reliable and load fast.

At the very least, please keep the actual boot sequencing (the stuff
equivalent to menu.lst of grub-0.97) separate and let the GUI stuff
incorporate them by reference.  Then provide a hotkey (e.g. hold 'R'
during boot) to skip all GUI (and I mean skip everything configurable,
not just text vs graphics) and provide a simple selection with no
nesting, no icons, no borders, no fonts, no colors, no multiple lists,
just everything in one big scrollable list, with access to the command
line.


