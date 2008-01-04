Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAlMD-0001qK-Ed
	for mharc-grub-devel@gnu.org; Fri, 04 Jan 2008 07:09:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAlMB-0001q2-7A
	for grub-devel@gnu.org; Fri, 04 Jan 2008 07:08:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAlM9-0001pn-Ls
	for grub-devel@gnu.org; Fri, 04 Jan 2008 07:08:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAlM9-0001pk-HA
	for grub-devel@gnu.org; Fri, 04 Jan 2008 07:08:57 -0500
Received: from py-out-1112.google.com ([64.233.166.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JAlM9-0001o2-5t
	for grub-devel@gnu.org; Fri, 04 Jan 2008 07:08:57 -0500
Received: by py-out-1112.google.com with SMTP id u52so9104815pyb.1
	for <grub-devel@gnu.org>; Fri, 04 Jan 2008 04:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=S1YvW9Fy0LixUow9kqueb+HMU9H13dM/t52r5yP9sSs=;
	b=JD0aLTyHxAfoIsJ2z7U6j73U0fWYVQyettnjjRcWVnV/pBTUaCy3iMwMfn8IgjIiS3JmwXRcHz7fBfn6AaEjthAOz+STY3OpIMtLc1a+oGzy38kRV61/s8vwrWJfmdwdhEKkmZeq6kw1vu20cek9ukdsoVuPAki8JwIBgPrwOWg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=ddKjJgLxM05bxMntZEMWS4SgzTz4pdeEVyax7/9hKOnmI9Md0wIa9xpQtDTCnBeuXwJXViceZogFWFUQWtu4jBTFsOtJ0+YUrCNKm/GOsf5kt/7PUbanpURf3iYBusxNxXX6i464CMfWjZ1pfvoInZ2CMrT1ypYn72ycfH32lN0=
Received: by 10.35.40.10 with SMTP id s10mr7705260pyj.41.1199448536096;
	Fri, 04 Jan 2008 04:08:56 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Fri, 4 Jan 2008 04:08:56 -0800 (PST)
Message-ID: <ca0f59980801040408l55d88017kf0ef8ea336216b8b@mail.gmail.com>
Date: Fri, 4 Jan 2008 20:08:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080104115318.GC3020@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801020911q1d361171n935bc9352a77c6cb@mail.gmail.com>
	<20080104115318.GC3020@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-fstest: debug tool for filesystem driver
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
X-List-Received-Date: Fri, 04 Jan 2008 12:08:59 -0000

On Jan 4, 2008 7:53 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jan 03, 2008 at 01:11:32AM +0800, Bean wrote:
> > blst FILE
> > display the blocklist of FILE in the image file
>
> Is this `blst' analogous to the `blocklist' command we already have?  In
> that case, I'd suggest giving it the same name.

yep, it's the same.

-- 
Bean


