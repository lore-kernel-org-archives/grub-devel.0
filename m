Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aw3sP-0003RO-UP
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2016 04:34:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45523)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aw3sL-0003MN-SF
	for grub-devel@gnu.org; Fri, 29 Apr 2016 04:34:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aw3sK-0003B6-Ti
	for grub-devel@gnu.org; Fri, 29 Apr 2016 04:34:13 -0400
Received: from mail-ig0-x231.google.com ([2607:f8b0:4001:c05::231]:34944)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aw3sK-0003B2-QA
	for grub-devel@gnu.org; Fri, 29 Apr 2016 04:34:12 -0400
Received: by mail-ig0-x231.google.com with SMTP id bi2so15949869igb.0
	for <grub-devel@gnu.org>; Fri, 29 Apr 2016 01:34:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=V8SxRk/AJIczCO2lvY/JEw70FDH6BA8kuXtv4sQmhhc=;
	b=WlsDFlPlsHTq6hClAtLE7wHrB5sZ0PQcPMYtf+8Lrs1qg1feDb+BxStAzcvWhV1saT
	/gUHZrUfBKWK6Wn0qfFCH1PGVRmeljVefs583qGl5k0nIXgR6DhjNXnfLXP68jmkjf/c
	kMpO3FlewJGfKLLdOouk2X1cIYwQ+9w7wPRQd/tHg3Ot6b7ymPT2GhVEJQI5HZ1usf/U
	0EwCxqyQP0vmNVik7gksWP0MHLu0G9ijaNOLZ6R+71DU9BXW/93rMnjl24yUMh5i5VDO
	TGvdBDeVAY8Sl/JxUOG+wt1F5+LnJe59tqkW1zsL9RR3J504my2qnCiw8OJW21VaRRJb
	om9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=V8SxRk/AJIczCO2lvY/JEw70FDH6BA8kuXtv4sQmhhc=;
	b=f50DzKGoGOJ0CFJOkPbuGzRVpJz7m6roT8+FFDX1vzmtjEpgJqXoViu/j+dzDB0wAc
	ZLfCTKhWHdy4rKLa5y3pVp1ME3aUL0u9YfguqR8QrckM+1Iitp0zLPQGPLuizdtkyQII
	EAyjNXB5os1U2EcimrtV/Wzgo3z0i0BCmHuwHpXoRo2wTnSH2T2mVO5ExDGrUgyDRIsQ
	5OYxpX544LlYJbmrTduPIFykFiBhF+ywJ4SWl/V5jOQwBrz7xbkLIu41WJ4DzJhHzhaC
	7dHlvYfzIACC98TZqe5eQQuRJxCW5VIGL9GCdLU8uIjtL2Sy0Lor/Eae5BwVMBo0k4dj
	5/2g==
X-Gm-Message-State: AOPr4FULkXtnVA9r6biR8NeL/m7yERHgXP/DDH43SY6aaiqRQNPfqOYIHfLLQxiEvMW92ueTu1x6H3LaYRxkWA==
MIME-Version: 1.0
X-Received: by 10.50.227.131 with SMTP id sa3mr2954250igc.55.1461918852121;
	Fri, 29 Apr 2016 01:34:12 -0700 (PDT)
Received: by 10.107.6.145 with HTTP; Fri, 29 Apr 2016 01:34:12 -0700 (PDT)
In-Reply-To: <CAKmxv4yy+KmOA_rOYNF3tF=VJtR6K=FPb3NUoCRYgf+HWGz5jw@mail.gmail.com>
References: <CAKmxv4yy+KmOA_rOYNF3tF=VJtR6K=FPb3NUoCRYgf+HWGz5jw@mail.gmail.com>
Date: Fri, 29 Apr 2016 11:34:12 +0300
Message-ID: <CAA91j0W+o-2RKPf5mMmAdku4CJ1+055hWri6x8hQmyw6GoqqfA@mail.gmail.com>
Subject: Re: talking grub?
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Majid Hussain <mhussaincov93@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 29 Apr 2016 08:34:15 -0000

Hi Majid,

currently grub includes audio output driver that outputs morse codes
for characters and digits using built-in PC speaker. I am not aware of
anyone working on full scale speech synthesizer, but I forward your
mail to grub-devel for attention.

On Thu, Apr 28, 2016 at 9:06 PM, Majid Hussain <mhussaincov93@gmail.com> wrote:
> hello there,
> My name is majid hussain,
> i'm blind.
> would it be possable to have grub talk?
> it would be very useful for me and the blind community who use linux
> if this was possable.
> it would make the boot menu accessible for instance :)
>
> i'm not sure how this could be done, but would be grateful if it could
> be looked in to?
> thank you for considdering my request and thank you for grub :)
>
> thank you for reading :)
> Majid Hussain

