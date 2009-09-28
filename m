Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ms6T4-0002ht-DG
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 23:00:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ms6T3-0002hn-EZ
	for grub-devel@gnu.org; Sun, 27 Sep 2009 23:00:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ms6Sy-0002hY-2X
	for grub-devel@gnu.org; Sun, 27 Sep 2009 23:00:00 -0400
Received: from [199.232.76.173] (port=54309 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ms6Sx-0002hV-SA
	for grub-devel@gnu.org; Sun, 27 Sep 2009 22:59:55 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:52498)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ms6Sx-0005jT-Ev
	for grub-devel@gnu.org; Sun, 27 Sep 2009 22:59:55 -0400
Received: by pxi40 with SMTP id 40so5055830pxi.24
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 19:59:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=eOzrhkqf993VNORoA5dQBj6eUHMd/iRhne+6izOdh1E=;
	b=Rs8wBv7JJlIWAwy7U8jHkIoGBJR9THFjbqUP1YkQKtucozQEGmt3gTjl9xG7nH1+ZA
	yq/WTcwPKE+bsvblyvcrvbUnuGJOhvd268nENZOb9vhKEa51FdZ3LDUr5/Dpbqc4Lpzo
	8YXlBFnNQVt7NOVsLhu7jQODOizY+MDNpQL7o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=n1QdzPA0Pn0l2qRFhrzw+J9gZa73PRUHAQ+dH99v6KtUDkwqeOh2lnqRk3poU/kRaE
	8zKkZcB6NO8MHo8Wlkr6Ls3CAFOqDU48D4n0K+Va1lc3qnmvayeX5IH9MG0QrefxXYOJ
	lhxrv5WMjsI1ffvfpKreXrvkgeJ+T1W3ZlC9c=
MIME-Version: 1.0
Received: by 10.140.247.10 with SMTP id u10mr101362rvh.2.1254106794408; Sun, 
	27 Sep 2009 19:59:54 -0700 (PDT)
In-Reply-To: <a5d587fb0909271601x5031219axcf3ddd5787eb3985@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909250246k26d32f47kb6b13e4a15016cb@mail.gmail.com>
	<ca0f59980909250302v5b8064f9jf05e2b31ed3d8dcd@mail.gmail.com>
	<a5d587fb0909250313l7619ade4u1ffe73c0a145779a@mail.gmail.com>
	<ca0f59980909250319j48350caahc7f509ab25e4eaa1@mail.gmail.com>
	<a5d587fb0909250337m54bcc6qe42bee4962ce8d65@mail.gmail.com>
	<ca0f59980909250845u3e524b2ekcc54bb6d2cd51cba@mail.gmail.com>
	<a5d587fb0909270912u43e4882bpd05250fd93ff7ca0@mail.gmail.com>
	<ca0f59980909271133p633a34d7s2d4c92a86390291f@mail.gmail.com>
	<a5d587fb0909271601x5031219axcf3ddd5787eb3985@mail.gmail.com>
Date: Mon, 28 Sep 2009 10:59:54 +0800
Message-ID: <ca0f59980909271959h59a77a1buba24ed5d89b71521@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Mon, 28 Sep 2009 03:00:01 -0000

On Mon, Sep 28, 2009 at 7:01 AM, Michal Suchanek <hramrach@centrum.cz> wrote:
> Hello
>
> I tried looking at the overflow but i seriously have no idea what are
> all these regions the gfx_region_update_* gets.
>
> There is some scn_x and scn_y but these do not seem to be the screen
> coordinates of the region.
>
> If I could tell for what region I am doing the update (that is the
> x,y,width,height of the region in screen coordinates) I could set the
> viewport accordingly so that the content does not overflow.
>
> At the very least the patch replicates the same breakage in much fewer
> lines of code.

Hi,

I've tried to use viewport method before, but there seems to be some
bug in video system that the font doesn't drawn at all. I can see the
text when removing grub_video_set_viewport, and the position is
correct.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


