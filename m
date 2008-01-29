Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJn2V-0004i7-ST
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 04:45:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJn2T-0004gZ-IE
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:45:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJn2S-0004g5-0A
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:45:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJn2Q-0004fk-CA
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:45:55 -0500
Received: from rv-out-0910.google.com ([209.85.198.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJn2Q-0002z9-1V
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:45:54 -0500
Received: by rv-out-0910.google.com with SMTP id c27so3026185rvf.6
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 01:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=IUT22zE9SbNMbhIOVRqOml1tpe0OAFuhdHsWlSg6HPY=;
	b=nwa9CED1hEdFjXKiCVpoDJ1UK2lFNnyUW8oH09YYLsk7meDqEIULpDhP05xhoYwmS6xNhs9N8vJq/nwMXqIbKpwZOXaKZ/RI5IjdFbDmIqmZa1/+e1sOmWn0JHil50H8iwYMknIYS9iBYUILON96pZSMj8m+k5AEwfgbUj6Sq/U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=i4W41ywLAw67ZxqIFPM3BslcUjkM/Xh+C7tTHMcCmxrFm0lau+Pm4k4itH6mhXqk6jtOCNGKItXBcYwDoFetBrlGHLkWftoAyM3TVjM9Wspm4WPCB4A1CJb6OIQPuOKvtRdmwuI4lVd6M240WkUml7Gp9P+9lQqCwAPTZLGoU3E=
Received: by 10.141.123.4 with SMTP id a4mr4221521rvn.294.1201599951034;
	Tue, 29 Jan 2008 01:45:51 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Tue, 29 Jan 2008 01:45:50 -0800 (PST)
Message-ID: <ca0f59980801290145s23312bbfq59ba4e2ee71d8725@mail.gmail.com>
Date: Tue, 29 Jan 2008 17:45:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87k5ltatg5.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801111514r7198c934h2b6bafd1465bb4f@mail.gmail.com>
	<87d4rssu9h.fsf@xs4all.nl>
	<ca0f59980801231012y684cc181k712cb423c13d2064@mail.gmail.com>
	<87r6g7zkx3.fsf@xs4all.nl>
	<ca0f59980801240402g7b725aa0p463aefa24c95252b@mail.gmail.com>
	<87ve5j4e0k.fsf@xs4all.nl>
	<ca0f59980801240459k4f01b18elc231e05eb3e06d2e@mail.gmail.com>
	<877ihyl1gq.fsf@xs4all.nl>
	<ca0f59980801260519p5034b5atf345fcec3c4e92d8@mail.gmail.com>
	<87k5ltatg5.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PNG image reader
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
X-List-Received-Date: Tue, 29 Jan 2008 09:45:58 -0000

On Jan 29, 2008 5:10 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > add two sanity check, one for chuck size, make sure the on disk
> > structure is correct, one for raw image, make sure the image won't
> > overflown. also adjust a few macro names and the filter handling code.
> >
> >       * conf/i386-pc.rmk (pkglib_MODULES): Add `png.mod'.
> >       (png_mod_SOURCES): New variable.
> >       (png_mod_CFLAGS): Likewise.
> >       (png_mod_LDFLAGS): Likewise.
> >
> >       * video/readers/png.c : New file.
>
> Can you please include the header for the changelog entry?  It's
> minor, but it prevents some confusion at my side.
>
> One small comment below.  Can you fix this before you commit? :-)

Fixed and committed.

-- 
Bean


