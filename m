Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvAud-0006dl-Ar
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2012 12:02:31 -0500
Received: from eggs.gnu.org ([140.186.70.92]:51149)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvAuW-0006dP-UB
	for grub-devel@gnu.org; Wed, 08 Feb 2012 12:02:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvAuS-0002bS-U2
	for grub-devel@gnu.org; Wed, 08 Feb 2012 12:02:24 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:62812)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RvAuS-0002bO-Pj
	for grub-devel@gnu.org; Wed, 08 Feb 2012 12:02:20 -0500
Received: by obbta7 with SMTP id ta7so1329973obb.0
	for <grub-devel@gnu.org>; Wed, 08 Feb 2012 09:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=cRaJjOCtEOeBjEq0xsxpcFg5cfgH89iY4/qERsiZs0M=;
	b=OeJnQd6PpY17G6/tUmEpECj0KjtyCCXn3T+MNG5Dgz1Ge0pBYDacA+Kalab088JwTA
	6MtsL7nAhaFmeUzMRwpMkg2vcSnp06BMBeOK+EjKlQv5QDVc7k6UcgStEVbMwVvC+379
	kXIEsl+eUmpa+hnjtoGANk8p8MJRBAWW7c/+Q=
Received: by 10.182.160.5 with SMTP id xg5mr26700556obb.53.1328720540149; Wed,
	08 Feb 2012 09:02:20 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.50.234 with HTTP; Wed, 8 Feb 2012 09:02:00 -0800 (PST)
In-Reply-To: <1328719918-4789-1-git-send-email-mjg@redhat.com>
References: <1328719918-4789-1-git-send-email-mjg@redhat.com>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Wed, 8 Feb 2012 22:32:00 +0530
Message-ID: <CAMPnHXxdgx4dkTkYOiQ7iyUFzKn0hRnLT_bNsriQ8idBAixWwA@mail.gmail.com>
Subject: Re: Some improvements to EFI GOP support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Feb 2012 17:02:30 -0000

On Wed, Feb 8, 2012 at 22:21, Matthew Garrett <mjg@redhat.com> wrote:
> Add support for grabbing the EDID on GOP devices, along with picking the
> better GOP device when we have more than one (Thanks, Apple).
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Patch?

- Keshav

