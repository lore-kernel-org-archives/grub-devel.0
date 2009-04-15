Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lu2k4-0006zY-G1
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2009 06:53:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lu2k2-0006zE-Re
	for grub-devel@gnu.org; Wed, 15 Apr 2009 06:53:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lu2jy-0006yy-Cv
	for grub-devel@gnu.org; Wed, 15 Apr 2009 06:53:18 -0400
Received: from [199.232.76.173] (port=57632 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lu2jy-0006yv-9E
	for grub-devel@gnu.org; Wed, 15 Apr 2009 06:53:14 -0400
Received: from wf-out-1314.google.com ([209.85.200.170]:41146)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Lu2jx-0007yN-S4
	for grub-devel@gnu.org; Wed, 15 Apr 2009 06:53:14 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2924719wfg.24
	for <grub-devel@gnu.org>; Wed, 15 Apr 2009 03:53:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=70PJhlw1G4MW5rMD+L+YFRqP7v/DDELD3CcqvOLWeOM=;
	b=ntVQ600YpBtYzIdltJOrsV0xh+NxspG0FrhtwwmXzfsANRtJKmFmdih4Exym8TzZBl
	DURJtwcI2t13hYBslHPnNUhzrGOumhjcrflBDegye4clcLvFAQ/YsJgY1RmPaf3rHdiW
	ncdI9eGHV1kBfj1JrpOyZw3a59U7gdVlTfFl4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oYDH8osu3+s63jYu24ITF/1oXGGhO8vuymMqCzbMEsVaFMije2cFLiCQPudrMuUFKf
	jaA/r6Pmo61Kq94di+guAPEM7Abfbf1E/hpxIk8tIQEcZ5dXo64bCi0wdcW0shy+TVck
	SUEgLAZxqrvVT+NY7DrdgLfLfv+IPxY3pyWzU=
MIME-Version: 1.0
Received: by 10.142.14.18 with SMTP id 18mr82901wfn.304.1239792792238; Wed, 15 
	Apr 2009 03:53:12 -0700 (PDT)
In-Reply-To: <cone.1239745250.835145.3361.1000@toolshiner.phx1.kidfixit.com>
References: <1239486733.3685.3.camel@fz.local>
	<1239623075.3747.16.camel@fz.local>
	<7abf96460904140121v309ae45dj9ee782221b3c2a77@mail.gmail.com>
	<cone.1239745250.835145.3361.1000@toolshiner.phx1.kidfixit.com>
Date: Wed, 15 Apr 2009 20:53:12 +1000
Message-ID: <7abf96460904150353r32092614l9324f63690b0c555@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] remove BSD partition number from
	install_drive/grub_drive in grub-install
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
X-List-Received-Date: Wed, 15 Apr 2009 10:53:19 -0000

Hello

Great, thanks.

On Wed, Apr 15, 2009 at 7:40 AM, Joey Korkames <joey+lists@kidfixit.com> wrote:
> You can checkout the code via:
> svn co svn://svn.savannah.gnu.org/grub/trunk/grub2
> Then use the autocompile.sh script that was posted earlier to make builds of
> grub2 or you can wait for the nightly autobuilder to be set-up and just
> download its results (from wherever they will be announced).
>
> GRUB2 is not making frequent stable releases yet.
>
> -joey
>
> Chip Panarchy writes:
>
>> Awesome.
>>
>> BTW: How do these update to GRUB2 work, I mean to the patches, once
>> proven automatically get integrated into GRUB2 (and released to the
>> official website)?
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


