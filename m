Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mh5I7-0001jw-QH
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2009 13:31:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mh5I6-0001id-8h
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:31:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mh5I1-0001eg-HC
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:31:09 -0400
Received: from [199.232.76.173] (port=57165 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mh5I1-0001eZ-AF
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:31:05 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:48068)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mh5I0-0002Dv-Rc
	for grub-devel@gnu.org; Fri, 28 Aug 2009 13:31:05 -0400
Received: by bwz22 with SMTP id 22so2048566bwz.42
	for <grub-devel@gnu.org>; Fri, 28 Aug 2009 10:31:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=E2Yr/W5SAKHBqoMnXyoKlkpvDG2wkBULxLYq4ysdnHE=;
	b=i1i84mpUiCuLWq+PmaY3l01Tsz/h3WLKrYsf/XCi198IsO0dXAipVQY2NPV8cQL+IQ
	62W6TEROGMWOKTfDNVZ5oINl+FfJGzlg+e+3OecFlRxpEzQ/g1ag9uxDie2DtBxThHe7
	kWqmnZ9coMC7GSs/p1aQzLgqAC+TFCA6MRbcs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=fjKA6l2AepuwOsiHnPWrWKph2HEUxMsE/yEmVqTvzeyfFcPHyZmHU8Gm7F5mpGPXsW
	jFbulhBtCSov1rrzpzDeuM9LIBaJ5gmILazTGVlRJUEe3QMq5sTFjmoNQ9vuMi+D9UsG
	XR8x4XnK6FgGBGgn4kqQ1YCrfHhXjNpdXIueE=
MIME-Version: 1.0
Received: by 10.204.10.140 with SMTP id p12mr1154358bkp.76.1251480663977; Fri, 
	28 Aug 2009 10:31:03 -0700 (PDT)
In-Reply-To: <d7ead6de0908221244k401c291u8d614c9e1e2c34d5@mail.gmail.com>
References: <d7ead6de0908221244k401c291u8d614c9e1e2c34d5@mail.gmail.com>
Date: Fri, 28 Aug 2009 19:31:03 +0200
Message-ID: <d7ead6de0908281031l486c01c8g42bb888e9f1c7e7f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Simplify Apple CC support by adding LOCAL(x) when needed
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
X-List-Received-Date: Fri, 28 Aug 2009 17:31:10 -0000

Ping?

On Sat, Aug 22, 2009 at 9:44 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> Personal git repository: http://repo.or.cz/w/grub2/phcoder.git
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


