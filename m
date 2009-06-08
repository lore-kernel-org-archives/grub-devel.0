Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDdEz-0007ez-KQ
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 07:42:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDdEx-0007bS-DT
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:42:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDdEt-0007YZ-Oo
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:42:11 -0400
Received: from [199.232.76.173] (port=52465 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDdEt-0007YV-Jm
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:42:07 -0400
Received: from mail-bw0-f212.google.com ([209.85.218.212]:58291)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MDdEt-0008Qw-8s
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:42:07 -0400
Received: by bwz8 with SMTP id 8so1223404bwz.42
	for <grub-devel@gnu.org>; Mon, 08 Jun 2009 04:42:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=/aVryWOn1O0rrgjfT46Hri2+BMEq0YF/oOTlZ3r704A=;
	b=rRcov524ixL624m6ESkce8qe39Z1LHmAJFF9e1D+DhcWseR2WKI2w6uVZt6u/HKAtp
	gj9Q1b4SYR7RtKvBjKqa29NOx5X/vDycL1tFbbhuSS93WErUwCHSlV4EdpkUmMEVb8aG
	5PBjJaBo0yCjPObYspdwdWcQk37sPjmIXpFZY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=bl56Am6ASFe2MgzhOzL991RrcYnp/7c+qXWU2vvBjP9eBKAKtubLrFKzsBh/okL5eE
	q8fqpG1mtQAtJuHJ8AFcUD3gHTZZuLw3tXJ/FcuH4lNJWS36Q/Rhw9ISbBemVUO66xwO
	TkfD+OVzaEnk1Rsg4BwbBhk9ZsQcF+2iC2LJ0=
MIME-Version: 1.0
Received: by 10.204.97.204 with SMTP id m12mr6558441bkn.185.1244461325532; 
	Mon, 08 Jun 2009 04:42:05 -0700 (PDT)
In-Reply-To: <4A2CF763.50105@ed.ac.uk>
References: <4A2CF763.50105@ed.ac.uk>
Date: Mon, 8 Jun 2009 13:42:05 +0200
Message-ID: <d7ead6de0906080442l4ab463ebr1f38275892bda4d7@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: echo and hello bug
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
X-List-Received-Date: Mon, 08 Jun 2009 11:42:11 -0000

On Mon, Jun 8, 2009 at 1:34 PM, James Jarvis<James.Jarvis@ed.ac.uk> wrote:
> I have submitted a bug in to the bugzilla at
>
> https://savannah.gnu.org/bugs/?26744
>
> in which hello just hangs.
>
> I have tried a few tests around this to see if I can get any output via
> hello from the command line (from menu pressing C) but I cannot. The problem
> also occurs if I use echo. Any suggestions on how I might try to fix this (I
> am happy to test it)?
>
> The fact that both hello and echo seem to exhibit the same problem suggests
> it is not the input as the former is set as a string in the code.
What is your build environment?
>
> James
>
>
>
> --
> The University of Edinburgh is a charitable body, registered in
> Scotland, with registration number SC005336.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


