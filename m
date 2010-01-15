Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVvyL-0005SK-JJ
	for mharc-grub-devel@gnu.org; Fri, 15 Jan 2010 18:52:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVvyJ-0005RF-Qm
	for grub-devel@gnu.org; Fri, 15 Jan 2010 18:52:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVvyF-0005Oz-BC
	for grub-devel@gnu.org; Fri, 15 Jan 2010 18:52:55 -0500
Received: from [199.232.76.173] (port=45931 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVvyF-0005Or-5K
	for grub-devel@gnu.org; Fri, 15 Jan 2010 18:52:51 -0500
Received: from mail-qy0-f178.google.com ([209.85.221.178]:48233)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jordan.uggla@gmail.com>) id 1NVvyE-0005Qg-LH
	for grub-devel@gnu.org; Fri, 15 Jan 2010 18:52:50 -0500
Received: by qyk8 with SMTP id 8so951437qyk.24
	for <grub-devel@gnu.org>; Fri, 15 Jan 2010 15:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:from:date:message-id:subject:to:content-type;
	bh=xGDx7ZFLA87Ht8jN7z/VHpdEwr7Et6RkGl0xSCNerUA=;
	b=ByNMC0BdUt4Qq4MrfimEvq+8NMZSgv7H2jh2bIM0+ZGlD6ggYECMQChkW58Ho/BWnv
	64ii8Rx23OT2ZRyq6XnP0K0HII5luBqasoTNoOv+5NwVmU8uLJo2Qh4KNBne6da1PI8C
	qhBGnhLR3mK/jaJZrgj8MehqAhaK6NdNterTk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=hBNtL4djJCI92STwRCl6TAIC5aCmwNp/D/9zbet9wecFvrPyd0GHZs8S9MozsvZjjc
	CKjAeJcwCpjRt7U9ayx/ov/kOHvFNFzLMUPu+ScptvVtghd+rjQKNAAud5Kkz2m25XVu
	v+xfFZtVS64KCtoXZgDKdcOHkIVF5UnBfPiSo=
MIME-Version: 1.0
Received: by 10.220.127.2 with SMTP id e2mr1971748vcs.10.1263599569107; Fri, 
	15 Jan 2010 15:52:49 -0800 (PST)
In-Reply-To: <4B4F88B0.8060009@web.de>
References: <4B4F88B0.8060009@web.de>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Fri, 15 Jan 2010 15:52:29 -0800
Message-ID: <9dd6c8711001151552q46e351ffq5cac9cfbabed6874@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: lua 'grub.run' does not return message text
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Jan 2010 23:52:56 -0000

On Thu, Jan 14, 2010 at 1:12 PM,  <edgar.soldin@web.de> wrote:
> When I run
>
> err,msg = grub.run("ls")
>
> only the variable err is filled with the exit code.
> msg is still nil .. I saw documentation that grub.run is supposed to return
> the output in the second variable.
>
> I use lua from grub-extras repository
> http://bzr.savannah.gnu.org/lh/grub-extras/
> checked out yesterday.
>
> What am I doing wrong?
>
> Thanks .. ede
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

Looking briefly at the code, grub.run doesn't even attempt to return
the error message ( though that might be a useful feature to add ).
What documentation were you looking at?

-- 
Jordan Uggla ( Jordan_U on irc.freenode.net )


